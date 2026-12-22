## Mendel's Pea Experiments


**Key Points**

- Gregor Mendel (1822–1884), an Augustinian friar working in Brno (then in the Austrian Empire, now the Czech Republic), carried out controlled crosses of the garden pea (*Pisum sativum*) between roughly 1856 and 1863 and reported them in 1865–1866.
- He tracked **discrete, contrasting traits**, used **true-breeding (pure-line) parents**, counted offspring in large numbers, and analyzed the data quantitatively. This design distinguished his work from earlier blending-inheritance studies.
- Monohybrid crosses gave a consistent **3:1** dominant-to-recessive ratio in the $F_2$ generation, and testcrosses gave **1:1**. Dihybrid crosses gave **9:3:3:1**.
- These results led to the principles now called the **law of segregation**, the **law of independent assortment**, and the concept of **dominance**. The "factors" Mendel inferred correspond to what are now called genes and alleles.
- Mendel's paper, *Versuche über Pflanzen-Hybriden* ("Experiments on Plant Hybrids"), was largely overlooked until 1900, when Correns, de Vries, and Tschermak independently rediscovered the principles.
- Statistical analyses by R. A. Fisher (1936) suggested that Mendel's reported ratios fit expectation more closely than chance alone would predict. The explanation remains debated, and the conclusions of the experiments are well supported by later work.

### Definition and Scope

**Mendel's pea experiments** are the series of hybridization experiments in which Mendel crossed pea plants differing in clearly defined characters and recorded the characters of successive generations. They established the particulate model of inheritance, in which hereditary determinants are passed intact from parents to offspring, and they founded the field of genetics.

| Term | Meaning |
| --- | --- |
| Character | A heritable feature, such as flower color |
| Trait | A specific variant of a character, such as purple or white flowers |
| True-breeding | A line that produces offspring identical to the parents for the trait when self-pollinated, over many generations |
| Hybrid | The offspring of parents that differ in one or more traits |
| $P$ generation | The parental generation of a cross |
| $F_1$ generation | The first filial generation, the offspring of the $P$ cross |
| $F_2$ generation | The second filial generation, produced by self-pollinating or intercrossing $F_1$ individuals |
| Monohybrid cross | A cross tracking one character |
| Dihybrid cross | A cross tracking two characters simultaneously |
| Reciprocal cross | A pair of crosses in which the sexes of the parental phenotypes are swapped |
| Testcross | A cross of an individual of unknown genotype with a homozygous recessive individual |

### Historical Context

- Before Mendel, the prevailing view was **blending inheritance**, in which offspring were thought to be intermediate mixtures of parental traits that could not be separated again.
- Plant hybridizers such as Joseph Gottlieb Kölreuter and Carl Friedrich von Gärtner had documented hybrids but did not derive quantitative rules.
- Mendel studied at the University of Vienna (1851–1853), where he was exposed to physics and mathematics (including combinatorics and probability) and to plant physiology. This background is often credited with shaping his quantitative approach.
- He presented his work to the Natural History Society of Brünn in February and March 1865 and published it in 1866 in the society's proceedings.
- Darwin's *On the Origin of Species* (1859) lacked a mechanism of heredity. There is no evidence that Darwin read Mendel's paper.

| Year | Event |
| --- | --- |
| 1856–1863 | Mendel's pea crosses in the monastery garden |
| 1865 | Lectures to the Natural History Society of Brünn |
| 1866 | Publication of *Versuche über Pflanzen-Hybriden* |
| 1900 | Rediscovery by Correns, de Vries, and Tschermak |
| 1902–1903 | Sutton and Boveri propose the chromosome theory of inheritance |
| 1909 | Johannsen coins the term "gene" |
| 1936 | Fisher publishes a statistical re-examination of Mendel's data |

### Why the Garden Pea Was a Good Choice

| Feature | Advantage |
| --- | --- |
| Distinct, discontinuous variants | Traits fall into clear categories (for example, round versus wrinkled), which are easy to score |
| Availability of true-breeding varieties | Mendel obtained a set of varieties and tested them for two years to confirm they bred true |
| Self-pollination | Flowers normally self-fertilize before opening, so unwanted outcrossing is rare and pure lines are maintained |
| Easy cross-pollination | The experimenter can remove the anthers from a flower bud (emasculation) and transfer pollen by hand |
| Short generation time | One generation per growing season |
| Many offspring per plant | Pods contain several seeds, giving large sample sizes |
| Seed traits visible in the pod | Seed shape and color can be scored without growing the plants |
| Small garden space | Hundreds of plants can be grown in a limited area |

