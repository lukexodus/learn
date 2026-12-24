## Test Crosses

### Prerequisites

Check that you can explain each term below before continuing. Each is used throughout this topic.

| Term | Working definition |
| --- | --- |
| **Gene** | A DNA segment that encodes a functional product, usually a protein or a functional RNA. |
| **Allele** | One specific version of a gene (for example, purple-flower vs. white-flower). |
| **Locus** | The physical position of a gene on a chromosome. |
| **Diploid ($2n$) / Haploid ($n$)** | Two sets of chromosomes per cell / one set per cell. |
| **Gamete** | A haploid reproductive cell carrying one allele per gene. |
| **Genotype** | The combination of alleles an individual carries (for example, $Pp$). |
| **Phenotype** | The observable trait resulting from genotype and environment. |
| **Homozygous / Heterozygous** | Two identical alleles at a locus / two different alleles at a locus. |
| **Dominant / Recessive** | A dominant allele determines the phenotype in a heterozygote; a recessive allele is masked in a heterozygote. |
| **Law of Segregation** | The two alleles of a gene separate during gamete formation, so each gamete receives only one. |
| **Law of Independent Assortment** | Alleles of different genes are distributed to gametes independently of each other (for genes on different chromosomes or far apart on one chromosome). |
| **Punnett square** | A grid listing the gametes of each parent and the offspring genotype in each box. |
| **Probability rules** | Multiply probabilities of independent events (AND); add probabilities of mutually exclusive alternatives (OR). |
| **Recombination frequency (RF)** | The percentage of offspring that carry new (non-parental) allele combinations. |

We need these first because a test cross works by exploiting one fact: a homozygous recessive individual makes only one kind of gamete, so the phenotypes of the offspring reveal the gametes, and therefore the genotype, of the other parent.

---

### Concrete Starting Point: A Sealed Box and a Blank Card

Imagine a sealed box that holds either two red balls or one red ball and one blue ball. You cannot open it, but you may draw balls from it one at a time (and replace them).

- If the box holds two red balls, every draw is red.
- If the box holds one red and one blue, about half of the draws are blue.

You do not need to look inside. The pattern of draws reveals the contents.

A dominant-phenotype organism is like the sealed box: it might be $PP$ (two red) or $Pp$ (one red, one blue). The test cross is the act of drawing many balls. The homozygous recessive partner acts like a blank card that adds nothing to the picture, because it contributes only $p$, an allele that never hides or alters what the unknown parent contributes.

The analogy has a limit. Drawing a ball is repeatable at will, whereas each offspring requires a fertilization and a generation of growth, so the number of "draws" is limited by biology. This is why sample size matters, and it is covered below.

---

### Definition and Purpose

A **test cross** is a cross between an individual of **unknown genotype** that shows the **dominant phenotype** and an individual that is **homozygous recessive** for the gene or genes of interest.

| Feature | Description |
| --- | --- |
| **Unknown parent** | Shows the dominant phenotype; genotype could be homozygous dominant or heterozygous. |
| **Tester parent** | Homozygous recessive; shows the recessive phenotype. |
| **Why a recessive tester** | It produces only recessive gametes, so every offspring phenotype directly reflects the gamete received from the unknown parent. |
| **Purpose 1** | Determine whether the unknown parent is homozygous or heterozygous (monohybrid case). |
| **Purpose 2** | Determine the gamete types and frequencies of a multi-gene heterozygote (dihybrid and beyond). |
| **Purpose 3** | Detect linkage and estimate recombination frequency, which is used for genetic mapping. |

#### Why Phenotype Alone Cannot Identify the Genotype

| Observed phenotype | Possible genotypes |
| --- | --- |
| Dominant (purple flowers) | $PP$ or $Pp$ |
| Recessive (white flowers) | $pp$ only |

A recessive phenotype reveals its genotype directly, but a dominant phenotype does not. The test cross resolves this ambiguity.

#### Test Cross vs. Related Terms

