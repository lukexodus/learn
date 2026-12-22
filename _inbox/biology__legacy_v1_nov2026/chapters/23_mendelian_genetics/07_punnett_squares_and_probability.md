## Punnett Squares and Probability

### Prerequisites

Check that you can explain each term below before continuing. Each is used throughout this topic.

| Term | Working definition |
| --- | --- |
| **Gene** | A DNA segment that encodes a functional product, usually a protein or a functional RNA. |
| **Allele** | One specific version of a gene (for example, yellow-seed vs. green-seed). |
| **Diploid ($2n$) / Haploid ($n$)** | Two sets of chromosomes per cell / one set per cell. |
| **Gamete** | A haploid reproductive cell carrying one allele per gene. |
| **Genotype** | The combination of alleles an individual carries (for example, $Pp$). |
| **Phenotype** | The observable trait resulting from genotype and environment. |
| **Homozygous / Heterozygous** | Two identical alleles at a locus / two different alleles at a locus. |
| **Dominant / Recessive** | A dominant allele determines the phenotype in a heterozygote; a recessive allele is masked in a heterozygote. |
| **Law of Segregation** | The two alleles of a gene separate during gamete formation, so each gamete receives only one. |
| **Law of Independent Assortment** | Alleles of different genes are distributed to gametes independently of each other (for genes on different chromosomes or far apart on one chromosome). |
| **Fraction, decimal, percentage** | Three equivalent ways to write a part of a whole ($\frac{1}{4} = 0.25 = 25\%$). |
| **Event** | A specific outcome or set of outcomes whose chance we want to know (for example, "the child is $pp$"). |

We need these first because a Punnett square is a bookkeeping device for gamete combinations, and the probabilities it displays come directly from segregation (each gamete carries one allele) and independent assortment (genes combine without influencing each other).

---

### Concrete Starting Point: Two Coins

Flip two fair coins at the same time.

- Coin 1 lands H or T, each with probability $\frac{1}{2}$.
- Coin 2 lands H or T, each with probability $\frac{1}{2}$.
- The coins do not influence each other.

List every combined outcome in a grid:

|  | Coin 2: H | Coin 2: T |
| --- | --- | --- |
| **Coin 1: H** | HH | HT |
| **Coin 1: T** | TH | TT |

There are four equally likely boxes, so each has probability $\frac{1}{4}$. The chance of "one head and one tail" is two boxes out of four, which is $\frac{2}{4} = \frac{1}{2}$.

A heterozygote ($Pp$) acts like a coin: each gamete carries $P$ or $p$ with probability $\frac{1}{2}$. A cross between two heterozygotes is two coins flipped together, and the Punnett square is the same grid with alleles in place of H and T.

The analogy has one limit. A coin has no memory, and neither does fertilization: each offspring is an independent event, so earlier offspring never change the odds for later ones. Keep this in mind, because it is the source of the most common probability error in genetics.

---

### Core Concepts of Probability

#### Definition

The **probability** of an event is the number of ways it can occur divided by the total number of equally likely outcomes:

$$P(\text{event}) = \frac{\text{number of favorable outcomes}}{\text{total number of equally likely outcomes}}$$

Probabilities range from 0 (impossible) to 1 (certain).

| Value | Meaning |
| --- | --- |
| $P = 0$ | The event cannot happen |
| $P = \frac{1}{4}$ | Happens about 1 time in 4, on average |
| $P = 1$ | The event is certain |

Probability describes what happens **on average over many trials**. It does not guarantee the result of any single trial.

#### The Complement Rule

The probability that an event does **not** happen is:

$$P(\text{not } E) = 1 - P(E)$$

**Example.** In $Pp \times Pp$, $P(pp) = \frac{1}{4}$, so $P(\text{not } pp) = 1 - \frac{1}{4} = \frac{3}{4}$. This is the probability of the dominant phenotype.

#### The Product Rule (AND for Independent Events)

If two events are **independent** (one does not affect the other), the probability that both occur is the product:

$$P(A \text{ and } B) = P(A) \times P(B)$$

**Example.** In $Pp \times Pp$, the probability that the egg carries $p$ **and** the sperm carries $p$:

$$P(pp) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

The product rule also applies across **different genes** (when they assort independently) and across **different offspring** (each fertilization is independent).

#### The Sum Rule (OR for Mutually Exclusive Events)

