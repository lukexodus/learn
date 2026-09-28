## Test Crosses and Backcrosses


### Overview

A **test cross** is a mating between an individual of **unknown genotype** but **dominant phenotype** and a **homozygous recessive** individual. Because the homozygous recessive parent contributes only recessive alleles, the phenotypes of the progeny directly reveal the gametes produced by the tested individual. A **backcross** is a more general term for the mating of a hybrid (typically an F₁ or a later-generation individual) to **one of its parents** or to an individual genetically identical to a parental type. When the backcross is to the homozygous recessive parent, it is also a test cross; every test cross of an F₁ hybrid to its recessive parent is therefore a backcross, but not every backcross is a test cross.

**Key Points**

- The test cross exploits the fact that the recessive tester gives only *a* (or *ab*, *abc*, and so on) gametes, so **progeny phenotypes mirror the gametes of the tested parent**.
- Monohybrid test cross results: **all dominant** (tested parent *AA*) or **1 : 1** (tested parent *Aa*).
- Dihybrid test cross results: **1 : 1 : 1 : 1** for unlinked genes; **unequal parental and recombinant classes** for linked genes, giving the **recombination frequency**.
- Backcrossing to a **dominant homozygous parent** (*AA*) cannot distinguish genotypes phenotypically, but is useful in breeding for **introgression** of a trait into an elite background.
- Test crosses are used to **determine genotype**, **verify gamete ratios**, **detect linkage**, **estimate map distances**, **confirm homozygosity**, and **assess carrier status** in experimental and breeding contexts.
- Statistical evaluation uses **chi-square**, and small samples limit the certainty of genotype assignment.

---

### Terminology

| Term | Definition |
| --- | --- |
| **Test cross** | Cross of an individual of unknown genotype (dominant phenotype) with a homozygous recessive (**tester**) |
| **Tester (tester strain)** | Homozygous recessive individual used for the test cross; contributes only recessive alleles |
| **Backcross** | Cross of a hybrid (for example, F₁) to one of its parents or to a genotype equivalent to a parent |
| **Recurrent parent** | The parent to which hybrid progeny are repeatedly backcrossed in a breeding program |
| **Donor (nonrecurrent) parent** | The parent that supplies the trait (allele) to be introgressed |
| **Reciprocal cross** | Cross repeated with the sexes of the parents reversed |
| **Parental (nonrecombinant) class** | Progeny with allele combinations present in the gametes the tested parent inherited |
| **Recombinant class** | Progeny with new allele combinations produced by crossing over (linked genes) or independent assortment |
| **Recombination frequency (RF)** | Proportion of recombinant progeny among all progeny |
| **Coupling (cis)** | Dominant alleles of two genes on the same homolog (*AB/ab*) |
| **Repulsion (trans)** | Dominant allele of one gene and recessive of the other on the same homolog (*Ab/aB*) |
| **Progeny test** | Analysis of the offspring of an individual to infer its genotype (a test cross is a form of progeny test) |

---

### Principle of the Test Cross

Consider a tall pea plant of unknown genotype (*T_*). The candidates are *TT* and *Tt*. Cross it to a dwarf plant (*tt*), which produces only *t* gametes.

```mermaid
flowchart TD
    A[Individual with dominant phenotype, genotype unknown: TT or Tt] --> B[Cross with homozygous recessive tester tt]
    B --> C{Progeny phenotypes}
    C -->|all dominant| D[Unknown parent is TT: produced only T gametes]
    C -->|about 1 dominant : 1 recessive| E[Unknown parent is Tt: produced T and t gametes equally]
    C -->|some recessive but far from 1:1| F[Consider linkage, lethality, incomplete penetrance, or distortion]
```

| Unknown genotype | Gametes produced | Tester gametes | Progeny genotypes | Progeny phenotypes |
| --- | --- | --- | --- | --- |
| *TT* | All *T* | All *t* | All *Tt* | All tall |
| *Tt* | 1/2 *T*, 1/2 *t* | All *t* | 1/2 *Tt*, 1/2 *tt* | 1/2 tall : 1/2 dwarf |

**Why the tester is a homozygous recessive**

- A recessive tester **cannot mask** any allele from the tested parent: each progeny's phenotype is determined entirely by the allele the tested parent contributed.
- Progeny phenotypic ratios therefore equal the tested parent's **gamete ratios**.
- The recessive homozygote's genotype is known from its phenotype alone, so there is no ambiguity about the tester.

**Interpreting the result**

A single recessive offspring in the progeny proves that the tested parent is heterozygous, since a *TT* parent cannot produce *tt* progeny (barring mutation or contamination). In contrast, the absence of recessive progeny only makes homozygosity more probable as the number of progeny increases; it does not prove it.

---

### Monohybrid Test Cross

#### Expected Results and Statistical Confidence