| Cross type | Partners | Typical purpose |
| --- | --- | --- |
| **Test cross** | Unknown-genotype dominant individual × homozygous recessive | Reveal genotype or gamete frequencies |
| **Backcross** | Offspring × one of its parents (or a genetically equivalent individual) | Recover parental traits or analyze progeny; a test cross is a backcross only when the recessive tester happens to be a parent or its equivalent |
| **Reciprocal cross** | Same phenotypes but with sexes swapped | Detect sex linkage or parent-of-origin effects |
| **Self-cross** | An individual crossed with itself (possible in plants such as peas) | Produce F₂ or check true-breeding |

---

### Visual Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" role="img" aria-label="Test cross outcomes for a homozygous dominant versus a heterozygous unknown parent">
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Test Cross Logic: PP or Pp? (svg_diagram)</text>

<text x="380" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Unknown purple plant (PP or Pp) x white tester (pp)</text>

<rect x="140" y="85" width="480" height="3" fill="#888888" />

<text x="190" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">If unknown is PP</text>

<text x="570" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">If unknown is Pp</text>

<rect x="110" y="135" width="40" height="36" fill="#b39ddb" stroke="#555555" />
<rect x="150" y="135" width="40" height="36" fill="#b39ddb" stroke="#555555" />
<rect x="190" y="135" width="40" height="36" fill="#b39ddb" stroke="#555555" />
<rect x="230" y="135" width="40" height="36" fill="#b39ddb" stroke="#555555" />
<text x="130" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pp</text>
<text x="170" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pp</text>
<text x="210" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pp</text>
<text x="250" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pp</text>
<rect x="490" y="135" width="40" height="36" fill="#b39ddb" stroke="#555555" />
<rect x="530" y="135" width="40" height="36" fill="#b39ddb" stroke="#555555" />
<rect x="570" y="135" width="40" height="36" fill="#ffffff" stroke="#555555" />
<rect x="610" y="135" width="40" height="36" fill="#ffffff" stroke="#555555" />
<text x="510" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pp</text>
<text x="550" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pp</text>
<text x="590" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">pp</text>
<text x="630" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">pp</text>

<text x="190" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">All offspring purple</text>

<text x="570" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">About half purple, half white</text>

<text x="190" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">(only P gametes from unknown)</text>

<text x="570" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">(P and p gametes, 1/2 each)</text>

<line x1="380" y1="110" x2="380" y2="240" stroke="#bbbbbb" stroke-width="1.5" stroke-dasharray="5,4" />

<text x="380" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Decision rule</text>

<text x="380" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Any white (recessive) offspring means the unknown parent is Pp (heterozygous).</text>

<text x="380" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">All purple offspring suggests PP, with confidence that grows with the number of offspring.</text>

<rect x="140" y="355" width="14" height="14" fill="#b39ddb" stroke="#555555" />
<text x="162" y="367" font-family="Arial, sans-serif" font-size="12" fill="#222222">Purple (dominant phenotype)</text>
<rect x="400" y="355" width="14" height="14" fill="#ffffff" stroke="#555555" />
<text x="422" y="367" font-family="Arial, sans-serif" font-size="12" fill="#222222">White (recessive phenotype)</text>

<text x="380" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Each box is one offspring. P = purple (dominant), p = white (recessive); complete dominance assumed.</text>

</svg>

**Key Points**

- A single recessive offspring proves the unknown parent is heterozygous, because the recessive offspring must have received $p$ from each parent.
- All-dominant offspring are consistent with a homozygous parent but do not prove it, because a heterozygote could produce an all-dominant sample by chance.
- The recessive tester contributes only $p$, so it cannot mask or add any information.

---

### The Monohybrid Test Cross

#### Procedure

1. Identify an individual with the dominant phenotype whose genotype is unknown.
2. Obtain (or establish) a homozygous recessive individual as the tester.
3. Cross the two and raise a large number of offspring.
4. Record the phenotype of each offspring.
5. Compare the observed ratio with the predictions for each hypothesis.
6. Conclude the genotype of the unknown parent.

```mermaid
flowchart TD
    A["Unknown parent: dominant phenotype<br/>(PP or Pp)"] --> B["Cross with homozygous recessive tester (pp)"]
    B --> C["Raise a large number of offspring"]
    C --> D{"Any recessive offspring?"}
    D -->|"Yes"| E["Unknown parent is Pp<br/>(heterozygous)"]
    D -->|"No, all dominant"| F["Unknown parent is probably PP<br/>(confidence rises with sample size)"]
```