If two events **cannot both occur** (they are mutually exclusive), the probability that either occurs is the sum:

$$P(A \text{ or } B) = P(A) + P(B)$$

**Example.** In $Pp \times Pp$, a heterozygote can arise in two exclusive ways:

$$P(Pp) = P(P_{\text{egg}}, p_{\text{sperm}}) + P(p_{\text{egg}}, P_{\text{sperm}}) = \frac{1}{4} + \frac{1}{4} = \frac{1}{2}$$

#### Choosing the Right Rule

| Question wording | Rule | Operation |
| --- | --- | --- |
| "both ... and ...", "this offspring and that offspring", "gene 1 and gene 2" | Product rule | Multiply |
| "either ... or ...", "this genotype or that genotype", "more than one way to get the result" | Sum rule | Add |
| "not", "at least one" | Complement rule | Subtract from 1 |

#### Conditional Probability

The probability of an event **given** that another event is already known is:

$$P(A \mid B) = \frac{P(A \text{ and } B)}{P(B)}$$

**Example.** Two $Aa$ carriers have an unaffected child. The probability that the child is a carrier:

$$P(Aa \mid \text{unaffected}) = \frac{P(Aa)}{P(AA) + P(Aa)} = \frac{2/4}{3/4} = \frac{2}{3}$$

The answer is $\frac{2}{3}$ and not $\frac{1}{2}$, because the knowledge that the child is unaffected removes the $aa$ outcome from the possibilities.

---

### Punnett Squares

#### What a Punnett Square Is

A **Punnett square** is a grid that lists the gametes of one parent along the top, the gametes of the other parent down the side, and the offspring genotype in each box. It was devised by Reginald Punnett in the early 1900s. Each box represents one equally likely fertilization event, provided each gamete type is equally likely.

#### Visual Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" role="img" aria-label="Anatomy of a monohybrid Punnett square for Pp x Pp">
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Anatomy of a Punnett Square: Pp x Pp (svg_diagram)</text>

<text x="300" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Gametes from Parent 2 (sperm or pollen)</text>

<text x="70" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Gametes from</text>

<text x="70" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Parent 1 (egg)</text>

<rect x="140" y="85" width="80" height="40" fill="#eeeeee" stroke="#555555" />
<rect x="220" y="85" width="80" height="40" fill="#e8e8e8" stroke="#555555" />
<rect x="300" y="85" width="80" height="40" fill="#e8e8e8" stroke="#555555" />
<text x="260" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">P</text>
<text x="340" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">p</text>
<rect x="140" y="125" width="80" height="80" fill="#e8e8e8" stroke="#555555" />
<rect x="140" y="205" width="80" height="80" fill="#e8e8e8" stroke="#555555" />
<text x="180" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">P</text>
<text x="180" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">p</text>
<rect x="220" y="125" width="80" height="80" fill="#b39ddb" stroke="#555555" />
<rect x="300" y="125" width="80" height="80" fill="#b39ddb" stroke="#555555" />
<rect x="220" y="205" width="80" height="80" fill="#b39ddb" stroke="#555555" />
<rect x="300" y="205" width="80" height="80" fill="#ffffff" stroke="#555555" />
<text x="260" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" fill="#222222">PP</text>
<text x="340" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" fill="#222222">Pp</text>
<text x="260" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" fill="#222222">Pp</text>
<text x="340" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" fill="#222222">pp</text>

<text x="560" y="140" text-anchor="start" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Reading the grid</text>

<text x="560" y="164" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">4 boxes, each 1/4</text>

<text x="560" y="184" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Genotypes: 1 PP : 2 Pp : 1 pp</text>

<text x="560" y="204" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Phenotypes: 3 purple : 1 white</text>

<text x="560" y="224" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">P(pp) = 1/4 = 25%</text>

<rect x="140" y="320" width="14" height="14" fill="#b39ddb" stroke="#555555" />
<text x="162" y="332" font-family="Arial, sans-serif" font-size="12" fill="#222222">Purple (dominant phenotype)</text>
<rect x="380" y="320" width="14" height="14" fill="#ffffff" stroke="#555555" />
<text x="402" y="332" font-family="Arial, sans-serif" font-size="12" fill="#222222">White (recessive phenotype)</text>

<text x="380" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Top row and left column hold gametes; inner boxes hold the offspring genotypes formed at fertilization.</text>

