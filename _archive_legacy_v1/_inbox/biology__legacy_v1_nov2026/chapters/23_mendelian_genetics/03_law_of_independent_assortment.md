## Law of Independent Assortment

### Prerequisites

Check that you can explain each term below before continuing. Each is used repeatedly in this topic.

| Term | Working definition |
| --- | --- |
| **Gene** | A DNA segment that encodes a functional product, usually a protein. |
| **Allele** | One specific version of a gene (for example, yellow vs. green seed color). |
| **Locus** | The physical position of a gene on a chromosome. |
| **Homologous chromosomes** | The two chromosomes of a pair in a diploid cell, one maternal and one paternal, carrying the same genes at the same loci. |
| **Genotype** | The combination of alleles an individual carries (for example, $Yy$). |
| **Phenotype** | The observable trait (for example, yellow seeds). |
| **Homozygous / Heterozygous** | Two identical alleles at a locus / two different alleles at a locus. |
| **Dominant / Recessive** | A dominant allele determines the phenotype in a heterozygote; a recessive allele is masked in a heterozygote. |
| **Gamete** | A haploid reproductive cell (sperm, egg, pollen, ovule) carrying one allele per gene. |
| **Law of Segregation** | The two alleles of a gene separate during gamete formation, so each gamete receives only one. |
| **Monohybrid cross** | A cross that tracks one gene (for example, $Yy \times Yy$), giving a 3:1 phenotypic ratio. |
| **Dihybrid** | An individual heterozygous for two genes (for example, $YyRr$). |
| **Testcross** | A cross of an individual of unknown genotype with a homozygous recessive individual. |
| **Meiosis** | The two-division process that produces haploid gametes from a diploid cell. |

We need these first because the Law of Independent Assortment extends the Law of Segregation from one gene to two or more genes, and it is explained physically by how homologous chromosomes behave in meiosis.

---

### Concrete Starting Point: Two Decks of Cards

Imagine you are dealt one card from each of two separate decks.

- **Deck 1** has a red card and a black card (representing the two alleles $Y$ and $y$).
- **Deck 2** has a round card and a wrinkled card (representing the two alleles $R$ and $r$).

Drawing a card from Deck 1 tells you nothing about which card you will draw from Deck 2. All four combinations (red-round, red-wrinkled, black-round, black-wrinkled) are equally likely.

This is the central idea: **the allele a gamete receives for one gene does not influence which allele it receives for a different gene.**

The analogy has a limit that matters later. Two separate decks correspond to two genes on *different chromosomes*. If both genes sat on the *same* chromosome, the cards would be glued together and would tend to travel as a unit. This is the phenomenon of linkage, covered at the end of this topic.

---

### Statement of the Law

