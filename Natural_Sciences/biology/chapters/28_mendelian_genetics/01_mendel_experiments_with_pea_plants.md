## Mendel Experiments with Pea Plants


### Overview

Gregor Johann Mendel (1822 to 1884), an Augustinian friar working at the monastery in Brno (Brünn, then part of the Austrian Empire; now Czech Republic), carried out systematic hybridization experiments on the garden pea (*Pisum sativum*) between roughly 1856 and 1863. He presented the results in 1865 to the Natural History Society of Brünn and published them in 1866 as *Versuche über Pflanzen-Hybriden* ("Experiments on Plant Hybridization"). His work established the quantitative, statistical approach to inheritance and the foundational principles now known as **Mendelian genetics**. The work was largely ignored until it was independently rediscovered in 1900 by Hugo de Vries, Carl Correns, and Erich von Tschermak.

**Key Points**

- Mendel's central insight was that inheritance is **particulate**: traits are determined by discrete units (now called **genes**, with variant forms called **alleles**) that retain their identity across generations, rather than blending.
- His success depended on **experimental design**: a suitable organism, carefully chosen discrete traits, pure-breeding parental lines, controlled crosses, large sample sizes, and quantitative analysis of ratios.
- The experiments yielded the **Law of Segregation**, the **Law of Independent Assortment**, and the concept of **dominance**, all of which are explained today by the behavior of chromosomes in meiosis.

---

### Historical and Scientific Context