<text x="380" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">P = purple (dominant), p = white (recessive); complete dominance assumed.</text>

</svg>

**Key Points**

- The row and column headings are **gametes**, not parents' full genotypes.
- Each inner box is **one equally likely fertilization**.
- Counting boxes converts directly into probabilities.

#### Step-by-Step Procedure (Monohybrid)

1. Assign allele symbols and state which allele is dominant.
2. Write each parent's genotype.
3. List each parent's gametes (one allele per gamete).
4. Draw the grid, with one parent's gametes across the top and the other's down the side.
5. Fill each box with the combination of the row allele and column allele.
6. Count genotypes and phenotypes, and convert to fractions.

```mermaid
flowchart TD
    A["1. Define alleles and dominance"] --> B["2. Write parental genotypes"]
    B --> C["3. List gametes from each parent"]
    C --> D["4. Draw grid: gametes on top and side"]
    D --> E["5. Fill boxes: row allele + column allele"]
    E --> F["6. Count genotypes and phenotypes"]
    F --> G["7. Convert counts to probabilities"]
```

#### Worked Example: $Pp \times Pp$

|  | $P$ | $p$ |
| --- | --- | --- |
| **$P$** | $PP$ | $Pp$ |
| **$p$** | $Pp$ | $pp$ |

| Result | Value |
| --- | --- |
| Genotypic ratio | 1 $PP$ : 2 $Pp$ : 1 $pp$ |
| Genotype probabilities | $\frac{1}{4}$, $\frac{1}{2}$, $\frac{1}{4}$ |
| Phenotypic ratio | 3 purple : 1 white |
| Phenotype probabilities | $\frac{3}{4}$ purple, $\frac{1}{4}$ white |

#### Worked Example: $Pp \times pp$ (Testcross)

|  | $p$ | $p$ |
| --- | --- | --- |
| **$P$** | $Pp$ | $Pp$ |
| **$p$** | $pp$ | $pp$ |

Both boxes in a column contain the same gamete ($p$) because the $pp$ parent makes only one gamete type. It is acceptable to write the duplicated heading, or to use a $2 \times 1$ grid.

- Genotypic ratio: 1 $Pp$ : 1 $pp$.
- Phenotypic ratio: 1 purple : 1 white.

#### All Single-Gene Mating Types (Complete Dominance)

| Cross | Offspring genotypes | Offspring phenotypes |
| --- | --- | --- |
| $PP \times PP$ | all $PP$ | all dominant |
| $PP \times pp$ | all $Pp$ | all dominant |
| $PP \times Pp$ | $\frac{1}{2}PP$, $\frac{1}{2}Pp$ | all dominant |
| $Pp \times Pp$ | $\frac{1}{4}PP$, $\frac{1}{2}Pp$, $\frac{1}{4}pp$ | $\frac{3}{4}$ dominant, $\frac{1}{4}$ recessive |
| $Pp \times pp$ | $\frac{1}{2}Pp$, $\frac{1}{2}pp$ | $\frac{1}{2}$ dominant, $\frac{1}{2}$ recessive |
| $pp \times pp$ | all $pp$ | all recessive |

---

### Dihybrid Punnett Squares

#### Gamete Listing

For an individual heterozygous at two independently assorting genes, each gamete carries one allele of each gene. For $RrYy$:

$$P(RY) = P(R) \times P(Y) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

| Gamete | Probability |
| --- | --- |
| $RY$ | $\frac{1}{4}$ |
| $Ry$ | $\frac{1}{4}$ |
| $rY$ | $\frac{1}{4}$ |
| $ry$ | $\frac{1}{4}$ |

A reliable listing method is to pair the first allele of gene 1 with each allele of gene 2, then repeat for the second allele of gene 1. This gives $RY$, $Ry$, $rY$, $ry$.

#### The 16-Box Grid for $RrYy \times RrYy$

|  | $RY$ | $Ry$ | $rY$ | $ry$ |
| --- | --- | --- | --- | --- |
| **$RY$** | $RRYY$ | $RRYy$ | $RrYY$ | $RrYy$ |
| **$Ry$** | $RRYy$ | $RRyy$ | $RrYy$ | $Rryy$ |
| **$rY$** | $RrYY$ | $RrYy$ | $rrYY$ | $rrYy$ |
| **$ry$** | $RrYy$ | $Rryy$ | $rrYy$ | $rryy$ |