#### Predictions Under Each Hypothesis

**Hypothesis 1: unknown parent is $PP$.**

|  | $p$ | $p$ |
| --- | --- | --- |
| **$P$** | $Pp$ | $Pp$ |
| **$P$** | $Pp$ | $Pp$ |

All offspring are $Pp$ and show the dominant phenotype.

**Hypothesis 2: unknown parent is $Pp$.**

|  | $p$ | $p$ |
| --- | --- | --- |
| **$P$** | $Pp$ | $Pp$ |
| **$p$** | $pp$ | $pp$ |

Half the offspring are $Pp$ (dominant) and half are $pp$ (recessive).

| Unknown genotype | Gametes produced | Expected offspring | Phenotypic ratio |
| --- | --- | --- | --- |
| $PP$ | all $P$ | 100% $Pp$ | all dominant |
| $Pp$ | $\frac{1}{2}P$, $\frac{1}{2}p$ | $\frac{1}{2}Pp$, $\frac{1}{2}pp$ | 1 dominant : 1 recessive |

#### A Special Property: Phenotypic Ratio Equals Gamete Ratio

In a test cross, the phenotypic ratio of the progeny equals the **gamete ratio** of the unknown parent:

$$\text{offspring class frequencies} = \text{gamete type frequencies of the unknown parent}$$

This is the reason a test cross is a direct window into meiosis. In the monohybrid case the gamete ratio is 1:1 for a heterozygote (Law of Segregation).

---

### Sample Size and Statistical Confidence

#### The Problem of Small Samples

If the unknown parent is $Pp$, each offspring has probability $\frac{1}{2}$ of being dominant. The probability that all $n$ offspring are dominant by chance is:

$$P(\text{all dominant} \mid Pp) = \left(\frac{1}{2}\right)^n$$

| Number of offspring ($n$) | $P(\text{all dominant} \mid Pp)$ | Approximate value |
| --- | --- | --- |
| 1 | $\frac{1}{2}$ | 50% |
| 3 | $\frac{1}{8}$ | 12.5% |
| 5 | $\frac{1}{32}$ | 3.1% |
| 7 | $\frac{1}{128}$ | 0.78% |
| 10 | $\frac{1}{1024}$ | 0.098% |
| 15 | $\frac{1}{32768}$ | 0.003% |

An all-dominant result from 5 offspring still leaves about a 3% chance that the parent is actually $Pp$. A larger sample reduces the chance of misclassifying a heterozygote.

#### Minimum Sample Size for a Chosen Confidence

To keep the chance of a false "homozygous" call below a threshold $\alpha$:

$$\left(\frac{1}{2}\right)^n < \alpha \quad\Longrightarrow\quad n > \frac{\ln \alpha}{\ln(1/2)} = \frac{-\ln \alpha}{\ln 2}$$

**Worked Example.** For $\alpha = 0.05$:

$$n > \frac{-\ln 0.05}{\ln 2} = \frac{2.996}{0.693} \approx 4.32$$

So at least 5 offspring are needed. For $\alpha = 0.01$, $n > \frac{4.605}{0.693} \approx 6.64$, so at least 7 offspring. For $\alpha = 0.001$, at least 10 offspring.

#### A Bayesian View

If prior probabilities of $PP$ and $Pp$ are known, an all-dominant sample of $n$ offspring updates them as follows. Suppose the unknown parent is the dominant-phenotype offspring of two $Pp$ parents, so the prior is $P(PP) = \frac{1}{3}$ and $P(Pp) = \frac{2}{3}$.

$$P(Pp \mid n \text{ all dominant}) = \frac{\frac{2}{3}\left(\frac{1}{2}\right)^n}{\frac{2}{3}\left(\frac{1}{2}\right)^n + \frac{1}{3}(1)}$$

| $n$ | $P(Pp \mid n \text{ all dominant})$ |
| --- | --- |
| 0 | $\frac{2}{3} \approx 0.667$ |
| 1 | $\frac{1/3}{1/3 + 1/3} = 0.500$ |
| 3 | $\frac{1/12}{1/12 + 1/3} = 0.200$ |
| 5 | $\frac{1/48}{1/48 + 1/3} \approx 0.059$ |