[Inference] Many authors note that the pea's traits were conveniently controlled by single genes, and that Mendel may have benefited from the fact that the genes for his seven traits were not tightly linked in a way that would have complicated his results. The exact placement of his genes on the pea chromosomes and the interpretation of his data are still discussed in the historical literature.

### Experimental Method

#### Controlled Pollination

1. **Emasculation**: before the flower buds opened and self-pollination occurred, Mendel removed the immature anthers from the female parent.
2. **Pollination**: he dusted the stigma with pollen from the chosen male parent using a brush or by direct transfer.
3. **Protection**: he covered the flower to prevent contamination from insect-borne pollen.
4. **Harvest**: he collected the seeds, scored them, and planted them to produce the next generation.
5. **Selfing the hybrids**: $F_1$ plants were allowed to self-pollinate to produce the $F_2$.

#### Experimental Design Principles

- **Pure lines first**: he grew parental varieties for two years to confirm that they bred true for each trait.
- **One or two traits at a time**: he began with single characters and then moved on to combinations.
- **Reciprocal crosses**: he checked that the results did not depend on which parent supplied the pollen or the ovule.
- **Large numbers and counting**: he scored thousands of plants and expressed results as ratios.
- **Follow through to $F_3$ and beyond**: he self-pollinated $F_2$ plants and examined their progeny to infer the genotypes of the $F_2$ individuals.

```mermaid
flowchart TD
    A["Select true-breeding parental varieties"] --> B["Cross-pollinate by hand: P generation"]
    B --> C["Collect seeds and score F1 phenotypes"]
    C --> D["Self-pollinate F1 plants"]
    D --> E["Count F2 phenotypes and compute ratios"]
    E --> F["Self-pollinate F2 plants to produce F3"]
    F --> G["Classify F2 genotypes from F3 progeny"]
    G --> H["Infer discrete hereditary factors and rules"]
```

### The Seven Characters

Mendel studied seven characters, each with two contrasting traits.

| Character | Dominant trait | Recessive trait | Mendel's $F_2$ counts (dominant : recessive) | Ratio |
| --- | --- | --- | --- | --- |
| Seed shape | Round | Wrinkled | 5,474 : 1,850 | 2.96 : 1 |
| Seed color (cotyledon) | Yellow | Green | 6,022 : 2,001 | 3.01 : 1 |
| Seed coat (and flower) color | Gray-brown coat, purple flower | White coat, white flower | 705 : 224 | 3.15 : 1 |
| Pod shape | Inflated (smooth) | Constricted | 882 : 299 | 2.95 : 1 |
| Pod color | Green | Yellow | 428 : 152 | 2.82 : 1 |
| Flower position | Axial | Terminal | 651 : 207 | 3.14 : 1 |
| Stem length | Tall | Dwarf | 787 : 277 | 2.84 : 1 |

The counts in this table are those commonly reproduced from Mendel's 1866 paper. Totals for the seven characters sum to 19,959 plants in the $F_2$ generation, with 14,949 dominant and 5,010 recessive, a ratio of 2.98:1.

**Example: Verification of the totals**

- Dominant: $5{,}474 + 6{,}022 + 705 + 882 + 428 + 651 + 787 = 14{,}949$
- Recessive: $1{,}850 + 2{,}001 + 224 + 299 + 152 + 207 + 277 = 5{,}010$
- Total: $14{,}949 + 5{,}010 = 19{,}959$

$$\frac{14{,}949}{5{,}010} \approx 2.98$$

### Monohybrid Crosses

#### Observations

Consider the seed shape cross.

1. **$P$ generation**: true-breeding round-seeded plants crossed with true-breeding wrinkled-seeded plants.
2. **$F_1$ generation**: all plants produced round seeds, regardless of which parent supplied the pollen. The wrinkled trait disappeared.
3. **$F_2$ generation**: after self-pollinating the $F_1$ plants, the wrinkled trait reappeared in about one quarter of the offspring (5,474 round : 1,850 wrinkled).
4. **$F_3$ generation**: wrinkled $F_2$ plants bred true. About one third of the round $F_2$ plants bred true, and about two thirds produced both round and wrinkled offspring in a 3:1 ratio.

Mendel's $F_3$ results for the seed-shape cross are commonly reported as 193 round $F_2$ plants breeding true and 372 segregating, which is close to 1:2. The totals vary slightly across secondary sources.