If the tested parent is *Aa*, each progeny has a probability of 1/2 of being *aa* (recessive phenotype).

**Probability that a heterozygote is misclassified as a homozygote**

If all $n$ progeny show the dominant phenotype, the probability of this outcome under the hypothesis that the parent is *Aa* is:

$$P = \left(\tfrac{1}{2}\right)^{n}$$

**Example**

A tall plant is test crossed and yields 5 tall progeny and no dwarf progeny. The probability of observing 5 tall progeny from a heterozygote:

$$P = \left(\tfrac{1}{2}\right)^{5} = \tfrac{1}{32} \approx 0.031$$

**Output**

About a 3% chance of the tall parent being heterozygous and still giving no dwarfs. The parent is probably *TT*, though not with complete certainty. Reducing the misclassification probability below 1% requires $n \geq 7$ progeny (since $(1/2)^7 = 0.0078$), and below 0.1% requires $n \geq 10$.

**Sample size required for a chosen confidence level**

To be $(1-\alpha)$ confident that a parent showing no recessive progeny is homozygous:

$$n \geq \frac{\ln \alpha}{\ln (1/2)} = \frac{\ln \alpha}{-0.693}$$

| Confidence (1 − α) | Minimum number of all-dominant progeny |
| --- | --- |
| 90% | 4 (since $(1/2)^4 = 0.0625$; strictly, 4 gives about 94%) |
| 95% | 5 |
| 99% | 7 |
| 99.9% | 10 |

**Example: Applying a chi-square test**

A test cross yields 52 tall and 48 dwarf progeny (N = 100). Hypothesis: 1 : 1.

$$\chi^{2} = \frac{(52-50)^{2}}{50} + \frac{(48-50)^{2}}{50} = 0.08 + 0.08 = 0.16$$

**Output**

With 1 degree of freedom, $\chi^2 = 0.16$ (critical value 3.84 at $p = 0.05$; $p \approx 0.69$). The data fit 1 : 1, consistent with the tested parent being *Tt*.

#### Testing Species Where Progeny Numbers Are Limited (Human and Livestock Contexts)

In organisms with few offspring per mating, a **single test cross** rarely gives conclusive results. Common strategies include:

| Strategy | Description |
| --- | --- |
| Repeated matings | Pool progeny across several matings to the same tester |
| Multiple testers | Use several tester individuals to increase progeny number |
| Progeny of multiple generations | Combine information from relatives (pedigree analysis) |
| Molecular testing | Direct genotyping (PCR, sequencing, restriction analysis) to replace or supplement phenotypic test crosses |

Human geneticists cannot perform designed test crosses; equivalent information is obtained by **pedigree analysis** and, today, by **DNA-based genotyping**.

---

### Dihybrid Test Cross

#### Unlinked Genes

Cross the dihybrid *AaBb* with the double recessive tester *aabb*.

| Gamete from *AaBb* | Progeny | Class | Expected frequency |
| --- | --- | --- | --- |
| *AB* | *AaBb* | Dominant for both | 1/4 |
| *Ab* | *Aabb* | Dominant *A*, recessive *b* | 1/4 |
| *aB* | *aaBb* | Recessive *a*, dominant *B* | 1/4 |
| *ab* | *aabb* | Recessive for both | 1/4 |

The **1 : 1 : 1 : 1** ratio shows that the dihybrid produces four gamete types in equal proportions, which is the operational demonstration of **independent assortment**.

**Example**

Test cross of an *RrYy* pea plant with *rryy*: progeny 26 round yellow, 24 round green, 27 wrinkled yellow, 23 wrinkled green (N = 100). Expected: 25 each.

$$\chi^{2} = \frac{(26-25)^2 + (24-25)^2 + (27-25)^2 + (23-25)^2}{25} = \frac{1 + 1 + 4 + 4}{25} = 0.40$$

**Output**

With 3 degrees of freedom, $\chi^2 = 0.40$ (critical value 7.815; $p \approx 0.94$). The data fit the 1 : 1 : 1 : 1 ratio, consistent with independent assortment. The recombination frequency is (24 + 27)/100 = 51%, close to the 50% expected for unlinked genes.

#### Linked Genes

For genes on the same chromosome, the dihybrid produces **parental** gametes more often than **recombinant** gametes.

**Recombination frequency**

$$RF = \frac{\text{recombinant progeny}}{\text{total progeny}} \times 100\%$$

| Gene relationship | RF | Test cross outcome |
| --- | --- | --- |
| Unlinked | 50% | 1 : 1 : 1 : 1 |
| Tightly linked | Near 0% | Almost all parental types |
| Loosely linked | 0 to 50% | Parental types more frequent than recombinant types |

One **map unit (centimorgan, cM)** corresponds to 1% recombination (a useful approximation for short distances; multiple crossovers cause underestimation of long distances).