The Bayesian calculation depends on the prior, which is only known in situations like this one where the parentage is documented.

#### Testing the Observed Ratio

When both phenotypes appear, a chi-square test checks consistency with the expected 1:1 ratio:

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

**Worked Example.** A test cross yields 54 dominant and 46 recessive offspring (100 total). Under 1:1, $E = 50$ for each class.

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Dominant | 54 | 50 | $\frac{16}{50} = 0.32$ |
| Recessive | 46 | 50 | $\frac{16}{50} = 0.32$ |
| **Sum** |  |  | **0.64** |

With $df = 2 - 1 = 1$ and a critical value of $3.841$ at $p = 0.05$, $0.64 < 3.841$, so the data are consistent with a 1:1 ratio and with a heterozygous unknown parent.

---

### The Dihybrid Test Cross

#### Setup

A **dihybrid test cross** crosses an individual heterozygous (or of unknown genotype) at two genes with a **double homozygous recessive** tester ($aabb$ or $rryy$). The tester produces only $ab$ gametes, so the offspring phenotypes mirror the gametes of the dihybrid.

For $RrYy \times rryy$:

| Gamete from $RrYy$ | Offspring genotype | Phenotype |
| --- | --- | --- |
| $RY$ | $RrYy$ | Round yellow |
| $Ry$ | $Rryy$ | Round green |
| $rY$ | $rrYy$ | Wrinkled yellow |
| $ry$ | $rryy$ | Wrinkled green |

#### Interpreting Outcomes

| Observed ratio | Interpretation |
| --- | --- |
| **1:1:1:1** | The dihybrid makes four gamete types in equal numbers; the genes assort independently (different chromosomes or far apart on one chromosome). |
| **Two large parental classes, two small recombinant classes** | The genes are **linked**; the small classes arise from crossing over. |
| **Only two classes in equal numbers** | Complete linkage (no crossing over between the genes, as in male *Drosophila*), or one gene is homozygous in the unknown parent. |
| **A 1:1 ratio for one gene and no variation for the other** | The unknown parent is homozygous for one gene and heterozygous for the other. |

```mermaid
flowchart TD
    A["Dihybrid test cross: AaBb x aabb"] --> B["Count offspring in four phenotype classes"]
    B --> C{"Are the four classes<br/>about equal?"}
    C -->|"Yes, 1:1:1:1"| D["Independent assortment<br/>RF about 50%"]
    C -->|"No, parental classes dominate"| E["Linked genes<br/>RF below 50%"]
    E --> F["Compute RF and map distance"]
```

#### Worked Example: Independent Assortment

A cross of $RrYy \times rryy$ gives 800 offspring.

| Phenotype | Count | Expected under 1:1:1:1 (200 each) |
| --- | --- | --- |
| Round yellow | 207 | 200 |
| Round green | 195 | 200 |
| Wrinkled yellow | 196 | 200 |
| Wrinkled green | 202 | 200 |

$$\chi^2 = \frac{(207-200)^2}{200} + \frac{(195-200)^2}{200} + \frac{(196-200)^2}{200} + \frac{(202-200)^2}{200} = 0.245 + 0.125 + 0.080 + 0.020 = 0.470$$

With $df = 3$ and critical value $7.815$, the result is not significant. The data support independent assortment.

#### Worked Example: Linkage and Recombination Frequency

A testcross $AaBb \times aabb$ gives 1000 offspring.

| Phenotype | Count | Class type |
| --- | --- | --- |
| $AB$ | 420 | Parental |
| $ab$ | 410 | Parental |
| $Ab$ | 90 | Recombinant |
| $aB$ | 80 | Recombinant |

$$RF = \frac{\text{recombinants}}{\text{total}} \times 100\% = \frac{90 + 80}{1000} \times 100\% = 17\%$$

The genes are linked and about 17 map units (centimorgans) apart. The parental classes are those with the same allele combinations as the original homologs of the dihybrid. Because the largest classes are $AB$ and $ab$, the dihybrid's chromosomes were $AB$ and $ab$ (coupling phase).

