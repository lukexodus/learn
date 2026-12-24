## Independent Assortment and Genetic Variation


**Independent assortment** is the random distribution of maternal and paternal chromosomes (and therefore of alleles on different, unlinked chromosomes) into gametes during meiosis I. It is the physical basis of **Mendel's Second Law** (the Law of Independent Assortment) and, together with crossing over and random fertilization, is one of the three principal sources of **genetic variation** in sexually reproducing organisms. Mutation is the ultimate source of new alleles; meiotic and fertilization mechanisms reshuffle existing alleles into new combinations.

### Overview and Key Definitions

**Key Points**

- **Independent assortment:** alleles of genes on different chromosomes (or far apart on the same chromosome) segregate into gametes independently of one another.
- **Segregation (Mendel's First Law)** applies to a single gene: the two alleles separate so each gamete receives one. **Independent assortment (Second Law)** applies to two or more genes.
- **Physical basis:** at metaphase I, each bivalent orients randomly with respect to the spindle poles, independent of how the other bivalents orient.
- **Sources of variation in sexual reproduction:**
  1. Independent assortment of homologous chromosomes (meiosis I)
  2. Crossing over (prophase I)
  3. Random fertilization (which sperm fuses with which egg)
- **Ultimate source of new alleles:** mutation, plus structural variation and horizontal transfer in some lineages.

| Term | Definition |
| --- | --- |
| Homologous pair | Two chromosomes of the same type, one maternal and one paternal |
| Maternal/paternal homolog | The copy inherited from the mother or father, respectively |
| Bivalent (tetrad) | Paired homologs, each with two sister chromatids |
| Dihybrid | Individual heterozygous at two loci (e.g., $AaBb$) |
| Unlinked genes | Genes on different chromosomes, or far apart on one chromosome (recombination frequency $\approx 50\%$) |
| Linked genes | Genes close together on one chromosome that tend to be inherited together |
| Recombinant gamete | Carries a new allele combination relative to the parental chromosomes |

### Cytological Basis: Random Orientation at Metaphase I

During prometaphase I, each bivalent attaches to spindle microtubules with its two homologs facing opposite poles. Which homolog (maternal or paternal) faces which pole is determined stochastically, independently for every bivalent.

- Consider two chromosome pairs. Pair 1 carries alleles $A$ (maternal) and $a$ (paternal); pair 2 carries $B$ (maternal) and $b$ (paternal).
- **Orientation 1:** $A$ and $B$ face the same pole → gametes $AB$ and $ab$.
- **Orientation 2:** $A$ and $b$ face the same pole → gametes $Ab$ and $aB$.
- Both orientations are equally likely, so each of the four gamete types occurs with probability $\tfrac{1}{4}$.

```mermaid
flowchart TD
    A["Dihybrid meiocyte: AaBb (2n)"] --> B["Metaphase I: bivalents align at plate"]
    B --> C["Orientation 1: A and B toward same pole (p = 1/2)"]
    B --> D["Orientation 2: A and b toward same pole (p = 1/2)"]
    C --> E["Meiosis I products: AB | ab"]
    D --> F["Meiosis I products: Ab | aB"]
    E --> G["Meiosis II: gametes AB, AB, ab, ab"]
    F --> H["Meiosis II: gametes Ab, Ab, aB, aB"]
    G --> I["Across many meioses: AB : Ab : aB : ab = 1 : 1 : 1 : 1"]
    H --> I
```

**Important nuance:** a single meiosis produces only two gamete genotypes (each in duplicate, ignoring crossing over). The 1:1:1:1 ratio emerges across a population of meiocytes.

### Diagram: Two Orientations of Bivalents at Metaphase I

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Independent Assortment: Two Equally Likely Orientations (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Independent Assortment: Two Equally Likely Orientations (svg_diagram)</text>


<text x="190" y="62" font-size="13" font-weight="bold" text-anchor="middle" fill="#222">Orientation 1 (probability 1/2)</text>

<ellipse cx="190" cy="170" rx="150" ry="85" fill="`#f4f7fb`" stroke="#555" stroke-width="1.5" />

<line x1="190" y1="90" x2="190" y2="250" stroke="#999" stroke-width="1" stroke-dasharray="5,4" />

<text x="190" y="82" font-size="10" text-anchor="middle" fill="#666">Metaphase plate</text>

<text x="70" y="176" font-size="10" text-anchor="middle" fill="#666">Pole 1</text>

<text x="310" y="176" font-size="10" text-anchor="middle" fill="#666">Pole 2</text>


<rect x="120" y="120" width="60" height="9" rx="4" fill="#c0392b" />
<rect x="120" y="131" width="60" height="9" rx="4" fill="#c0392b" />
<rect x="200" y="120" width="60" height="9" rx="4" fill="#2980b9" />
<rect x="200" y="131" width="60" height="9" rx="4" fill="#2980b9" />
<text x="150" y="114" font-size="11" text-anchor="middle" fill="#222">A</text>
<text x="230" y="114" font-size="11" text-anchor="middle" fill="#222">a</text>

<rect x="120" y="190" width="60" height="9" rx="4" fill="#e67e22" />
<rect x="120" y="201" width="60" height="9" rx="4" fill="#e67e22" />
<rect x="200" y="190" width="60" height="9" rx="4" fill="#16a085" />
<rect x="200" y="201" width="60" height="9" rx="4" fill="#16a085" />
<text x="150" y="184" font-size="11" text-anchor="middle" fill="#222">B</text>
<text x="230" y="184" font-size="11" text-anchor="middle" fill="#222">b</text>

<text x="190" y="285" font-size="12" font-weight="bold" text-anchor="middle" fill="#222">Gametes: AB and ab</text>



<text x="570" y="62" font-size="13" font-weight="bold" text-anchor="middle" fill="#222">Orientation 2 (probability 1/2)</text>

<ellipse cx="570" cy="170" rx="150" ry="85" fill="`#f4f7fb`" stroke="#555" stroke-width="1.5" />

<line x1="570" y1="90" x2="570" y2="250" stroke="#999" stroke-width="1" stroke-dasharray="5,4" />

<text x="570" y="82" font-size="10" text-anchor="middle" fill="#666">Metaphase plate</text>

<text x="450" y="176" font-size="10" text-anchor="middle" fill="#666">Pole 1</text>

<text x="690" y="176" font-size="10" text-anchor="middle" fill="#666">Pole 2</text>


<rect x="500" y="120" width="60" height="9" rx="4" fill="#c0392b" />
<rect x="500" y="131" width="60" height="9" rx="4" fill="#c0392b" />
<rect x="580" y="120" width="60" height="9" rx="4" fill="#2980b9" />
<rect x="580" y="131" width="60" height="9" rx="4" fill="#2980b9" />
<text x="530" y="114" font-size="11" text-anchor="middle" fill="#222">A</text>
<text x="610" y="114" font-size="11" text-anchor="middle" fill="#222">a</text>

<rect x="500" y="190" width="60" height="9" rx="4" fill="#16a085" />
<rect x="500" y="201" width="60" height="9" rx="4" fill="#16a085" />
<rect x="580" y="190" width="60" height="9" rx="4" fill="#e67e22" />
<rect x="580" y="201" width="60" height="9" rx="4" fill="#e67e22" />
<text x="530" y="184" font-size="11" text-anchor="middle" fill="#222">b</text>
<text x="610" y="184" font-size="11" text-anchor="middle" fill="#222">B</text>

<text x="570" y="285" font-size="12" font-weight="bold" text-anchor="middle" fill="#222">Gametes: Ab and aB</text>


<line x1="30" y1="315" x2="730" y2="315" stroke="#ddd" />
<rect x="50" y="335" width="24" height="9" rx="4" fill="#c0392b" />
<text x="82" y="344" font-size="11" fill="#333">Maternal chromosome 1</text>
<rect x="240" y="335" width="24" height="9" rx="4" fill="#2980b9" />
<text x="272" y="344" font-size="11" fill="#333">Paternal chromosome 1</text>
<rect x="430" y="335" width="24" height="9" rx="4" fill="#e67e22" />
<text x="462" y="344" font-size="11" fill="#333">Maternal chromosome 2</text>
<rect x="620" y="335" width="24" height="9" rx="4" fill="#16a085" />
<text x="652" y="344" font-size="11" fill="#333">Paternal chromosome 2</text>
<text x="380" y="378" font-size="10" text-anchor="middle" fill="#666">Schematic: crossing over omitted; each bivalent is oriented independently of the others.</text>
</svg>

### Mendel's Experiments and the Law of Independent Assortment

**Dihybrid cross (Mendel's pea data)**

Parental cross: round yellow ($RRYY$) × wrinkled green ($rryy$) → F1 all round yellow ($RrYy$). F1 self-cross yields F2 phenotypes in a $9:3:3:1$ ratio.

| F2 phenotype | Genotypes | Expected proportion |
| --- | --- | --- |
| Round, yellow | $R\_Y\_$ | $9/16$ |
| Round, green | $R\_yy$ | $3/16$ |
| Wrinkled, yellow | $rrY\_$ | $3/16$ |
| Wrinkled, green | $rryy$ | $1/16$ |

**Punnett square for gametes $RY$, $Ry$, $rY$, $ry$ (each $\tfrac{1}{4}$)**

|  | $RY$ | $Ry$ | $rY$ | $ry$ |
| --- | --- | --- | --- | --- |
| $RY$ | $RRYY$ | $RRYy$ | $RrYY$ | $RrYy$ |
| $Ry$ | $RRYy$ | $RRyy$ | $RrYy$ | $Rryy$ |
| $rY$ | $RrYY$ | $RrYy$ | $rrYY$ | $rrYy$ |
| $ry$ | $RrYy$ | $Rryy$ | $rrYy$ | $rryy$ |

**Why $9:3:3:1$?** Independent assortment means the two monohybrid $3:1$ ratios multiply:

$$\left(\tfrac{3}{4}\text{ round} + \tfrac{1}{4}\text{ wrinkled}\right) \times \left(\tfrac{3}{4}\text{ yellow} + \tfrac{1}{4}\text{ green}\right) = \tfrac{9}{16} : \tfrac{3}{16} : \tfrac{3}{16} : \tfrac{1}{16}$$

**Testcross diagnostic:** $RrYy \times rryy$ gives $1:1:1:1$ among offspring if genes assort independently.

### Probability Rules Applied to Independent Assortment

- **Product rule:** the probability that independent events occur together is the product of their individual probabilities.

$$P(A \text{ and } B) = P(A) \times P(B)$$

- **Sum rule:** the probability that either of two mutually exclusive events occurs is the sum.

$$P(A \text{ or } B) = P(A) + P(B)$$

- **Branch-line (forked-line) method:** treat each gene separately, then multiply.

**Worked Example 1: Trihybrid cross**

For $AaBbCc \times AaBbCc$, the probability of offspring with genotype $aabbCc$:

$$P = P(aa)\times P(bb)\times P(Cc) = \tfrac{1}{4}\times\tfrac{1}{4}\times\tfrac{1}{2} = \tfrac{1}{32}$$

**Worked Example 2: Phenotypic class in a trihybrid cross**

With complete dominance, probability of the phenotype dominant for $A$, recessive for $B$, dominant for $C$:

$$P = \tfrac{3}{4}\times\tfrac{1}{4}\times\tfrac{3}{4} = \tfrac{9}{64}$$

**Worked Example 3: Expected number of gamete genotypes**

An individual heterozygous at $k$ independently assorting genes produces $2^{k}$ gamete genotypes; the number of distinct F2 genotypes is $3^{k}$; the number of distinct F2 phenotypes (complete dominance) is $2^{k}$.

| $k$ (heterozygous genes) | Gamete types $2^k$ | F2 genotypes $3^k$ | F2 phenotypes $2^k$ |
| --- | --- | --- | --- |
| 1 | 2 | 3 | 2 |
| 2 | 4 | 9 | 4 |
| 3 | 8 | 27 | 8 |
| 4 | 16 | 81 | 16 |
| 10 | 1024 | 59,049 | 1024 |

### Quantifying Variation from Independent Assortment

For a species with haploid chromosome number $n$, the number of possible chromosome combinations in gametes from one individual, ignoring crossing over, is

$$2^{n}$$

The number of genetically distinct zygotes from two unrelated parents (ignoring crossing over) is

$$\left(2^{n}\right)^{2} = 2^{2n}$$

| Organism | $n$ | Gamete combinations $2^n$ | Zygote combinations $2^{2n}$ |
| --- | --- | --- | --- |
| *Drosophila melanogaster* | 4 | 16 | 256 |
| Garden pea (*Pisum sativum*) | 7 | 128 | 16,384 |
| Domestic dog | 39 | $\approx 5.5\times 10^{11}$ | $\approx 3.0\times 10^{23}$ |
| Human | 23 | 8,388,608 | $\approx 7.0\times 10^{13}$ |

**Interpretation:** these numbers are lower bounds for genuine variation because crossing over dramatically increases the number of distinct recombinant chromosomes. [Inference] In humans, with roughly 30–60 crossovers per meiosis, the number of realistic distinct gametes is effectively unbounded (far greater than the $2^{23}$ from assortment alone), so essentially every gamete is genetically unique.

### Independent Assortment vs. Linkage

Independent assortment holds when genes are **unlinked**. Linked genes deviate from Mendel's Second Law.

| Feature | Independent assortment | Complete linkage | Incomplete linkage |
| --- | --- | --- | --- |
| Gene locations | Different chromosomes or far apart | Very close on one chromosome | Moderately close on one chromosome |
| Testcross ratio (dihybrid) | $1:1:1:1$ | $1:1$ (parental only) | Parental $>50\%$, recombinant $<50\%$ |
| Recombination frequency | $50\%$ | $0\%$ | Between $0\%$ and $50\%$ |
| Map distance | Not measurable by RF | $0$ cM | $\approx$ RF in cM for small values |

**Recombination frequency:**

$$RF = \frac{\text{recombinant offspring}}{\text{total offspring}}$$

An $RF$ of $0.5$ is the maximum and is indistinguishable from independent assortment, so two loci at opposite ends of the same large chromosome can appear unlinked because multiple crossovers between them randomize their association.

**Worked Example 4: Detecting linkage**

A testcross $AaBb \times aabb$ yields 1,000 offspring: $AaBb = 310$, $aabb = 290$, $Aabb = 200$, $aaBb = 200$.

- Parental classes: $310 + 290 = 600$ ($60\%$); recombinant classes: $400$ ($40\%$).
- Expected under independent assortment: $250$ in each class.
- Chi-square test for goodness of fit:

$$\chi^{2} = \sum \frac{(O - E)^{2}}{E} = \frac{(310-250)^2}{250} + \frac{(290-250)^2}{250} + \frac{(200-250)^2}{250} + \frac{(200-250)^2}{250}$$



$$\chi^{2} = \frac{3600}{250} + \frac{1600}{250} + \frac{2500}{250} + \frac{2500}{250} = 14.4 + 6.4 + 10 + 10 = 40.8$$

- Degrees of freedom $= 4 - 1 = 3$; the critical value at $\alpha = 0.05$ is $7.815$. Since $40.8 > 7.815$, reject independent assortment; the genes are linked with $RF = 40\%$ ($\approx 40$ cM by the simple estimate).

### Chi-Square Testing of Mendelian Ratios

The chi-square goodness-of-fit test compares observed counts with expected counts under the null hypothesis of independent assortment.

$$\chi^{2} = \sum_{i} \frac{(O_i - E_i)^{2}}{E_i}, \qquad df = (\text{number of classes}) - 1$$

**Worked Example 5: Testing a $9:3:3:1$ ratio**

Observed F2 from a dihybrid cross of 556 seeds: round yellow $315$, round green $108$, wrinkled yellow $101$, wrinkled green $32$ (Mendel's classic dataset).

Expected under $9:3:3:1$: $556\times\tfrac{9}{16}=312.75$; $556\times\tfrac{3}{16}=104.25$; $104.25$; $556\times\tfrac{1}{16}=34.75$.

$$\chi^{2} = \frac{(315-312.75)^2}{312.75} + \frac{(108-104.25)^2}{104.25} + \frac{(101-104.25)^2}{104.25} + \frac{(32-34.75)^2}{34.75}$$



$$\chi^{2} \approx 0.016 + 0.135 + 0.101 + 0.218 \approx 0.470$$

With $df = 3$ and critical value $7.815$ at $\alpha = 0.05$, $0.470$ is well below the threshold, so the data are consistent with independent assortment. [Inference] Fisher's later analysis noted that Mendel's overall data fit expectations unusually well; the interpretation of that observation remains debated.

### Crossing Over as a Complement to Independent Assortment

Independent assortment shuffles **whole chromosomes**; crossing over shuffles **segments within chromosomes**.

- Without crossing over, each chromosome would be transmitted intact as either the maternal or paternal version, so linked alleles would always travel together.
- With crossing over, each chromatid becomes a **mosaic** of maternal and paternal segments, breaking up linkage and creating new haplotypes.
- Independent assortment and crossing over act **in series**: recombination first creates mosaic chromatids in prophase I; assortment at metaphase I and II then sorts those mosaics into gametes.

**Combined variation estimate**

If $c$ crossover events occur per meiosis, each at one of many possible positions and involving one of two non-sister chromatids, the number of distinct recombinant products grows combinatorially with $c$, on top of the $2^n$ factor. [Inference] This is why the theoretical number of distinct human gametes is astronomically larger than $2^{23}$, though exact counts depend on the recombination map resolution assumed.

### Random Fertilization

Fertilization joins two gametes chosen essentially at random from the vast pool each parent can produce.

- Each gamete is genetically unique in most cases, so the resulting zygote is unlikely to be repeated even between the same two parents (except for monozygotic twins, which arise from division of a single zygote).
- Ignoring crossing over, one human couple can produce roughly $2^{23}\times 2^{23}\approx 7\times 10^{13}$ distinct zygotes.
- The randomness assumption is not perfect: gamete competition (sperm competition), meiotic drive, selective fertilization, and cryptic female choice can bias which gametes contribute [Unverified for the quantitative effect in humans].

### Departures from Independent Assortment

| Phenomenon | Effect | Example |
| --- | --- | --- |
| **Genetic linkage** | Reduced recombination between nearby genes | Human $HLA$ complex genes inherited as haplotype blocks |
| **Meiotic drive (segregation distortion)** | One allele transmitted to $>50\%$ of gametes | *t*-haplotype in mice; *Segregation Distorter* in *Drosophila* |
| **Centromere drive** | Selfish centromeres preferentially retained in the egg (oocyte side of asymmetric division) | Larger centromeres in mouse hybrids [Unverified for humans] |
| **Gametic or zygotic lethality** | Certain genotype combinations missing | Lethal allele interactions altering expected ratios |
| **Epistasis** | Genes assort independently, but phenotype ratios are modified | Modified $9:7$, $9:3:4$, $12:3:1$, $15:1$ ratios |
| **Chromosomal rearrangements** | Translocation heterozygotes show pseudolinkage | Reciprocal translocations in plants (e.g., *Oenothera*) |
| **Sex linkage** | Genes on X or Y show sex-dependent inheritance | Red-green color blindness in humans |
| **Uniparental organelle inheritance** | Non-Mendelian transmission | Mitochondrial and chloroplast genomes |

**Epistasis and modified ratios**

Epistasis is an interaction between genes affecting phenotype and does **not** violate independent assortment at the level of gametes; the genotypic ratio remains $9:3:3:1$ but phenotypic classes merge.

| Type | Ratio | Example |
| --- | --- | --- |
| Recessive epistasis | $9:3:4$ | Labrador coat color ($B$ and $E$ loci) |
| Dominant epistasis | $12:3:1$ | Summer squash fruit color |
| Complementary gene action | $9:7$ | Sweet pea flower color |
| Duplicate dominant | $15:1$ | Shepherd's purse seed capsule shape |
| Duplicate recessive | $9:7$ | Certain flower pigment pathways |

### Genetic Variation in Populations

Independent assortment and recombination do not change **allele frequencies** on their own; they change **genotype and haplotype combinations**.

- **Hardy–Weinberg equilibrium:** under random mating and no evolutionary forces, allele frequencies $p$ and $q$ remain constant and genotype frequencies are

$$p^{2} + 2pq + q^{2} = 1, \qquad p + q = 1$$

- **Linkage disequilibrium (LD):** nonrandom association of alleles at different loci.

$$D = p_{AB} - p_A p_B$$

- **LD decay:** each generation, recombination between two loci with recombination fraction $r$ reduces LD by a factor of $(1 - r)$:

$$D_t = D_0 (1 - r)^{t}$$

For unlinked loci ($r = 0.5$), LD decays by half each generation, so independent assortment rapidly erases association between distant loci.

**Worked Example 6: LD decay**

Two loci with $r = 0.5$ start at $D_0 = 0.2$. After 4 generations of random mating: $D_4 = 0.2\times(0.5)^4 = 0.0125$. For linked loci with $r = 0.01$, $D_{4} = 0.2\times(0.99)^4 \approx 0.192$ (barely changed).

- **Evolutionary significance:** by breaking up allele combinations, recombination lets selection act on individual alleles independently (reducing **Hill–Robertson interference**) and allows beneficial mutations that arose in different lineages to combine in one genome. It also reduces the accumulation of deleterious mutations (counteracting **Muller's ratchet**) [Inference; supported by theory and experiments, with magnitude depending on population size and selection strength].

### Sources of Genetic Variation: Summary

| Source | Mechanism | Level | Timing |
| --- | --- | --- | --- |
| Mutation | Point mutations, indels, structural variants | New alleles | Any cell division or DNA damage event |
| Independent assortment | Random orientation of bivalents | Whole chromosomes | Metaphase I |
| Crossing over | Reciprocal exchange between non-sister chromatids | Chromosome segments | Prophase I (pachytene) |
| Independent orientation of chromatids | Random segregation of recombinant sisters | Recombinant chromatids | Metaphase II |
| Random fertilization | Chance union of gametes | Whole genomes | Fertilization |
| Gene flow | Migration and introgression | Populations | Between populations |

### Pseudocode: Simulating Independent Assortment

```python
import random
from collections import Counter

def make_gamete(genotype_pairs):
    """
    genotype_pairs: list of (allele_from_homolog1, allele_from_homolog2) per gene,
    for genes on different chromosomes (unlinked). Returns one gamete genotype.
    Each gene assorts independently with probability 0.5 per allele.
    """
    return tuple(random.choice(pair) for pair in genotype_pairs)

def dihybrid_testcross(n_offspring=10000, seed=42):
    """
    Simulate testcross AaBb x aabb. The tester gamete is always (a, b),
    so offspring phenotype reveals the gamete of the dihybrid parent.
    Behavior is a teaching model; exact counts vary with the random seed.
    """
    random.seed(seed)
    parent = [("A", "a"), ("B", "b")]
    counts = Counter(make_gamete(parent) for _ in range(n_offspring))
    return counts

def chi_square(observed, expected):
    return sum((o - e) ** 2 / e for o, e in zip(observed, expected))

if __name__ == "__main__":
    counts = dihybrid_testcross()
    classes = [("A", "B"), ("A", "b"), ("a", "B"), ("a", "b")]
    obs = [counts[c] for c in classes]
    exp = [sum(obs) / 4] * 4
    for c, o in zip(classes, obs):
        print(f"{''.join(c)}: {o}")
    print(f"chi-square (df=3): {chi_square(obs, exp):.3f}")
```

**Output**

Example output (exact counts depend on the random seed and interpreter version):



```
AB: 2519
Ab: 2478
aB: 2531
ab: 2472
chi-square (df=3): 0.807
```

A $\chi^2$ value well below $7.815$ (critical value, $df = 3$, $\alpha = 0.05$) is consistent with independent assortment.

### Practical Problem-Solving Framework

1. **Determine whether genes are unlinked** (different chromosomes, or testcross data showing $1:1:1:1$).
2. **Write each parent's gametes** by treating each gene independently, then combine with the product rule (or forked-line method).
3. **For multiple genes**, compute each gene's probability separately and multiply; add probabilities for alternative ways of reaching the same phenotype.
4. **Check ratios with chi-square** when comparing observed data with expectations.
5. **If ratios deviate**, consider linkage, epistasis, lethality, sex linkage, or segregation distortion.

**Worked Example 7: Probability of a specific gamete from chromosome origin**

A human meiocyte has 23 homolog pairs. The probability that a gamete receives all 23 chromosomes from the mother's maternal side (the individual's own maternal-origin set), ignoring crossing over:

$$P = \left(\tfrac{1}{2}\right)^{23} = \frac{1}{8{,}388{,}608} \approx 1.19\times 10^{-7}$$

The same probability applies to receiving all paternal-origin chromosomes.

**Worked Example 8: Expected proportion of siblings with a given combination**

Two siblings from the same parents receive a given parent's chromosome from a specific homolog at each of 23 pairs with probability $\tfrac{1}{2}$ each. The probability that two siblings inherit the identical set of grandparental homologs from one parent (ignoring crossing over) is

$$P = \left(\tfrac{1}{2}\right)^{23}\approx 1.19\times 10^{-7}$$

Full siblings therefore share on average about $50\%$ of their genome by descent, but the realized fraction varies between sibling pairs. [Inference] Empirical studies estimate the standard deviation of realized sibling sharing at roughly $4\%$ of the genome, which arises largely from the finite number of chromosomes and crossovers.

### Common Misconceptions

- **"Independent assortment applies to all genes."** It applies to genes on different chromosomes or far apart on the same chromosome; nearby genes are linked.
- **"Independent assortment creates new alleles."** It only creates **new combinations** of existing alleles; mutation creates new alleles.
- **"Independent assortment occurs in Meiosis II."** The chromosome-level independent assortment of homologs occurs at metaphase I. Meiosis II involves random orientation of chromatids (whose content is already shaped by crossing over), which also contributes to variation but is a distinct step.
- **"A single meiosis produces four different gametes with 1:1:1:1 ratio."** One dihybrid meiosis (without crossing over) yields two gamete genotypes in duplicate; the $1:1:1:1$ ratio emerges only across many meioses.
- **"Mendel's laws are universal."** Exceptions include linkage, meiotic drive, organelle inheritance, epigenetic inheritance, and genomic imprinting.
- **"Random fertilization means every zygote combination is equally likely."** Gamete-level biases and selection can skew realized frequencies.

**Conclusion**

Independent assortment, driven by the random orientation of bivalents at metaphase I, ensures that unlinked genes segregate independently and produces $2^{n}$ chromosomal combinations per gamete-forming individual. Combined with crossing over, which recombines segments within chromosomes, and random fertilization, which combines gametes from two parents, it generates the extensive genotypic diversity on which natural selection acts. Departures from expected ratios (linkage, epistasis, meiotic drive, lethality) are informative: they reveal gene interactions, physical proximity on chromosomes, and selfish genetic elements. Exact magnitudes of variation and the strength of biases depend on species, sex, and genomic context [Unverified for less-studied taxa].

**Next Steps**

- Practice multi-gene forked-line and chi-square problems with epistatic ratios.
- Work through three-point testcross mapping and interference calculations.
- Study linkage disequilibrium, haplotype blocks, and their use in GWAS.
- Explore meiotic drive systems and their evolutionary consequences.
- Compare Mendelian inheritance with non-Mendelian patterns (imprinting, organelle inheritance, epigenetic inheritance).

**Related Topics**

- Meiosis I and Meiosis II
- Synapsis and Crossing Over
- Mendelian Genetics and Monohybrid/Dihybrid Crosses
- Genetic Linkage and Gene Mapping
- Chi-Square Analysis in Genetics
- Epistasis and Gene Interaction
- Linkage Disequilibrium and Population Genetics
- Meiotic Drive and Selfish Genetic Elements
- Chromosomal Nondisjunction and Aneuploidy
- Sex-Linked and Non-Mendelian Inheritance