| Prevailing idea (19th century) | Limitation |
| --- | --- |
| **Blending inheritance** (offspring are intermediates of the parents; parental traits are fused like mixed fluids) | Cannot explain the reappearance of parental traits in later generations, or why variation is not lost |
| Pangenesis (Darwin's hypothesis: particles, "gemmules," from body cells collect in gametes) | Not supported experimentally |
| Hybridization studies by earlier breeders (for example, Kölreuter, Gärtner, Knight) | Descriptive; typically examined whole organisms rather than single traits and did not count offspring classes systematically |

Mendel's contribution was to analyze **individual, clearly contrasting characters** separately and to **count** progeny in each class across generations.

---

### Why the Garden Pea?

| Feature | Advantage for genetic analysis |
| --- | --- |
| **Many distinct varieties** available with clearly contrasting, discrete traits | Allowed selection of characters with two easily distinguished alternative forms |
| **Self-fertilization is the natural mode** (flowers are self-pollinating; the keel petals enclose the stamens and carpel) | Produces **true-breeding (pure-line)** strains after repeated self-pollination |
| **Cross-pollination is easy to perform** | Stamens (anthers) can be removed from an immature flower (**emasculation**), and pollen from another plant applied to the stigma with a brush |
| **Short generation time and many seeds per plant** | Large numbers of offspring in a reasonably short time, giving statistical power |
| **Easy to grow; small size** | Practical for a monastery garden |
| **Fertile hybrids** | Hybrids between varieties produce viable offspring, permitting multiple generations of analysis |
| **Traits are largely determined by single genes on separate loci or unlinked positions** | Produced clean, interpretable ratios (a partly fortunate circumstance, as discussed below) |

---

### Experimental Design

#### Establishing Pure-Breeding Lines

Before crossing, Mendel spent about two years verifying that his parental varieties bred true: when self-pollinated, each variety consistently produced offspring identical for the trait of interest. He selected **22 varieties** initially and focused on **seven characters**, each with two alternative forms.

#### The Seven Characters

| Character | Dominant form | Recessive form | Approximate F₂ ratio observed (dominant : recessive) |
| --- | --- | --- | --- |
| Seed shape | Round | Wrinkled | 5474 : 1850 (2.96 : 1) |
| Seed color (cotyledon) | Yellow | Green | 6022 : 2001 (3.01 : 1) |
| Seed coat (and flower) color | Gray/colored (purple flowers) | White (white flowers) | 705 : 224 (3.15 : 1) |
| Pod shape | Inflated (full) | Constricted (wrinkled) | 882 : 299 (2.95 : 1) |
| Pod color (unripe) | Green | Yellow | 428 : 152 (2.82 : 1) |
| Flower position | Axial (along the stem) | Terminal (at the tip) | 651 : 207 (3.14 : 1) |
| Stem length | Tall (about 6 to 7 ft) | Dwarf (about 0.75 to 1.5 ft) | 787 : 277 (2.84 : 1) |

These are the values reported in Mendel's 1866 paper. Individual textbook tables may round or present them slightly differently.

#### Crossing Procedure

```mermaid
flowchart TD
    A[Select two pure-breeding parental lines differing in one trait] --> B[Emasculate flowers of one parent before anthers mature]
    B --> C[Transfer pollen from the other parent to the stigma]
    C --> D[Cover flowers to prevent stray pollination]
    D --> E[Collect seeds: F1 generation]
    E --> F[Grow F1 plants; record phenotype]
    F --> G[Allow F1 to self-pollinate]
    G --> H[Collect seeds: F2 generation]
    H --> I[Count and classify F2 phenotypes]
    I --> J[Self F2 plants to test genotypes in F3 and later generations]
```

**Terminology**

| Term | Meaning |
| --- | --- |
| **P** (parental) generation | The original pure-breeding parents |
| **F₁** (first filial) generation | Offspring of the P cross |
| **F₂** (second filial) generation | Offspring from selfing (or crossing) F₁ individuals |
| **Reciprocal cross** | The same two lines crossed with the sexes reversed (for example, tall ♀ × dwarf ♂ vs. dwarf ♀ × tall ♂) |
| **Monohybrid cross** | A cross tracking one character |
| **Dihybrid cross** | A cross tracking two characters simultaneously |
| **Test cross** | Cross of an individual of unknown genotype with a homozygous recessive |

Mendel also used **reciprocal crosses** and found that the result did not depend on which parent contributed the pollen or the ovule. This indicated that both parents contribute equally to the hereditary material, and that the inheritance is not maternally biased (for these nuclear traits).

---

### Monohybrid Crosses and the Principle of Dominance

#### Results

**P cross**: Pure-breeding tall × pure-breeding dwarf.

- **F₁**: All plants were **tall**. The dwarf trait disappeared; there was no intermediate (blending) form.
- **F₂** (F₁ selfed): About **3/4 tall and 1/4 dwarf**, a ratio of roughly **3 : 1**. The "lost" dwarf trait **reappeared unchanged** in one quarter of F₂ plants.

Mendel called the trait that appeared in the F₁ **dominant** and the hidden one **recessive**. The consistent recurrence of the 3 : 1 ratio across all seven characters, and in reciprocal crosses, pointed to a general underlying mechanism.

#### The F₂ Genotypic Analysis (F₃ Test)

Mendel selfed individual F₂ plants to determine what each carried:

| F₂ phenotype | Result of selfing | Interpretation |
| --- | --- | --- |
| Recessive (dwarf) plants | All offspring dwarf (true-breeding) | Carry two recessive factors |
| Dominant (tall) plants (about 1/3 of dominant class) | All offspring tall (true-breeding) | Carry two dominant factors |
| Dominant (tall) plants (about 2/3 of dominant class) | Offspring segregate about 3 tall : 1 dwarf | Carry one dominant and one recessive factor (hybrids like the F₁) |

Thus, the **phenotypic** 3 : 1 ratio in F₂ conceals a **genotypic** ratio of **1 : 2 : 1**.

$$\text{F}_2 \text{ genotypes: } \tfrac{1}{4}\,TT : \tfrac{2}{4}\,Tt : \tfrac{1}{4}\,tt \quad \Rightarrow \quad \text{phenotypes: } \tfrac{3}{4}\text{ tall} : \tfrac{1}{4}\text{ dwarf}$$

Mendel's data for seed color (yellow vs. green): among 519 yellow F₂ plants tested, about 166 bred true and 353 segregated (approximately 1 : 2.1), close to the expected 1 : 2.

#### Modern Interpretation with the Punnett Square

Using modern notation (*T* = tall allele, *t* = dwarf allele):

|  | **T** (from Tt parent) | **t** (from Tt parent) |
| --- | --- | --- |
| **T** | TT (tall) | Tt (tall) |
| **t** | Tt (tall) | tt (dwarf) |

**Example**

Cross two heterozygous (F₁) plants, *Tt* × *Tt*. The predicted F₂ genotype frequencies are 25% *TT*, 50% *Tt*, 25% *tt*. In a sample of 1,000 F₂ plants:

$$\text{Expected tall} = 1000 \times \tfrac{3}{4} = 750, \qquad \text{Expected dwarf} = 1000 \times \tfrac{1}{4} = 250$$

**Output**

Expected: 750 tall and 250 dwarf. Actual results will deviate from these values by chance (sampling error), typically by a few percent of the sample.

#### Mendel's Four Hypotheses (Reconstructed in Modern Terms)

| Hypothesis | Modern statement |
| --- | --- |
| 1. Alternative forms of a hereditary "factor" determine each trait | Genes exist in alternative versions, **alleles** |
| 2. Each individual carries two factors for each trait, one from each parent | Diploid organisms have **two alleles** per gene, one inherited from each parent |
| 3. When two different factors are present, one (dominant) may mask the other (recessive) | **Dominance** determines the phenotype of a heterozygote |
| 4. The two factors **separate (segregate)** during gamete formation, so each gamete carries only one factor | **Law of Segregation**: gametes are haploid, carrying one allele of each gene |

---

### The Law of Segregation

**Statement**: The two alleles of a gene separate from each other during gamete formation, so that each gamete receives only one allele, and fertilization restores the diploid pair by random union of gametes.

**Cytological basis**: alleles are located on **homologous chromosomes**; the homologs separate during **anaphase I of meiosis**. (This chromosomal explanation was formulated in the early 1900s by Sutton and Boveri, the **chromosome theory of inheritance**, and later confirmed experimentally by Morgan and colleagues.)

```mermaid
flowchart TD
    A[Heterozygous parent Tt] --> B[Meiosis: homologs separate at anaphase I]
    B --> C[Gamete carrying T: 50 percent]
    B --> D[Gamete carrying t: 50 percent]
    C --> E[Random fertilization]
    D --> E
    E --> F[TT: 25 percent]
    E --> G[Tt: 50 percent]
    E --> H[tt: 25 percent]
```

#### The Test Cross

To determine whether a dominant-phenotype individual is homozygous (*TT*) or heterozygous (*Tt*), cross it with a homozygous recessive (*tt*):

| Unknown genotype | Cross | Offspring |
| --- | --- | --- |
| *TT* | *TT* × *tt* | 100% *Tt* (all tall) |
| *Tt* | *Tt* × *tt* | 50% *Tt* (tall) : 50% *tt* (dwarf), a **1 : 1** ratio |

Mendel used the backcross of F₁ hybrids to the recessive parent to confirm the predicted 1 : 1 ratio, which supported the equal production of two gamete types by the hybrid.

---

### Dihybrid Crosses and the Law of Independent Assortment

#### Experiment

Mendel crossed pure-breeding plants differing in two characters: seed shape (round *R* vs. wrinkled *r*) and seed color (yellow *Y* vs. green *y*).

- **P**: round, yellow (*RRYY*) × wrinkled, green (*rryy*)
- **F₁**: all round, yellow (*RrYy*), showing that round and yellow are dominant.
- **F₂** (F₁ selfed): four phenotypic classes.

| F₂ phenotype | Mendel's observed count | Expected ratio (9:3:3:1) | Expected count (of 556) |
| --- | --- | --- | --- |
| Round, yellow | 315 | 9/16 | 312.75 |
| Round, green | 108 | 3/16 | 104.25 |
| Wrinkled, yellow | 101 | 3/16 | 104.25 |
| Wrinkled, green | 32 | 1/16 | 34.75 |
| **Total** | **556** | 16/16 | 556 |

The observed ratio approximates **9 : 3 : 3 : 1**. Importantly, two **new combinations** of characters (round green, wrinkled yellow) not present in the parents appeared, indicating that the two characters are inherited **independently**.

#### Statement of the Law

**Law of Independent Assortment**: alleles of different genes assort independently of one another during gamete formation, so that the inheritance of one trait does not affect the inheritance of another.

**Gamete formation by an *RrYy* F₁ plant**: four types of gametes in equal proportions:

$$\tfrac{1}{4}\,RY : \tfrac{1}{4}\,Ry : \tfrac{1}{4}\,rY : \tfrac{1}{4}\,ry$$

#### Punnett Square for the Dihybrid F₂

|  | **RY** | **Ry** | **rY** | **ry** |
| --- | --- | --- | --- | --- |
| **RY** | RRYY | RRYy | RrYY | RrYy |
| **Ry** | RRYy | RRyy | RrYy | Rryy |
| **rY** | RrYY | RrYy | rrYY | rrYy |
| **ry** | RrYy | Rryy | rrYy | rryy |

Genotype counts: 9 (round, yellow: *R_Y_*), 3 (round, green: *R_yy*), 3 (wrinkled, yellow: *rrY_*), 1 (wrinkled, green: *rryy*).

#### The Product Rule and Multiplication of Independent Probabilities

Independence means the dihybrid ratio is the product of two monohybrid ratios:

$$P(\text{round and yellow}) = \tfrac{3}{4} \times \tfrac{3}{4} = \tfrac{9}{16}$$



$$P(\text{round and green}) = \tfrac{3}{4} \times \tfrac{1}{4} = \tfrac{3}{16}$$



$$P(\text{wrinkled and green}) = \tfrac{1}{4} \times \tfrac{1}{4} = \tfrac{1}{16}$$

The **forked-line (branch) method** applies the same rule, and is far more efficient than a Punnett square for crosses involving three or more genes.

**Example: Trihybrid**

A cross between two *AaBbCc* individuals (three independently assorting genes, complete dominance): the probability of an offspring showing all three dominant phenotypes is:

$$P = \left(\tfrac{3}{4}\right)^{3} = \tfrac{27}{64} \approx 0.42$$

The probability of the triple-recessive *aabbcc* is:

$$P = \left(\tfrac{1}{4}\right)^{3} = \tfrac{1}{64} \approx 0.016$$

The number of possible gamete types from an individual heterozygous for $n$ independently assorting genes is $2^{n}$, and the number of genotypes in the F₂ is $3^{n}$.

#### Cytological Basis

Independent assortment reflects the random orientation of different homologous chromosome pairs at **metaphase I**, so that maternal and paternal chromosomes are distributed independently of one another into gametes. It applies to genes on **different chromosomes** or genes **far apart on the same chromosome** (where crossing over frequently separates them).

**Important limitation**: genes located close together on the same chromosome are **linked** and do not assort independently. Mendel's chosen traits showed independent assortment, and this is sometimes noted as fortunate. Of the pea's 7 chromosome pairs (2n = 14), the seven traits are located on different chromosomes or, in some cases, sufficiently far apart on the same chromosome that linkage is not readily detected (for example, genes for seed color (*I*), and flower color (*A*) and other traits map to particular linkage groups; some traits are on the same chromosome but distant). [Inference: the exact chromosomal positions and the historical claim that Mendel was fortunate to avoid strong linkage are discussed in the literature, and detailed interpretations vary between sources.]

---

### Molecular Identities of Mendel's Genes

Several of Mendel's genes have since been characterized at the molecular level.

| Trait (Mendel's locus) | Molecular basis (as reported in the literature) |
| --- | --- |
| **Seed shape** (round vs. wrinkled; *R*/*r*) | The *r* allele is a loss-of-function mutation of the **starch-branching enzyme SBEI** (a 0.8-kb insertion caused by a transposon-like element in the *SBEI* gene). Wrinkled seeds have reduced amylopectin and starch, accumulate more sugar, absorb more water, and shrink upon drying (Bhattacharyya et al., 1990) |
| **Seed color** (yellow vs. green; *I*/*i*) | The recessive allele disrupts the **STAY-GREEN (SGR)** gene, which encodes a protein involved in chlorophyll degradation; the green cotyledon retains chlorophyll (identified in 2007) |
| **Stem length** (tall vs. dwarf; *Le*/*le*) | The *le* allele is a missense mutation in a **gibberellin 3β-hydroxylase** gene (*PsGA3ox1*), reducing conversion of inactive GA₂₀ to bioactive GA₁ (Lester et al., 1997; Martin et al., 1997) |
| **Flower color** (purple vs. white; *A*/*a*) | Involves a **bHLH transcription factor** regulating anthocyanin biosynthesis (Hellens et al., 2010) |
| Other traits (pod shape/color, flower position) | Mapped and in several cases characterized; details are available in the plant genetics literature (for example, *fasciata*-type genes for flower position, and *CLE* peptide/receptor pathways or chloroplast-related genes for pod color) [Inference: specific gene identifications for some loci remain less definitively established or vary by report; consult primary literature] |

**Notable illustrative example: the round/wrinkled locus**

The round vs. wrinkled trait is a classic case where a single gene's product influences several **phenotype levels**: the wrinkled seeds show a **recessive** phenotype at the whole-seed (macroscopic) level, but at the level of the starch grain, the heterozygote is intermediate, and at the level of enzyme activity, the heterozygote shows about half the activity. This demonstrates that "dominance" depends on the **level of phenotypic examination**, not just on the gene itself.

---

### Dominance: Nuances Beyond Mendel's Cases

| Pattern | Description | Example |
| --- | --- | --- |
| **Complete dominance** | Heterozygote is phenotypically identical to the dominant homozygote | Mendel's seven traits |
| **Incomplete dominance** | Heterozygote is intermediate | Snapdragon flower color (red × white → pink) |
| **Codominance** | Both alleles are fully expressed in the heterozygote | Human ABO blood group (I^A and I^B) |
| Molecular basis of recessive alleles | Typically **loss-of-function** alleles; a single functional copy is often sufficient (haplosufficiency) | Wrinkled (*SBEI*), dwarf (*GA3ox1*) |

Dominance is a property of the **relationship between alleles** and their phenotypes, not an intrinsic property of an allele or a measure of its frequency in the population.

---

### Statistical Analysis of Mendel's Data

#### Expected vs. Observed: The Chi-Square Test

Modern analysis of segregation data uses the **chi-square ($\chi^2$) goodness-of-fit test**:

$$\chi^{2} = \sum \frac{(O - E)^{2}}{E}$$

where $O$ is the observed count and $E$ is the expected count under the null hypothesis. Degrees of freedom equal the number of phenotypic classes minus 1.

**Example**

Apply the test to Mendel's dihybrid F₂ data (556 seeds; expected 9 : 3 : 3 : 1):

| Class | O | E | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Round, yellow | 315 | 312.75 | 0.0162 |
| Round, green | 108 | 104.25 | 0.1349 |
| Wrinkled, yellow | 101 | 104.25 | 0.1013 |
| Wrinkled, green | 32 | 34.75 | 0.2176 |

$$\chi^{2} \approx 0.0162 + 0.1349 + 0.1013 + 0.2176 = 0.470$$

Degrees of freedom = 4 − 1 = 3.

**Output**

$\chi^2 \approx 0.47$ with 3 degrees of freedom gives a p-value of about 0.93, so the data are entirely consistent with a 9 : 3 : 3 : 1 ratio. The critical value at the 0.05 significance level for 3 degrees of freedom is 7.815; the calculated value is far below it, so the null hypothesis is not rejected.

#### The "Too Good to Be True" Controversy

In 1936, the statistician and geneticist **Ronald A. Fisher** reanalyzed Mendel's data and concluded that the cumulative fit to expected ratios was **unusually close** (a combined $\chi^2$ p-value very near 1, meaning that the observed deviations were smaller than would typically arise by chance).

| Proposed explanations | Comment |
| --- | --- |
| Unconscious bias in classifying ambiguous seeds or in stopping counting | A commonly proposed explanation |
| Assistants or others adjusting counts | Speculative; no direct evidence |
| Experimental design effects (for example, test of predicted ratios in F₃ generations where 2 : 1 ratios were expected) | Fisher noted that some of the segregation tests in progeny were not adequately powered and had unusually close agreement |
| Selective reporting or data grouping | Debated |
| Fisher's own assumptions or misreadings of Mendel's design | Later authors (for example, Franklin et al., 2008, *Ending the Mendel-Fisher Controversy*) argue that Fisher's critique had methodological issues and that Mendel's data are not evidence of fraud |

The consensus view is that the **principles Mendel proposed are correct and reproducible**, that his data are not in serious doubt as evidence of the underlying mechanism, and that any statistical over-fit likely reflects subtle procedural factors rather than deliberate fabrication. [Inference: the precise reasons for the close fit remain debated; conclusions vary between historians and statisticians.]

---

### Rediscovery and Legacy

| Year | Event |
| --- | --- |
| 1865 to 1866 | Mendel's paper presented and published; received little attention |
| 1900 | Independent rediscovery by de Vries, Correns, and Tschermak |
| 1902 to 1903 | Sutton and Boveri propose the chromosome theory of inheritance |
| 1902 | Garrod links Mendelian inheritance to a human disease (alkaptonuria) |
| 1905 to 1909 | Bateson coins "genetics" (1905/1906) and "allele" (as "allelomorph"); Johannsen introduces "gene," "genotype," and "phenotype" (1909) |
| 1910s | Morgan's *Drosophila* work confirms chromosomal basis and reveals linkage and crossing over |
| 1944 to 1953 | Avery, MacLeod, and McCarty; Hershey and Chase; Watson and Crick establish DNA as the genetic material and its structure |

**Why the work was initially overlooked** [Inference: the following are frequently proposed explanations, not established facts]:

- The statistical, quantitative approach was unfamiliar to contemporary biologists.
- The paper was published in a local society journal, though it was distributed to many libraries.
- The cytological basis (meiosis, chromosomes) was not yet understood.
- Mendel's later work on *Hieracium* (hawkweed), which reproduces partly by apomixis, gave results that did not fit his laws and discouraged him.

---

### Extensions and Related Concepts

| Concept | Relationship to Mendel's work |
| --- | --- |
| **Linkage and recombination** | Exceptions to independent assortment for genes on the same chromosome |
| **Multiple alleles** | More than two alleles in a population (for example, ABO blood groups), though any individual carries at most two |
| **Epistasis** | One gene masks or modifies the phenotype produced by another, altering dihybrid ratios (for example, 9 : 3 : 4, 9 : 7, 12 : 3 : 1, 15 : 1) |
| **Pleiotropy** | A single gene affects multiple phenotypic traits |
| **Polygenic and quantitative inheritance** | Continuous traits determined by many genes and environment; reconciled with Mendelian principles by Fisher, Wright, and Haldane |
| **Incomplete penetrance and variable expressivity** | Genotype does not always predict phenotype exactly |
| **Sex-linked inheritance** | Genes on sex chromosomes give non-Mendelian-appearing reciprocal cross patterns |
| **Non-nuclear (cytoplasmic) inheritance** | Mitochondrial and chloroplast genes show uniparental (often maternal) inheritance |
| **Non-Mendelian phenomena** | Genomic imprinting, epigenetic inheritance, meiotic drive, and gene conversion |

**Human application: pedigree analysis**

Mendel's rules underlie the analysis of pedigrees for autosomal dominant, autosomal recessive, and X-linked conditions. For two heterozygous carriers of an autosomal recessive disease allele (*Aa* × *Aa*), the risk for each child is:

- 25% affected (*aa*)
- 50% unaffected carrier (*Aa*)
- 25% unaffected non-carrier (*AA*)

Given an unaffected child of two carriers, the probability that the child is a carrier is:

$$P(\text{carrier} \mid \text{unaffected}) = \frac{2/4}{3/4} = \frac{2}{3}$$



---

### Interpretation Checklist for Solving Mendelian Problems

1. Identify the **phenotypes** and determine which is dominant, using the F₁ or the pattern of transmission.
2. Assign **allele symbols** (capital for dominant, lowercase for recessive, using the same letter).
3. Determine the **parental genotypes** (using pure-breeding information or progeny ratios).
4. Write out the **gametes** each parent can produce (segregation; independent assortment for multiple genes).
5. Combine gametes using a **Punnett square**, **branch diagram**, or the **product and sum rules**.
6. Convert genotype results to **phenotype ratios**.
7. Test agreement with observed data using **$\chi^2$**.
8. If results deviate significantly, consider **linkage, epistasis, incomplete dominance, lethality, sex-linkage, or incomplete penetrance**.

**Probability rules**

| Rule | Formula | Use |
| --- | --- | --- |
| Product rule | $P(A \text{ and } B) = P(A) \times P(B)$ (independent events) | Joint probability of independent events |
| Sum rule | $P(A \text{ or } B) = P(A) + P(B)$ (mutually exclusive events) | Probability of alternative outcomes |
| Binomial | $P = \dfrac{n!}{k!(n-k)!}\, p^{k} q^{n-k}$ | Probability of $k$ offspring of one type in $n$ trials |

**Example: Binomial**

Two carriers of a recessive allele have 4 children. The probability that exactly 1 child is affected ($p = 0.25$, $q = 0.75$):

$$P = \frac{4!}{1!\,3!}\,(0.25)^{1}(0.75)^{3} = 4 \times 0.25 \times 0.421875 = 0.4219$$

**Output**

The probability of exactly one affected child in four is about 42%.

---

**Conclusion**

Mendel's pea experiments combined a well-chosen model organism, discrete contrasting traits, pure-breeding lines, controlled crosses, large sample sizes, and quantitative analysis to reveal that inheritance is governed by paired, discrete units that segregate during gamete formation and, for unlinked genes, assort independently. The 3 : 1 monohybrid and 9 : 3 : 3 : 1 dihybrid ratios follow directly from these principles and from random union of gametes. Although overlooked for decades, the work became the cornerstone of genetics once meiosis and chromosomes were understood, and modern molecular studies have identified the DNA-level basis of several of Mendel's traits. The framework remains foundational, while later discoveries (linkage, epistasis, polygenic inheritance, epigenetics) define its limits and extensions.

---

### Related Topics

- Law of segregation and law of independent assortment in depth
- Meiosis and the chromosomal basis of inheritance
- Test crosses, backcrosses, and pedigree analysis
- Incomplete dominance, codominance, and multiple alleles
- Epistasis and modified dihybrid ratios
- Linkage, recombination, and genetic mapping
- Chi-square analysis and probability in genetics
- Sex-linked and cytoplasmic inheritance
- Molecular basis of dominance and recessiveness
- Quantitative genetics and polygenic traits
- History of genetics: rediscovery, chromosome theory, and the modern synthesis
- Mendel-Fisher controversy and the statistics of genetic data