#### Interpretation

Using modern notation, with $R$ for the round allele and $r$ for the wrinkled allele:

| Generation | Genotype | Phenotype |
| --- | --- | --- |
| $P$ | $RR \times rr$ | Round $\times$ wrinkled |
| $F_1$ | $Rr$ | All round |
| $F_2$ | $1\,RR : 2\,Rr : 1\,rr$ | 3 round : 1 wrinkled |

**Example: Punnett square for $Rr \times Rr$**

|  | $R$ | $r$ |
| --- | --- | --- |
| **$R$** | $RR$ | $Rr$ |
| **$r$** | $Rr$ | $rr$ |

- Genotype ratio: $1:2:1$.
- Phenotype ratio: $3:1$ (with complete dominance).

**Probability form.** Each gamete from $Rr$ carries $R$ with probability $1/2$ and $r$ with probability $1/2$. The probability of $rr$ is $\tfrac{1}{2} \times \tfrac{1}{2} = \tfrac{1}{4}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img">
<title>Monohybrid cross of seed shape (svg_diagram)</title>
<rect width="760" height="430" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Monohybrid Cross: Round (R) versus Wrinkled (r) Seeds (svg_diagram)</text>

<text x="40" y="76" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">P</text>

<rect x="170" y="52" width="150" height="40" rx="8" fill="`#fdecea`" stroke="`#c0392b`" stroke-width="2" />

<text x="245" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">RR (round)</text>

<text x="380" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="20" fill="`#666666`">×</text>

<rect x="440" y="52" width="150" height="40" rx="8" fill="`#eaf2f8`" stroke="`#2471a3`" stroke-width="2" />

<text x="515" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">rr (wrinkled)</text>

<line x1="380" y1="98" x2="380" y2="136" stroke="#888888" stroke-width="1.5" />
<text x="400" y="122" font-family="Arial, sans-serif" font-size="12" fill="#444444">gametes: R and r</text>

<text x="40" y="168" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">F1</text>

<rect x="290" y="142" width="180" height="40" rx="8" fill="`#f4ecf7`" stroke="`#7d3c98`" stroke-width="2" />

<text x="380" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Rr (all round)</text>

<line x1="380" y1="188" x2="380" y2="222" stroke="#888888" stroke-width="1.5" />
<text x="400" y="210" font-family="Arial, sans-serif" font-size="12" fill="#444444">self-pollination</text>

<text x="40" y="256" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">F2</text>

<rect x="190" y="228" width="80" height="44" rx="6" fill="`#fdecea`" stroke="`#c0392b`" stroke-width="1.5" />

<text x="230" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">RR</text>

<rect x="290" y="228" width="80" height="44" rx="6" fill="`#f4ecf7`" stroke="`#7d3c98`" stroke-width="1.5" />

<text x="330" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Rr</text>

<rect x="390" y="228" width="80" height="44" rx="6" fill="`#f4ecf7`" stroke="`#7d3c98`" stroke-width="1.5" />

<text x="430" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Rr</text>

<rect x="490" y="228" width="80" height="44" rx="6" fill="`#eaf2f8`" stroke="`#2471a3`" stroke-width="1.5" />

<text x="530" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">rr</text>

<text x="230" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">round</text>

<text x="330" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">round</text>

<text x="430" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">round</text>

<text x="530" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">wrinkled</text>

<text x="380" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Genotype ratio 1 RR : 2 Rr : 1 rr Phenotype ratio 3 round : 1 wrinkled</text>

<text x="380" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Seed shape is scored on the seeds produced by the plant; the F2 seed phenotype reflects the F2 embryo genotype.</text>

<text x="380" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Schematic; RR and Rr are visually identical (complete dominance).</text>

</svg>

#### Mendel's Interpretation

From the monohybrid results, Mendel inferred the following (stated here in modern language):

1. **Alternative versions of a hereditary determinant exist** (now called alleles).
2. **Each individual has two copies** of each determinant, one from each parent.
3. **Dominance**: when two different alleles are present, one (the dominant allele) determines the phenotype, and the other (the recessive allele) has no visible effect.
4. **Segregation**: the two copies separate during gamete formation, so each gamete carries only one. Fertilization restores the pair.
5. **Particulate inheritance**: the determinants remain unchanged as they pass through the heterozygote and can reappear unaltered in later generations.

### Law of Segregation

**Statement**: the two alleles for a heritable character separate (segregate) from each other during gamete formation, so each gamete receives only one allele, and each allele has an equal chance of being included in any given gamete.