#### Coupling vs. Repulsion Phase

| Phase | Chromosome arrangement in the dihybrid | Parental classes in the test cross |
| --- | --- | --- |
| **Coupling (cis)** | $AB / ab$ | $AB$ and $ab$ |
| **Repulsion (trans)** | $Ab / aB$ | $Ab$ and $aB$ |

The identity of the parental classes is determined by which two classes are **most numerous** (when genes are linked), and this reveals the phase.

#### Chi-Square Test for Linkage

Under independent assortment each class is expected at one quarter of the total.

$$\chi^2 = \frac{(420-250)^2}{250} + \frac{(410-250)^2}{250} + \frac{(90-250)^2}{250} + \frac{(80-250)^2}{250} = 115.6 + 102.4 + 102.4 + 115.6 = 436.0$$

With $df = 3$ and critical value $7.815$, independent assortment is rejected.

---

### Test Crosses and Genetic Mapping

#### Principle

The recombination frequency measured in a test cross estimates the distance between two genes on a chromosome. By definition:

$$1\% \text{ recombination} = 1 \text{ map unit} = 1 \text{ centimorgan (cM)}$$

The closer two genes are, the less likely a crossover falls between them.

#### Limits of the Method

| Limit | Explanation |
| --- | --- |
| **Maximum RF of 50%** | For genes far apart, multiple crossovers occur and the observable recombinant fraction approaches 50%, which looks like independent assortment. |
| **Underestimation of large distances** | Double crossovers between two genes restore the parental combination and are not counted as recombinants, so large distances are underestimated. |
| **Interference and unequal rates** | Crossover rates vary along the chromosome and between sexes in some species, so map units are not exactly proportional to physical distance. |

#### Three-Point Test Cross

A **three-point test cross** uses a trihybrid and a triple recessive tester to order three linked genes and detect double crossovers.

**Worked Example.** A cross of $A\,B\,C / a\,b\,c$ with $a\,b\,c / a\,b\,c$ yields 1000 offspring:

| Class | Phenotype | Count | Type |
| --- | --- | --- | --- |
| 1 | $ABC$ | 430 | Parental |
| 2 | $abc$ | 420 | Parental |
| 3 | $Abc$ | 40 | Single crossover |
| 4 | $aBC$ | 38 | Single crossover |
| 5 | $ABc$ | 33 | Single crossover |
| 6 | $abC$ | 31 | Single crossover |
| 7 | $AbC$ | 4 | Double crossover |
| 8 | $aBc$ | 4 | Double crossover |

**Step 1: Identify the gene order.** The double crossover classes are the rarest ($AbC$ and $aBc$). Compared with the parental $ABC$, the double crossover $AbC$ has switched the allele of $B$, so $B$ is in the **middle**. The order is $A - B - C$.

**Step 2: Compute distances.** Count each recombinant class for each interval, including the double crossovers.

- Interval $A$–$B$: recombinants are $aBC$ (38), $Abc$ (40), plus the double crossovers $AbC$ (4) and $aBc$ (4), where the $A$–$B$ relationship is also changed. Using the classes that separate $A$ from $B$: $Abc$ (40), $aBC$ (38), $AbC$ (4), $aBc$ (4) gives $86$.

$$RF_{A-B} = \frac{86}{1000} \times 100\% = 8.6\%$$

- Interval $B$–$C$: classes that separate $B$ from $C$: $ABc$ (33), $abC$ (31), $AbC$ (4), $aBc$ (4) gives $72$.

$$RF_{B-C} = \frac{72}{1000} \times 100\% = 7.2\%$$

**Step 3: Coefficient of coincidence and interference.**

$$\text{Expected double crossovers} = 0.086 \times 0.072 \times 1000 = 6.19$$



$$\text{Coefficient of coincidence (CoC)} = \frac{\text{observed double crossovers}}{\text{expected double crossovers}} = \frac{8}{6.19} \approx 1.29$$



$$\text{Interference} = 1 - \text{CoC} = 1 - 1.29 = -0.29$$

A negative value indicates more double crossovers than expected (negative interference), which is uncommon in most organisms. The numbers in this example are illustrative and were chosen to demonstrate the arithmetic. Positive interference is the typical result in real data, where one crossover reduces the chance of another nearby.