| Phenotype | Genotype class | Boxes out of 16 | Probability |
| --- | --- | --- | --- |
| Round yellow | $R\_Y\_$ | 9 | $\frac{9}{16}$ |
| Round green | $R\_yy$ | 3 | $\frac{3}{16}$ |
| Wrinkled yellow | $rrY\_$ | 3 | $\frac{3}{16}$ |
| Wrinkled green | $rryy$ | 1 | $\frac{1}{16}$ |

The underscore means either allele may be present without changing the phenotype.

#### Why the Grid Reaches 9:3:3:1

The dihybrid result equals the product of two monohybrid results, which is the product rule applied across genes:

$$\left(\tfrac{3}{4}\text{ round} : \tfrac{1}{4}\text{ wrinkled}\right) \times \left(\tfrac{3}{4}\text{ yellow} : \tfrac{1}{4}\text{ green}\right)$$

|  | Yellow ($\frac{3}{4}$) | Green ($\frac{1}{4}$) |
| --- | --- | --- |
| **Round ($\frac{3}{4}$)** | $\frac{9}{16}$ | $\frac{3}{16}$ |
| **Wrinkled ($\frac{1}{4}$)** | $\frac{3}{16}$ | $\frac{1}{16}$ |

---

### Probability Methods Without a Grid

A Punnett square grows as $4^n$ boxes for $n$ genes (16 boxes for two genes, 64 for three, 256 for four). The probability rules scale better.

#### Method 1: Gene-by-Gene Product Rule

1. Treat each gene as its own monohybrid cross.
2. Find the probability of the desired outcome for each gene.
3. Multiply the probabilities across genes.

**Worked Example.** In $AaBbCc \times AaBbCc$, find $P(\text{dominant } A,\ \text{recessive } b,\ \text{dominant } C)$.

- $P(A\_) = \frac{3}{4}$
- $P(bb) = \frac{1}{4}$
- $P(C\_) = \frac{3}{4}$

$$P = \frac{3}{4} \times \frac{1}{4} \times \frac{3}{4} = \frac{9}{64}$$

#### Method 2: Forked-Line (Branch) Diagram

A forked-line diagram lays out each gene as a fork and multiplies along each path.

```mermaid
flowchart LR
    S["RrYy x RrYy"] --> R1["Round (3/4)"]
    S --> R2["Wrinkled (1/4)"]
    R1 --> A["Yellow (3/4)<br/>round yellow = 9/16"]
    R1 --> B["Green (1/4)<br/>round green = 3/16"]
    R2 --> C["Yellow (3/4)<br/>wrinkled yellow = 3/16"]
    R2 --> D["Green (1/4)<br/>wrinkled green = 1/16"]
```

#### Method 3: Probability from Gametes Directly

The probability of a genotype equals the product of the probabilities that each parent supplies the required gamete.

**Example.** $AaBb \times AaBb$: probability of $aabb$.

$$P(aabb) = P(aa) \times P(bb) = \frac{1}{4} \times \frac{1}{4} = \frac{1}{16}$$

#### Method Comparison

| Method | Best for | Strength | Limitation |
| --- | --- | --- | --- |
| **Punnett square** | One or two genes | Visual; shows every genotype | Grows as $4^n$ |
| **Gene-by-gene product rule** | Any number of independent genes | Fast; scalable | Requires independence |
| **Forked-line diagram** | Two to four genes | Organized and visual | Wide for many genes |
| **Sum plus product rules** | Outcomes with several routes | Handles "either/or" cases | Routes must be mutually exclusive |

---

### Probability Across Multiple Offspring

Each offspring is an independent event. This lets us predict outcomes for families of several children.

#### Specific Order

If each child has probability $p$ of an outcome, the probability of a specific sequence is the product.

**Example.** Two $Pp$ parents. Probability that child 1 is white ($pp$) and child 2 is purple, in that order:

$$P = \frac{1}{4} \times \frac{3}{4} = \frac{3}{16}$$

#### Any Order: The Binomial Formula

The probability of exactly $k$ children with a given outcome among $n$ children, where each has probability $p$, is:

$$P(k \text{ of } n) = \binom{n}{k}\, p^k\, (1-p)^{n-k}, \qquad \binom{n}{k} = \frac{n!}{k!\,(n-k)!}$$