**Example: Linked genes in coupling**

An *AaBb* individual (from *AABB* × *aabb*, so the genotype is *AB/ab*) is test crossed with *ab/ab*. Progeny (N = 1,000): 420 *AaBb*, 410 *aabb*, 85 *Aabb*, 85 *aaBb*.

- Parental classes: *AaBb* + *aabb* = 830 (the most numerous classes and the ones containing the alleles in the arrangement inherited from the parents).
- Recombinant classes: *Aabb* + *aaBb* = 170.

$$RF = \frac{170}{1000} \times 100\% = 17\%$$

**Output**

The genes are linked, about 17 cM apart, with the dominant alleles in coupling (*AB/ab*). The parental classes are the two largest classes, and the two recombinant classes are approximately equal to each other.

**Example: Linked genes in repulsion**

If the *AaBb* individual arose from *AAbb* × *aaBB* (genotype *Ab/aB*), the parental classes become *Aabb* and *aaBb*, and the recombinant classes are *AaBb* and *aabb*. The same numbers (420, 410, 85, 85) would then instruct that the *AaBb* and *aabb* classes are the largest and **the recombinant classes are the largest ones only if RF > 50%, which is impossible for a true linkage; therefore the assignment must be checked against the known origin of the dihybrid.** The parental classes are always those containing the chromosome combinations the tested parent received.

**Output**

Determining which classes are parental requires knowing the **phase** (coupling or repulsion) of the tested parent. When the phase is unknown, the two most frequent classes are assumed to be parental (RF < 50%), and the phase is deduced from them.

#### Testing Whether Observed Data Deviate from Independent Assortment

Under independent assortment (RF = 0.5), the four classes are equal, and the **chi-square** test for a 1 : 1 : 1 : 1 fit has 3 degrees of freedom. A more powerful, focused test of linkage uses the **recombinant vs. parental** comparison (1 : 1, df = 1):

$$\chi^{2}_{\text{link}} = \frac{(P - R)^{2}}{P + R}$$

where $P$ is the number of parental progeny and $R$ the number of recombinants.

**Example**

Using the previous data (P = 830, R = 170):

$$\chi^{2}_{\text{link}} = \frac{(830 - 170)^{2}}{1000} = \frac{435{,}600}{1000} = 435.6$$

**Output**

With 1 degree of freedom, $\chi^2 = 435.6$ far exceeds 3.84 ($p < 10^{-90}$), so independent assortment is rejected and the genes are linked.

#### Trihybrid Test Cross (Three-Point Cross)

A test cross of a triple heterozygote (*ABC/abc* in coupling, or another phase) to *abc/abc* yields **eight** progeny classes, from which the **gene order**, **map distances**, and **interference** can be determined.

| Class type | Description |
| --- | --- |
| **Parental** | Two most frequent classes (no crossover) |
| **Single crossover (SCO) between genes 1 and 2** | Two classes of intermediate frequency |
| **Single crossover (SCO) between genes 2 and 3** | Two classes of intermediate frequency |
| **Double crossover (DCO)** | Two rarest classes |

**Determining gene order**: the **middle gene** is the one whose alleles switch relative to the parental arrangement in the double-crossover classes.

**Example**

A test cross of a trihybrid *+++/abc* (coupling) gives (N = 1,000):

| Progeny | Count | Class |
| --- | --- | --- |
| + + + | 380 | Parental |
| a b c | 370 | Parental |
| + b c | 55 | SCO (region 1) |
| a + + | 50 | SCO (region 1) |
| + + c | 60 | SCO (region 2) |
| a b + | 65 | SCO (region 2) |
| + b + | 10 | DCO |
| a + c | 10 | DCO |

Comparing the double crossover classes with the parental classes shows that the allele that changes position is *b* (from *abc* to *+b+*... versus parental *+++*): the gene at the middle is the one that is switched, so the order is determined from the double-crossover class.

- Distance between the first and second gene (region 1): (55 + 50 + 10 + 10)/1000 = 12.5 cM.
- Distance between the second and third gene (region 2): (60 + 65 + 10 + 10)/1000 = 14.5 cM.

**Coefficient of coincidence (CoC)** and **interference (I)**:

$$CoC = \frac{\text{observed DCO frequency}}{\text{expected DCO frequency}} = \frac{20/1000}{0.125 \times 0.145} = \frac{0.020}{0.018125} = 1.10, \qquad I = 1 - CoC = -0.10$$

**Output**

The double-crossover frequency is 2.0%, slightly higher than the 1.8% expected if crossovers occur independently (negative interference of about −0.10 in this made-up example). In most real data, DCO are observed less often than expected (positive interference, $0 < I \leq 1$). [Inference: the numbers here are illustrative and were chosen for arithmetic, not taken from an experiment; the middle-gene assignment should be checked by comparing DCO classes with parental classes in real data.]

