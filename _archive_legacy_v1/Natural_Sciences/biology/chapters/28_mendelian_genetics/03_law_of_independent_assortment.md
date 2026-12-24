## Law of Independent Assortment


### Overview

The **Law of Independent Assortment** (Mendel's second law) states that alleles of different genes assort independently of one another during gamete formation. The allele a gamete receives for one gene has no influence on which allele it receives for another gene, provided the genes are **unlinked**. Mendel inferred the law from **dihybrid crosses** in the garden pea (*Pisum sativum*), in which the F₂ generation displayed four phenotypic classes in a ratio of approximately **9 : 3 : 3 : 1**, including two **recombinant** (non-parental) combinations. The law was later explained by the random orientation of different homologous chromosome pairs at metaphase I of meiosis, and its limits were mapped by the discovery of **linkage**.

**Key Points**

- Independent assortment applies to genes on **different chromosomes** or genes located **far apart on the same chromosome**, where crossing over separates them at a frequency approaching 50%.
- A dihybrid (*AaBb*) produces **four gamete types in equal proportions** (1/4 *AB*, 1/4 *Ab*, 1/4 *aB*, 1/4 *ab*), and the F₂ shows **9 : 3 : 3 : 1** under complete dominance.
- The dihybrid F₂ is the **product of two independent monohybrid 3 : 1 ratios**, so multiplication of independent probabilities predicts outcomes for any number of genes.
- The dihybrid test cross gives **1 : 1 : 1 : 1**.
- Physical basis: independent, random alignment of different bivalents at **metaphase I**, plus (for syntenic genes) crossing over in **prophase I**.
- Departures from the expected ratios reveal **linkage**, **epistasis**, **lethality**, or other complications, and are the basis of genetic mapping.

---

### Historical Background

| Aspect | Description |
| --- | --- |
| Question Mendel asked | After showing that alleles of one gene segregate, do alleles of **different traits** travel together or independently? |
| Experimental approach | Crossed pure-breeding lines differing in **two characters at once** (dihybrid crosses), then examined F₂ progeny |
| Key observation | New combinations of traits absent in the parents appeared in the F₂ at predictable frequencies |
| Conclusion | Factors for different traits are inherited **independently** |
| Later refinement | Bateson and Punnett (1905 to 1908) found sweet pea traits that did not assort independently (the first observation of linkage); Morgan's group in *Drosophila* explained this through **linkage and crossing over** |

---

### Mendel's Dihybrid Cross

#### Experimental Design

Mendel crossed pure-breeding plants differing in seed shape (round, *R*, dominant; wrinkled, *r*) and seed color (yellow, *Y*, dominant; green, *y*).

| Generation | Genotype | Phenotype |
| --- | --- | --- |
| P | *RRYY* × *rryy* | Round, yellow × wrinkled, green |
| F₁ | All *RrYy* | All round, yellow |
| F₂ | 9 *R_Y_* : 3 *R_yy* : 3 *rrY_* : 1 *rryy* | Round yellow : round green : wrinkled yellow : wrinkled green |

An underscore denotes "either allele" (for example, *R_* covers *RR* and *Rr*).

```mermaid
flowchart TD
    A[P: RRYY round yellow x rryy wrinkled green] --> B[Gametes: all RY from one parent, all ry from the other]
    B --> C[F1: all RrYy round yellow]
    C --> D[F1 self-pollinated: RrYy x RrYy]
    D --> E[Each F1 makes 4 gamete types in equal proportion: RY, Ry, rY, ry]
    E --> F[16 equally likely gamete combinations]
    F --> G[F2 phenotypes: 9 round yellow : 3 round green : 3 wrinkled yellow : 1 wrinkled green]
```

#### Mendel's Observed Data

| F₂ phenotype | Observed | Expected (9 : 3 : 3 : 1 of 556) |
| --- | --- | --- |
| Round, yellow | 315 | 312.75 |
| Round, green | 108 | 104.25 |
| Wrinkled, yellow | 101 | 104.25 |
| Wrinkled, green | 32 | 34.75 |
| **Total** | **556** | **556** |

Two of the four classes (**round green** and **wrinkled yellow**) are **recombinant phenotypes**, not present in either P parent. Their appearance shows that seed shape and seed color were not transmitted as a fixed package.

#### Punnett Square for the Dihybrid F₂

|  | **RY** | **Ry** | **rY** | **ry** |
| --- | --- | --- | --- | --- |
| **RY** | RRYY | RRYy | RrYY | RrYy |
| **Ry** | RRYy | RRyy | RrYy | Rryy |
| **rY** | RrYY | RrYy | rrYY | rrYy |
| **ry** | RrYy | Rryy | rrYy | rryy |

Nine of the 16 squares are round and yellow, three round and green, three wrinkled and yellow, and one wrinkled and green.

**Genotypic breakdown of the F₂ (9 distinct genotypes)**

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

---

### Statement of the Law and Its Logic

**Statement**: During gamete formation, the segregation of alleles at one locus is independent of the segregation of alleles at another locus. Consequently, all combinations of alleles from different genes are equally likely in gametes.

**Gamete formation by a dihybrid *RrYy***

$$P(R) = P(r) = \tfrac{1}{2}, \qquad P(Y) = P(y) = \tfrac{1}{2}$$



$$P(RY) = P(R) \times P(Y) = \tfrac{1}{4}, \quad \text{and likewise } P(Ry) = P(rY) = P(ry) = \tfrac{1}{4}$$

Independence means the joint probability equals the product of the individual probabilities:

$$P(A \text{ and } B) = P(A) \times P(B)$$

#### Relationship to the Law of Segregation

| Feature | Law of segregation | Law of independent assortment |
| --- | --- | --- |
| Concerns | Two alleles of **one** gene | Alleles of **two or more** genes |
| Core statement | Alleles separate; each gamete receives one | Separation of one gene's alleles is independent of another's |
| Cytological basis | Separation of homologs at anaphase I | Random orientation of different bivalents at metaphase I |
| Monohybrid F₂ | 3 : 1 | (Not applicable) |
| Dihybrid F₂ | Each gene alone still shows 3 : 1 | 9 : 3 : 3 : 1 |
| Test cross | 1 : 1 | 1 : 1 : 1 : 1 |
| Known exception | Meiotic drive, nondisjunction | **Linkage** |

The 9 : 3 : 3 : 1 ratio can be decomposed to confirm the law:

$$\text{Round : wrinkled} = (9 + 3) : (3 + 1) = 12 : 4 = 3 : 1$$



$$\text{Yellow : green} = (9 + 3) : (3 + 1) = 12 : 4 = 3 : 1$$



$$(3 : 1) \times (3 : 1) = 9 : 3 : 3 : 1$$



---

### Cytological Basis

Independent assortment reflects the behavior of **non-homologous chromosomes** in meiosis I.

```mermaid
flowchart TD
    A[Diploid cell RrYy: R and r on one homolog pair, Y and y on another] --> B[Prophase I: each homolog pair forms a bivalent]
    B --> C[Metaphase I: each bivalent orients randomly relative to the poles]
    C --> D1[Orientation 1: R and Y toward the same pole]
    C --> D2[Orientation 2: R and y toward the same pole]
    D1 --> E1[Gametes: RY and ry]
    D2 --> E2[Gametes: Ry and rY]
    E1 --> F[Equal frequency of the two orientations]
    E2 --> F
    F --> G[Overall: RY, Ry, rY, ry each 25 percent]
```

| Step | Role |
| --- | --- |
| Homologous pairing in prophase I | Each chromosome pairs with its own homolog, forming **bivalents** |
| Metaphase I | The maternal and paternal homolog of each pair attach to opposite spindle poles; the orientation of one bivalent is **independent** of the orientation of others |
| Anaphase I | Homologs of every pair separate; each pole receives a random mix of maternal and paternal chromosomes |
| Meiosis II | Sister chromatids separate, producing four haploid cells |

**Number of possible chromosome combinations**

For an organism with haploid chromosome number $n$ (ignoring crossing over), the number of distinct gamete chromosome combinations is:

$$2^{n}$$

| Organism | Haploid number $n$ | Possible combinations from independent assortment alone |
| --- | --- | --- |
| Pea (*Pisum sativum*) | 7 | $2^7 = 128$ |
| *Drosophila melanogaster* | 4 | $2^4 = 16$ |
| Human | 23 | $2^{23} \approx 8.4 \times 10^{6}$ |

**Example**

Two human parents each produce about $8.4 \times 10^6$ chromosomally distinct gametes by independent assortment alone. The number of distinct zygote combinations is:

$$(2^{23})^{2} = 2^{46} \approx 7.0 \times 10^{13}$$

**Output**

Independent assortment alone allows on the order of 70 trillion different chromosome combinations for a couple's children, before considering crossing over, which multiplies genetic diversity further. This is why siblings (other than identical twins) differ genetically.

**Independent assortment vs. crossing over as sources of recombination**

| Feature | Independent assortment | Crossing over |
| --- | --- | --- |
| Type of genes affected | Genes on **different chromosomes** | Genes on the **same chromosome** (linked) |
| Meiotic stage | Metaphase I (orientation), anaphase I (separation) | Prophase I (pachytene) |
| Mechanism | Random orientation of bivalents | Physical exchange between non-sister chromatids |
| Maximum recombinant frequency | 50% | Approaches but does not exceed 50% (observed between genes) |

Both processes generate **new allele combinations** in gametes and contribute to variation.

---

### Predicting Outcomes: Rules and Methods

#### Gamete Types and Genotype Counts for *n* Independent Genes

For an individual heterozygous at $n$ independently assorting genes (complete dominance):

| Quantity | Formula | *n* = 1 | *n* = 2 | *n* = 3 | *n* = 4 |
| --- | --- | --- | --- | --- | --- |
| Gamete types | $2^{n}$ | 2 | 4 | 8 | 16 |
| F₂ genotypes | $3^{n}$ | 3 | 9 | 27 | 81 |
| F₂ phenotypes | $2^{n}$ | 2 | 4 | 8 | 16 |
| Fraction showing all dominant traits | $(3/4)^{n}$ | 0.75 | 0.563 | 0.422 | 0.316 |
| Fraction showing all recessive traits | $(1/4)^{n}$ | 0.25 | 0.0625 | 0.0156 | 0.0039 |
| Number of F₂ combinations (Punnett squares) | $4^{n}$ | 4 | 16 | 64 | 256 |

#### The Product Rule and Sum Rule

| Rule | Statement | Use |
| --- | --- | --- |
| **Product rule** | $P(A \text{ and } B) = P(A) \times P(B)$ for independent events | Combine probabilities across independent genes |
| **Sum rule** | $P(A \text{ or } B) = P(A) + P(B)$ for mutually exclusive events | Add probabilities of alternative outcomes |

#### The Forked-Line (Branch) Method

Because the genes assort independently, each gene can be analyzed separately and the results multiplied. This is far more efficient than a Punnett square for three or more genes.

**Example: *AaBbCc* × *AaBbCc* (complete dominance, all genes unlinked)**

| Gene | Cross | Offspring probabilities |
| --- | --- | --- |
| *A* | *Aa* × *Aa* | 3/4 *A_* : 1/4 *aa* |
| *B* | *Bb* × *Bb* | 3/4 *B_* : 1/4 *bb* |
| *C* | *Cc* × *Cc* | 3/4 *C_* : 1/4 *cc* |

$$P(A\_\, bb\, C\_) = \tfrac{3}{4} \times \tfrac{1}{4} \times \tfrac{3}{4} = \tfrac{9}{64} \approx 0.14$$



$$P(aabbcc) = \tfrac{1}{4} \times \tfrac{1}{4} \times \tfrac{1}{4} = \tfrac{1}{64} \approx 0.016$$



$$P(\text{genotype } AaBbCc) = \tfrac{1}{2} \times \tfrac{1}{2} \times \tfrac{1}{2} = \tfrac{1}{8} = 0.125$$

**Output**

Nine of every 64 offspring show dominant *A*, recessive *bb*, and dominant *C*; only 1 in 64 shows the triple recessive phenotype; and 1 in 8 is a triple heterozygote.

#### Dihybrid Test Cross

Cross a dihybrid (*RrYy*) with the double recessive (*rryy*):

| Gamete from *RrYy* | Gamete from *rryy* | Offspring | Phenotype | Ratio |
| --- | --- | --- | --- | --- |
| *RY* | *ry* | *RrYy* | Round, yellow | 1/4 |
| *Ry* | *ry* | *Rryy* | Round, green | 1/4 |
| *rY* | *ry* | *rrYy* | Wrinkled, yellow | 1/4 |
| *ry* | *ry* | *rryy* | Wrinkled, green | 1/4 |

The **1 : 1 : 1 : 1** ratio directly reveals the four gamete types of the dihybrid in equal proportions, and is the standard experimental diagnostic for independent assortment.

**Example**

A test cross produces 26 round yellow, 24 round green, 27 wrinkled yellow, and 23 wrinkled green (total 100). Expected: 25 each.

$$\chi^{2} = \frac{(26-25)^2}{25} + \frac{(24-25)^2}{25} + \frac{(27-25)^2}{25} + \frac{(23-25)^2}{25} = \frac{1 + 1 + 4 + 4}{25} = 0.40$$

**Output**

With 3 degrees of freedom, $\chi^2 = 0.40$ (critical value 7.815 at $p = 0.05$; $p \approx 0.94$) fits the 1 : 1 : 1 : 1 expectation, supporting independent assortment.

#### Determining Genotypes from Progeny Ratios

| Progeny ratio (two genes, complete dominance) | Parental cross implied |
| --- | --- |
| 9 : 3 : 3 : 1 | *AaBb* × *AaBb* |
| 1 : 1 : 1 : 1 | *AaBb* × *aabb* |
| 3 : 3 : 1 : 1 | *AaBb* × *Aabb* (or *aaBb*) |
| 3 : 1 (one gene segregating only) | *AaBB* × *AaBB*, *AaBb* × *AaBB*, etc., where the second gene is not segregating |
| 1 : 1 (one gene segregating only) | *Aabb* × *aabb*, etc. |

**Example**

A cross of a round yellow plant with a wrinkled yellow plant gives progeny: 3/8 round yellow, 3/8 wrinkled yellow, 1/8 round green, 1/8 wrinkled green (a 3 : 3 : 1 : 1 ratio).

- Yellow : green = (3 + 3) : (1 + 1) = 3 : 1, so both parents are *Yy*.
- Round : wrinkled = (3 + 1) : (3 + 1) = 1 : 1, so the cross is *Rr* × *rr*.

**Output**

The parental genotypes are *RrYy* (round yellow) × *rrYy* (wrinkled yellow).

---

### Statistical Evaluation: Chi-Square Test for Independent Assortment

$$\chi^{2} = \sum \frac{(O - E)^{2}}{E}, \qquad df = (\text{number of classes}) - 1$$

**Example: Mendel's dihybrid F₂ (556 seeds)**

| Class | O | E | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Round, yellow | 315 | 312.75 | 0.0162 |
| Round, green | 108 | 104.25 | 0.1349 |
| Wrinkled, yellow | 101 | 104.25 | 0.1013 |
| Wrinkled, green | 32 | 34.75 | 0.2176 |

$$\chi^{2} = 0.0162 + 0.1349 + 0.1013 + 0.2176 = 0.470$$

**Output**

With 3 degrees of freedom, $\chi^2 = 0.47$ gives $p \approx 0.93$, so the observed counts fit the 9 : 3 : 3 : 1 expectation. This tests the **combined** hypothesis of independent assortment with complete dominance.

**Testing independence directly: the contingency chi-square**

Independence between two genes can be tested with a 2 × 2 contingency table, without assuming a specific ratio. For expected counts, use:

$$E_{ij} = \frac{(\text{row total})_i \times (\text{column total})_j}{\text{grand total}}, \qquad df = (r-1)(c-1) = 1$$

**Example**

F₂ counts from a dihybrid: round yellow 315, round green 108, wrinkled yellow 101, wrinkled green 32 (N = 556). Row totals (round = 423, wrinkled = 133); column totals (yellow = 416, green = 140).

$$E_{\text{round, yellow}} = \frac{423 \times 416}{556} = 316.5, \quad E_{\text{round, green}} = 106.5, \quad E_{\text{wrinkled, yellow}} = 99.5, \quad E_{\text{wrinkled, green}} = 33.5$$



$$\chi^{2} = \frac{(315-316.5)^2}{316.5} + \frac{(108-106.5)^2}{106.5} + \frac{(101-99.5)^2}{99.5} + \frac{(32-33.5)^2}{33.5} \approx 0.007 + 0.021 + 0.023 + 0.067 = 0.118$$

**Output**

With 1 degree of freedom, $\chi^2 \approx 0.12$ ($p \approx 0.73$) gives no evidence that seed shape and seed color are associated, consistent with independent assortment.

---

### Exceptions: Linkage and Departures from Independent Assortment

#### Linkage

Genes on the **same chromosome** tend to be inherited together because they are physically connected. The degree of linkage depends on the distance between them.

| Feature | Unlinked genes | Tightly linked genes |
| --- | --- | --- |
| Location | Different chromosomes, or far apart on the same chromosome | Close together on the same chromosome |
| Gametes from a dihybrid | 4 types, equal frequency | 4 types, **unequal**: parental types more frequent than recombinant types |
| Recombination frequency (RF) | 50% | < 50% |
| Dihybrid test cross | 1 : 1 : 1 : 1 | Excess of parental phenotypes |

$$RF = \frac{\text{Number of recombinant offspring}}{\text{Total number of offspring}} \times 100\%$$

RF is capped near **50%** because, for genes far apart, multiple crossovers make the recombinant and parental products equally likely, mimicking independent assortment. One **map unit (centimorgan, cM)** corresponds to 1% recombination for short distances.

**Example: Detecting linkage from a test cross**

A dihybrid *AaBb* (from a pure-breeding *AABB* × *aabb* cross) is test crossed to *aabb*. Progeny: 420 *AaBb*, 410 *aabb*, 85 *Aabb*, 85 *aaBb* (total 1,000).

- Parental types: *AaBb* + *aabb* = 830.
- Recombinant types: *Aabb* + *aaBb* = 170.

$$RF = \frac{170}{1000} \times 100\% = 17\%$$

**Output**

An RF of 17% (less than 50%) indicates that the genes are **linked**, roughly 17 cM apart, and do not assort independently. Under independent assortment, each class would have been about 250.

#### Linkage Phase

| Arrangement | Genotype notation | Parental gametes (most frequent) |
| --- | --- | --- |
| **Coupling (cis)** | *AB/ab* | *AB* and *ab* |
| **Repulsion (trans)** | *Ab/aB* | *Ab* and *aB* |

The identity of the parental (majority) classes depends on the linkage phase in the dihybrid.

#### Pea Genes and Mendel

Pea has 7 chromosome pairs, and Mendel studied 7 traits. Some of his genes lie on the same chromosome but are far enough apart that linkage is not readily detected; others are on separate chromosomes. Some authors have pointed out that the trait pairs Mendel reported in dihybrid crosses were unlinked or very loosely linked [Inference: the extent of Mendel's "luck" with regard to linkage is discussed in the literature, and specific chromosomal assignments and map distances vary between studies].

#### Other Departures

| Phenomenon | Effect on dihybrid ratios |
| --- | --- |
| **Epistasis** (gene interaction) | Modifies 9 : 3 : 3 : 1 into ratios such as 9 : 3 : 4 (recessive epistasis), 12 : 3 : 1 (dominant epistasis), 9 : 7 (complementary genes), 15 : 1 (duplicate genes), 13 : 3 (dominant and recessive interaction), 9 : 6 : 1 (duplicate genes with cumulative effect) |
| **Incomplete dominance at one or both genes** | 3 : 6 : 3 : 1 : 2 : 1 (one gene incomplete) or 1 : 2 : 1 : 2 : 4 : 2 : 1 : 2 : 1 (both genes) |
| **Lethal alleles** | Missing class(es); for example, 6 : 3 : 2 : 1 with a homozygous-lethal dominant allele at one gene |
| **Sex linkage** | Different ratios in males and females |
| **Gametic or zygotic selection** | Distorted ratios |
| **Meiotic drive / segregation distortion** | Unequal gamete proportions for one or both genes |
| **Nondisjunction** | Aneuploid gametes and offspring |
| **Polygenic and quantitative traits** | Continuous variation rather than discrete classes |

**Example: Recessive epistasis (labrador retriever coat color)**

*B* (black) is dominant to *b* (brown) for pigment type, and *E* permits pigment deposition while *ee* blocks deposition (yellow), regardless of *B/b* genotype. A cross of *BbEe* × *BbEe* gives:

$$\underbrace{9\ B\_E\_}_{\text{black}} : \underbrace{3\ bbE\_}_{\text{brown}} : \underbrace{4\ (B\_ee + bbee)}_{\text{yellow}}$$

**Output**

The 9 : 3 : 4 ratio is a modified form of 9 : 3 : 3 : 1, and the underlying genes still assort independently (the sixteenths still add up to 16). Only the phenotype mapping changes, so this case is not an exception to independent assortment.

---

### Molecular and Genomic Perspective

| Level | Relevance |
| --- | --- |
| **Chromosome level** | Each chromosome pair is a separate unit in meiosis I; the physical separation of chromosomes explains independence |
| **Genome level** | Genes on different chromosomes are unlinked; on the same chromosome, they show recombination frequencies from 0 to 50% depending on distance |
| **Recombination hotspots** | Crossovers are not uniformly distributed; recombination frequency does not scale perfectly with physical distance (for example, PRDM9-directed hotspots in humans and mice) |
| **Crossover interference and obligate crossover** | Each bivalent typically has at least one crossover (ensuring proper segregation), and crossovers inhibit one another nearby (interference) |
| **Sex differences in recombination** | Heterochiasmy: human female genetic maps are longer than male maps on average [Inference: magnitude varies by chromosome and study] |
| **Genome-wide association and linkage disequilibrium (LD)** | Non-random association of alleles at different loci in a population; LD decays with distance and recombination, and reflects departures from complete independent assortment at the population scale |

$$D = p_{AB} - p_A\, p_B$$

where $D = 0$ indicates **linkage equilibrium** (alleles at the two loci are associated at random, as expected under independent assortment and random mating), and $D \neq 0$ indicates linkage disequilibrium. Over generations, $D$ decays by a factor of $(1 - r)$ per generation, with $r$ the recombination fraction, so for unlinked loci ($r = 0.5$) it halves each generation:

$$D_t = D_0\, (1 - r)^{t}$$

**Example**

An initial disequilibrium $D_0 = 0.20$ between two unlinked loci ($r = 0.5$) under random mating:

$$D_3 = 0.20 \times (0.5)^{3} = 0.025$$

**Output**

After three generations of random mating, the disequilibrium has fallen to 0.025 (12.5% of the initial value), illustrating that independent assortment rapidly breaks down non-random associations between unlinked genes.

---

### Applications

| Area | Use of independent assortment |
| --- | --- |
| **Plant and animal breeding** | Combining desirable traits from different lines (for example, disease resistance from one parent with high yield from another); estimating the population size needed to recover a rare combination |
| **Genetic counseling** | Calculating the risk that a child inherits two conditions determined by unlinked genes, using the product rule |
| **Model organism genetics** | Testing whether two mutations are on the same or different chromosomes (a first step in mapping) |
| **Genetic mapping** | Deviation from 50% recombination indicates linkage; RF values yield map distances |
| **Population genetics** | Hardy-Weinberg and linkage equilibrium assume independent assortment for unlinked loci |
| **Forensics and paternity testing** | Multi-locus profiles use STR markers on different chromosomes so that genotype probabilities can be **multiplied** (product rule) |

**Example: Breeding population size**

To recover a homozygous *aabbcc* plant from an *AaBbCc* × *AaBbCc* cross, with probability 1/64 per offspring, the number of F₂ plants needed to have at least a 95% chance of obtaining at least one:

$$1 - \left(1 - \tfrac{1}{64}\right)^{N} \geq 0.95 \;\Rightarrow\; N \geq \frac{\ln(0.05)}{\ln(63/64)} \approx 191$$

**Output**

About 191 F₂ plants are needed to be 95% confident of at least one *aabbcc* individual.

**Example: Human genetic counseling**

Two parents are each carriers of an autosomal recessive condition (gene 1, *Aa*) and each carriers of a second, unlinked autosomal recessive condition (gene 2, *Bb*). The probability that a child is affected by **both** conditions:

$$P = \tfrac{1}{4} \times \tfrac{1}{4} = \tfrac{1}{16}$$

The probability that a child is affected by **at least one**:

$$P = 1 - \left(\tfrac{3}{4}\right)\left(\tfrac{3}{4}\right) = 1 - \tfrac{9}{16} = \tfrac{7}{16}$$

**Output**

Each child has a 6.25% chance of being affected by both conditions and a 43.75% chance of being affected by at least one.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "All genes assort independently." | Only **unlinked** genes do; linked genes show non-independent assortment |
| "Independent assortment and segregation are the same." | Segregation concerns the two alleles of **one** gene; independent assortment concerns the relationship between **different** genes |
| "The 9 : 3 : 3 : 1 ratio is required for independent assortment." | It is the dihybrid F₂ ratio with **complete dominance at both genes and no gene interaction**; modified ratios can still reflect independent assortment |
| "Independent assortment means offspring will show exactly 9 : 3 : 3 : 1." | Ratios are expectations; small samples deviate by chance |
| "Genes on the same chromosome cannot assort independently." | Genes far apart on one chromosome show up to 50% recombination and behave as if unlinked |
| "Crossing over is the same as independent assortment." | They are different mechanisms; both generate recombinant gametes |
| "Recombinant phenotypes prove linkage." | Recombinant phenotypes appear in the F₂ of **unlinked** genes as well; linkage is demonstrated by **fewer than 50%** recombinants in a test cross |

---

### Problem-Solving Framework

```mermaid
flowchart TD
    A[Read problem: identify genes, phenotypes, cross] --> B[Assign symbols and determine dominance for each gene]
    B --> C[Determine parental genotypes for each gene separately]
    C --> D{Are the genes assumed unlinked?}
    D -->|yes| E[Analyze each gene alone using the segregation rule]
    E --> F[Multiply independent probabilities: product rule]
    F --> G[Add probabilities for alternative outcomes: sum rule]
    D -->|no or unknown| H[Test cross and count recombinants]
    H --> I[Compute recombination frequency]
    I --> J{RF near 50 percent?}
    J -->|yes| E
    J -->|no, below 50 percent| K[Linked genes: use map distance and parental class frequencies]
    G --> L[Compare with observed data using chi-square]
```

**Worked example**

In tomato, tall (*D*) is dominant to dwarf (*d*), and smooth fruit (*P*) is dominant to peach (fuzzy, *p*). A tall smooth plant is crossed with a dwarf peach plant, and the progeny are 48 tall smooth, 52 tall peach, 51 dwarf smooth, and 49 dwarf peach (total 200). Determine the parental genotype and test the hypothesis of independent assortment.

1. The dwarf peach parent is *ddpp* and produces only *dp* gametes (double recessive test cross).
2. All four phenotypic classes appear in approximately equal numbers (1 : 1 : 1 : 1), so the tall smooth parent produced four gamete types (*DP*, *Dp*, *dP*, *dp*) in equal proportions, and its genotype is *DdPp*.
3. Expected: 50 of each class.

$$\chi^{2} = \frac{(48-50)^2 + (52-50)^2 + (51-50)^2 + (49-50)^2}{50} = \frac{4 + 4 + 1 + 1}{50} = 0.20$$

**Output**

With 3 degrees of freedom, $\chi^2 = 0.20$ ($p \approx 0.98$) fits the 1 : 1 : 1 : 1 ratio, so the data are consistent with independent assortment. The tall smooth parent is *DdPp*, and the two genes are either on different chromosomes or far apart on the same chromosome. The recombinant frequency is (52 + 51)/200 = 51.5%, near 50%.

---

**Conclusion**

The Law of Independent Assortment states that alleles of different genes are distributed into gametes independently of one another. It was inferred by Mendel from the 9 : 3 : 3 : 1 dihybrid F₂ ratio (and the 1 : 1 : 1 : 1 test cross ratio), which arise because a dihybrid produces four equally frequent gamete types and gametes unite at random. The law follows from the independent orientation of different bivalents at metaphase I, and from crossing over for genes on the same chromosome that lie far apart. It makes multi-gene predictions tractable by the product rule and forked-line method. Its exceptions, chiefly linkage, are not failures of Mendelian genetics but the foundation of genetic mapping, while gene interactions such as epistasis modify phenotypic ratios without violating independent assortment of the underlying alleles.

---

### Related Topics

- Law of segregation and monohybrid crosses
- Meiosis: metaphase I orientation, crossing over, and recombination
- Linkage, recombination frequency, and genetic mapping
- Three-point test crosses and interference
- Epistasis and modified dihybrid ratios
- Chi-square tests and probability rules in genetics
- Linkage disequilibrium and population genetics
- Incomplete dominance, codominance, and multiple alleles
- Pedigree analysis and genetic counseling for multiple loci
- Chromosome theory of inheritance
- Sex-linked inheritance
- Quantitative genetics and polygenic inheritance