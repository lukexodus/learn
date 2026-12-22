## Law of Segregation


**Key Points**

- The **law of segregation** (Mendel's first law) states that the two alleles of a gene separate from each other during gamete formation, so each gamete carries exactly one allele, and each allele of a heterozygote is equally likely to enter any given gamete.
- Its physical basis is the separation of **homologous chromosomes** at anaphase I of meiosis.
- A heterozygote ($Aa$) therefore produces two gamete types in equal proportions ($1/2\,A$ : $1/2\,a$). This gives a **3:1** phenotype ratio and a **1:2:1** genotype ratio in a monohybrid $F_2$ (complete dominance), and a **1:1** ratio in a testcross.
- The law implies **particulate inheritance**: alleles remain intact and unaltered while passing through a heterozygote, so a recessive trait that is hidden in $F_1$ can reappear unchanged in $F_2$.
- Deviations from the expected ratios arise from **meiotic drive**, differential gamete or zygote viability, nondisjunction, and small sample sizes. Segregation distortion is the best-documented class of true exceptions.
- Segregation concerns **one gene**. The related law of independent assortment concerns the behavior of two or more genes.

### Definition and Scope

**Statement of the law**: for any diploid individual, the two alleles carried at a locus separate (segregate) during the formation of gametes, so each gamete receives one and only one of the two alleles. Fertilization then restores the paired condition.

Mendel inferred this from phenotypic ratios in pea crosses. In modern terms, the law summarizes the behavior of homologous chromosomes in meiosis.

| Term | Meaning |
| --- | --- |
| Gene | A heritable unit of DNA that influences a trait |
| Locus | The physical position of a gene on a chromosome |
| Allele | An alternative form of a gene at a locus |
| Genotype | The combination of alleles an individual carries |
| Phenotype | The observable trait that results from genotype and environment |
| Homozygous | Carrying two identical alleles at a locus ($AA$ or $aa$) |
| Heterozygous | Carrying two different alleles at a locus ($Aa$) |
| Dominant allele | An allele whose phenotype is expressed in the heterozygote |
| Recessive allele | An allele whose phenotype is masked in the heterozygote |
| Gamete | A haploid reproductive cell (sperm, egg) |
| Segregation | Separation of the two alleles of a gene into different gametes |
| True-breeding | A line that produces identical offspring for a trait when self-pollinated or intercrossed |

### Historical Background

1. **1856–1863**: Mendel performed pea crosses in Brno and observed that traits missing in the $F_1$ reappeared in the $F_2$ in a ratio close to $3:1$.
2. **1865–1866**: He presented and published *Versuche über Pflanzen-Hybriden*, proposing that each plant carries paired hereditary factors that separate when reproductive cells form.
3. **1900**: Correns, de Vries, and Tschermak independently rediscovered the principle.
4. **1902–1903**: Walter Sutton and Theodor Boveri proposed that Mendelian factors are carried on chromosomes, noting that paired chromosomes separate in meiosis.
5. **1910s**: Thomas Hunt Morgan's work on *Drosophila* and Calvin Bridges' nondisjunction experiments provided genetic evidence tying specific genes to specific chromosomes.
6. **1930s–1950s**: Genetic recombination, the chemical nature of DNA, and later molecular work explained segregation in terms of DNA-containing chromosomes.

### Foundational Concepts

#### Mendel's Four Hypotheses (Modern Language)

1. **Alleles**: alternative versions of a gene account for variation in inherited characters.
2. **Two copies**: for each character, an organism inherits two copies of a gene, one from each parent.
3. **Dominance**: if the two alleles differ, the dominant allele determines the organism's appearance, while the recessive allele has no noticeable effect on appearance.
4. **Segregation**: the two alleles for a character separate during gamete formation and end up in different gametes.

#### Why Segregation Needs Particulate Inheritance

Under **blending inheritance**, offspring would be intermediate mixtures of the parents and could not return to a parental type. The $F_2$ reappearance of the recessive trait in about one quarter of offspring is evidence that the hidden allele persisted unchanged in $F_1$.

### Cytological Basis: Meiosis

Diploid cells carry **homologous chromosome pairs**, one chromosome of each pair from each parent. The two alleles of a gene lie at the same locus on the two homologs. In meiosis, one round of DNA replication is followed by two divisions.

1. **Prophase I**: homologs pair (synapsis), and crossing over occurs.
2. **Metaphase I**: bivalents align at the plate, with each homolog attached to microtubules from one pole.
3. **Anaphase I**: homologs separate and move to opposite poles. This is the step that segregates alleles.
4. **Meiosis II**: sister chromatids separate, producing four haploid cells.

If no crossing over occurs between the gene and the centromere, the two alleles separate at anaphase I (**first-division segregation**). If a crossover occurs between the gene and the centromere, each daughter cell after meiosis I contains one chromatid of each allele, and the alleles separate only at anaphase II (**second-division segregation**). In either case, each of the four gametes receives exactly one allele.

```mermaid
flowchart TD
    A["Diploid cell with genotype Aa"] --> B["S phase: each chromosome replicates, AA on one homolog and aa on the other"]
    B --> C["Meiosis I: homologs separate"]
    C --> D["Cell 1: chromosome with A, two chromatids"]
    C --> E["Cell 2: chromosome with a, two chromatids"]
    D --> F["Meiosis II: sister chromatids separate"]
    E --> G["Meiosis II: sister chromatids separate"]
    F --> H["Two gametes: A and A"]
    G --> I["Two gametes: a and a"]
    H --> J["Overall: 1/2 A and 1/2 a"]
    I --> J
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img">
<title>Segregation of alleles in meiosis (svg_diagram)</title>
<rect width="780" height="420" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Segregation of Alleles A and a During Meiosis (svg_diagram)</text>

<text x="390" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Parent cell (Aa) after DNA replication</text>

<ellipse cx="390" cy="100" rx="110" ry="32" fill="`#f7f7f7`" stroke="`#555555`" stroke-width="2" />

<path d="M350 82 L358 118 M358 82 L350 118" stroke="`#c0392b`" stroke-width="5" stroke-linecap="round" />

<path d="M418 82 L426 118 M426 82 L418 118" stroke="`#2471a3`" stroke-width="5" stroke-linecap="round" />

<text x="354" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#c0392b`">A A</text>

<text x="422" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#2471a3`">a a</text>

<line x1="330" y1="136" x2="230" y2="176" stroke="#888888" stroke-width="1.5" />
<line x1="450" y1="136" x2="550" y2="176" stroke="#888888" stroke-width="1.5" />
<text x="390" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Meiosis I: homologs separate</text>

<text x="200" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Cell 1</text>

<ellipse cx="200" cy="236" rx="75" ry="28" fill="`#f7f7f7`" stroke="`#555555`" stroke-width="2" />

<path d="M192 220 L200 252 M200 220 L192 252" stroke="`#c0392b`" stroke-width="5" stroke-linecap="round" />

<text x="200" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#c0392b`">A A</text>

<text x="580" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Cell 2</text>

<ellipse cx="580" cy="236" rx="75" ry="28" fill="`#f7f7f7`" stroke="`#555555`" stroke-width="2" />

<path d="M572 220 L580 252 M580 220 L572 252" stroke="`#2471a3`" stroke-width="5" stroke-linecap="round" />

<text x="580" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#2471a3`">a a</text>

<line x1="170" y1="268" x2="120" y2="308" stroke="#888888" stroke-width="1.5" />
<line x1="230" y1="268" x2="280" y2="308" stroke="#888888" stroke-width="1.5" />
<line x1="550" y1="268" x2="500" y2="308" stroke="#888888" stroke-width="1.5" />
<line x1="610" y1="268" x2="660" y2="308" stroke="#888888" stroke-width="1.5" />
<text x="390" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Meiosis II: sister chromatids separate</text>
<circle cx="120" cy="334" r="22" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="120" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#c0392b">A</text>
<circle cx="280" cy="334" r="22" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="280" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#c0392b">A</text>
<circle cx="500" cy="334" r="22" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="500" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#2471a3">a</text>
<circle cx="660" cy="334" r="22" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="660" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#2471a3">a</text>

<text x="390" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Four haploid gametes: two carry A and two carry a, so a heterozygote makes A and a gametes in a 1:1 ratio.</text>

<text x="390" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Schematic, assuming no crossing over between the locus and the centromere.</text>

</svg>

### Monohybrid Crosses

A **monohybrid cross** follows one gene with two alleles.

#### Mendel's Seed Shape Cross

- **P**: true-breeding round ($RR$) $\times$ true-breeding wrinkled ($rr$)
- **$F_1$**: all $Rr$, all round
- **$F_2$** (from $F_1$ self-pollination): $1\,RR : 2\,Rr : 1\,rr$, which is $3$ round : $1$ wrinkled

**Example: Punnett square for $Rr \times Rr$**

|  | $R$ | $r$ |
| --- | --- | --- |
| **$R$** | $RR$ | $Rr$ |
| **$r$** | $Rr$ | $rr$ |

**Output**

| Quantity | Result |
| --- | --- |
| Genotype ratio | $1\,RR : 2\,Rr : 1\,rr$ |
| Phenotype ratio | $3$ round : $1$ wrinkled |
| Probability of $rr$ | $1/4$ |
| Probability of at least one $R$ | $3/4$ |

#### Mendel's Seven Characters ($F_2$ Results)

| Character | Dominant : recessive | Observed counts | Ratio |
| --- | --- | --- | --- |
| Seed shape (round : wrinkled) | Round : wrinkled | 5,474 : 1,850 | 2.96 : 1 |
| Seed color (yellow : green) | Yellow : green | 6,022 : 2,001 | 3.01 : 1 |
| Flower color (purple : white) | Purple : white | 705 : 224 | 3.15 : 1 |
| Pod shape (inflated : constricted) | Inflated : constricted | 882 : 299 | 2.95 : 1 |
| Pod color (green : yellow) | Green : yellow | 428 : 152 | 2.82 : 1 |
| Flower position (axial : terminal) | Axial : terminal | 651 : 207 | 3.14 : 1 |
| Stem length (tall : dwarf) | Tall : dwarf | 787 : 277 | 2.84 : 1 |

The counts in this table are those commonly reproduced from Mendel's 1866 paper. The pooled total is 14,949 dominant to 5,010 recessive, a ratio of about $2.98:1$.

#### $F_3$ Test of the $F_2$ Genotype Classes

Mendel self-pollinated $F_2$ plants to infer their genotypes:

- Wrinkled $F_2$ plants bred true (genotype $rr$).
- About one third of round $F_2$ plants bred true ($RR$).
- About two thirds of round $F_2$ plants produced both round and wrinkled offspring in a $3:1$ ratio ($Rr$).

$$P(Rr \mid \text{round}) = \frac{P(Rr)}{P(RR) + P(Rr)} = \frac{1/2}{1/4 + 1/2} = \frac{2}{3}$$

### Testcross and Backcross

A **testcross** crosses an individual showing the dominant phenotype with a homozygous recessive individual. The recessive parent contributes only $a$ gametes, so the offspring phenotypes reflect the gamete types of the tested individual.

| Tested genotype | Cross | Expected offspring |
| --- | --- | --- |
| $AA$ | $AA \times aa$ | All $Aa$, all dominant phenotype |
| $Aa$ | $Aa \times aa$ | $1\,Aa : 1\,aa$, giving $1$ dominant : $1$ recessive |

A **backcross** is a cross of an $F_1$ individual with either parental genotype. A testcross is the special case of a backcross to the recessive parent.

The $1:1$ testcross ratio is the most direct evidence for the segregation law, because it shows that a heterozygote produces the two gamete types in equal numbers, which a $3:1$ $F_2$ ratio only implies.

**Example: Decision rule**

- If a testcross of a dominant-phenotype individual gives any recessive offspring, the individual is heterozygous.
- If $n$ testcross offspring are all dominant, the probability that a heterozygote would produce this outcome by chance is $(1/2)^n$. With $n = 10$, this is $1/1024 \approx 0.001$, so the individual is very probably homozygous dominant.

### Probability Foundations

Segregation is a random process, so probability rules apply.

- **Multiplication rule**: the probability that two independent events both occur is the product of their probabilities, $P(A \text{ and } B) = P(A)\,P(B)$.
- **Addition rule**: the probability that either of two mutually exclusive events occurs is the sum of their probabilities, $P(A \text{ or } B) = P(A) + P(B)$.

**Example: Heterozygous offspring from $Aa \times Aa$**

$$P(Aa) = P(A_{\text{♀}}\,a_{\text{♂}}) + P(a_{\text{♀}}\,A_{\text{♂}}) = \tfrac{1}{4} + \tfrac{1}{4} = \tfrac{1}{2}$$

**Binomial probability for family-size problems**

For $n$ offspring each with probability $p$ of showing a given phenotype, the probability of exactly $k$ such offspring is:

$$P(k) = \binom{n}{k}\, p^{k}\,(1-p)^{n-k}$$

**Example: Recessive offspring in a family**

Two heterozygous parents ($Aa \times Aa$) have 4 children. The probability that exactly 1 shows the recessive phenotype ($p = 1/4$):

$$P(1) = \binom{4}{1}\left(\tfrac{1}{4}\right)^1\left(\tfrac{3}{4}\right)^3 = 4 \times \tfrac{1}{4} \times \tfrac{27}{64} = \tfrac{27}{64} \approx 0.42$$

The probability that at least one child shows the recessive phenotype is:

$$1 - \left(\tfrac{3}{4}\right)^4 = 1 - \tfrac{81}{256} = \tfrac{175}{256} \approx 0.68$$

Note that a family with exactly three dominant and one recessive child is only one of several outcomes, which is why observed families seldom match $3:1$ exactly.

### Statistical Testing of Segregation Ratios

The **chi-square goodness-of-fit test** compares observed counts ($O$) with expected counts ($E$):

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

Degrees of freedom ($df$) equal the number of phenotypic classes minus one. The critical value at $\alpha = 0.05$ is $3.841$ for $df = 1$ and $5.991$ for $df = 2$.

**Example: Seed shape $F_2$ data**

Total $= 5{,}474 + 1{,}850 = 7{,}324$. Expected under $3:1$: $5{,}493$ round and $1{,}831$ wrinkled.

$$\chi^2 = \frac{(5474 - 5493)^2}{5493} + \frac{(1850 - 1831)^2}{1831} \approx 0.066 + 0.197 = 0.263$$

Since $0.263 < 3.841$, the data are consistent with $3:1$ segregation.

**Example: A testcross**

A testcross of $Aa \times aa$ gives 112 dominant and 88 recessive offspring (200 total). Expected under $1:1$ is $100$ each.

$$\chi^2 = \frac{(112-100)^2}{100} + \frac{(88-100)^2}{100} = 1.44 + 1.44 = 2.88$$

Since $2.88 < 3.841$, the data do not reject $1:1$ segregation at the 5% level.

**Fisher's analysis**: In 1936, R. A. Fisher reported that the combined fit of Mendel's data to expectation was unusually close, with a probability commonly cited as roughly 1 in 25,000 for so good a fit. [Speculation] The explanation remains debated, with possibilities including unconscious classification bias, data selection, or differences in how the experiments are modeled. The central principles have been verified many times independently.

### Simulation of Segregation

The following Python script simulates self-pollination of a heterozygote, a testcross, and an $F_3$ classification of $F_2$ plants.

**Example**

```python
import random
from collections import Counter

random.seed(1865)

def gamete(genotype):
    """A gamete receives one of the two alleles, each with probability 1/2."""
    return random.choice(genotype)

def cross(p1, p2):
    return "".join(sorted(gamete(p1) + gamete(p2)))   # e.g. 'Aa', 'AA', 'aa'

def chi_square(obs, exp):
    return sum((o - e) ** 2 / e for o, e in zip(obs, exp))

# 1. F2 from selfing Aa
N = 1000
f2 = Counter(cross("Aa", "Aa") for _ in range(N))
dom = f2["AA"] + f2["Aa"]
rec = f2["aa"]
print("F2 genotypes:", {k: f2[k] for k in ("AA", "Aa", "aa")})
print(f"F2 phenotypes: {dom} dominant : {rec} recessive  "
      f"chi2 vs 3:1 = {chi_square([dom, rec], [N*3/4, N/4]):.3f} (crit 3.841)")

# 2. Testcross Aa x aa
tc = Counter(cross("Aa", "aa") for _ in range(N))
print("Testcross:", {k: tc[k] for k in ("Aa", "aa")},
      f"chi2 vs 1:1 = {chi_square([tc['Aa'], tc['aa']], [N/2, N/2]):.3f}")

# 3. F3 test: self-pollinate dominant F2 plants (20 offspring each) to classify them
def classify(genotype, n=20):
    kids = [cross(genotype, genotype) for _ in range(n)]
    return "segregating" if "aa" in kids else "true-breeding (probable)"

dominant_f2 = [g for g in (cross("Aa", "Aa") for _ in range(300)) if g != "aa"]
labels = Counter(classify(g) for g in dominant_f2)
print("F3 classification of dominant F2 plants:", dict(labels))
```

**Output** (illustrative; exact counts vary with the random seed and Python version)



```
F2 genotypes: {'AA': (about 250), 'Aa': (about 500), 'aa': (about 250)}
F2 phenotypes: (about 750) dominant : (about 250) recessive  chi2 vs 3:1 = (typically below 3.841) (crit 3.841)
Testcross: {'Aa': (about 500), 'aa': (about 500)} chi2 vs 1:1 = (typically below 3.841)
F3 classification of dominant F2 plants: {'true-breeding (probable)': (about one third), 'segregating': (about two thirds)}
```

In step 3, a segregating $Aa$ plant has a small chance of producing 20 offspring with none showing $aa$, namely $(3/4)^{20} \approx 0.003$, so the classification is probabilistic.

### Pedigree Analysis Using Segregation

Segregation underlies the interpretation of human pedigrees.

| Pattern | Typical clues | Genotype inference |
| --- | --- | --- |
| Autosomal recessive | Affected children born to unaffected parents; both sexes affected equally | Unaffected parents of an affected child are both carriers ($Aa$) |
| Autosomal dominant | Every affected individual has an affected parent; both sexes affected | Affected individuals are typically $Aa$, and unaffected individuals are $aa$ |

**Example: Carrier probability**

Two unaffected parents have an affected child with an autosomal recessive condition, so both parents are $Aa$. For a further unaffected child:

- $P(AA) = 1/4$, $P(Aa) = 1/2$, $P(aa) = 1/4$ before conditioning.
- Given the child is unaffected, $P(Aa \mid \text{unaffected}) = \tfrac{1/2}{3/4} = \tfrac{2}{3}$.

**Example: Risk calculation across generations**

An unaffected person whose sibling has cystic fibrosis (autosomal recessive) has parents who are both carriers. The person's probability of being a carrier is $2/3$. If the partner is a carrier with probability $q$, the probability that their child is affected is:

$$\tfrac{2}{3} \times q \times \tfrac{1}{4} = \tfrac{q}{6}$$

The carrier frequency $q$ in the partner depends on the population. Genetic counselors use published, population-specific carrier frequencies.

### Molecular Basis

A gene exists as a DNA sequence at a locus. Alleles differ in sequence, for example by single-nucleotide changes, insertions, or deletions.

- **Seed shape in pea**: the *r* allele has an insertion of a transposon-like element in the gene encoding **starch-branching enzyme I (SBEI)**. Seeds lacking SBEI accumulate sugars, take up more water, and wrinkle upon drying.
- **Stem length in pea**: the *le* allele has a point mutation in the gene encoding **gibberellin 3β-hydroxylase**, reducing the synthesis of active gibberellin.
- **Dominance often reflects haplosufficiency**: one functional copy provides enough gene product for a normal phenotype, so loss-of-function alleles are often recessive.

**DNA replication and segregation of sequence**: before meiosis, DNA replication copies each allele faithfully. Each of the two chromatids of the $A$-bearing homolog carries $A$, and each chromatid of the $a$-bearing homolog carries $a$. Separation of homologs followed by separation of chromatids partitions these copies into four gametes.

### Tetrad Analysis: Direct Observation of Segregation

In fungi such as *Neurospora crassa* and yeast, all four products of one meiosis are held together in an **ascus** and can be analyzed individually. This gives direct visual evidence for the $1:1$ segregation of alleles.

In *Neurospora*, a mitotic division follows meiosis, so each ascus has eight ascospores arranged in a linear order that reflects the timing of segregation:

| Ascus pattern | Spore order | Interpretation |
| --- | --- | --- |
| $4:4$ (first-division segregation) | $AAAA\,aaaa$ or $aaaa\,AAAA$ | Alleles separated at meiosis I, no crossover between gene and centromere |
| $2:2:2:2$, $2:4:2$, or $2:2:4$ (second-division segregation) | For example $AAaaAAaa$ | Crossover between gene and centromere, alleles separate at meiosis II |

Every ascus shows equal numbers of $A$ and $a$ spores (four of each), which confirms that segregation is $1:1$ in every individual meiosis.

**Gene-centromere distance**: the fraction of asci showing second-division segregation (SDS) can be used to estimate distance from the centromere. Because only two of the four chromatids are involved in a single crossover, the map distance is:

$$d \,(\text{cM}) = \frac{\%\,\text{SDS}}{2}$$

**Example**: If 20% of asci show second-division segregation, the gene lies about $20/2 = 10$ cM from the centromere. This formula assumes at most one crossover in the interval and no interference, so real values can differ.

### Exceptions and Departures from Equal Segregation

#### Meiotic Drive and Segregation Distortion

**Meiotic drive** is the preferential transmission of one allele to gametes, in violation of the expected $1:1$ ratio, without regard to the allele's effect on organismal fitness.

| System | Organism | Mechanism (summary) |
| --- | --- | --- |
| *Segregation Distorter* (*SD*) | *Drosophila melanogaster* | Sperm bearing the *SD* chromosome survive; sperm carrying the sensitive homolog become dysfunctional |
| *t*-haplotype | House mouse | Sperm carrying the *t* haplotype are transmitted to a large majority of offspring from heterozygous males |
| Spore killers | *Neurospora*, *Podospora* | Spores that do not carry the killer element die, giving asci with four viable spores |
| Female meiotic drive (centromere drive) | Maize (*Ab10* knobs), monkeyflower, mice | Selfish centromeres or knobs preferentially move to the egg pole rather than the polar bodies |
| *Wolbachia*-related effects | Insects | These alter transmission patterns through reproductive manipulation, though they are not meiotic drive in the strict sense |

[Inference] Meiotic drive elements can spread in populations even when they reduce fitness, and the evolutionary suppression of drive by modifier genes is considered a major reason why equal segregation is the usual outcome in most species.

#### Other Causes of Apparent Deviations

| Cause | Effect on observed ratios |
| --- | --- |
| Differential viability of genotypes | Altered ratios after selection (for example, homozygous lethal alleles in the yellow mouse give a $2:1$ ratio) |
| Differential gamete competition | Pollen or sperm with one allele competes less effectively |
| Incomplete penetrance or variable expressivity | Individuals with the genotype fail to show or show variably the expected phenotype |
| Sample size | Small samples deviate from expectation by chance |
| Misclassification of phenotypes | Ambiguous phenotypes bias counts |
| Environmental effects | Phenotype depends on conditions as well as genotype |
| Linkage with a selected locus | Distorts ratios by linkage to a viability gene |

**Example: Lethal allele**

Yellow coat color in mice ($A^Y$) is dominant to agouti ($A$), but $A^Y A^Y$ embryos die early. A cross $A^Y A \times A^Y A$ expected as $1\,A^Y A^Y : 2\,A^Y A : 1\,AA$ gives, among survivors, $2$ yellow : $1$ agouti.

#### Nondisjunction

**Nondisjunction** is the failure of homologs (meiosis I) or sister chromatids (meiosis II) to separate. It produces gametes with an extra or missing chromosome, and so violates the usual rule that each gamete carries exactly one copy of each locus. It is an error in the mechanism that normally enforces segregation, rather than a refutation of the law.

### Dominance and Its Variants

Segregation operates regardless of the dominance relationship. What differs is how the heterozygote phenotype appears.

| Pattern | Heterozygote phenotype | $F_2$ phenotype ratio | Example |
| --- | --- | --- | --- |
| Complete dominance | Matches dominant homozygote | $3:1$ | Pea seed shape |
| Incomplete dominance | Intermediate | $1:2:1$ | Snapdragon flower color |
| Codominance | Both alleles expressed | $1:2:1$ | Human ABO blood group ($I^A I^B$) |

In all three patterns the **genotype** ratio is $1:2:1$, which demonstrates that segregation itself is unchanged. Incomplete dominance and codominance reveal the genotype classes directly in the phenotype.

**Example: Incomplete dominance**

In snapdragons, red ($C^R C^R$) $\times$ white ($C^W C^W$) gives all pink ($C^R C^W$) in $F_1$. Selfing $F_1$ pink gives $1$ red : $2$ pink : $1$ white in $F_2$, which would not occur under blending inheritance, since red and white parents reappear unchanged.

### Multiple Alleles

A population may have more than two alleles at a locus, but any diploid individual carries at most two, and segregation sends one to each gamete.

**Example: ABO blood group**

Alleles $I^A$, $I^B$, and $i$. A cross $I^A i \times I^B i$ produces gametes $I^A$ or $i$ (from one parent) and $I^B$ or $i$ (from the other), giving offspring $I^A I^B$, $I^A i$, $I^B i$, $ii$ in equal proportions ($1/4$ each). The phenotypes are blood types AB, A, B, and O, respectively.

### Segregation in Other Life Cycles

| Life cycle | Where segregation shows up |
| --- | --- |
| Diploid animals | Gametes produced by meiosis |
| Plants (alternation of generations) | Meiosis produces haploid spores, which divide by mitosis to form gametophytes that produce gametes |
| Haploid fungi and algae (zygotic meiosis) | The zygote undergoes meiosis, and segregation is seen directly in the haploid spore products |
| Haplodiploid insects (honeybee) | Fathers have haploid genomes and transmit a single allele at each locus. Segregation occurs in the diploid queen's meiosis |
| Polyploids | Segregation involves more than two homologs, with ratios depending on chromosomal or chromatid behavior |

**Example: Autotetraploid ratios**

In an autotetraploid with genotype $AAaa$, under random chromosome segregation, the gametes are $AA : Aa : aa$ in the proportion $1:4:1$. Selfing then gives a recessive phenotype in $(1/6)^2 = 1/36$ of offspring, compared with $1/4$ in a diploid heterozygote. Observed ratios can differ if chromatids segregate randomly (double reduction) or if pairing is nonrandom.

### Relationship to Independent Assortment

| Feature | Law of segregation | Law of independent assortment |
| --- | --- | --- |
| Genes involved | One gene (two alleles) | Two or more genes |
| Meiotic event | Separation of homologs at anaphase I | Random orientation of different bivalents at metaphase I |
| Typical ratio from $F_1 \times F_1$ | $3:1$ | $9:3:3:1$ |
| Typical testcross ratio | $1:1$ | $1:1:1:1$ |
| Limitations | Meiotic drive, nondisjunction, viability effects | Linkage |

For $n$ independent genes, the number of gamete genotypes from a heterozygote is $2^n$, because each gene segregates independently and contributes a factor of two.

### Applications

- **Plant and animal breeding**: testcrosses identify heterozygous carriers of recessive alleles, and selection of pure lines uses homozygosity to fix traits.
- **Medical genetics and genetic counseling**: recurrence risks for autosomal recessive and dominant conditions follow from segregation ($1/4$ for two carrier parents, $1/2$ for an affected heterozygous parent with an unaffected partner).
- **Carrier screening**: tests for recessive disease alleles (for example cystic fibrosis, Tay–Sachs disease, sickle-cell disease) rely on the prediction that carrier couples have a $1/4$ chance of an affected child in each pregnancy.
- **Preimplantation genetic testing**: embryos from carrier parents can be tested, because each embryo has an independent $1/4$ chance of being affected for an autosomal recessive condition.
- **Genetic mapping**: segregation ratios in crosses and tetrads provide the basis for linkage analysis.
- **Pest and vector control**: gene drive systems exploit biased transmission, in contrast to normal Mendelian segregation, to spread a trait through a population. [Inference] Such strategies carry ecological and regulatory uncertainties that remain under study.

### Practice Problems

**Problem 1.** In pea plants, tall ($T$) is dominant to dwarf ($t$). A heterozygous tall plant is self-pollinated, producing 480 offspring. How many tall and dwarf plants are expected?

**Answer**: The ratio is $3:1$, so $360$ tall and $120$ dwarf.

**Problem 2.** A tall plant is crossed with a dwarf plant, and the offspring are 51 tall and 49 dwarf. What is the genotype of the tall parent?

**Answer**: The $\approx 1:1$ ratio indicates that the tall parent is heterozygous ($Tt$).

**Problem 3.** A tall plant is testcrossed and produces 12 offspring, all tall. How confident can we be that it is homozygous?

**Answer**: If the plant were $Tt$, the probability of 12 tall offspring would be $(1/2)^{12} = 1/4096 \approx 0.00024$. The plant is very probably $TT$, though a small chance of heterozygosity remains.

**Problem 4.** Two phenotypically normal parents have a child with an autosomal recessive disorder. What is the probability that their next child is (a) affected, (b) a carrier, (c) neither affected nor a carrier?

**Answer**: Both parents are $Aa$. (a) $1/4$. (b) $1/2$. (c) $1/4$ ($AA$).

**Problem 5.** For the same parents, what is the probability that two children are both unaffected?

**Answer**: Each child is unaffected with probability $3/4$, and births are independent, so $(3/4)^2 = 9/16$.

**Problem 6.** A plant with genotype $Rr$ is self-pollinated and produces 7,324 seeds, 5,474 round and 1,850 wrinkled. Test the fit to $3:1$ with chi-square.

**Answer**: $E_{\text{round}} = 5{,}493$ and $E_{\text{wrinkled}} = 1{,}831$. $\chi^2 \approx 0.263 < 3.841$ ($df=1$), so the data fit $3:1$.

**Problem 7.** In *Neurospora*, a cross heterozygous for a spore-color gene gives 80 asci with $4:4$ spore patterns and 20 asci with second-division patterns. How far is the gene from the centromere?

**Answer**: $\%\,\text{SDS} = 20/100 = 20\%$, so the distance is $20/2 = 10$ cM.

**Problem 8.** Red-flowered snapdragons ($C^R C^R$) are crossed with white ($C^W C^W$). What are the $F_1$ and $F_2$ phenotypes?

**Answer**: $F_1$ are all pink. The $F_2$ shows $1$ red : $2$ pink : $1$ white, because the heterozygotes show an intermediate phenotype.

**Problem 9.** A yellow mouse ($A^Y A$) is mated with another yellow mouse ($A^Y A$). Among live offspring, what fraction is expected to be yellow, given that $A^Y A^Y$ is lethal?

**Answer**: Survivors are $A^Y A$ (yellow) and $AA$ (agouti) in a $2:1$ ratio, so $2/3$ are yellow.

**Problem 10.** An autotetraploid $AAaa$ plant forms gametes by random chromosome segregation. What fraction of its gametes are $aa$, and what fraction of selfed offspring are $aaaa$?

**Answer**: Gametes are $AA : Aa : aa = 1:4:1$, so $1/6$ are $aa$. Selfed offspring with $aaaa$ arise from two $aa$ gametes, so $(1/6)^2 = 1/36$.

### Common Misconceptions

- **"Segregation means the alleles are destroyed or altered."** Alleles remain intact and can reappear unchanged in later generations.
- **"A $3:1$ ratio is guaranteed in every family."** The ratio is a probability. Individual families, especially small ones, often deviate.
- **"Alleles separate at meiosis II."** The homologs, and therefore the two alleles, separate at anaphase I in the absence of a crossover between the gene and the centromere. With such a crossover, the alleles separate at anaphase II. In every case each gamete receives one allele.
- **"Dominant alleles are more common."** Dominance describes heterozygote phenotype, not allele frequency.
- **"The recessive allele is lost in $F_1$."** It is present but not expressed.
- **"Segregation and independent assortment are the same law."** Segregation concerns the two alleles of one gene. Independent assortment concerns how different genes are distributed relative to each other.
- **"Each child of two carriers has a $1/4$ chance only if the previous child was unaffected."** Each conception is an independent event with a $1/4$ chance of an affected child, whatever occurred in earlier births.
- **"Meiotic drive disproves Mendel."** It is a documented exception that affects specific loci, and it is understood as an evolutionary phenomenon acting on top of the general rule of equal segregation.

**Conclusion**

The law of segregation states that the two alleles of a gene separate into different gametes during meiosis, so each gamete carries one allele. It explains why a recessive trait hidden in the $F_1$ generation reappears in the $F_2$ generation at about one quarter frequency, why heterozygotes produce two gamete types at equal frequency, and why testcrosses give $1:1$ ratios. The cytological basis is the separation of homologous chromosomes at anaphase I, and tetrad analysis in fungi provides direct visual confirmation. Exceptions such as meiotic drive, differential viability, and nondisjunction mark the limits of the rule and show how deviations from equal segregation arise.

**Related Topics**

- Mendel's Pea Experiments
- Law of Independent Assortment
- Monohybrid and Dihybrid Crosses
- Testcrosses and Backcrosses
- Dominance Relationships: Complete, Incomplete, and Codominance
- Probability Rules in Genetics
- Chi-Square Analysis in Genetics
- Pedigree Analysis
- Tetrad Analysis in Fungi
- Meiotic Drive and Segregation Distortion
- Nondisjunction and Aneuploidy
- Chromosome Theory of Inheritance