---

### Backcross

#### Definition and Types

| Backcross type | Description | Typical use |
| --- | --- | --- |
| **Backcross to the recessive parent** | F₁ (*Aa*) × *aa* | Equivalent to a test cross; verifies gamete ratios |
| **Backcross to the dominant parent** | F₁ (*Aa*) × *AA* | All progeny show the dominant phenotype (1 *AA* : 1 *Aa*); phenotype does not reveal genotype |
| **Repeated backcrossing (backcross breeding)** | F₁ backcrossed to the recurrent parent for several generations | Introgression of a desirable allele into an elite line |

**Results of F₁ backcrosses (complete dominance)**

| Cross | Progeny genotypes | Progeny phenotypes |
| --- | --- | --- |
| F₁ (*Aa*) × *aa* (recessive parent) | 1/2 *Aa* : 1/2 *aa* | 1 dominant : 1 recessive |
| F₁ (*Aa*) × *AA* (dominant parent) | 1/2 *AA* : 1/2 *Aa* | All dominant |

#### Backcross Breeding (Introgression)

Backcrossing is the main method for transferring a single desirable gene (for example, disease resistance) from a **donor** parent into an otherwise superior **recurrent** parent while recovering the recurrent parent's genetic background.

```mermaid
flowchart TD
    A[Donor parent: carries target allele, poor background] --> C[F1 = donor x recurrent]
    B[Recurrent parent: elite background, lacks target allele] --> C
    C --> D[BC1: F1 x recurrent parent; select carriers of target allele]
    D --> E[BC2: selected BC1 x recurrent parent; select carriers]
    E --> F[BC3 to BC6: repeat backcrossing and selection]
    F --> G[Self-pollinate selected plants to fix target allele in homozygous state]
    G --> H[Near-isogenic line: recurrent background plus the introgressed allele]
```

**Proportion of the recurrent parent genome recovered**

At each backcross generation, the expected proportion of donor genome in the progeny is halved (ignoring linkage drag and selection):

$$\text{Expected recurrent parent genome fraction after } n \text{ backcrosses} = 1 - \left(\tfrac{1}{2}\right)^{n+1}$$

where $n$ = number of backcrosses to the recurrent parent (F₁ = generation 0, BC₁ has $n = 1$).

| Generation | Expected recurrent parent genome | Expected donor genome |
| --- | --- | --- |
| F₁ | 50% | 50% |
| BC₁ | 75% | 25% |
| BC₂ | 87.5% | 12.5% |
| BC₃ | 93.75% | 6.25% |
| BC₄ | 96.875% | 3.125% |
| BC₅ | 98.44% | 1.56% |
| BC₆ | 99.22% | 0.78% |

**Output**

After six backcrosses, the genome is expected to be about 99.2% recurrent parent, with the exception of the region around the selected gene, where a segment of donor DNA remains (**linkage drag**).

**Linkage drag**: the donor chromosome segment flanking the target gene is retained because recombination near the selected locus is infrequent. The expected length of the donor segment surrounding the target gene after $t$ backcross generations is approximately:

$$L \approx \frac{100}{t} \text{ cM (for the segment on each side, roughly, under simplifying assumptions)}$$

[Inference: this is a commonly quoted approximation. Exact values depend on the crossover distribution, chromosome position, and the selection scheme.]

**Additional considerations in backcross breeding**

| Consideration | Explanation |
| --- | --- |
| **Dominant target allele** | Easily tracked phenotypically; every backcross generation, select plants showing the trait (all heterozygous *Aa*) |
| **Recessive target allele** | Cannot be seen in heterozygotes; requires **selfing (or a test cross)** between backcrosses to reveal carriers, or a **linked molecular marker** |
| **Marker-assisted backcrossing (MABC)** | **Foreground selection** for the target gene and **background selection** with genome-wide markers to speed recovery of the recurrent genome (often within 2 to 3 backcrosses) |
| **Near-isogenic lines (NILs)** | Lines that differ essentially only in the introgressed region; used to study the effect of a single locus |
| **Speed breeding, doubled haploids** | Reduce generation time and fix homozygosity quickly |
| **Animal breeding** | Backcrossing used to introduce alleles into inbred mouse strains (congenic strains; typically 10 or more backcross generations to reach about 99.9% background) |

**Example: Backcross breeding of a recessive trait**

A recessive disease-resistance allele (*r*) from a donor is to be introgressed into an elite susceptible line (*RR*).

