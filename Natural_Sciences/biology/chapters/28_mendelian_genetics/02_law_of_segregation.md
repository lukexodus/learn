## Law of Segregation


### Overview

The **Law of Segregation** (Mendel's first law) states that the two alleles a diploid organism carries for a given gene separate (segregate) from each other during the formation of gametes, so that each gamete receives only one allele of each gene. Fertilization then restores the diploid condition by the random union of gametes. The law was inferred by Gregor Mendel from his garden pea (*Pisum sativum*) crosses in the 1850s and 1860s, and it was explained mechanistically in the early twentieth century by the behavior of homologous chromosomes during meiosis.

**Key Points**

- Each individual carries **two copies (alleles)** of each autosomal gene, one inherited from each parent.
- During gamete formation, the two alleles **separate**, so every gamete carries **exactly one** allele per gene, and a heterozygote produces the two allele types in **equal (1 : 1) proportions**.
- **Random fertilization** combines gametes independently, giving predictable genotypic and phenotypic ratios in offspring.
- The law explains why a trait hidden in the F₁ generation can **reappear unchanged** in the F₂, refuting blending inheritance.
- Its physical basis is the **separation of homologous chromosomes at anaphase I of meiosis**.
- Its hallmark results are the **3 : 1 phenotypic** and **1 : 2 : 1 genotypic** ratios of a monohybrid F₂ (complete dominance) and the **1 : 1** ratio of a test cross.

---

### Historical Background

| Concept | Description |
| --- | --- |
| Blending inheritance (prevailing 19th-century view) | Offspring were thought to be intermediates whose parental traits were fused irreversibly |
| Mendel's observation | Recessive traits vanished in F₁ but **reappeared in about one quarter** of the F₂, unmodified |
| Mendel's inference | Hereditary "factors" are **discrete, particulate, and retain their identity** through generations; each individual carries two, and they separate in gametes |
| 1900 rediscovery | de Vries, Correns, and Tschermak independently confirm Mendel's results |
| 1902 to 1903 | Sutton and Boveri link Mendel's factors to chromosomes (**chromosome theory of inheritance**) |

Mendel did not use the terms *gene* or *allele* (introduced later by Johannsen and Bateson, respectively), nor did he know about meiosis.

---

### Statement of the Law and Its Components

#### The Four Conceptual Pillars

| Pillar | Modern statement |
| --- | --- |
| 1. Genes exist in alternative forms | A gene can have different versions, called **alleles** |
| 2. Diploid individuals carry two alleles per gene | One allele is inherited from each parent; the two may be identical (**homozygous**) or different (**heterozygous**) |
| 3. Alleles separate in gamete formation | Each gamete is **haploid** and receives one allele of each gene |
| 4. Gametes unite at random | The probability of a given genotype is the product of the probabilities of the gametes that form it |

A fifth, related principle often stated alongside segregation is **dominance**: in a heterozygote, one allele (dominant) may determine the phenotype and mask the other (recessive). Dominance is not a component of segregation itself; segregation also holds when dominance is incomplete or absent.

#### Essential Terminology

| Term | Definition |
| --- | --- |
| **Gene** | A heritable unit (a DNA sequence at a locus) that influences a trait |
| **Allele** | An alternative form of a gene |
| **Locus** | The physical position of a gene on a chromosome |
| **Genotype** | The allelic constitution of an individual for one or more genes |
| **Phenotype** | The observable trait resulting from genotype and environment |
| **Homozygous** | Two identical alleles at a locus (*AA* or *aa*) |
| **Heterozygous** | Two different alleles at a locus (*Aa*) |
| **Monohybrid cross** | A cross considering a single gene |
| **P, F₁, F₂** | Parental, first filial, and second filial generations |
| **Test cross** | A cross of an individual of unknown genotype to a homozygous recessive |
| **Reciprocal cross** | Same cross with the sexes of the parents reversed |

---

### Mendel's Experimental Evidence

#### The Monohybrid Cross (Tall × Dwarf Peas)

Using *T* for the tall allele and *t* for the dwarf allele:

```mermaid
flowchart TD
    A[P: TT tall x tt dwarf] --> B[Gametes: all T from one parent, all t from the other]
    B --> C[F1: all Tt, tall phenotype]
    C --> D[F1 self-pollinated: Tt x Tt]
    D --> E[Gametes from each F1: 1/2 T and 1/2 t]
    E --> F[F2 genotypes: 1/4 TT, 1/2 Tt, 1/4 tt]
    F --> G[F2 phenotypes: 3/4 tall, 1/4 dwarf]
```

| Generation | Genotype | Phenotype |
| --- | --- | --- |
| P | *TT* × *tt* | Tall × dwarf |
| F₁ | All *Tt* | All tall |
| F₂ | 1 *TT* : 2 *Tt* : 1 *tt* | 3 tall : 1 dwarf |

**Punnett square for the F₂**

|  | **T** | **t** |
| --- | --- | --- |
| **T** | TT | Tt |
| **t** | Tt | tt |

#### Mendel's Data for Seven Characters

| Character | Dominant : recessive in F₂ | Ratio |
| --- | --- | --- |
| Seed shape (round : wrinkled) | 5474 : 1850 | 2.96 : 1 |
| Seed color (yellow : green) | 6022 : 2001 | 3.01 : 1 |
| Flower color (purple : white) | 705 : 224 | 3.15 : 1 |
| Pod shape (inflated : constricted) | 882 : 299 | 2.95 : 1 |
| Pod color (green : yellow) | 428 : 152 | 2.82 : 1 |
| Flower position (axial : terminal) | 651 : 207 | 3.14 : 1 |
| Stem length (tall : dwarf) | 787 : 277 | 2.84 : 1 |

Each character gave approximately 3 : 1 in the F₂, and reciprocal crosses gave the same result, showing that neither parent contributes more to the outcome for these nuclear traits.

#### The F₃ Progeny Test (Revealing the 1 : 2 : 1 Genotypic Ratio)

Selfing individual F₂ plants revealed hidden genotypes:

| F₂ phenotype | Result of selfing | Genotype inferred |
| --- | --- | --- |
| Recessive | All offspring recessive | *tt* |
| Dominant (about 1/3 of dominants) | All offspring dominant | *TT* |
| Dominant (about 2/3 of dominants) | 3 : 1 segregation | *Tt* |

The dominant class was therefore a mixture of two genotypes in a **1 : 2 ratio**, giving the underlying **1 : 2 : 1** genotypic ratio for the whole F₂.

---

### Cytological Basis: Meiosis

Segregation is a direct consequence of **meiosis**, the two-division process that produces haploid gametes from a diploid germ cell. Alleles of a gene lie at the same locus on **homologous chromosomes** (one of maternal and one of paternal origin).

```mermaid
flowchart TD
    A[Diploid germ cell: Tt, chromosomes replicated in S phase] --> B[Prophase I: homologs pair, crossing over may occur]
    B --> C[Metaphase I: homologous pairs align at the equator]
    C --> D[Anaphase I: homologs separate to opposite poles - alleles T and t segregate]
    D --> E[Telophase I and cytokinesis: two haploid cells, each with replicated chromosomes]
    E --> F[Meiosis II: sister chromatids separate]
    F --> G[Four haploid gametes: two carry T, two carry t]
```

| Meiotic stage | Relevance to segregation |
| --- | --- |
| **S phase (before meiosis)** | Each chromosome is replicated; each homolog consists of two sister chromatids |
| **Prophase I** | Homologs pair (synapsis) and form bivalents; **crossing over** exchanges segments between non-sister chromatids |
| **Metaphase I** | Bivalents align at the metaphase plate; each homolog attaches to spindle fibers from opposite poles |
| **Anaphase I** | Homologous chromosomes are pulled to opposite poles, so the two alleles are **separated**; this is the physical event of segregation (first-division segregation) |
| **Meiosis II** | Sister chromatids separate, equivalent to mitosis of haploid cells |
| **Outcome** | Four haploid gametes; for a heterozygote *Tt*, two carry *T* and two carry *t* (a 1 : 1 ratio) |

**Crossing over and the timing of segregation**

When a crossover occurs between a gene and its centromere, the two alleles are on different sister chromatids of the same homolog after the exchange. In that case, alleles separate at **anaphase II** instead of anaphase I (**second-division segregation**). The allelic separation into a 1 : 1 gamete ratio still holds; only the meiotic division at which separation occurs differs. In fungi such as *Neurospora* and yeast, where all four products of a meiosis are retained in an ordered ascus or tetrad, first- vs. second-division segregation patterns can be observed directly and used to map genes relative to the centromere.

**Mitosis vs. meiosis (why segregation is specific to meiosis)**

| Feature | Mitosis | Meiosis |
| --- | --- | --- |
| Homologous chromosome pairing | No | Yes (prophase I) |
| Separation of homologs | No (each daughter gets both homologs) | Yes (anaphase I) |
| Daughter cell ploidy | Diploid (2n) | Haploid (n) |
| Genetic result | Identical daughter cells (barring mutation) | Genetically distinct gametes |

#### Evidence Supporting the Chromosomal Basis

| Evidence | Contribution |
| --- | --- |
| Sutton (1902) and Boveri (1902 to 1903), using grasshopper and sea urchin material | Parallel behavior of chromosomes and Mendelian factors |
| Carothers (1913) | Observed non-random orientation of unequal homologs in grasshopper meiosis |
| Morgan and colleagues (1910 onward), sex-linked white eye in *Drosophila* | Experimental link of a specific gene to a specific chromosome |
| Bridges (1913 to 1916), nondisjunction of the X chromosome | Departures from expected inheritance traced to abnormal chromosome segregation, confirming the chromosome theory |
| Creighton and McClintock (1931) | Cytological demonstration that genetic recombination corresponds to physical exchange between chromosomes in maize |

---

### Predicting Outcomes

#### Gamete Production

| Parental genotype | Gametes produced | Proportions |
| --- | --- | --- |
| *AA* | *A* | 100% |
| *aa* | *a* | 100% |
| *Aa* | *A* and *a* | 1/2 and 1/2 |

#### Standard Monohybrid Crosses

| Cross | Offspring genotypes | Offspring phenotypes (complete dominance) |
| --- | --- | --- |
| *AA* × *AA* | All *AA* | All dominant |
| *AA* × *Aa* | 1/2 *AA* : 1/2 *Aa* | All dominant |
| *AA* × *aa* | All *Aa* | All dominant |
| *Aa* × *Aa* | 1/4 *AA* : 1/2 *Aa* : 1/4 *aa* | 3 dominant : 1 recessive |
| *Aa* × *aa* (test cross) | 1/2 *Aa* : 1/2 *aa* | 1 dominant : 1 recessive |
| *aa* × *aa* | All *aa* | All recessive |

#### The Test Cross

To determine whether an individual with the dominant phenotype is *AA* or *Aa*, cross it with *aa*:

- *AA* × *aa*: all offspring show the dominant phenotype.
- *Aa* × *aa*: about half the offspring show the recessive phenotype (**1 : 1**), directly demonstrating that the heterozygote produces two gamete types in equal numbers.

**Example**

A tall pea plant of unknown genotype is test crossed with a dwarf plant, and the progeny consist of 48 tall and 52 dwarf plants.

**Output**

The 48 : 52 result is close to the 1 : 1 expectation for a heterozygous (*Tt*) parent. A chi-square test gives $\chi^2 = \dfrac{(48-50)^2}{50} + \dfrac{(52-50)^2}{50} = 0.16$ (1 degree of freedom; critical value 3.84 at the 0.05 level), so the data are consistent with 1 : 1 and the tall parent is inferred to be *Tt*. Had all 100 progeny been tall, the parent would be inferred to be *TT* (subject to sample size).

#### Probability Framework

Segregation and random fertilization mean that genotypes of offspring are predicted by multiplying gamete probabilities:

$$P(\text{genotype}) = P(\text{gamete from parent 1}) \times P(\text{gamete from parent 2})$$

For *Aa* × *Aa*:

$$P(AA) = \tfrac{1}{2} \times \tfrac{1}{2} = \tfrac{1}{4}, \qquad P(aa) = \tfrac{1}{2} \times \tfrac{1}{2} = \tfrac{1}{4}, \qquad P(Aa) = 2 \times \tfrac{1}{2} \times \tfrac{1}{2} = \tfrac{1}{2}$$

(The factor of 2 for the heterozygote reflects the two ways of obtaining *A* and *a*: *A* from the mother and *a* from the father, or vice versa.)

**Conditional probability among offspring with a known phenotype**

For an unaffected child of two carriers of an autosomal recessive allele:

$$P(Aa \mid \text{unaffected}) = \frac{P(Aa)}{P(AA) + P(Aa)} = \frac{1/2}{3/4} = \frac{2}{3}$$

**Binomial probability for family-size problems**

The probability of exactly $k$ offspring of a specified type among $n$ children, each with probability $p$:

$$P(k) = \binom{n}{k} p^{k} (1-p)^{n-k}$$

**Example**

Two carriers of a recessive disease allele (*Aa* × *Aa*) plan to have 3 children. The probability that exactly 2 are affected (*aa*; $p = 0.25$):

$$P = \binom{3}{2} (0.25)^{2} (0.75)^{1} = 3 \times 0.0625 \times 0.75 = 0.1406$$

**Output**

The probability is approximately 14%.

---

### Statistical Testing of Segregation Ratios

Observed counts rarely match expected ratios exactly because of random sampling. The **chi-square goodness-of-fit test** evaluates whether deviations are plausibly due to chance:

$$\chi^{2} = \sum \frac{(O - E)^{2}}{E}$$

Degrees of freedom = (number of phenotypic classes) − 1. A common threshold is $p < 0.05$ (critical value 3.84 for 1 degree of freedom, 5.99 for 2).

**Example: Mendel's seed shape data**

Observed 5474 round : 1850 wrinkled (total 7324). Expected for 3 : 1: round = 5493, wrinkled = 1831.

$$\chi^{2} = \frac{(5474 - 5493)^{2}}{5493} + \frac{(1850 - 1831)^{2}}{1831} = \frac{361}{5493} + \frac{361}{1831} = 0.0657 + 0.1972 = 0.263$$

**Output**

With 1 degree of freedom, $\chi^2 = 0.263$ corresponds to $p \approx 0.61$, well above 0.05, so the data fit the 3 : 1 hypothesis.

**Note on interpretation**: failing to reject the null hypothesis does not prove it; it indicates that the data are consistent with the expected ratio. Small samples have low power to detect departures.

---

### Molecular Basis of Segregation

At the molecular level, alleles are alternative DNA sequences at a locus (single nucleotide variants, insertions, deletions, and so on).

| Level | Description |
| --- | --- |
| DNA | Each homologous chromosome contains one long DNA molecule (replicated into two identical sister chromatids); alleles are sequence variants at the same position on the two homologs |
| Meiotic machinery | Homolog pairing, the **synaptonemal complex**, **chiasmata** (crossover sites physically holding homologs together), **cohesin** (**REC8** in meiosis) protecting sister-chromatid cohesion at centromeres in meiosis I, and **monopolar attachment** of sister kinetochores (regulated in part by **monopolin** in yeast and shugoshin protection of centromeric cohesion) |
| Anaphase I | Cleavage of arm cohesin by **separase** allows homologs to separate while centromeric cohesion is preserved until meiosis II |
| Result | Each gamete inherits one homolog and therefore one allele per locus |

**Molecular examples of recessive alleles (Mendel's pea traits)**

- *r* (wrinkled seed): loss-of-function insertion in the **starch-branching enzyme I (SBEI)** gene.
- *le* (dwarf stem): missense mutation in **gibberellin 3β-hydroxylase**, reducing bioactive GA₁.
- *i* (green cotyledon): loss of function in the **STAY-GREEN (SGR)** gene, impairing chlorophyll degradation.

In these cases, the recessive allele is typically a **loss-of-function** allele, and the heterozygote's single functional copy is sufficient to produce a normal phenotype (**haplosufficiency**).

---

### Segregation with Other Dominance Relationships

The law describes the behavior of alleles in gametes and holds regardless of dominance. The phenotypic ratio changes with the dominance relationship, but the underlying **1 : 2 : 1 genotypic ratio** for a monohybrid F₂ does not.

| Dominance type | Heterozygote phenotype | F₂ phenotypic ratio (*Aa* × *Aa*) | Example |
| --- | --- | --- | --- |
| Complete dominance | Same as the dominant homozygote | 3 : 1 | Mendel's peas |
| Incomplete dominance | Intermediate | 1 : 2 : 1 | Flower color in snapdragon (red, pink, white) |
| Codominance | Both alleles expressed | 1 : 2 : 1 | Human MN blood group; ABO (I^A and I^B) |

In incomplete dominance and codominance, the phenotypic ratio directly mirrors the genotypic ratio, which makes the segregation of alleles visible without a progeny test.

---

### Applications

#### Human Pedigree Analysis

| Inheritance pattern | Segregation-based expectations |
| --- | --- |
| **Autosomal recessive** (for example, cystic fibrosis, phenylketonuria, sickle cell disease) | Two unaffected carriers (*Aa*) have a 25% risk per child of an affected (*aa*) child; affected individuals often have unaffected parents; males and females are equally affected |
| **Autosomal dominant** (for example, Huntington disease, achondroplasia) | An affected heterozygote (*Aa*) × unaffected (*aa*) has a 50% risk per child; the trait appears in every generation |
| **Carrier probability** | An unaffected sibling of an affected individual with two unaffected parents has a 2/3 probability of being a carrier |

**Example: Carrier risk for a grandchild**

An individual whose sibling has an autosomal recessive disease (parents both unaffected carriers) has a 2/3 chance of being a carrier. If this person has a child with a non-carrier, the chance the child is a carrier is:

$$P = \tfrac{2}{3} \times \tfrac{1}{2} = \tfrac{1}{3}$$

**Output**

The child's carrier probability is 1/3 (and their probability of being affected is zero, since the partner is not a carrier, ignoring new mutations).

#### Other Applications

| Area | Use of segregation |
| --- | --- |
| Plant and animal breeding | Predicting the frequency of desired genotypes; selection of true-breeding lines; backcross breeding to introgress a trait |
| Genetic counseling | Recurrence risk calculations |
| Model organisms | Analyzing mutant phenotypes and complementation; mapping genes by segregation in crosses |
| Genomics | Linkage analysis and genome-wide association designs rely on the transmission of alleles from parents to offspring |
| Population genetics | Hardy-Weinberg equilibrium assumes Mendelian segregation and random union of gametes |

**Hardy-Weinberg link**

For a two-allele locus with allele frequencies $p$ and $q$ ($p + q = 1$), random mating and Mendelian segregation give genotype frequencies:

$$p^{2} + 2pq + q^{2} = 1$$



---

### Exceptions and Extensions (Departures from Mendelian Segregation Ratios)

Deviations from expected ratios do not invalidate the law's core principle but reveal additional biology.

| Phenomenon | Effect on ratios | Explanation |
| --- | --- | --- |
| **Lethal alleles** (for example, yellow coat *A^Y* in mice) | 2 : 1 instead of 3 : 1 | Homozygous class dies (embryonic lethality); the 1 : 2 : 1 genotype ratio at fertilization holds |
| **Incomplete penetrance / variable expressivity** | Fewer affected than expected | Genotype does not always produce the phenotype |
| **Meiotic drive / segregation distorters** (for example, *t* haplotype in mouse; *Segregation Distorter* in *Drosophila*; spore killers in fungi) | Gametes from a heterozygote are **not** produced 1 : 1; one allele is transmitted more often than 50% | Selfish genetic elements sabotage gametes carrying the alternative allele or bias meiotic products in their favor |
| **Gametic selection or differential viability** | Skewed ratios | Gametes or zygotes with certain alleles are less competitive |
| **Nondisjunction** | Gametes with extra or missing chromosomes (aneuploidy) | Failure of homologs (meiosis I) or sister chromatids (meiosis II) to separate; Bridges' evidence for the chromosome theory; human trisomy 21 is a common example |
| **Sex linkage** | Different ratios in males and females | Genes on sex chromosomes; hemizygous males |
| **Genomic imprinting** | Expression depends on parent of origin | Epigenetic marks; the alleles still segregate |
| **Uniparental inheritance (organelle genes)** | Non-Mendelian, usually maternal | Mitochondria and chloroplasts are not partitioned by meiotic homolog segregation |
| **Gene conversion** | Slight deviations (for example, 5 : 3 asci in fungi) | Mismatch repair of heteroduplex DNA during recombination biases allele outcomes |
| **Polygenic / multifactorial traits** | Continuous distributions | Many segregating genes plus environment (each still segregates as Mendel described) |
| **Linkage** | Affects assortment of *different* genes, not segregation of a single gene's alleles | Separate topic (independent assortment) |

**Example: Lethal allele**

Mating two yellow mice (*A^Y a*) yields, at fertilization, 1 *A^Y A^Y* : 2 *A^Y a* : 1 *aa*. Because *A^Y A^Y* embryos die, live offspring are 2 yellow : 1 non-yellow.

**Output**

The observed 2 : 1 ratio is consistent with normal segregation followed by loss of one genotypic class, and litters are correspondingly about 25% smaller than in crosses not producing lethal homozygotes.

---

### Segregation vs. Independent Assortment

| Feature | Law of segregation | Law of independent assortment |
| --- | --- | --- |
| Concerns | The two alleles of **one** gene | Alleles of **two or more** genes |
| Statement | Alleles separate; each gamete gets one | Alleles of different genes assort independently |
| Cytological basis | Homolog separation, anaphase I | Random orientation of different homologous pairs, metaphase I |
| Typical ratio | 3 : 1 (monohybrid F₂), 1 : 1 (test cross) | 9 : 3 : 3 : 1 (dihybrid F₂), 1 : 1 : 1 : 1 (dihybrid test cross) |
| Exceptions | Meiotic drive, nondisjunction | Linkage |

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Dominant alleles are more common or 'stronger'." | Dominance describes phenotype in heterozygotes; allele frequency is independent (for example, polydactyly is dominant but rare) |
| "A 3 : 1 ratio will appear in every family of four." | Ratios describe expected proportions across many offspring; each offspring is an independent event |
| "Segregation always occurs at anaphase I." | Alleles separate at anaphase I only if no crossover occurred between the gene and centromere; otherwise at anaphase II |
| "Alleles blend in heterozygotes." | Alleles remain discrete; incomplete dominance is a phenotype effect, and alleles segregate unchanged in the next generation |
| "Each gamete receives the maternal or paternal genome as a whole." | Recombination and independent assortment generate mixed gametes |
| "The law applies only to plants." | It applies to sexually reproducing diploid organisms in general, including humans |
| "The law applies to all genes." | Applies to nuclear autosomal genes; organelle genes and sex-linked genes follow modified rules |

---

### Practice Problem Framework

```mermaid
flowchart TD
    A[Read the problem: identify trait, phenotypes, and cross] --> B[Assign allele symbols and deduce dominance]
    B --> C[Determine parental genotypes from phenotypes or progeny ratios]
    C --> D[List gametes each parent produces: 1 allele per gamete]
    D --> E[Combine gametes with Punnett square or probability rules]
    E --> F[Convert genotype results into phenotype ratios]
    F --> G[Compare with observed data using chi-square if counts are given]
    G --> H[If poor fit: consider lethality, incomplete dominance, sex linkage, or linkage]
```

**Worked example**

In guinea pigs, black coat (*B*) is dominant to white (*b*). A black female is mated with a white male, and their litters over time total 11 black and 9 white offspring. What is the female's genotype?

1. White is recessive, so the male is *bb* and produces only *b* gametes.
2. The presence of white offspring (*bb*) requires that the female contributed a *b* allele, so she is heterozygous (*Bb*).
3. The expected test cross ratio is 1 : 1 (10 : 10 among 20 offspring).

$$\chi^{2} = \frac{(11-10)^{2}}{10} + \frac{(9-10)^{2}}{10} = 0.2$$

**Output**

With 1 degree of freedom, $\chi^2 = 0.2$ ($p \approx 0.65$) is consistent with a 1 : 1 ratio, supporting the *Bb* genotype for the female.

---

**Conclusion**

The Law of Segregation states that the two alleles of each gene separate during gamete formation, so each gamete carries one allele, and random fertilization reconstitutes the diploid state in offspring. It arose from Mendel's quantitative analysis of pea crosses, in which recessive traits masked in the F₁ reappeared in a 3 : 1 ratio in the F₂, and it is explained by the separation of homologous chromosomes in meiosis. The law underlies test crosses, pedigree analysis, genetic counseling, breeding, and population genetics. Apparent departures (lethal alleles, meiotic drive, nondisjunction, and non-nuclear inheritance) refine rather than replace the principle, and they illustrate the interplay between Mendelian transmission and other biological processes.

---

### Related Topics

- Law of independent assortment and dihybrid crosses
- Meiosis: stages, crossing over, and chromosome behavior
- Test cross and backcross analysis
- Dominance relationships: incomplete dominance and codominance
- Chi-square analysis and probability rules in genetics
- Pedigree analysis and genetic counseling
- Chromosome theory of inheritance and its experimental confirmation
- Nondisjunction, aneuploidy, and chromosomal disorders
- Meiotic drive and segregation distortion
- Sex-linked inheritance and non-Mendelian inheritance
- Hardy-Weinberg equilibrium and population genetics
- Gene mapping using segregation data (tetrad analysis)