**Cytological basis**: homologous chromosomes separate at anaphase I of meiosis, which was shown to parallel the behavior of Mendel's factors by Sutton and Boveri (1902–1903) and later by genetic and cytological work on grasshoppers, maize, and *Drosophila*.

**The testcross as a check**

A testcross reveals the gametes produced by an individual showing the dominant phenotype. Because the homozygous recessive parent contributes only recessive alleles ($r$), the offspring phenotypes reflect the alleles in the tested plant's gametes.

| Genotype tested | Cross | Expected offspring |
| --- | --- | --- |
| $RR$ | $RR \times rr$ | All round ($Rr$) |
| $Rr$ | $Rr \times rr$ | 1 round ($Rr$) : 1 wrinkled ($rr$) |

Mendel's backcrosses of $F_1$ hybrids to the recessive parent produced ratios close to $1:1$. This supports the claim that $F_1$ hybrids produce two types of gametes in equal numbers.

### Dihybrid Crosses and Independent Assortment

#### The Seed Shape and Seed Color Cross

Mendel crossed plants with round, yellow seeds ($RRYY$) with plants with wrinkled, green seeds ($rryy$).

- **$F_1$**: all round, yellow ($RrYy$), consistent with $R$ and $Y$ being dominant.
- **$F_2$**: after self-pollination of the $F_1$, Mendel obtained four phenotypes.

| Phenotype | Mendel's observed count | Expected at 9:3:3:1 (out of 556) |
| --- | --- | --- |
| Round, yellow | 315 | 312.75 |
| Round, green | 108 | 104.25 |
| Wrinkled, yellow | 101 | 104.25 |
| Wrinkled, green | 32 | 34.75 |
| **Total** | **556** | **556** |

**Example: Punnett square for $RrYy \times RrYy$**

Gametes from each parent: $RY$, $Ry$, $rY$, $ry$, each with probability $1/4$.

|  | $RY$ | $Ry$ | $rY$ | $ry$ |
| --- | --- | --- | --- | --- |
| **$RY$** | $RRYY$ | $RRYy$ | $RrYY$ | $RrYy$ |
| **$Ry$** | $RRYy$ | $RRyy$ | $RrYy$ | $Rryy$ |
| **$rY$** | $RrYY$ | $RrYy$ | $rrYY$ | $rrYy$ |
| **$ry$** | $RrYy$ | $Rryy$ | $rrYy$ | $rryy$ |

**Output**

| Phenotype | Count of 16 | Fraction |
| --- | --- | --- |
| Round, yellow | 9 | $9/16$ |
| Round, green | 3 | $3/16$ |
| Wrinkled, yellow | 3 | $3/16$ |
| Wrinkled, green | 1 | $1/16$ |

**Probability shortcut (multiplication rule)**

Treat each character separately, then multiply the probabilities.

- $P(\text{round}) = 3/4$, $P(\text{wrinkled}) = 1/4$
- $P(\text{yellow}) = 3/4$, $P(\text{green}) = 1/4$
- $P(\text{round and yellow}) = \tfrac{3}{4} \times \tfrac{3}{4} = \tfrac{9}{16}$
- $P(\text{wrinkled and green}) = \tfrac{1}{4} \times \tfrac{1}{4} = \tfrac{1}{16}$

The $9:3:3:1$ ratio is the product of two independent $3:1$ ratios.

#### Law of Independent Assortment

**Statement**: alleles of different genes assort independently of one another during gamete formation, so the allele a gamete receives for one gene does not influence which allele it receives for another gene.

**Cytological basis**: the random orientation of different homologous pairs at metaphase I of meiosis.

**Limitation**: the law applies strictly to genes on different chromosomes, or genes on the same chromosome far enough apart that crossing over is frequent. Genes located close together on one chromosome are inherited together more often than expected (linkage).

**Mendel's trihybrid cross**: Mendel also tracked three characters at once. The $F_2$ phenotype ratio for three independent genes with complete dominance is $27:9:9:9:3:3:3:1$, and he reported results consistent with it.

#### Testcross for Dihybrids

For $RrYy \times rryy$, independent assortment predicts four phenotypes in equal frequency.

| Offspring genotype | Phenotype | Expected proportion |
| --- | --- | --- |
| $RrYy$ | Round, yellow | $1/4$ |
| $Rryy$ | Round, green | $1/4$ |
| $rrYy$ | Wrinkled, yellow | $1/4$ |
| $rryy$ | Wrinkled, green | $1/4$ |