The binomial coefficient $\binom{n}{k}$ counts the number of different orders, and the sum rule combines them because each order is mutually exclusive.

**Worked Example.** Two $Pp$ parents have 4 children. Probability that exactly 1 is white ($p = \frac{1}{4}$):

$$P = \binom{4}{1} \left(\tfrac{1}{4}\right)^1 \left(\tfrac{3}{4}\right)^3 = 4 \times \frac{1}{4} \times \frac{27}{64} = \frac{27}{64} \approx 0.42$$

#### At Least One: Complement Rule

**Worked Example.** Probability that at least one of 3 children is white ($pp$):

$$P(\text{at least one}) = 1 - P(\text{none}) = 1 - \left(\tfrac{3}{4}\right)^3 = 1 - \frac{27}{64} = \frac{37}{64} \approx 0.58$$

#### Probability Table for 4 Children of $Pp \times Pp$

Number of white children, $k$, with $p = \frac{1}{4}$:

| $k$ | Calculation | Probability |
| --- | --- | --- |
| 0 | $\binom{4}{0}\left(\frac{3}{4}\right)^4$ | $\frac{81}{256} \approx 0.316$ |
| 1 | $\binom{4}{1}\left(\frac{1}{4}\right)\left(\frac{3}{4}\right)^3$ | $\frac{108}{256} \approx 0.422$ |
| 2 | $\binom{4}{2}\left(\frac{1}{4}\right)^2\left(\frac{3}{4}\right)^2$ | $\frac{54}{256} \approx 0.211$ |
| 3 | $\binom{4}{3}\left(\frac{1}{4}\right)^3\left(\frac{3}{4}\right)$ | $\frac{12}{256} \approx 0.047$ |
| 4 | $\binom{4}{4}\left(\frac{1}{4}\right)^4$ | $\frac{1}{256} \approx 0.004$ |
| **Total** |  | **1** |

The most likely single result in a family of four is one white child, but the exact 3:1 split (3 purple, 1 white) occurs in only about 42% of such families.

#### The Gambler's Fallacy

If three children in a row are purple, the probability that the fourth is white is still $\frac{1}{4}$. Fertilization has no memory, so past outcomes do not alter future probabilities.

---

### Conditional Probability and Carrier Risk

#### Method for Conditional Problems

1. List all genotypes possible for the individual and their prior probabilities.
2. Remove any genotype that conflicts with the known information.
3. Divide each remaining probability by the sum of the remaining probabilities.

#### Worked Example: Sibling of an Affected Individual

A woman is unaffected, and her brother has cystic fibrosis (autosomal recessive). Her parents are unaffected.

- Both parents must be carriers ($Aa \times Aa$), because the brother is $aa$.
- Prior probabilities for the woman: $\frac{1}{4}AA$, $\frac{2}{4}Aa$, $\frac{1}{4}aa$.
- She is unaffected, so remove $aa$.

$$P(Aa \mid \text{unaffected}) = \frac{2/4}{3/4} = \frac{2}{3}$$

#### Worked Example: Combining Carrier Probability with Transmission

If the woman marries a man who is a known carrier, what is the probability their first child is affected?

- $P(\text{woman is a carrier}) = \frac{2}{3}$
- If both are carriers, $P(\text{child } aa) = \frac{1}{4}$

$$P(\text{affected child}) = \frac{2}{3} \times 1 \times \frac{1}{4} = \frac{1}{6}$$

Here the product rule combines "she is a carrier" with "the child receives $a$ from each carrier parent."

#### Population-Based Carrier Probability

When a partner's genotype is unknown, the Hardy–Weinberg model estimates carrier frequency. For allele frequencies $p$ and $q$ with $p + q = 1$:

$$p^2 + 2pq + q^2 = 1$$

**Example.** A recessive condition affects 1 in 2,500 people ($q^2 = 0.0004$).

- $q = \sqrt{0.0004} = 0.02$, so $p = 0.98$.
- Carrier frequency $= 2pq = 2(0.98)(0.02) = 0.0392$, about 1 in 25.

This assumes random mating, no selection, no migration, no new mutation, and a large population, so the figure is an approximation.

---

### Punnett Squares for Non-Mendelian Patterns

Punnett squares remain valid when dominance is not complete, because they track genotypes. Only the phenotype labels change.

#### Incomplete Dominance