1. Cross donor (*rr*) × elite (*RR*) → F₁ (*Rr*, all susceptible phenotype).
2. Backcross F₁ × elite (*RR*) → BC₁: 1/2 *RR* : 1/2 *Rr*, all susceptible in phenotype.
3. Identify *Rr* plants by a **molecular marker** for *r*, or by selfing each BC₁ plant and scoring progeny for resistant (*rr*) segregants.
4. Backcross the confirmed *Rr* plants to the elite line and repeat for several generations.
5. Self a final BC generation to produce *rr* plants (1/4 of the selfed progeny).

**Output**

The final *rr* lines carry resistance in a nearly elite genetic background.

**Example: Using the backcross to demonstrate segregation (Mendel)**

Mendel backcrossed F₁ hybrids to the recessive parent and observed the predicted 1 : 1 ratio, supporting the claim that hybrids produce two kinds of gametes in equal numbers. In one class of experiments, he backcrossed F₁ hybrids (round yellow) to the double recessive parent and obtained approximately equal numbers of the four phenotypic classes, supporting independent assortment.

---

### Testcross vs. Backcross vs. Progeny Test: Comparison

| Feature | Test cross | Backcross | Selfing (F₂/F₃ progeny test) |
| --- | --- | --- | --- |
| Mating | Unknown × homozygous recessive | Hybrid × one parent | Individual self-fertilized |
| Purpose | Determine genotype and gamete ratios | Verify gametes; introgress traits; map genes | Determine genotype in self-fertile species |
| Tester | Always homozygous recessive | Either parent (dominant or recessive genotype) | Not applicable |
| Distinguishes *AA* from *Aa* phenotypically | Yes | Only if backcrossed to the recessive parent | Yes (3 : 1 vs. all dominant) |
| Applicable to organisms that cannot self | Yes | Yes | No |
| Diagnostic ratio (monohybrid) | All dominant vs. 1 : 1 | 1 : 1 (to recessive) or all dominant (to dominant) | All dominant vs. 3 : 1 |
| Number of progeny classes for a dihybrid | 4 (1 : 1 : 1 : 1 if unlinked) | 4 (if to double recessive) or fewer (if to dominant) | 4 (9 : 3 : 3 : 1 if unlinked) |

**Relationships**

- Every test cross to the homozygous recessive is a backcross **if** the recessive homozygote is a parent of the hybrid; a test cross of a non-hybrid (an unknown-genotype plant from a wild population) is not a backcross.
- A backcross to the dominant parent is not a test cross.

---

### Advantages, Limitations, and Practical Considerations

| Aspect | Details |
| --- | --- |
| **Advantages** | Direct, unambiguous readout of gamete types; simple; works in species that cannot self-fertilize; extends to multiple genes; foundation of linkage mapping |
| **Limitations** | Requires a homozygous recessive tester (with a distinguishable phenotype); requires enough progeny; long generation times or few offspring per mating limit power (large mammals, trees); some recessive homozygotes are lethal or infertile |
| **Common sources of error** | Contamination or accidental self-pollination; misclassification of phenotypes; **incomplete penetrance** (genotype does not always yield phenotype); **variable expressivity**; **differential viability** of genotype classes; small progeny numbers; **sex-specific recombination differences** |
| **Deviations from 1 : 1** | Lethality, gametic selection, **meiotic drive/segregation distortion**, **cytoplasmic effects**, **imprinting**, or **nondisjunction** |
| **Reciprocal test crosses** | Using the unknown as male vs. female can reveal sex-specific recombination rates, gametic selection, or maternal effects |

**Considering sex-specific factors**

In many organisms, the sex of the tested parent matters. In *Drosophila*, **males show no crossing over**, so a test cross using a heterozygous male gives only parental classes, whereas a heterozygous female gives recombinants at the map-unit frequency. In humans, female maps are on average longer than male maps [Inference: the size of the difference varies between chromosomes and studies]. In plants, pollen may show gametophytic selection that distorts observed ratios.

---

### Extensions: Sex-Linked, Cytoplasmic, and Non-Mendelian Test Crosses

| Situation | Test cross design and interpretation |
| --- | --- |
| **X-linked genes (XX female, XY male)** | Testing a heterozygous female (*X^A X^a*) with a recessive male (*X^a Y*) gives 1/4 each of dominant females, recessive females, dominant males, recessive males (1 : 1 : 1 : 1 across sexes); reciprocal crosses give different results than autosomal genes |
| **Homogametic vs. heterogametic sex** | ZW systems (birds, some insects) reverse the roles of the sexes |
| **Cytoplasmic (organelle) inheritance** | Reciprocal crosses differ; progeny resemble the maternal parent (usually); not addressed by nuclear test cross ratios |
| **Incomplete dominance or codominance** | Heterozygote is phenotypically distinct, so a test cross is unnecessary for genotype identification, but may be used to confirm gamete ratios |
| **Epistasis** | Test cross ratios are altered (for example, 1 : 1 : 2 rather than 1 : 1 : 1 : 1 when one gene masks another); the tester must be recessive at both genes |
| **Polyploids** | Gamete types and ratios depend on chromosome vs. chromatid segregation; test crosses require modified expectations |