### Statistical Analysis

#### Chi-Square Goodness-of-Fit

The chi-square test compares observed counts ($O$) with expected counts ($E$) under a null hypothesis:

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

The degrees of freedom equal the number of phenotypic classes minus one.

**Example: Mendel's dihybrid $F_2$ data**

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Round, yellow | 315 | 312.75 | 0.016 |
| Round, green | 108 | 104.25 | 0.135 |
| Wrinkled, yellow | 101 | 104.25 | 0.101 |
| Wrinkled, green | 32 | 34.75 | 0.218 |
| **Total** | 556 | 556 | $\chi^2 \approx 0.470$ |

With $df = 3$, the critical value at $\alpha = 0.05$ is $7.815$. Since $0.470 < 7.815$ ($p \approx 0.93$), the data are consistent with a $9:3:3:1$ ratio.

**Example: Seed shape monohybrid $F_2$ data**

Total $= 5{,}474 + 1{,}850 = 7{,}324$. Expected under $3:1$: $5{,}493$ round and $1{,}831$ wrinkled.

$$\chi^2 = \frac{(5474 - 5493)^2}{5493} + \frac{(1850 - 1831)^2}{1831} = \frac{361}{5493} + \frac{361}{1831} \approx 0.066 + 0.197 = 0.263$$

With $df = 1$, the critical value at $\alpha = 0.05$ is $3.841$. Since $0.263 < 3.841$, the data fit $3:1$.

#### Fisher's Re-Analysis and the "Too Good to Be True" Debate

In 1936, R. A. Fisher combined chi-square values across Mendel's experiments and found that the overall fit to expectation was unusually close, with a probability of obtaining a fit this good or better of roughly 1 in 25,000 (value as commonly cited). The explanations proposed include:

- Unconscious bias in classifying ambiguous seeds.
- Selective reporting or stopping rules.
- Data smoothing or an assistant's influence.
- Differences in how Mendel's design should be modeled, which could change the expected variance.

[Speculation] There is no consensus on the cause, and Mendel's honesty has been defended and questioned by different historians and statisticians. The scientific conclusions of his work have been confirmed repeatedly by independent experiments, so the broader validity of the principles does not depend on this debate.

### Quantitative Summary of Genetic Rules

| Cross | Expected phenotype ratio | Expected genotype ratio |
| --- | --- | --- |
| Monohybrid $F_1 \times F_1$ ($Aa \times Aa$) | $3:1$ | $1:2:1$ |
| Monohybrid testcross ($Aa \times aa$) | $1:1$ | $1:1$ |
| Dihybrid $F_1 \times F_1$ ($AaBb \times AaBb$) | $9:3:3:1$ | $(1:2:1)^2$ |
| Dihybrid testcross ($AaBb \times aabb$) | $1:1:1:1$ | $1:1:1:1$ |
| Trihybrid $F_1 \times F_1$ | $27:9:9:9:3:3:3:1$ | $(1:2:1)^3$ |

| Quantity for $n$ independent heterozygous genes (complete dominance) | Formula |
| --- | --- |
| Gamete types from an $F_1$ | $2^n$ |
| Phenotypic classes in $F_2$ | $2^n$ |
| Genotypic classes in $F_2$ | $3^n$ |
| Total $F_2$ combinations | $4^n$ |
| $F_2$ phenotype ratio | $(3:1)^n$ |

**Probability rules used**

- **Multiplication rule**: the probability of two independent events both occurring is the product of their probabilities, $P(A \text{ and } B) = P(A)\,P(B)$.
- **Addition rule**: the probability of either of two mutually exclusive events is the sum of their probabilities, $P(A \text{ or } B) = P(A) + P(B)$.

**Example: Probability of a heterozygote in a cross**

For $Rr \times Rr$, $P(Rr) = P(R \text{ from parent 1}, r \text{ from parent 2}) + P(r \text{ from parent 1}, R \text{ from parent 2}) = \tfrac{1}{4} + \tfrac{1}{4} = \tfrac{1}{2}$.

**Example: Probability that a round $F_2$ plant is heterozygous**

Among round plants ($RR$ or $Rr$), the fraction heterozygous is:

$$\frac{P(Rr)}{P(RR) + P(Rr)} = \frac{1/2}{1/4 + 1/2} = \frac{2}{3}$$

This matches Mendel's $F_3$ observation that about two thirds of round $F_2$ plants segregated.