Snapdragon flowers: $C^RC^R$ red, $C^RC^W$ pink, $C^WC^W$ white.

|  | $C^R$ | $C^W$ |
| --- | --- | --- |
| **$C^R$** | $C^RC^R$ (red) | $C^RC^W$ (pink) |
| **$C^W$** | $C^RC^W$ (pink) | $C^WC^W$ (white) |

Phenotypic ratio: 1 red : 2 pink : 1 white, matching the genotypic ratio.

#### Codominance and Multiple Alleles (ABO)

For a cross of $I^Ai$ (type A) with $I^Bi$ (type B):

|  | $I^A$ | $i$ |
| --- | --- | --- |
| **$I^B$** | $I^AI^B$ (AB) | $I^Bi$ (B) |
| **$i$** | $I^Ai$ (A) | $ii$ (O) |

Each blood type (AB, B, A, O) has probability $\frac{1}{4}$.

#### X-Linked Genes

For red-green color blindness (X-linked recessive), cross a carrier female ($X^CX^c$) with a normal male ($X^CY$):

|  | $X^C$ | $Y$ |
| --- | --- | --- |
| **$X^C$** | $X^CX^C$ (normal female) | $X^CY$ (normal male) |
| **$X^c$** | $X^CX^c$ (carrier female) | $X^cY$ (color-blind male) |

- Probability a given child is color-blind: $\frac{1}{4}$.
- Probability a **son** is color-blind: $\frac{1}{2}$.
- Probability a **daughter** is color-blind: 0.

The distinction between "any child" and "a son" is a conditional probability: restricting to sons changes the denominator.

#### Lethal Alleles

For mice where $A^YA^Y$ is lethal in the embryo, cross $A^YA \times A^YA$:

| Genotype | Fraction at fertilization | Outcome |
| --- | --- | --- |
| $A^YA^Y$ | $\frac{1}{4}$ | Dies |
| $A^YA$ | $\frac{2}{4}$ | Yellow |
| $AA$ | $\frac{1}{4}$ | Agouti (non-yellow) |

Among live offspring, the ratio is 2 yellow : 1 non-yellow, since the lethal class is removed from the denominator (a conditional probability).

---

### Testing Predictions: Chi-Square Test

Predicted probabilities become expected counts, and real data rarely match exactly. The **chi-square goodness-of-fit test** evaluates whether the deviation is plausibly due to chance:

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

#### Procedure

1. State the null hypothesis (for example, a 3:1 ratio).
2. Compute expected counts: $E = \text{total} \times \text{expected probability}$.
3. Calculate $\chi^2$.
4. Determine degrees of freedom: $df = (\text{number of classes}) - 1$.
5. Compare with the critical value at $p = 0.05$.

| $df$ | Critical value ($p = 0.05$) |
| --- | --- |
| 1 | 3.841 |
| 2 | 5.991 |
| 3 | 7.815 |

**Worked Example.** A $Pp \times Pp$ cross gives 160 purple and 40 white offspring (200 total).

- $E_{\text{purple}} = 200 \times \frac{3}{4} = 150$; $E_{\text{white}} = 200 \times \frac{1}{4} = 50$.

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Purple | 160 | 150 | $\frac{100}{150} = 0.667$ |
| White | 40 | 50 | $\frac{100}{50} = 2.000$ |
| **Sum** |  |  | **2.667** |

With $df = 1$ and critical value $3.841$, $2.667 < 3.841$, so the null hypothesis is not rejected; the data are consistent with 3:1.

**Limits.** The test uses counts, not percentages, and assumes expected counts of roughly 5 or more per class. It shows consistency with a hypothesis; it cannot prove the hypothesis.

---

### Generalizing to $n$ Genes

For a cross in which both parents are heterozygous at $n$ independently assorting genes, each with complete dominance:

| Quantity | Formula | $n=1$ | $n=2$ | $n=3$ | $n=4$ |
| --- | --- | --- | --- | --- | --- |
| Gamete types per parent | $2^n$ | 2 | 4 | 8 | 16 |
| Punnett boxes | $4^n$ | 4 | 16 | 64 | 256 |
| Distinct genotypes | $3^n$ | 3 | 9 | 27 | 81 |
| Distinct phenotypes | $2^n$ | 2 | 4 | 8 | 16 |
| $P(\text{all dominant})$ | $\left(\frac{3}{4}\right)^n$ | 0.750 | 0.563 | 0.422 | 0.316 |
| $P(\text{all recessive})$ | $\left(\frac{1}{4}\right)^n$ | 0.250 | 0.0625 | 0.0156 | 0.0039 |