**Example: X-linked test cross in *Drosophila***

A red-eyed heterozygous female (*X^W X^w*) is crossed to a white-eyed male (*X^w Y*).

| Progeny | Fraction |
| --- | --- |
| Red-eyed females (*X^W X^w*) | 1/4 |
| White-eyed females (*X^w X^w*) | 1/4 |
| Red-eyed males (*X^W Y*) | 1/4 |
| White-eyed males (*X^w Y*) | 1/4 |

**Output**

A 1 : 1 : 1 : 1 ratio across sex and phenotype. Half of the females and half of the males are white-eyed, confirming that the mother is heterozygous, and males are informative for the maternal X gametes directly because they are hemizygous.

**Example: Test cross with epistasis**

In Labrador retrievers (*B* black, *b* brown; *E* allows pigment, *ee* yellow), test crossing a black dog of genotype *BbEe* with a yellow, brown-type tester *bbee* gives:

| Progeny | Genotype | Phenotype | Fraction |
| --- | --- | --- | --- |
| Black | *BbEe* | Black | 1/4 |
| Brown | *bbEe* | Brown | 1/4 |
| Yellow | *Bbee* and *bbee* | Yellow | 1/2 |

**Output**

The ratio is 1 black : 1 brown : 2 yellow, a modified form of 1 : 1 : 1 : 1, showing the effect of recessive epistasis.

---

### Molecular Era: Test Crosses and Genotyping

| Approach | Role relative to test crosses |
| --- | --- |
| **PCR-based genotyping** (allele-specific PCR, RFLP, SNP assays, KASP) | Identifies heterozygotes directly, replacing many phenotypic test crosses |
| **DNA sequencing / genotyping arrays** | Genome-wide readout of parental alleles in progeny; detects recombination events in backcross progeny |
| **Linkage mapping populations** | **Backcross (BC)**, **F₂**, **recombinant inbred lines (RILs)**, and **doubled haploids (DH)** populations are used to construct genetic maps; the backcross is especially convenient because each individual's gametic contribution can be scored directly |
| **QTL mapping** | Backcross and other experimental crosses used to locate quantitative trait loci |
| **Congenic strains** in mice | Produced by repeated backcrossing (usually more than 10 generations) with marker-assisted selection (speed congenics) |
| **Gene editing (CRISPR/Cas9) validation** | Founder animals or plants are outcrossed or backcrossed to test germline transmission and segregation of edited alleles |
| **Carrier testing in humans and animals** | DNA testing replaces breeding-based test crosses |

**Advantages of a backcross mapping population**: recombinant gametes come from only one parent (the F₁), and the recessive tester contributes nothing informative, so **each progeny directly displays the gamete** it received from the F₁; the map calculation is straightforward (RF from the fraction of recombinants).

---

### Worked Problems

#### Problem 1: Monohybrid Test Cross

A black guinea pig (*B_*) is test crossed to a white guinea pig (*bb*). The litters total 9 black and 8 white.

1. White is recessive, so the tester is *bb* and gives only *b* gametes.
2. The presence of white offspring (*bb*) requires a *b* allele from the black parent, so it is *Bb*.
3. Expected ratio: 1 : 1 (8.5 each).

$$\chi^{2} = \frac{(9 - 8.5)^2}{8.5} + \frac{(8 - 8.5)^2}{8.5} = 0.0294 + 0.0294 = 0.059$$

**Output**

With 1 degree of freedom, $\chi^2 = 0.059$ ($p \approx 0.81$), consistent with 1 : 1. The black parent is *Bb*.

#### Problem 2: Dihybrid Test Cross Interpretation

A tall, round-seeded pea plant (*T_R_*) is test crossed to a dwarf, wrinkled plant (*ttrr*). The progeny: 51 tall round, 48 tall wrinkled, 52 dwarf round, 49 dwarf wrinkled (N = 200). What is the genotype of the tested plant?

- All four phenotypic classes are present in about equal numbers (1 : 1 : 1 : 1), so the plant produced four gamete types (*TR*, *Tr*, *tR*, *tr*) equally, and the genes assort independently.
- Genotype: *TtRr*.

$$\chi^{2} = \frac{(51-50)^2 + (48-50)^2 + (52-50)^2 + (49-50)^2}{50} = \frac{1 + 4 + 4 + 1}{50} = 0.20$$

**Output**

With 3 degrees of freedom, $\chi^2 = 0.20$ ($p \approx 0.98$): the data fit 1 : 1 : 1 : 1. The recombinant frequency is (48 + 52)/200 = 50%.

#### Problem 3: Distinguishing Genotypes from Different Test Cross Results