### Simulation of Mendel's Experiments

The following Python script simulates a monohybrid $F_2$ and a dihybrid $F_2$ and tests the fit with chi-square.

**Example**

```python
import random
from collections import Counter

random.seed(1866)

def gamete(genotype):
    """Pick one allele from each gene independently (unlinked genes)."""
    return tuple(random.choice(pair) for pair in genotype)

def offspring(parent1, parent2):
    g1, g2 = gamete(parent1), gamete(parent2)
    return tuple((a, b) for a, b in zip(g1, g2))

def phenotype(geno):
    shape = "round" if "R" in geno[0] else "wrinkled"
    color = "yellow" if "Y" in geno[1] else "green"
    return (shape, color)

f1 = (("R", "r"), ("Y", "y"))      # RrYy

# Monohybrid: seed shape only
N1 = 7324
mono = Counter("round" if "R" in offspring(f1, f1)[0] else "wrinkled" for _ in range(N1))
exp_round, exp_wrinkled = N1 * 3 / 4, N1 * 1 / 4
chi_mono = ((mono["round"] - exp_round) ** 2 / exp_round
            + (mono["wrinkled"] - exp_wrinkled) ** 2 / exp_wrinkled)
print("Monohybrid:", dict(mono), f"chi2 = {chi_mono:.3f} (df=1, crit 3.841)")

# Dihybrid
N2 = 556
di = Counter(phenotype(offspring(f1, f1)) for _ in range(N2))
ratios = {("round", "yellow"): 9/16, ("round", "green"): 3/16,
          ("wrinkled", "yellow"): 3/16, ("wrinkled", "green"): 1/16}
chi_di = sum((di[k] - N2 * v) ** 2 / (N2 * v) for k, v in ratios.items())
print("Dihybrid:  ", {k: di[k] for k in ratios}, f"chi2 = {chi_di:.3f} (df=3, crit 7.815)")
```

**Output** (illustrative; exact counts vary with the random seed and Python version)



```
Monohybrid: {'round': (about 5,490), 'wrinkled': (about 1,830)} chi2 = (typically below 3.841)
Dihybrid:   {('round', 'yellow'): (about 313), ('round', 'green'): (about 104), ('wrinkled', 'yellow'): (about 104), ('wrinkled', 'green'): (about 35)} chi2 = (typically below 7.815)
```

Random sampling produces deviations from exact ratios, which is why large samples and statistical tests are used.

### The Molecular Basis of Mendel's Traits

Modern genetics has identified the genes underlying several of Mendel's characters.

| Character | Gene (symbol) | Molecular basis of the recessive phenotype |
| --- | --- | --- |
| Seed shape (round versus wrinkled) | *r* locus, encoding **starch-branching enzyme I (SBEI)** | A transposon-like insertion (about 0.8 kb) disrupts the gene, so wrinkled seeds lack branched starch, accumulate more sucrose and water, and shrink on drying |
| Seed color (yellow versus green) | *I* locus (*SGR*, "stay-green" gene) | Mutations affect a chloroplast protein involved in chlorophyll degradation, so chlorophyll is retained in the cotyledons |
| Stem length (tall versus dwarf) | *Le* locus, encoding **gibberellin 3β-hydroxylase** | A point mutation reduces enzyme activity, lowering the level of active gibberellin and shortening internodes |
| Flower color (purple versus white) | *A* locus, encoding a **bHLH transcription factor** | Loss of function reduces anthocyanin pigment production |

These cases show that Mendelian "dominant versus recessive" patterns often result from loss-of-function mutations in an enzyme or regulator, where one functional copy produces enough product for the dominant phenotype. [Inference] Gene identifications for the pod-related and flower-position characters are less uniformly established in the standard literature, and some assignments have changed as pea genomics has advanced.

### Dominance and Its Molecular Interpretation

Dominance describes how phenotypes appear in heterozygotes and is not a property of the allele itself.

| Pattern | Heterozygote phenotype | Example |
| --- | --- | --- |
| Complete dominance | Same as the dominant homozygote | Pea seed shape |
| Incomplete dominance | Intermediate | Snapdragon flower color (red $\times$ white gives pink) |
| Codominance | Both alleles expressed | Human ABO blood group ($I^A I^B$) |

For round pea seeds, heterozygotes ($Rr$) have enough functional SBEI enzyme to produce normal starch, so the trait appears dominant at the whole-seed level. However, **at the biochemical level**, $Rr$ seeds have intermediate starch properties in some measurements, which illustrates that dominance can depend on the level at which a trait is scored.