**The Law of Independent Assortment** (Mendel's second law): during gamete formation, the alleles of different genes segregate into gametes independently of one another. The inheritance of one trait does not affect the inheritance of another.

In modern terms, for two genes $A$ and $B$ that assort independently, in a dihybrid $AaBb$ individual:

$$P(\text{gamete carries } A \text{ and } B) = P(A) \times P(B) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

This produces four gamete types in equal proportions:

| Gamete | Frequency |
| --- | --- |
| $AB$ | $\frac{1}{4}$ |
| $Ab$ | $\frac{1}{4}$ |
| $aB$ | $\frac{1}{4}$ |
| $ab$ | $\frac{1}{4}$ |

> **Historical note.** Gregor Mendel formulated the law from experiments on garden peas (*Pisum sativum*) published in 1866. He did not know about chromosomes or genes in the modern sense. The chromosomal explanation came in the early 1900s through the work of Sutton and Boveri (the chromosome theory of inheritance).

---

### Mendel's Dihybrid Experiment

#### Setup

Mendel crossed pea plants differing in two traits at once:

| Trait | Dominant allele | Recessive allele |
| --- | --- | --- |
| Seed shape | $R$ (round) | $r$ (wrinkled) |
| Seed color | $Y$ (yellow) | $y$ (green) |

- **P generation:** true-breeding round yellow ($RRYY$) × true-breeding wrinkled green ($rryy$).
- **F₁ generation:** all $RrYy$ (round yellow), because each parent gives one $RY$ or $ry$ gamete, respectively.
- **F₂ generation:** produced by self-fertilizing the F₁ ($RrYy \times RrYy$).

#### Two Hypotheses

Mendel considered two possible outcomes for the F₁ gametes:

| Hypothesis | Gametes produced by $RrYy$ | Prediction |
| --- | --- | --- |
| **Dependent assortment** (alleles stay in parental combinations) | Only $RY$ and $ry$ | F₂ phenotypes in a 3:1 ratio (round yellow : wrinkled green) |
| **Independent assortment** | $RY$, $Ry$, $rY$, $ry$ in equal numbers | F₂ phenotypes in a 9:3:3:1 ratio |

#### Result

Mendel's observed F₂ ratio closely matched the independent-assortment prediction:

| F₂ phenotype | Mendel's count | Expected ratio (out of 16) | Expected count (of 556) |
| --- | --- | --- | --- |
| Round, yellow | 315 | 9 | 312.75 |
| Round, green | 108 | 3 | 104.25 |
| Wrinkled, yellow | 101 | 3 | 104.25 |
| Wrinkled, green | 32 | 1 | 34.75 |
| **Total** | **556** | **16** | **556** |

The observed counts are very close to the 9:3:3:1 expectation, supporting independent assortment.

---

### Visual Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" role="img" aria-label="Two equally likely metaphase I orientations of two homologous pairs produce four gamete types">
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Independent Assortment at Metaphase I (svg_diagram)</text>

<text x="190" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Orientation 1</text>

<text x="570" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Orientation 2</text>

<line x1="190" y1="75" x2="190" y2="235" stroke="#888888" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="570" y1="75" x2="570" y2="235" stroke="#888888" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="190" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">metaphase plate</text>
<text x="570" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">metaphase plate</text>
<rect x="110" y="90" width="60" height="22" rx="11" fill="#e57373" stroke="#7f1d1d" stroke-width="1.2" />
<rect x="210" y="90" width="60" height="22" rx="11" fill="#64b5f6" stroke="#0d3c73" stroke-width="1.2" />
<text x="140" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">A</text>
<text x="240" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">a</text>
<rect x="110" y="170" width="60" height="22" rx="11" fill="#e57373" stroke="#7f1d1d" stroke-width="1.2" />
<rect x="210" y="170" width="60" height="22" rx="11" fill="#64b5f6" stroke="#0d3c73" stroke-width="1.2" />
<text x="140" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">B</text>
<text x="240" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">b</text>
<rect x="490" y="90" width="60" height="22" rx="11" fill="#e57373" stroke="#7f1d1d" stroke-width="1.2" />
<rect x="590" y="90" width="60" height="22" rx="11" fill="#64b5f6" stroke="#0d3c73" stroke-width="1.2" />
<text x="520" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">A</text>
<text x="620" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">a</text>
<rect x="490" y="170" width="60" height="22" rx="11" fill="#64b5f6" stroke="#0d3c73" stroke-width="1.2" />
<rect x="590" y="170" width="60" height="22" rx="11" fill="#e57373" stroke="#7f1d1d" stroke-width="1.2" />
<text x="520" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">b</text>
<text x="620" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">B</text>

<text x="190" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Left pole: A B | Right pole: a b</text>

<text x="570" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Left pole: A b | Right pole: a B</text>

<text x="190" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#222222`">Gametes: AB and ab</text>

<text x="570" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#222222`">Gametes: Ab and aB</text>

<text x="380" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Each orientation occurs about 50% of the time, so all four gametes appear at about 25% each.</text>

<text x="380" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Red = maternal chromosome, blue = paternal chromosome. Genes A/a and B/b are on different chromosome pairs.</text>

<text x="380" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Orientation 1 keeps the original parental combinations together; orientation 2 yields recombinant combinations.</text>

</svg>

**Key Points**

- The two chromosome pairs line up at the metaphase plate independently of each other.
- Both orientations are about equally probable, so parental-type and recombinant-type gametes are produced in equal numbers.
- This physical behavior of chromosomes is the cellular basis for Mendel's second law.

---

### Chromosomal Basis

#### Mechanism in Meiosis

The Law of Independent Assortment follows from the behavior of homologous pairs during **metaphase I** and **anaphase I**:

1. Each homologous pair (a **bivalent**) lines up at the metaphase plate.
2. For each pair, the maternal homolog may face either pole. The choice is random.
3. The orientation of one bivalent does not influence the orientation of any other bivalent.
4. In anaphase I, homologs separate toward their respective poles, so each daughter cell gets a random mix of maternal and paternal chromosomes.

```mermaid
flowchart TD
    A["Diploid cell AaBb<br/>(A/a on chromosome pair 1,<br/>B/b on chromosome pair 2)"] --> B["Replication (S phase)<br/>Each chromosome has 2 sister chromatids"]
    B --> C["Metaphase I:<br/>each pair orients independently"]
    C --> D["Orientation 1:<br/>A and B toward the same pole"]
    C --> E["Orientation 2:<br/>A and b toward the same pole"]
    D --> F["Meiosis II separates sister chromatids"]
    E --> G["Meiosis II separates sister chromatids"]
    F --> H["Gametes: AB, AB, ab, ab"]
    G --> I["Gametes: Ab, Ab, aB, aB"]
    H --> J["Across many meioses:<br/>AB : Ab : aB : ab = 1 : 1 : 1 : 1"]
    I --> J
```

#### Why This Requires Different Chromosomes

Independent assortment applies cleanly when genes are on **different chromosome pairs** (nonhomologous chromosomes) or are very far apart on the same chromosome. The reason is that only whole chromosomes orient independently; genes on the same chromosome move together unless a crossover separates them.

#### Statement in Chromosome-Theory Terms

> Maternal and paternal homologs of different chromosome pairs are distributed to gametes independently of each other.

---

### Predicting Outcomes

#### Method 1: Punnett Square (Dihybrid)

For $RrYy \times RrYy$, each parent makes four gamete types with probability $\frac{1}{4}$ each, giving a $4 \times 4$ grid of 16 equally likely combinations.

|  | $RY$ | $Ry$ | $rY$ | $ry$ |
| --- | --- | --- | --- | --- |
| **$RY$** | $RRYY$ | $RRYy$ | $RrYY$ | $RrYy$ |
| **$Ry$** | $RRYy$ | $RRyy$ | $RrYy$ | $Rryy$ |
| **$rY$** | $RrYY$ | $RrYy$ | $rrYY$ | $rrYy$ |
| **$ry$** | $RrYy$ | $Rryy$ | $rrYy$ | $rryy$ |

Counting phenotypes from the 16 boxes:

| Phenotype | Genotypes | Boxes out of 16 |
| --- | --- | --- |
| Round yellow | $R\_Y\_$ | 9 |
| Round green | $R\_yy$ | 3 |
| Wrinkled yellow | $rrY\_$ | 3 |
| Wrinkled green | $rryy$ | 1 |

The underscore means either allele may be present (dominant or recessive) and the phenotype is the same.

#### Method 2: Product Rule (Recommended for More Genes)

If genes assort independently, the probability of a combined outcome is the **product** of the individual probabilities. Treat each gene as its own monohybrid cross.

**Example.** In $RrYy \times RrYy$, what is the probability of a round, green offspring?

- $P(\text{round}) = P(R\_) = \frac{3}{4}$
- $P(\text{green}) = P(yy) = \frac{1}{4}$

$$P(\text{round, green}) = \frac{3}{4} \times \frac{1}{4} = \frac{3}{16}$$

This matches the Punnett square result and requires no 16-box grid.

#### Method 3: Forked-Line (Branch) Diagram

```mermaid
flowchart LR
    S["RrYy x RrYy"] --> R1["Round (3/4)"]
    S --> R2["Wrinkled (1/4)"]
    R1 --> RY["Yellow (3/4)<br/>Round yellow = 9/16"]
    R1 --> RG["Green (1/4)<br/>Round green = 3/16"]
    R2 --> WY["Yellow (3/4)<br/>Wrinkled yellow = 3/16"]
    R2 --> WG["Green (1/4)<br/>Wrinkled green = 1/16"]
```

#### Method 4: Counting Gamete Types

For an individual heterozygous at $k$ independently assorting genes, the number of distinct gamete types is:

$$2^k$$

| Genotype | Heterozygous genes ($k$) | Gamete types ($2^k$) |
| --- | --- | --- |
| $AaBB$ | 1 | 2 |
| $AaBb$ | 2 | 4 |
| $AaBbCc$ | 3 | 8 |
| $AaBbCcDd$ | 4 | 16 |
| $AaBbCcDdEe$ | 5 | 32 |

Genes for which the individual is homozygous do not add gamete types, because they offer only one allele.

#### General Formulas for Crosses Among Heterozygotes

For a cross in which both parents are heterozygous at $n$ independently assorting genes ($AaBb\ldots \times AaBb\ldots$) and each gene shows complete dominance:

| Quantity | Formula |
| --- | --- |
| Gamete types per parent | $2^n$ |
| Number of boxes in the Punnett square | $4^n$ |
| Distinct genotypes in offspring | $3^n$ |
| Distinct phenotypes in offspring | $2^n$ |
| Probability of the all-dominant phenotype | $\left(\frac{3}{4}\right)^n$ |
| Probability of the all-recessive phenotype | $\left(\frac{1}{4}\right)^n$ |

**Check with $n = 2$:** gamete types $= 4$, boxes $= 16$, genotypes $= 9$, phenotypes $= 4$, $P(\text{all dominant}) = \frac{9}{16}$, $P(\text{all recessive}) = \frac{1}{16}$. These match the dihybrid Punnett square above.

---

### The Dihybrid Testcross

A **testcross** reveals the gamete types produced by the dihybrid because the homozygous recessive parent contributes only recessive alleles.

**Cross:** $RrYy \times rryy$

|  | $ry$ (from the tester) |
| --- | --- |
| $RY$ | $RrYy$ (round yellow) |
| $Ry$ | $Rryy$ (round green) |
| $rY$ | $rrYy$ (wrinkled yellow) |
| $ry$ | $rryy$ (wrinkled green) |

**Expected phenotypic ratio:** 1:1:1:1.

If the observed offspring depart strongly from 1:1:1:1, with the two parental classes much more common than the two recombinant classes, the genes are probably **linked** (see below).

---

### Extensions to Three or More Genes

For three independently assorting genes in a trihybrid self-cross ($AaBbCc \times AaBbCc$), apply the product rule to each gene separately.

**Example.** Probability of an offspring that is dominant for $A$, recessive for $b$, dominant for $C$:

$$P = P(A\_) \times P(bb) \times P(C\_) = \frac{3}{4} \times \frac{1}{4} \times \frac{3}{4} = \frac{9}{64}$$

**Trihybrid phenotypic ratio:** 27:9:9:9:3:3:3:1 (eight phenotype classes, out of 64).

| Phenotype class | Count out of 64 |
| --- | --- |
| All three dominant ($A\_B\_C\_$) | 27 |
| Two dominant, one recessive (three classes) | 9 each |
| One dominant, two recessive (three classes) | 3 each |
| All three recessive ($aabbcc$) | 1 |

**Worked Example: Probability of a Specific Genotype**

In $AaBbCc \times AaBbCc$, what is the probability of an offspring with genotype $aaBbCC$?

- $P(aa) = \frac{1}{4}$
- $P(Bb) = \frac{1}{2}$
- $P(CC) = \frac{1}{4}$

$$P = \frac{1}{4} \times \frac{1}{2} \times \frac{1}{4} = \frac{1}{32}$$



---

### Statistical Testing: The Chi-Square Test

Real data never match a ratio exactly. The **chi-square ($\chi^2$) goodness-of-fit test** evaluates whether the deviation between observed and expected counts is plausibly due to chance.

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

where $O$ is the observed count and $E$ is the expected count in each phenotype class.

**Procedure**

1. State the null hypothesis (for example, the genes assort independently and the F₂ ratio is 9:3:3:1).
2. Compute expected counts from the ratio and the total number of offspring.
3. Calculate $\chi^2$.
4. Determine degrees of freedom: $df = (\text{number of classes}) - 1$.
5. Compare with the critical value (commonly at $p = 0.05$). If $\chi^2$ is **less** than the critical value, the null hypothesis is not rejected.

**Worked Example (Mendel's data)**

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Round yellow | 315 | 312.75 | $\frac{(2.25)^2}{312.75} = 0.0162$ |
| Round green | 108 | 104.25 | $\frac{(3.75)^2}{104.25} = 0.1349$ |
| Wrinkled yellow | 101 | 104.25 | $\frac{(-3.25)^2}{104.25} = 0.1013$ |
| Wrinkled green | 32 | 34.75 | $\frac{(-2.75)^2}{34.75} = 0.2176$ |
| **Sum** |  |  | **0.470** |

- Degrees of freedom: $4 - 1 = 3$.
- Critical value at $p = 0.05$ with $df = 3$: $7.815$.
- Since $0.470 < 7.815$, the null hypothesis is **not rejected**. The data are consistent with independent assortment.

The chi-square test cannot prove a hypothesis; it only indicates whether the data are consistent with it. It also assumes adequately large expected counts (a common guideline is an expected count of at least 5 per class).

---

### Sources of Variation

Independent assortment is one of the main mechanisms that generate genetic diversity in sexually reproducing species.

#### Combinations from Independent Assortment Alone

For $n$ homologous pairs, the number of possible combinations of maternal and paternal chromosomes in a gamete (ignoring crossing over) is:

$$2^n$$

For humans ($n = 23$):

$$2^{23} = 8{,}388{,}608$$

For a zygote formed by random fusion of two such gametes:

$$(2^{23})^2 = 2^{46} \approx 7.0 \times 10^{13}$$

| Source of variation | Stage | Effect |
| --- | --- | --- |
| **Independent assortment** | Metaphase I | Shuffles whole maternal and paternal chromosomes among gametes |
| **Crossing over** | Prophase I | Creates new allele combinations within a chromosome |
| **Random fertilization** | Fusion of gametes | Combines two unique gametes |

Crossing over adds further variation beyond the $2^n$ figure, because each chromosome is itself a mosaic of maternal and paternal segments.

---

### Exceptions and Limits: Linkage

#### The Core Idea

Independent assortment is **not universal**. Genes located on the **same chromosome** are **linked**: they tend to be inherited together because they are physically connected and travel as a unit through meiosis.

| Feature | Unlinked genes | Linked genes |
| --- | --- | --- |
| Location | Different chromosomes, or far apart on the same chromosome | Same chromosome, close together |
| Gametes from $AaBb$ | 4 types, 25% each | 4 types, but parental types more frequent than recombinant types |
| Testcross ratio | 1:1:1:1 | Parental classes exceed recombinant classes |
| Recombination frequency (RF) | 50% | Less than 50% |

#### Recombination Frequency

$$RF = \frac{\text{number of recombinant offspring}}{\text{total offspring}} \times 100\%$$

- $RF = 50\%$ is the maximum for a testcross and is indistinguishable from independent assortment.
- $RF < 50\%$ indicates linkage.
- One map unit (1 centimorgan, cM) corresponds to 1% recombination.

#### Why Linked Genes Can Still Recombine

During prophase I, crossing over exchanges segments between non-sister chromatids of homologs, which can separate alleles that were on the same chromosome. The closer two genes are, the less likely a crossover falls between them.

#### Why Distant Linked Genes Look Unlinked

If two genes lie far apart on one chromosome, at least one crossover between them occurs in most meioses. Because crossovers produce recombinant chromatids from only some of the four chromatids, the maximum observable recombinant fraction approaches 50%. Such genes behave as if they assort independently, even though they share a chromosome.

> **Interpretation note.** The pea genes Mendel studied are often described as lying on different chromosomes or far apart on the same chromosome. The exact map positions of some of his traits are discussed in the literature, with some pairs on the same chromosome but far apart. This is a historical-genetics detail, so treat claims that Mendel "was lucky" or "avoided linkage" as [Unverified] interpretations rather than established fact.

#### Worked Example: Detecting Linkage

A testcross of $AaBb \times aabb$ gives 1000 offspring:

| Phenotype | Count |
| --- | --- |
| $AB$ | 420 |
| $ab$ | 410 |
| $Ab$ | 90 |
| $aB$ | 80 |

Under independent assortment, each class would be expected at 250.

$$\chi^2 = \frac{(420-250)^2}{250} + \frac{(410-250)^2}{250} + \frac{(90-250)^2}{250} + \frac{(80-250)^2}{250}$$



$$\chi^2 = 115.6 + 102.4 + 102.4 + 115.6 = 436.0$$

With $df = 3$ and a critical value of $7.815$, the null hypothesis of independent assortment is **rejected**. The recombination frequency is:

$$RF = \frac{90 + 80}{1000} \times 100\% = 17\%$$

The genes are linked, about 17 map units apart.

---

### Modifications of the Ratio: Gene Interactions

When two genes assort independently but their products interact, the F₂ phenotypic ratio departs from 9:3:3:1 even though the **genotypic** ratio is still the same (9 : 3 : 3 : 1 of the four genotype groupings). Observing a modified ratio that is still a combination of sixteenths is a sign that independent assortment holds but the genes interact.

| Interaction | F₂ phenotypic ratio | Idea |
| --- | --- | --- |
| None (classic dihybrid) | 9:3:3:1 | Each gene controls its own trait. |
| **Recessive epistasis** | 9:3:4 | Homozygous recessive at one gene masks the other gene. |
| **Dominant epistasis** | 12:3:1 | A dominant allele at one gene masks the other gene. |
| **Duplicate recessive (complementary) genes** | 9:7 | Both genes need a dominant allele to give the phenotype. |
| **Duplicate dominant genes** | 15:1 | A dominant allele at either gene produces the phenotype. |

**Example: Recessive Epistasis (Labrador Retriever Coat Color).** One gene ($B/b$) determines black vs. brown pigment, while a second gene ($E/e$) controls whether pigment is deposited in the fur. A dog that is $ee$ is yellow regardless of its $B$ genotype.

| F₂ genotype class | Phenotype | Out of 16 |
| --- | --- | --- |
| $B\_E\_$ | Black | 9 |
| $bbE\_$ | Brown (chocolate) | 3 |
| $B\_ee$ and $bbee$ | Yellow | 4 |

The ratio is 9:3:4, which is a modification of 9:3:3:1 (the last two classes are combined because they look alike).

---

### Worked Practice Problems

**Problem 1: Gamete types.** How many gamete types can an individual of genotype $AaBbCCDd$ produce, and what are the frequencies?

*Solution:* Heterozygous genes: $A$, $B$, $D$ ($k = 3$). Gamete types $= 2^3 = 8$, each at $\frac{1}{8}$. The $CC$ gene adds no variation.

**Problem 2: Dihybrid cross.** In pea plants, tall ($T$) is dominant over dwarf ($t$) and purple flowers ($P$) are dominant over white ($p$). A $TtPp$ plant is self-fertilized. What fraction of offspring is tall with white flowers?

*Solution:*

- $P(\text{tall}) = \frac{3}{4}$
- $P(\text{white}) = P(pp) = \frac{1}{4}$

$$P = \frac{3}{4} \times \frac{1}{4} = \frac{3}{16}$$

**Problem 3: Testcross.** A $TtPp$ plant is crossed with $ttpp$. If the genes assort independently, what proportion of offspring is dwarf and purple?

*Solution:* Dwarf purple is $ttPp$. $P(tt) = \frac{1}{2}$ and $P(Pp) = \frac{1}{2}$, so $P = \frac{1}{4}$.

**Problem 4: Specific genotype.** In $AaBbCc \times AaBbCc$, what is the probability of an offspring that is homozygous at all three genes (any combination)?

*Solution:* For each gene, $P(\text{homozygous}) = \frac{1}{2}$ (that is, $\frac{1}{4} + \frac{1}{4}$).

$$P = \left(\frac{1}{2}\right)^3 = \frac{1}{8}$$

**Problem 5: Mixed cross.** What is the probability that an offspring of $AaBbCc \times AabbCc$ shows the dominant phenotype for $A$ and $C$ but the recessive phenotype for $B$?

*Solution:*

- $P(A\_)$ from $Aa \times Aa = \frac{3}{4}$
- $P(bb)$ from $Bb \times bb = \frac{1}{2}$
- $P(C\_)$ from $Cc \times Cc = \frac{3}{4}$

$$P = \frac{3}{4} \times \frac{1}{2} \times \frac{3}{4} = \frac{9}{32}$$

**Problem 6: Interpreting data.** A dihybrid self-cross yields 160 offspring. The expected 9:3:3:1 counts are 90, 30, 30, 10. Observed counts are 86, 33, 31, 10. Is the deviation significant at $p = 0.05$?

*Solution:*

$$\chi^2 = \frac{(86-90)^2}{90} + \frac{(33-30)^2}{30} + \frac{(31-30)^2}{30} + \frac{(10-10)^2}{10}$$



$$\chi^2 = 0.178 + 0.300 + 0.033 + 0 = 0.511$$

With $df = 3$ and critical value $7.815$, the result is not significant. The data are consistent with independent assortment.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Independent assortment applies to all genes." | It applies to genes on different chromosomes or far apart on the same chromosome. Closely linked genes tend to be inherited together. |
| "Independent assortment and segregation are the same law." | Segregation concerns the two alleles of **one** gene; independent assortment concerns alleles of **different** genes. |
| "Independent assortment means the traits are unrelated in effect." | It concerns the *inheritance* of alleles, not whether the gene products interact. Interacting genes can still assort independently (see epistasis). |
| "The 9:3:3:1 ratio is the only possible dihybrid result." | It is the expected F₂ ratio for independent assortment with complete dominance and no gene interaction. Epistasis, linkage, and incomplete dominance change the observed ratio. |
| "A 1:1:1:1 testcross proves the genes are on different chromosomes." | It shows that they assort independently in that cross, which is also true of two genes far apart on one chromosome. |
| "Alleles on the same homolog always stay together." | Crossing over can separate them in prophase I. |
| "Independent assortment creates new alleles." | It creates new **combinations** of existing alleles; mutation creates new alleles. |

---

### Comprehension Checkpoints

Try each question before reading the answers.

1. What is the difference between the Law of Segregation and the Law of Independent Assortment?
2. Which stage of meiosis is the physical basis for independent assortment, and what exactly is independent?
3. How many gamete types does $AaBbCc$ produce, and why does a homozygous gene not add to this number?
4. A dihybrid testcross gives 1:1:1:1 offspring. What does that indicate about the two genes?
5. Why can two genes on the same chromosome still show independent assortment?

**Answers:**

1. Segregation: the two alleles of one gene separate into different gametes. Independent assortment: alleles of different genes are distributed to gametes independently of each other.
2. Metaphase I (and the subsequent separation in anaphase I). The orientation of each homologous pair on the plate is independent of the orientation of other pairs.
3. Eight ($2^3$). A homozygous gene offers only one allele, so it cannot produce more than one gamete type for that gene.
4. The two genes assort independently in that cross: they are on different chromosomes or far enough apart on one chromosome to show 50% recombination.
5. If they are far apart, at least one crossover usually occurs between them, so recombinant and parental gametes appear in about equal numbers.

---

### Conclusion

The Law of Independent Assortment states that alleles of different genes are distributed into gametes independently of one another. Its cellular basis is the random orientation of homologous pairs at metaphase I, which yields $2^n$ chromosome combinations for $n$ pairs and, in a dihybrid self-cross, the classic 9:3:3:1 ratio. The law holds for genes on different chromosomes or far apart on one chromosome; closely linked genes are an exception and are detected by an excess of parental types and a recombination frequency below 50%. The product rule and the chi-square test are the main tools for predicting and evaluating outcomes, and modified ratios such as 9:3:4 or 12:3:1 indicate gene interaction rather than a failure of independent assortment.

---

**Next Steps**

- Law of Segregation and monohybrid crosses
- Linkage, recombination frequency, and genetic mapping
- Epistasis and other gene interactions
- Incomplete dominance and codominance
- Chromosome theory of inheritance
- Chi-square analysis in genetics
- Pedigree analysis and probability rules
- Crossing over and genetic recombination in meiosis