A test cross of a plant with genotype *A_B_* to *aabb* gives 50% *A_B_* and 50% *aabb*. What is the genotype and the linkage relationship?

- Only two phenotypic classes appear (parental types) and no recombinants.
- The plant is a dihybrid with completely linked genes in coupling (*AB/ab*), and RF ≈ 0.

**Output**

The 1 : 1 result with only parental classes indicates **complete linkage** (or, in *Drosophila* males, the absence of crossing over). With the tested parent a male *Drosophila*, this outcome is expected regardless of the actual distance between the genes.

#### Problem 4: Minimum Number of Progeny

How many progeny from a test cross must be examined so that a heterozygous parent would be detected (at least one recessive offspring) with 99% probability?

$$1 - \left(\tfrac{1}{2}\right)^{n} \geq 0.99 \;\Rightarrow\; n \geq \frac{\ln 0.01}{\ln 0.5} = 6.64$$

**Output**

At least 7 progeny are required. If the recessive class is absent among 7 or more progeny, the parent is homozygous with at least 99% confidence.

#### Problem 5: Backcross Genome Recovery

How many backcross generations to the recurrent parent are needed so that the expected donor genome falls below 1% (excluding the region around the target locus)?

$$\left(\tfrac{1}{2}\right)^{n+1} < 0.01 \;\Rightarrow\; n + 1 > \frac{\ln 0.01}{\ln 0.5} = 6.64 \;\Rightarrow\; n \geq 6$$

**Output**

Six backcross generations (BC₆) reduce the expected donor genome to about 0.78%. Marker-assisted background selection can reach this level in about 2 to 3 generations.

#### Problem 6: Mapping from a Backcross

A backcross of an *AaBb* F₁ (from *AABB* × *aabb*) to *aabb* yields: 310 *AaBb*, 305 *aabb*, 95 *Aabb*, 90 *aaBb*. Calculate the RF and interpret.

- Recombinants: 95 + 90 = 185; total = 800.

$$RF = \frac{185}{800} \times 100\% = 23.1\%$$

**Output**

The genes are linked, approximately 23 cM apart. The F₁ genotype is *AB/ab* (coupling), confirmed by the fact that the two largest classes (*AaBb*, *aabb*) are the parental combinations.

#### Problem 7: Deducing Order in a Three-Point Test Cross (Conceptual)

In a test cross of a trihybrid, the two rarest progeny classes (double crossovers) differ from the parental class of the same phase only in the allele of one gene. That gene is the **middle** gene. To use this rule:

1. Identify the two most frequent classes (parental).
2. Identify the two least frequent classes (double crossovers).
3. Compare a DCO class to its nearest parental class; the one locus whose allele is swapped is the middle locus.

**Output**

With parental *A B C* and *a b c* and DCO classes *A b C* and *a B c*, the gene *B* is in the middle (order *A B C*).

---

### Strategy for Choosing and Interpreting Crosses

```mermaid
flowchart TD
    A[Goal] --> B{Determine genotype of a dominant-phenotype individual?}
    B -->|yes| C[Test cross to homozygous recessive tester]
    C --> D{Progeny}
    D -->|all dominant| E[Likely homozygous; confirm with more progeny]
    D -->|1:1| F[Heterozygous]
    A --> G{Measure linkage or map distance?}
    G -->|yes| H[Dihybrid or trihybrid test cross or backcross to recessive parent]
    H --> I[Count parental and recombinant classes, compute RF]
    A --> J{Transfer a trait into an elite line?}
    J -->|yes| K[Backcross breeding to recurrent parent with foreground and background selection]
    A --> L{Self-fertile species and genotype needed?}
    L -->|yes| M[Selfing and progeny test: 3:1 vs all dominant]
```

**Practical checklist**

1. Confirm that the tester is truly homozygous recessive for **every** gene of interest.
2. Ensure clean crosses (isolation to prevent stray pollination; verified paternity).
3. Score all progeny, including those that die early if possible (to detect lethality).
4. Count enough progeny for statistical power.
5. Use chi-square (df = classes − 1) for ratio tests; use the parental-vs-recombinant test for linkage.
6. Determine linkage phase before assigning parental and recombinant classes.
7. Consider sex-specific recombination and other complications.
8. For breeding programs, plan the number of backcross generations, selection scheme, and marker use in advance.

---

### Common Errors and Misconceptions