**Gamete types when some genes are homozygous.** For an individual heterozygous at $k$ genes (and homozygous at the rest), the number of gamete types is $2^k$.

---

### Worked Practice Problems

**Problem 1: Basic cross.** In pea plants, tall ($T$) is dominant to dwarf ($t$). Two heterozygous tall plants are crossed. What fraction of offspring is dwarf?

*Solution:* $Tt \times Tt$, so $P(tt) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$.

**Problem 2: Genotype probability.** In the same cross, what is the probability that a **tall** offspring is **homozygous**?

*Solution:* This is conditional. Tall offspring are $TT$ ($\frac{1}{4}$) or $Tt$ ($\frac{2}{4}$).

$$P(TT \mid \text{tall}) = \frac{1/4}{3/4} = \frac{1}{3}$$

**Problem 3: Sum rule.** For $Aa \times Aa$, what is the probability of a homozygous offspring (either $AA$ or $aa$)?

*Solution:* $P = P(AA) + P(aa) = \frac{1}{4} + \frac{1}{4} = \frac{1}{2}$.

**Problem 4: Dihybrid specific outcome.** In $RrYy \times RrYy$, what is the probability of a round, green offspring?

*Solution:* $P(R\_) \times P(yy) = \frac{3}{4} \times \frac{1}{4} = \frac{3}{16}$.

**Problem 5: Trihybrid genotype.** In $AaBbCc \times AaBbCc$, what is the probability of $AaBBcc$?

*Solution:* $P(Aa) \times P(BB) \times P(cc) = \frac{1}{2} \times \frac{1}{4} \times \frac{1}{4} = \frac{1}{32}$.

**Problem 6: Mixed cross.** What is the probability that an offspring of $AaBbCc \times AabbCc$ has the dominant phenotype for $A$ and $C$ and the recessive phenotype for $B$?

*Solution:*

- $P(A\_) = \frac{3}{4}$ (from $Aa \times Aa$)
- $P(bb) = \frac{1}{2}$ (from $Bb \times bb$)
- $P(C\_) = \frac{3}{4}$ (from $Cc \times Cc$)

$$P = \frac{3}{4} \times \frac{1}{2} \times \frac{3}{4} = \frac{9}{32}$$

**Problem 7: Several children.** Two carriers of a recessive allele ($Aa \times Aa$) have 5 children. What is the probability that exactly 2 are affected?

*Solution:*

$$P = \binom{5}{2}\left(\tfrac{1}{4}\right)^2\left(\tfrac{3}{4}\right)^3 = 10 \times \frac{1}{16} \times \frac{27}{64} = \frac{270}{1024} \approx 0.264$$

**Problem 8: At least one.** Two carriers have 3 children. What is the probability that at least one is affected?

*Solution:* $1 - \left(\frac{3}{4}\right)^3 = 1 - \frac{27}{64} = \frac{37}{64} \approx 0.58$.

**Problem 9: Gambler's fallacy.** Two $Aa$ carriers have had two unaffected children. What is the probability that their third child is affected?

*Solution:* $\frac{1}{4}$. Each child is an independent event, so the earlier children do not change the odds.

**Problem 10: Carrier risk with an unknown partner.** A woman whose brother has a recessive disease (parents unaffected) is unaffected, and her partner is from a population in which the carrier frequency is $\frac{1}{25}$ and has no family history. What is the probability that their child is affected?

*Solution:*

- $P(\text{woman is a carrier}) = \frac{2}{3}$.
- $P(\text{partner is a carrier}) = \frac{1}{25}$.
- If both are carriers, $P(\text{affected child}) = \frac{1}{4}$.

$$P = \frac{2}{3} \times \frac{1}{25} \times \frac{1}{4} = \frac{2}{300} = \frac{1}{150} \approx 0.0067$$

This assumes the carrier frequency applies to the partner and that the genotypes are independent.

**Problem 11: X-linked.** A carrier mother ($X^HX^h$) and an unaffected father ($X^HY$) have a child with an X-linked recessive condition. What is the probability that a son is affected, and that a randomly chosen child is affected?