---

### Test Cross Variants and Applications

#### Applications in Biology and Agriculture

| Application | Use of the test cross |
| --- | --- |
| **Plant breeding** | Verify that a selected line is homozygous for a desired dominant allele before releasing it as a true-breeding variety |
| **Animal breeding** | Identify carriers of recessive defects in sires or dams (for example, in livestock) |
| **Genetic mapping** | Estimate recombination frequencies between marker and trait loci |
| **Model organisms** | Determine the genotype of a mutant or transgenic strain in *Drosophila*, *C. elegans*, and plants |
| **Gamete analysis** | Infer gamete frequencies from offspring phenotypes |

#### Test Cross in Humans

Test crosses cannot be performed in humans for ethical and practical reasons, so human genotypes are inferred by other means.

| Human method | Principle |
| --- | --- |
| **Pedigree analysis** | Phenotypes of relatives over several generations indicate genotype probabilities |
| **Molecular genotyping** | PCR, restriction digestion, or DNA sequencing identifies alleles directly |
| **Biochemical assays** | Enzyme activity or protein levels can distinguish heterozygotes from homozygotes for some genes |

#### Test Crosses with Incomplete Dominance and Codominance

When dominance is incomplete or codominant, heterozygotes have a distinct phenotype, so each genotype can be identified directly from its phenotype. A test cross is then unnecessary to find the genotype, although it is still used for mapping and gamete analysis. For snapdragons ($C^RC^R$ red, $C^RC^W$ pink, $C^WC^W$ white), a pink plant can be identified as heterozygous by sight.

#### Test Crosses with Sex-Linked Genes

For X-linked genes, the male is hemizygous, so a recessive allele in a male is expressed directly. A test cross uses a recessive female ($X^cX^c$) as the tester, because the testcross sons receive the mother's $X$ and so reveal the female's alleles. For example, crossing a female of unknown genotype ($X^CX^?$) with a recessive male ($X^cY$) tests whether she is a carrier:

| Unknown female | Offspring from $\times\ X^cY$ |
| --- | --- |
| $X^CX^C$ | All daughters $X^CX^c$ (normal carriers), all sons $X^CY$ (normal) |
| $X^CX^c$ | $\frac{1}{2}$ of sons color-blind ($X^cY$); daughters $\frac{1}{2}$ normal carriers, $\frac{1}{2}$ color-blind ($X^cX^c$) |

#### Test Cross with Lethal Alleles and Practical Complications

| Complication | Effect on interpretation |
| --- | --- |
| **Homozygous recessive tester is not available** | The tester may be lethal or sterile; alternative approaches include crossing to a known heterozygote or using molecular genotyping |
| **Reduced viability of the recessive class** | Recessive offspring may be underrepresented, skewing the 1:1 ratio |
| **Incomplete penetrance** | Some heterozygotes may not show the dominant phenotype, and some recessive-genotype individuals may look dominant, which can blur the ratio |
| **Small family size** | Only a few offspring (as in many animals) limits confidence |
| **Environmental effects on phenotype** | Phenotype may not reflect genotype uniformly |

---

### Self-Cross Alternative in Plants

In species that can self-fertilize, such as the garden pea, the genotype of a dominant-phenotype plant can also be tested by selfing it:

| Unknown genotype | Offspring of self-fertilization |
| --- | --- |
| $PP$ | All dominant |
| $Pp$ | 3 dominant : 1 recessive |

The self-cross requires no tester, but the result is less sensitive. If the unknown is $Pp$, each offspring is recessive with probability $\frac{1}{4}$, so the probability that all $n$ offspring are dominant is $\left(\frac{3}{4}\right)^n$, which falls more slowly than $\left(\frac{1}{2}\right)^n$:

| $n$ | $\left(\frac{3}{4}\right)^n$ (selfing) | $\left(\frac{1}{2}\right)^n$ (test cross) |
| --- | --- | --- |
| 5 | 0.237 | 0.031 |
| 10 | 0.056 | 0.001 |

The test cross therefore reaches the same confidence with a much smaller sample, which is why it is the preferred method.

---