### Extensions and Exceptions to Mendel's Results

Mendel's laws describe a simple case. Later work identified many extensions.

| Phenomenon | Description |
| --- | --- |
| Linkage | Genes on the same chromosome tend to be inherited together |
| Incomplete dominance and codominance | Heterozygotes differ from both homozygotes or show both phenotypes |
| Multiple alleles | More than two alleles exist in a population (ABO blood group) |
| Epistasis | One gene masks or modifies the effect of another, changing the $9:3:3:1$ ratio (for example $9:3:4$, $9:7$, $12:3:1$) |
| Pleiotropy | One gene affects multiple traits |
| Polygenic inheritance | Many genes contribute to a continuous trait (human height) |
| Environmental effects | Phenotype depends on genotype and environment |
| Sex linkage | Genes on sex chromosomes show sex-biased inheritance |
| Extranuclear inheritance | Mitochondrial and chloroplast genes follow non-Mendelian patterns |
| Genomic imprinting | Expression depends on the parent of origin |
| Meiotic drive | Alleles that bias their own transmission violate equal segregation |

### The Rediscovery and Legacy

- **1900**: Hugo de Vries (Netherlands), Carl Correns (Germany), and Erich von Tschermak (Austria) independently reported Mendelian ratios in their own crosses and then found Mendel's paper. Historians discuss the extent to which each worker drew on Mendel's paper during their own work.
- **William Bateson** championed Mendelism in Britain, translated Mendel's paper into English, and coined the terms **genetics**, **allelomorph** (shortened to allele), **homozygote**, and **heterozygote**.
- **1902–1903**: Walter Sutton and Theodor Boveri linked Mendelian factors to chromosome behavior in meiosis (the chromosome theory of inheritance).
- **1910s**: Thomas Hunt Morgan's *Drosophila* group demonstrated linkage and mapped genes to chromosomes, which explained exceptions to independent assortment.
- **1920s–1930s**: The modern synthesis combined Mendelian genetics with Darwinian natural selection through the work of Fisher, Haldane, and Wright.
- **1944–1953**: Identification of DNA as the genetic material and the double-helix structure gave a molecular basis to Mendel's factors.

### Mendel's Other Work

- Mendel also experimented with **hawkweed** (*Hieracium*). Because *Hieracium* often reproduces by apomixis (clonal seed formation), the hybrid offspring did not show the segregation he saw in peas, and the results puzzled him.
- He kept bees and studied meteorology.
- He became abbot of his monastery in 1868, and administrative duties reduced his time for experiments.

### Common Misconceptions