*Solution:* Son affected: $\frac{1}{2}$. Any child affected: $\frac{1}{4}$ (half the children are sons, and half of sons are affected, so $\frac{1}{2} \times \frac{1}{2}$).

**Problem 12: Inferring parents from offspring.** Offspring of a cross show 3 round : 1 wrinkled and 1 yellow : 1 green. What are the likely parental genotypes?

*Solution:* Shape 3:1 means $Rr \times Rr$. Color 1:1 means $Yy \times yy$. Parents: $RrYy \times Rryy$.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "A Punnett square shows the actual offspring a couple will have." | It shows the probability of each outcome; each fertilization is a separate chance event. |
| "If a couple has three affected children, the next must be unaffected." | Each child is independent; the probability stays the same (gambler's fallacy). |
| "A 3:1 ratio means every family of four has exactly 3 dominant and 1 recessive." | The exact split occurs in only about 42% of such families; other combinations are common. |
| "Use the sum rule when the question says 'and'." | "And" for independent events uses the product rule; the sum rule is for mutually exclusive alternatives ("or"). |
| "The four boxes of a monohybrid square are four different phenotypes." | They are four equally likely genotype combinations that collapse into two phenotypes under complete dominance. |
| "The row and column headings are the parents' genotypes." | They are the **gametes** each parent can produce. |
| "Ratios are fixed properties of the genes." | Ratios come from the specific cross and assumptions (dominance, independence, no lethality). |
| "Heterozygotes always give a 3:1 ratio." | Only a heterozygote × heterozygote cross does; $Pp \times pp$ gives 1:1. |
| "Conditional information doesn't change the probability." | Known information removes outcomes from the denominator (for example, $\frac{2}{3}$ instead of $\frac{1}{2}$ for an unaffected sibling being a carrier). |
| "Punnett squares work for any pair of genes." | The 16-box dihybrid square assumes independent assortment; for linked genes, gamete frequencies are not equal. |

---

### Comprehension Checkpoints

Try each question before reading the answers.

1. Why does each box in a Punnett square have equal probability, and what does that depend on?
2. When do you multiply probabilities and when do you add them?
3. Two carriers of a recessive allele have an unaffected child. Why is the carrier probability $\frac{2}{3}$ and not $\frac{1}{2}$?
4. Why is the probability of the fourth child being affected still $\frac{1}{4}$ after three unaffected children?
5. For a cross between two individuals heterozygous at 6 independent genes, how many Punnett square boxes would be needed, and what method is better?

**Answers:**

1. Each box represents one combination of a gamete from each parent, and every gamete type from a heterozygote is equally likely (segregation). This requires that each parent's gametes are produced in equal proportions.
2. Multiply for "and" with independent events (including different genes and different offspring). Add for "or" with mutually exclusive alternatives.
3. The unaffected child cannot be $aa$, so only $AA$ ($\frac{1}{4}$) and $Aa$ ($\frac{2}{4}$) remain, giving $\frac{2/4}{3/4} = \frac{2}{3}$.
4. Fertilization events are independent and have no memory.
5. $4^6 = 4096$ boxes. The gene-by-gene product rule is far more practical.

---

### Conclusion

A Punnett square is a grid of equally likely gamete combinations that converts the Law of Segregation into genotype and phenotype probabilities. Probability rules extend that power beyond the grid: the product rule combines independent events (alleles from two parents, different genes, different offspring), the sum rule combines mutually exclusive routes to the same outcome, the complement rule handles "not" and "at least one," and conditional probability adjusts for known information such as an unaffected phenotype. For multiple offspring, the binomial formula gives the chance of any count of a given outcome. Squares remain valid under incomplete dominance, codominance, multiple alleles, X-linkage, and lethal alleles, provided the phenotype labels and denominators are adjusted correctly. The chi-square test then compares predicted and observed counts. Because each fertilization is independent, predicted ratios describe averages across many offspring, not the outcome of any single family.

---

**Next Steps**

- Law of Segregation and Law of Independent Assortment
- Monohybrid and dihybrid crosses in depth
- Testcrosses and backcrosses
- Pedigree analysis and risk calculation
- Binomial and multinomial probability in genetics
- Chi-square analysis in genetics
- Linkage, recombination frequency, and genetic mapping
- Sex-linked inheritance
- Hardy–Weinberg equilibrium and population genetics