### Worked Practice Problems

**Problem 1: Basic monohybrid.** A tall pea plant (T dominant) of unknown genotype is crossed with a dwarf plant. All 18 offspring are tall. What can you conclude?

*Solution:* The unknown parent is probably $TT$. If it were $Tt$, the probability of 18 tall offspring by chance is $\left(\frac{1}{2}\right)^{18} \approx 3.8 \times 10^{-6}$, which is negligible. The conclusion is probabilistic, not absolute.

**Problem 2: Heterozygote revealed.** A tall plant is test-crossed and produces 22 tall and 19 dwarf offspring. What is the unknown genotype?

*Solution:* The presence of dwarf offspring shows that the unknown parent contributed $t$ to some gametes, so it is $Tt$. A $\chi^2$ check against 1:1 ($E = 20.5$) gives $\frac{(22-20.5)^2}{20.5} + \frac{(19-20.5)^2}{20.5} = 0.110 + 0.110 = 0.220$, which is below $3.841$ and consistent with 1:1.

**Problem 3: Minimum sample size.** How many offspring must all show the dominant phenotype before you can call a test-cross parent homozygous with a 1% chance of error?

*Solution:* $\left(\frac{1}{2}\right)^n < 0.01$ requires $n > 6.64$, so at least 7 offspring.

**Problem 4: Dihybrid test cross.** A dihybrid $AaBb$ is crossed with $aabb$. The 400 offspring are $AB = 98$, $Ab = 103$, $aB = 100$, $ab = 99$. What do the results indicate?

*Solution:* The four classes are nearly equal (about 1:1:1:1), so the dihybrid made four gamete types in equal numbers and the genes assort independently. $\chi^2 = \frac{(98-100)^2 + (103-100)^2 + (100-100)^2 + (99-100)^2}{100} = \frac{4 + 9 + 0 + 1}{100} = 0.14$, far below $7.815$.

**Problem 5: Recombination frequency.** A test cross produces 1200 offspring, of which 180 are recombinant. What is the map distance?

*Solution:* $RF = \frac{180}{1200} \times 100\% = 15\%$, so the genes are 15 map units (15 cM) apart.

**Problem 6: Phase determination.** A test cross of a dihybrid $AaBb$ with $aabb$ gives $Ab = 445$, $aB = 455$, $AB = 50$, $ab = 50$. What was the phase of the dihybrid, and what is the RF?

*Solution:* The most numerous classes ($Ab$ and $aB$) are parental, so the dihybrid had $Ab / aB$ (repulsion). $RF = \frac{50 + 50}{1000} \times 100\% = 10\%$.

**Problem 7: One heterozygous, one homozygous gene.** An unknown plant with dominant phenotypes for both genes is crossed with $rryy$. The offspring are $\frac{1}{2}$ round yellow and $\frac{1}{2}$ wrinkled yellow. What is the unknown genotype?

*Solution:* All offspring are yellow, so the unknown is $YY$. Shape segregates 1:1, so it is $Rr$. The unknown parent is $RrYY$.

**Problem 8: Inferring a dihybrid's gametes.** A test cross yields four classes in the ratio 1:1:1:1. How many different gamete types does the unknown parent produce, and what is its genotype at both genes?

*Solution:* Four gamete types in equal frequency means the parent is heterozygous at both genes ($AaBb$) with independent assortment.

**Problem 9: Selfing vs. test crossing.** A pea plant of unknown genotype is selfed and gives 12 dominant offspring. A second unknown plant is test crossed and gives 12 dominant offspring. Which result gives greater confidence that the parent is homozygous?

*Solution:* For selfing, $\left(\frac{3}{4}\right)^{12} = 0.032$. For the test cross, $\left(\frac{1}{2}\right)^{12} = 0.00024$. The test cross result provides stronger confidence.

**Problem 10: Sex-linked test cross.** A female of unknown genotype for an X-linked recessive trait (normal phenotype) is crossed with an affected male ($X^cY$). All 10 sons are normal. What is the likely genotype of the female?