- **"Mendel discovered genes and DNA."** He inferred discrete hereditary factors from phenotypic ratios. The physical nature of genes was established decades later.
- **"The dominant trait is always more common in a population."** Dominance describes the phenotype of heterozygotes and is not about frequency. Many dominant alleles are rare (for example, the allele for Huntington's disease).
- **"Mendel's ratios are exact."** They are expected probabilities, and observed counts show chance variation.
- **"Mendel studied all traits in pea."** He selected seven characters. These were chosen from a larger set of varieties because they were clearly distinguishable and bred true.
- **"Blending is a good description of inheritance."** Hereditary determinants stay intact across generations, although continuous traits can appear blended because many genes contribute.
- **"Mendel's laws apply to all genes."** Linkage, epistasis, and other phenomena modify the simple ratios.
- **"The $F_1$ generation contains the recessive allele only in the parent."** The $F_1$ carries both alleles, but only the dominant one is expressed, which is why the recessive trait reappears in $F_2$.
- **"Mendel's second law holds for every pair of the seven traits."** Some of Mendel's gene pairs are on the same chromosome, but they are far enough apart to assort nearly independently. [Inference] Why Mendel did not observe obvious linkage has been analyzed in detail by historians of genetics, and no single explanation is universally accepted.

### Practice Problems

**Problem 1.** In pea plants, purple flowers ($P$) are dominant to white flowers ($p$). A heterozygous purple plant is self-pollinated, producing 800 offspring. How many purple and white plants are expected?

**Answer**: The ratio is $3:1$, so $600$ purple and $200$ white.

**Problem 2.** A purple-flowered pea plant of unknown genotype is crossed with a white-flowered plant. The offspring are 52 purple and 48 white. What is the genotype of the purple parent?

**Answer**: The $\approx 1:1$ ratio indicates a heterozygous testcross, so the purple parent is $Pp$.

**Problem 3.** In a cross $TtGg \times TtGg$ (tall $T$ dominant to dwarf $t$; green pod $G$ dominant to yellow pod $g$), what fraction of offspring are tall with yellow pods?

**Answer**: $P(\text{tall}) = 3/4$ and $P(\text{yellow}) = 1/4$, so $3/4 \times 1/4 = 3/16$.

**Problem 4.** From a cross $AaBbCc \times AaBbCc$ (all genes unlinked, complete dominance), what is the probability of an offspring that is homozygous recessive at all three genes?

**Answer**: $(1/4)^3 = 1/64$.

**Problem 5.** A round, yellow pea plant is testcrossed with a wrinkled, green plant, producing 31 round yellow, 29 round green, 30 wrinkled yellow, and 28 wrinkled green seeds. What is the genotype of the round, yellow parent, and do the data support independent assortment?

**Answer**: The parent is $RrYy$. Expected is $29.5$ per class (118 total). $\chi^2 = (1.5^2 + 0.5^2 + 0.5^2 + 1.5^2)/29.5 \approx 5.0/29.5 \approx 0.17$, far below $7.815$ ($df = 3$), so the data support independent assortment.

**Problem 6.** Mendel found that among 565 round $F_2$ plants, 193 bred true and 372 produced both round and wrinkled offspring. Calculate the expected numbers under a $1:2$ ratio and compare.

**Answer**: Expected $= 565/3 \approx 188.3$ true-breeding and $\approx 376.7$ segregating. Observed values (193 and 372) are close to expectation, supporting the $1:2$ genotype ratio among round $F_2$ plants.

**Problem 7.** An $F_2$ plant is wrinkled-seeded. What are the possible genotype and the probability that it will breed true?

**Answer**: The genotype is necessarily $rr$, since wrinkled is recessive. It breeds true with probability $1$ (all offspring of self-pollination are $rr$).

**Problem 8.** Why did Mendel's choice of true-breeding parents matter for the interpretation of $F_1$ results?

**Answer**: True-breeding parents are homozygous, so the $F_1$ offspring are all genetically identical heterozygotes. This allows the dominance relationship to be identified cleanly and makes the $F_2$ ratio interpretable.

**Problem 9.** How many different gamete types can an $F_1$ plant $AaBbCcDd$ produce, and how many different $F_2$ phenotype classes are expected (complete dominance, all genes unlinked)?

**Answer**: Gamete types $= 2^4 = 16$. Phenotype classes $= 2^4 = 16$.

### Significance and Applications

- **Foundation of genetics**: Mendel's rules provide the framework for predicting inheritance, which is still used in teaching, breeding, and genetic counseling.
- **Plant and animal breeding**: breeders use crosses, testcrosses, and selection of pure lines to combine desirable traits.
- **Medical genetics**: pedigree analysis of autosomal dominant and recessive disorders (such as cystic fibrosis and Huntington's disease) relies on Mendelian ratios, with modifications for variable penetrance and expressivity.
- **Scientific method**: Mendel's work is a model of hypothesis-driven experimentation with quantitative analysis of data.
- **Conceptual shift**: it replaced blending inheritance with particulate inheritance, enabling later integration with natural selection and molecular biology.

**Conclusion**

Mendel's pea experiments used pure lines, controlled crosses, discrete traits, and large-scale counting to uncover regular ratios in inheritance: $3:1$ in monohybrid $F_2$ populations, $1:1$ in testcrosses, and $9:3:3:1$ in dihybrid $F_2$ populations. These patterns led to the concepts of dominance, segregation of paired hereditary factors, and independent assortment of factors for different characters. Although his work was neglected for decades and later analyzed critically for how closely his data fit expectation, its conclusions have been repeatedly verified and given a physical explanation by the chromosome theory of inheritance and by molecular genetics. His approach remains a model for combining careful experimental design with quantitative analysis.

**Related Topics**

- Law of Segregation and Monohybrid Crosses
- Law of Independent Assortment and Dihybrid Crosses
- Dominance Relationships: Complete, Incomplete, and Codominance
- Testcrosses and Backcrosses
- Probability Rules in Genetics
- Chi-Square Analysis in Genetics
- Pedigree Analysis
- Chromosome Theory of Inheritance
- Linkage and Genetic Mapping
- Epistasis and Gene Interaction
- Rediscovery of Mendel's Work and the History of Genetics
- Molecular Genetics of Mendel's Seven Traits