| Misconception | Correction |
| --- | --- |
| "A test cross is any cross used for testing a hypothesis." | It is specifically a cross to a **homozygous recessive** to reveal the genotype/gametes of the other parent |
| "A backcross and a test cross are identical." | A backcross is a cross of a hybrid to a parent; it is a test cross only if the parent is the homozygous recessive |
| "No recessive progeny proves the parent is homozygous." | It makes homozygosity **likely**, with confidence depending on progeny number: $P(\text{misclassification}) = (1/2)^n$ |
| "The two largest classes are always the parental classes." | True when linkage is real and RF < 50%; for unlinked genes all four classes are equal, and the notion of parental classes depends on the phase |
| "Backcrossing to the dominant parent reveals genotypes." | All progeny show the dominant phenotype; the cross does not distinguish *AA* from *Aa* phenotypically |
| "Recombinants prove linkage." | Recombinants also occur from independent assortment; linkage is indicated by RF **significantly below 50%** |
| "RF can exceed 50%." | Observed RF between two loci does not exceed 50%; if it seems to, the phase was probably assigned incorrectly |
| "Map units add perfectly over long distances." | Multiple crossovers cause underestimation; map functions (Haldane, Kosambi) correct for this |
| "Six backcrosses give a 100% recurrent genome." | About 99.2% on average; linkage drag near the selected locus persists |

**Map functions (for reference)**

$$\text{Haldane: } d = -\tfrac{1}{2}\ln(1 - 2r), \qquad \text{Kosambi: } d = \tfrac{1}{4}\ln\left(\frac{1 + 2r}{1 - 2r}\right)$$

where $r$ is the observed recombination fraction and $d$ is the map distance in Morgans. Haldane's function assumes no interference; Kosambi's allows for interference.

**Example**

For an observed RF of 30% ($r = 0.30$):

$$d_{\text{Haldane}} = -\tfrac{1}{2}\ln(1 - 0.60) = -\tfrac{1}{2}\ln(0.40) = 0.458 \text{ M} = 45.8 \text{ cM}$$

**Output**

The corrected map distance (45.8 cM by Haldane) exceeds the raw RF (30%), reflecting undetected double crossovers.

---

### Summary Table: Expected Test Cross Outcomes

| Situation | Tested parent genotype | Tester | Expected progeny phenotypes |
| --- | --- | --- | --- |
| Monohybrid, homozygous dominant | *AA* | *aa* | All dominant |
| Monohybrid, heterozygous | *Aa* | *aa* | 1 dominant : 1 recessive |
| Dihybrid, unlinked | *AaBb* | *aabb* | 1 : 1 : 1 : 1 |
| Dihybrid, partially linked (coupling) | *AB/ab* | *ab/ab* | Parental classes (*AB*, *ab*) more frequent than recombinant classes (*Ab*, *aB*) |
| Dihybrid, completely linked | *AB/ab* | *ab/ab* | 1 *AB* : 1 *ab* only |
| Dihybrid, one gene homozygous | *AaBB* | *aabb* | 1 : 1 (only *A* segregates) |
| Trihybrid, unlinked | *AaBbCc* | *aabbcc* | 1 : 1 : 1 : 1 : 1 : 1 : 1 : 1 |
| Trihybrid, linked | *ABC/abc* | *abc/abc* | 8 classes: 2 parental (highest), 4 single crossover (intermediate), 2 double crossover (lowest) |
| Epistatic (recessive) | *BbEe* | *bbee* | 1 : 1 : 2 |
| X-linked heterozygous female | *X^A X^a* | *X^a Y* | 1 : 1 : 1 : 1 across sex and phenotype |

---

**Conclusion**

The test cross and the backcross are complementary experimental tools of Mendelian and classical genetics. The test cross uses a homozygous recessive tester to convert the gametes of an unknown individual directly into countable progeny phenotypes, distinguishing homozygotes from heterozygotes (all-dominant vs. 1 : 1), verifying independent assortment (1 : 1 : 1 : 1), and exposing linkage as an excess of parental over recombinant classes, from which recombination frequencies and map distances are computed. The backcross, defined as the mating of a hybrid to one of its parents, includes the test cross as a special case and is also the basis of backcross breeding, in which repeated backcrossing to a recurrent parent with foreground and background selection transfers a target allele into an elite genetic background while recovering more than 99% of the recurrent genome after about six generations (fewer with markers). Correct interpretation demands attention to linkage phase, sample size, statistical testing, and biological complications (lethality, sex-specific recombination, epistasis, drive), and modern DNA genotyping now complements or replaces many phenotype-based test crosses while retaining the same conceptual logic.

---

### Related Topics

- Monohybrid and dihybrid crosses
- Law of segregation and law of independent assortment
- Linkage, recombination frequency, and genetic map construction
- Three-point test crosses, interference, and map functions
- Chi-square analysis and probability in genetics
- Backcross breeding, near-isogenic lines, and marker-assisted selection
- Congenic strains and speed congenics in mouse genetics
- Epistasis and modified test cross ratios
- Sex-linked inheritance and reciprocal crosses
- Segregation distortion and meiotic drive
- Recombinant inbred lines, doubled haploids, and QTL mapping populations
- Pedigree analysis and molecular genotyping for carrier detection