*Solution:* Likely $X^CX^C$, because a carrier ($X^CX^c$) would give each son a $\frac{1}{2}$ chance of being affected, so 10 normal sons by chance has probability $\left(\frac{1}{2}\right)^{10} \approx 0.001$.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "A test cross always uses a heterozygous tester." | The tester is **homozygous recessive**, because it contributes only recessive alleles and so cannot obscure the unknown parent's gametes. |
| "All-dominant offspring prove the unknown parent is homozygous." | They make it likely, but a heterozygote can produce an all-dominant sample by chance, with probability $\left(\frac{1}{2}\right)^n$. |
| "A single recessive offspring could be a fluke, and the unknown could still be $PP$." | A recessive offspring is $pp$, so it received $p$ from the unknown parent, which therefore carries $p$ (assuming no mutation or error). |
| "A test cross is the same as a backcross." | A backcross uses a parent or its genetic equivalent as the partner; a test cross requires a homozygous recessive tester. They overlap only in certain cases. |
| "The test cross tests the tester." | The tester genotype is known; the cross reveals the genotype of the unknown parent. |
| "A 1:1:1:1 dihybrid test cross proves the genes are on different chromosomes." | It shows independent assortment in that cross; genes far apart on the same chromosome give the same result. |
| "The recombinant classes are the largest ones when genes are linked." | The parental classes are largest; the recombinants are the smaller classes. |
| "A recombination frequency of 60% is possible in a test cross." | The maximum observable RF is 50%. |
| "Test crosses can be done in humans." | They cannot, for ethical and practical reasons; pedigrees and molecular tests are used instead. |
| "Test crosses are needed to find the genotype of any individual." | They are not needed for recessive phenotypes (genotype is known) or for incomplete or codominant traits, where heterozygotes are visible. |

---

### Comprehension Checkpoints

Try each question before reading the answers.

1. Why must the tester in a test cross be homozygous recessive?
2. A test cross gives some recessive offspring. What do you conclude about the unknown parent, and why is no statistics required for this conclusion?
3. Why is a test cross more efficient than self-fertilization for identifying a heterozygote in a plant species?
4. In a dihybrid test cross, what does it mean when the two parental classes are much larger than the two recombinant classes?
5. How does the number of offspring affect confidence in an all-dominant result?

**Answers:**

1. A homozygous recessive produces only recessive gametes, so each offspring's phenotype depends only on the gamete received from the unknown parent.
2. The unknown parent is heterozygous, because a recessive offspring must have received a recessive allele from it. No statistics are needed because a single recessive offspring is definitive (assuming no mutation, mislabeling, or phenotype error).
3. With a heterozygote, the probability of an all-dominant sample is $\left(\frac{1}{2}\right)^n$ for the test cross versus $\left(\frac{3}{4}\right)^n$ for selfing, which falls much more slowly, so the test cross needs fewer offspring.
4. The genes are linked, and the smaller classes are recombinants produced by crossing over between them.
5. The probability that a heterozygote gives an all-dominant sample is $\left(\frac{1}{2}\right)^n$, so confidence in a homozygous call increases as $n$ grows.

---

### Conclusion

A test cross crosses an individual of dominant phenotype and unknown genotype with a homozygous recessive tester, so that offspring phenotypes directly reflect the gametes of the unknown parent. In the monohybrid case, any recessive offspring prove the unknown parent is heterozygous, whereas all-dominant offspring support a homozygous genotype with confidence that depends on sample size, following $\left(\frac{1}{2}\right)^n$. In the dihybrid case, a 1:1:1:1 ratio indicates independent assortment, and two large parental classes with two small recombinant classes indicate linkage, with the recombination frequency providing a map distance in centimorgans. Three-point test crosses extend the method to gene ordering and interference. The method is limited by sample size, tester availability, viability, penetrance, and the 50% ceiling on observable recombination, and it is replaced by pedigree and molecular methods in humans.

---

**Next Steps**

- Law of Segregation and Law of Independent Assortment
- Monohybrid and dihybrid crosses
- Backcrosses and reciprocal crosses
- Linkage, recombination frequency, and genetic mapping
- Three-point crosses, interference, and coefficient of coincidence
- Chi-square analysis in genetics
- Pedigree analysis and risk calculation
- Sex-linked inheritance
- Molecular genotyping methods (PCR, RFLP, sequencing)