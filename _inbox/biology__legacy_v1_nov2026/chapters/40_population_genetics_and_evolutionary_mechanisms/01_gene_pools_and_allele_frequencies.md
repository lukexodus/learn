## Gene Pools and Allele Frequencies

### Overview

A **gene pool** is the complete set of alleles at all loci carried by the members of an interbreeding population at a given time. An **allele frequency** (gene frequency) is the proportion of all copies of a gene in that pool that are a particular allele. Allele frequencies are the basic quantities of population genetics. Evolution at the genetic level is defined as a change in allele frequencies across generations, and the evolutionary mechanisms (mutation, migration, selection, genetic drift, nonrandom mating) are described by how they change these numbers.

**Key Points**

- A gene pool belongs to a population, not an individual. Individuals carry samples of it.
- Allele frequencies at a locus always sum to 1.
- Allele frequencies and genotype frequencies are different quantities. Genotype frequencies can be derived from allele frequencies only under specific assumptions.
- Dominance describes phenotypic expression, not how common an allele is.
- Allele frequencies are estimated from samples, so every estimate has sampling error.

### Core Definitions

| Term | Definition |
| --- | --- |
| Locus | A specific position on a chromosome occupied by a gene or marker |
| Allele | An alternative form of a gene at a locus |
| Genotype | The combination of alleles an individual carries at a locus (e.g., $AA$, $Aa$, $aa$) |
| Phenotype | The observable trait produced by a genotype in a given environment |
| Population | A group of interbreeding individuals of one species sharing a geographic area |
| Gene pool | All alleles at all loci in the breeding members of a population |
| Allele frequency | Number of copies of an allele divided by the total number of gene copies at the locus |
| Genotype frequency | Proportion of individuals in the population with a given genotype |
| Phenotype frequency | Proportion of individuals showing a given phenotype |
| Polymorphic locus | A locus with at least two alleles, often defined as a minor allele frequency above 0.01 (conventions vary) |
| Fixation | An allele reaches frequency 1 (all other alleles are lost) |
| Monomorphic locus | A locus where one allele is fixed |

### Visualizing a Gene Pool

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Gene Pool of Ten Allele Copies (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Gene Pool: 10 Allele Copies at One Locus (svg_diagram)</text>
<g font-family="sans-serif" font-size="18" font-weight="bold" fill="#ffffff" text-anchor="middle">
<circle cx="60" cy="90" r="22" fill="#2b6cb0" /><text x="60" y="97">A</text>
<circle cx="120" cy="90" r="22" fill="#2b6cb0" /><text x="120" y="97">A</text>
<circle cx="180" cy="90" r="22" fill="#2b6cb0" /><text x="180" y="97">A</text>
<circle cx="240" cy="90" r="22" fill="#2b6cb0" /><text x="240" y="97">A</text>
<circle cx="300" cy="90" r="22" fill="#2b6cb0" /><text x="300" y="97">A</text>
<circle cx="360" cy="90" r="22" fill="#2b6cb0" /><text x="360" y="97">A</text>
<circle cx="420" cy="90" r="22" fill="#2b6cb0" /><text x="420" y="97">A</text>
<circle cx="480" cy="90" r="22" fill="#dd6b20" /><text x="480" y="97">a</text>
<circle cx="540" cy="90" r="22" fill="#dd6b20" /><text x="540" y="97">a</text>
<circle cx="600" cy="90" r="22" fill="#dd6b20" /><text x="600" y="97">a</text>
</g>
<text x="20" y="150" font-family="sans-serif" font-size="13" fill="#444444">Proportional bar (each segment = share of all gene copies)</text>
<rect x="40" y="165" width="392" height="36" fill="#2b6cb0" />
<rect x="432" y="165" width="168" height="36" fill="#dd6b20" />
<text x="40" y="228" font-family="sans-serif" font-size="14" fill="#222222">p = f(A) = 7/10 = 0.70</text>
<text x="600" y="228" font-family="sans-serif" font-size="14" fill="#222222" text-anchor="end">q = f(a) = 3/10 = 0.30</text>
<text x="320" y="272" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222" text-anchor="middle">p + q = 1</text>
</svg>

### Calculating Allele Frequencies

#### From Genotype Counts (Gene Counting)

For a diploid, biallelic autosomal locus in a sample of $N$ individuals, with $n_{AA}$, $n_{Aa}$, and $n_{aa}$ individuals of each genotype, there are $2N$ gene copies. Each $AA$ individual contributes two $A$ copies and each heterozygote contributes one.

$$p = f(A) = \frac{2n_{AA} + n_{Aa}}{2N}, \qquad q = f(a) = \frac{2n_{aa} + n_{Aa}}{2N} = 1 - p$$

**Example**

A sample of 500 people is typed for the codominant MN blood group locus: 245 are $MM$, 210 are $MN$, and 45 are $NN$.

$$p = f(M) = \frac{2(245) + 210}{2(500)} = \frac{700}{1000} = 0.70$$



$$q = f(N) = \frac{2(45) + 210}{1000} = \frac{300}{1000} = 0.30$$

**Conclusion**: The gene pool of this sample is 70% $M$ and 30% $N$.

#### From Genotype Frequencies

If genotype frequencies are already known ($f_{AA}$, $f_{Aa}$, $f_{aa}$), each homozygote contributes its full frequency and each heterozygote contributes half.

$$p = f_{AA} + \tfrac{1}{2} f_{Aa}, \qquad q = f_{aa} + \tfrac{1}{2} f_{Aa}$$

Genotype frequencies must sum to 1: $f_{AA} + f_{Aa} + f_{aa} = 1$.

#### From Phenotype Frequencies

When one allele is completely dominant, heterozygotes cannot be distinguished from dominant homozygotes by phenotype. Gene counting is therefore impossible without genotyping. A common approach is to assume the population is in Hardy–Weinberg proportions.

**Refresher (Hardy–Weinberg equilibrium)**: In a large, randomly mating population with no mutation, migration, or selection, allele frequencies stay constant from generation to generation. Genotype frequencies are given by $p^2$, $2pq$, and $q^2$ after one generation of random mating.

Under this assumption, the recessive phenotype frequency estimates $q^2$:

$$\hat{q} = \sqrt{f_{\text{recessive phenotype}}}, \qquad \hat{p} = 1 - \hat{q}$$

**Example**

Cystic fibrosis (autosomal recessive) affects roughly 1 in 2,500 individuals of European ancestry (approximate; varies by cohort and source).

$$q^2 = \frac{1}{2500} = 0.0004 \;\Rightarrow\; q = 0.02, \quad p = 0.98$$

The carrier frequency is:

$$2pq = 2(0.98)(0.02) = 0.0392 \approx \frac{1}{25.5}$$

**Conclusion**: About 3.9% of the population are unaffected carriers, which is nearly 100 times the frequency of affected individuals. Most copies of a rare recessive allele are carried in heterozygotes, where they are shielded from selection.

#### Multiple Alleles (ABO Blood Group)

The ABO locus has three common alleles: $I^A$ (frequency $p$), $I^B$ (frequency $q$), and $i$ (frequency $r$), with $p + q + r = 1$. Under Hardy–Weinberg proportions:

| Phenotype | Genotypes | Expected frequency |
| --- | --- | --- |
| A | $I^AI^A$, $I^Ai$ | $p^2 + 2pr$ |
| B | $I^BI^B$, $I^Bi$ | $q^2 + 2qr$ |
| AB | $I^AI^B$ | $2pq$ |
| O | $ii$ | $r^2$ |

Bernstein's estimators recover the allele frequencies from phenotype frequencies $f_A$, $f_B$, $f_{O}$:

$$\hat{r} = \sqrt{f_O}, \qquad \hat{p} = 1 - \sqrt{f_B + f_O}, \qquad \hat{q} = 1 - \sqrt{f_A + f_O}$$

**Example**

Given $f_O = 0.36$, $f_A = 0.45$, $f_B = 0.13$, and $f_{AB} = 0.06$:

$$\hat{r} = \sqrt{0.36} = 0.60, \quad \hat{p} = 1 - \sqrt{0.49} = 0.30, \quad \hat{q} = 1 - \sqrt{0.81} = 0.10$$

Check: $p + q + r = 1.00$. Predicted $f_{AB} = 2pq = 2(0.30)(0.10) = 0.06$ ✓.

For real data, $\hat{p} + \hat{q} + \hat{r}$ typically deviates slightly from 1. Maximum-likelihood or expectation–maximization (EM) gene-counting methods are the preferred estimators in that case.

For a locus with $k$ alleles, the allele frequencies satisfy:

$$\sum_{i=1}^{k} p_i = 1$$

#### X-Linked Loci

Males are hemizygous for X-linked genes (one copy) and females are diploid (two copies). With $N_f$ females and $N_m$ males, there are $2N_f + N_m$ X-chromosome copies.

$$p = \frac{2n_{AA}^{(f)} + n_{Aa}^{(f)} + n_{A}^{(m)}}{2N_f + N_m}$$

If $p_f$ and $p_m$ are the allele frequencies in females and males, the overall frequency is a weighted average:

$$p = \tfrac{2}{3}\,p_f + \tfrac{1}{3}\,p_m$$

At equilibrium, $p_f = p_m$. Phenotype frequencies differ by sex: males show the recessive phenotype with frequency $q$ and females with frequency $q^2$.

**Example**

Red–green color blindness (X-linked recessive) affects about 8% of males in many European-descent populations (approximate). Thus $q \approx 0.08$.

| Quantity | Calculation | Value |
| --- | --- | --- |
| Affected males | $q$ | 0.08 |
| Affected females | $q^2$ | 0.0064 |
| Carrier females | $2pq = 2(0.92)(0.08)$ | 0.1472 |

**Conclusion**: Because males express every X-linked allele they carry, X-linked recessive traits are far more common in males than in females.

#### Haploid and Organelle Genomes

For haploid loci (e.g., mitochondrial DNA, Y-linked markers in males, bacterial chromosomes), each individual carries one copy, so:

$$p = \frac{n_A}{N}$$

Mitochondrial and Y-chromosome haplotype frequencies are used to trace maternal and paternal lineages, respectively.

#### Multiple Loci and Haplotypes

The gene pool also contains information about allelic combinations across loci. For two loci with alleles $A/a$ and $B/b$, the haplotype frequency $p_{AB}$ is compared with the product of the allele frequencies. The difference is the **linkage disequilibrium** coefficient:

$$D = p_{AB} - p_A\,p_B$$

$D = 0$ means alleles at the two loci are associated at random. $D \neq 0$ means certain allele combinations occur more or less often than expected by chance.

### Workflow Diagram

```mermaid
flowchart TD
    A["Genotype counts: n_AA, n_Aa, n_aa"] --> B["Count allele copies: A = 2 n_AA + n_Aa"]
    B --> C["Divide by 2N total gene copies"]
    C --> D["Allele frequencies p and q"]
    D --> E["Expected genotype frequencies: p^2, 2pq, q^2"]
    E --> F["Compare observed vs expected using chi-square, df = 1"]
    F --> G{"Significant deviation?"}
    G -->|No| H["Consistent with Hardy-Weinberg proportions"]
    G -->|Yes| I["Investigate selection, nonrandom mating, population structure, genotyping error"]
```

### Statistical Precision of Estimates

An allele frequency computed from a sample is an estimate $\hat{p}$ of the true population value. With $N$ sampled diploid individuals (treating the $2N$ gene copies as independent), the standard error is:

$$SE(\hat{p}) = \sqrt{\frac{\hat{p}(1-\hat{p})}{2N}}$$

An approximate 95% confidence interval is $\hat{p} \pm 1.96\,SE(\hat{p})$.

**Example**

With $\hat{p} = 0.56$ and $N = 1000$:

$$SE = \sqrt{\frac{0.56 \times 0.44}{2000}} \approx 0.0111, \qquad 95\%\ \text{CI} \approx 0.56 \pm 0.022 = (0.538,\ 0.582)$$

**Key Points**

- Standard errors shrink with the square root of sample size.
- Rare alleles need very large samples to be estimated precisely. Relatedness among sampled individuals and population structure violate the independence assumption.
- For small samples or frequencies near 0 or 1, exact (binomial) or Bayesian intervals are preferable to the normal approximation.

### Testing Genotype Proportions

After estimating $p$ and $q$ from the data, the expected genotype counts are $Np^2$, $2Npq$, and $Nq^2$. A chi-square goodness-of-fit test compares them with observed counts:

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

For a biallelic locus there are 3 genotype classes, 1 estimated parameter ($p$), and therefore:

$$df = 3 - 1 - 1 = 1$$

The critical value at $\alpha = 0.05$ with 1 degree of freedom is 3.84.

**Example**

Observed counts in 1,000 individuals are $MM = 320$, $MN = 480$, and $NN = 200$.

- $\hat{p} = (640 + 480)/2000 = 0.56$ and $\hat{q} = 0.44$.
- Expected counts are 313.6 ($MM$), 492.8 ($MN$), and 193.6 ($NN$).

$$\chi^2 = \frac{(320-313.6)^2}{313.6} + \frac{(480-492.8)^2}{492.8} + \frac{(200-193.6)^2}{193.6} \approx 0.131 + 0.332 + 0.212 = 0.675$$

**Conclusion**: Since $0.675 < 3.84$, the null hypothesis of Hardy–Weinberg proportions is not rejected. The data are consistent with random mating and no strong disturbing force at this locus. A non-significant result does not prove equilibrium, because the test has low power for small samples and modest deviations. For rare alleles, exact tests are preferred because expected counts fall below the usual chi-square threshold of 5.

### Forces That Change Allele Frequencies

Five processes alter a gene pool. Each can be written as a change in $p$ per generation ($\Delta p$).

```mermaid
flowchart LR
    GP["Gene pool at generation t: allele frequency p"] --> MUT["Mutation: new alleles arise, small change in p"]
    GP --> MIG["Gene flow: alleles move between populations"]
    GP --> SEL["Natural selection: differential fitness"]
    GP --> DRIFT["Genetic drift: random sampling error"]
    GP --> NRM["Nonrandom mating: changes genotype frequencies, not p"]
    MUT --> NEXT["Gene pool at generation t+1"]
    MIG --> NEXT
    SEL --> NEXT
    DRIFT --> NEXT
    NRM --> NEXT
```

#### Mutation

With forward mutation rate $\mu$ ($A \to a$) and back mutation rate $\nu$ ($a \to A$):

$$\Delta p = \nu q - \mu p, \qquad \hat{p}_{\text{eq}} = \frac{\nu}{\mu + \nu}$$

Per-locus mutation rates are typically very small (often cited as roughly $10^{-5}$ to $10^{-6}$ per gene per generation, depending on the gene and organism), so mutation alone changes frequencies slowly. It is the ultimate source of new alleles.

#### Gene Flow (Migration)

If a fraction $m$ of a population's gene pool is replaced each generation by migrants with allele frequency $p_m$:

$$p' = (1-m)\,p + m\,p_m, \qquad \Delta p = m\,(p_m - p)$$

**Example**: With $p = 0.20$, $p_m = 0.60$, and $m = 0.10$: $\Delta p = 0.10(0.60 - 0.20) = 0.04$, so $p' = 0.24$. Gene flow homogenizes allele frequencies among populations.

#### Natural Selection

With genotype fitnesses $w_{AA}$, $w_{Aa}$, $w_{aa}$ and mean fitness $\bar{w}$:

$$\bar{w} = p^2 w_{AA} + 2pq\,w_{Aa} + q^2 w_{aa}, \qquad p' = \frac{p^2 w_{AA} + pq\,w_{Aa}}{\bar{w}}$$

**Example**

A recessive deleterious allele has $w_{AA} = 1$, $w_{Aa} = 1$, $w_{aa} = 0.8$, starting at $p = 0.5$:

$$\bar{w} = 0.25 + 0.50 + 0.20 = 0.95, \qquad p' = \frac{0.25 + 0.25}{0.95} \approx 0.526$$

**Conclusion**: The favored allele $A$ rises from 0.500 to about 0.526 in a single generation.

Selection can also maintain polymorphism. In heterozygote advantage (overdominance), the heterozygote is fittest and selection holds both alleles at a stable intermediate equilibrium. The sickle-cell allele ($HbS$) in malaria-endemic regions is the classic example. There, carriers have increased resistance to severe malaria, while $HbS/HbS$ individuals suffer sickle-cell disease. Carrier frequency in some malaria-endemic regions is commonly reported in the range of roughly 10–30% (approximate; varies by region).

#### Genetic Drift

In finite populations, allele frequencies fluctuate because only a random sample of gametes forms the next generation. For a population of $N$ diploid individuals (idealized Wright–Fisher model):

$$\mathrm{Var}(\Delta p) = \frac{p\,q}{2N}$$

**Example**: With $N = 50$ and $p = 0.5$, $\mathrm{Var}(\Delta p) = 0.25/100 = 0.0025$, so the standard deviation of change per generation is $0.05$.

**Key Points**

- Drift has stronger effects in small populations.
- The probability that a neutral allele eventually becomes fixed equals its current frequency.
- Drift reduces heterozygosity over time and increases differences among isolated populations.
- Founder effects and population bottlenecks are special cases of drift.

The **effective population size** $N_e$ is the size of an idealized population that would experience the same amount of drift as the real population. With unequal numbers of breeding males ($N_m$) and females ($N_f$):

$$N_e = \frac{4 N_m N_f}{N_m + N_f}$$

**Example**: With 10 males and 90 females, $N_e = 4(10)(90)/100 = 36$, far lower than the census size of 100.

#### Nonrandom Mating

Inbreeding and assortative mating change genotype frequencies without directly changing allele frequencies. With inbreeding coefficient $F$:

$$f_{AA} = p^2 + Fpq, \qquad f_{Aa} = 2pq(1-F), \qquad f_{aa} = q^2 + Fpq$$

Inbreeding raises homozygosity and exposes recessive alleles to selection, but $p$ is unchanged by the mating system itself.

### Summarizing Genetic Variation in a Gene Pool

| Measure | Formula | Interpretation |
| --- | --- | --- |
| Expected heterozygosity (gene diversity) | $H_e = 1 - \sum_{i=1}^{k} p_i^2$ | Probability two randomly drawn alleles differ; max for biallelic loci is 0.5 at $p = 0.5$ |
| Observed heterozygosity | $H_o = n_{Aa}/N$ | Direct fraction of heterozygotes |
| Inbreeding coefficient (fixation index) | $F = 1 - H_o/H_e$ | Positive: heterozygote deficit; negative: heterozygote excess |
| Minor allele frequency | $\mathrm{MAF} = \min(p,q)$ | Used to classify common (conventionally above 5%), low-frequency, and rare (below 1%) variants; cutoffs vary by field |
| Allelic richness | Number of distinct alleles | Sensitive to sample size and to loss of rare alleles by drift |

**Example**: For $p = 0.56$ and $q = 0.44$, $H_e = 1 - (0.3136 + 0.1936) = 0.4928$.

### Measuring Allele Frequencies in Practice

| Method | Principle | Notes |
| --- | --- | --- |
| Phenotype scoring | Classify traits and infer alleles | Works for codominant markers such as blood groups |
| Allozyme electrophoresis | Protein mobility variants | Historically important; detects only a subset of variation |
| Microsatellite (STR) genotyping | Length polymorphism of repeats | Highly polymorphic; widely used in conservation genetics |
| SNP arrays and genotyping assays | Targeted detection of known variants | High throughput; ascertainment bias is possible |
| Whole-genome or exome sequencing | Direct sequence reads | Detects rare and novel variants; frequency from genotype calls |
| Pooled sequencing (Pool-seq) | Sequence DNA of many individuals together | Allele frequency estimated from read proportions; subject to read-depth and pooling error |
| Reference databases | Aggregated allele counts (e.g., 1000 Genomes, gnomAD) | Frequencies are stratified by ancestry group; database versions and contents change over time |

**Sampling considerations**

- Sample individuals randomly with respect to the locus of interest.
- Avoid including close relatives, which inflates apparent frequencies of familial alleles.
- Define the population carefully. Mixing subpopulations with different frequencies creates an apparent heterozygote deficit (the Wahlund effect).

### Worked Examples of Real Gene Pools

| Example | Allele | Typical observation |
| --- | --- | --- |
| CCR5-Δ32 (HIV co-receptor deletion) | $\Delta 32$ | Approximately 10% allele frequency in northern European populations and near absent in East Asian and African populations (approximate; varies by sample) |
| Cystic fibrosis (CFTR) | Loss-of-function alleles | Carrier frequency about 1 in 25 in people of European ancestry (approximate) |
| ABO blood group | $I^A$, $I^B$, $i$ | Allele frequencies differ markedly among populations |
| Sickle-cell hemoglobin | $HbS$ | Higher in malaria-endemic regions, consistent with heterozygote advantage |
| Lactase persistence | Regulatory variants near *LCT* | Frequency differs strongly between populations with and without a history of dairy pastoralism |

### Code Implementation

The following Python script computes allele frequencies, a standard error, and a chi-square test of Hardy–Weinberg proportions from genotype counts. The p-value formula `erfc(sqrt(chi2/2))` is valid for 1 degree of freedom. Formatting and floating-point output may vary slightly between Python versions.

```python
import math

def allele_frequencies(genotype_counts):
    """genotype_counts: dict with keys 'AA', 'Aa', 'aa' for a biallelic locus."""
    n_AA = genotype_counts["AA"]
    n_Aa = genotype_counts["Aa"]
    n_aa = genotype_counts["aa"]
    n = n_AA + n_Aa + n_aa
    p = (2 * n_AA + n_Aa) / (2 * n)
    return p, 1 - p, n

def hardy_weinberg_chi_square(genotype_counts):
    p, q, n = allele_frequencies(genotype_counts)
    expected = {
        "AA": p ** 2 * n,
        "Aa": 2 * p * q * n,
        "aa": q ** 2 * n,
    }
    chi2 = sum(
        (genotype_counts[g] - expected[g]) ** 2 / expected[g] for g in expected
    )
    p_value = math.erfc(math.sqrt(chi2 / 2))  # df = 1 only
    return expected, chi2, p_value

counts = {"AA": 320, "Aa": 480, "aa": 200}
p, q, n = allele_frequencies(counts)
se = math.sqrt(p * q / (2 * n))
expected, chi2, pval = hardy_weinberg_chi_square(counts)

print(f"N = {n}, p = {p:.4f}, q = {q:.4f}")
print(f"SE(p) = {se:.4f}")
print("Expected:", {g: round(v, 2) for g, v in expected.items()})
print(f"chi-square = {chi2:.4f}, df = 1, p-value = {pval:.3f}")
```

**Output**

```text
N = 1000, p = 0.5600, q = 0.4400
SE(p) = 0.0111
Expected: {'AA': 313.6, 'Aa': 492.8, 'aa': 193.6}
chi-square = 0.6747, df = 1, p-value = 0.411
```

The following script simulates genetic drift with a simple Wright–Fisher model. Each generation, $2N$ gene copies are drawn at random using the current allele frequency. Results are stochastic, so trajectories differ with the random seed and Python's random number generator implementation.

```python
import random

def wright_fisher(p0, n_diploid, generations, seed=1):
    random.seed(seed)
    p = p0
    trajectory = [p]
    copies = 2 * n_diploid
    for _ in range(generations):
        k = sum(random.random() < p for _ in range(copies))
        p = k / copies
        trajectory.append(p)
        if p in (0.0, 1.0):  # loss or fixation
            break
    return trajectory

small = wright_fisher(p0=0.5, n_diploid=20, generations=100)
large = wright_fisher(p0=0.5, n_diploid=2000, generations=100)
print(f"N=20:   final p = {small[-1]:.3f} after {len(small)-1} generations")
print(f"N=2000: final p = {large[-1]:.3f} after {len(large)-1} generations")
```

**Conclusion**: Typical runs show the small population drifting far from 0.5 (often reaching 0 or 1), while the large population stays close to the starting frequency.

### Common Pitfalls and Misconceptions

- **"Dominant alleles are more common."** Dominance describes how alleles are expressed. Many dominant disease alleles (e.g., Huntington's disease) are rare, and many recessive alleles are common.
- **"Recessive alleles disappear over time."** Under Hardy–Weinberg conditions, frequencies are stable regardless of dominance. Recessive alleles persist, hidden in heterozygotes.
- **Confusing allele and genotype frequencies.** A 50:50 allele ratio does not imply 50% heterozygotes. At $p = q = 0.5$, the Hardy–Weinberg heterozygote frequency is 0.5, but real populations can deviate.
- **Applying the square-root method without checking assumptions.** $\hat{q} = \sqrt{q^2}$ presumes Hardy–Weinberg proportions. Inbreeding or selection biases the estimate.
- **Using the wrong denominator.** The denominator for diploid autosomal loci is $2N$ gene copies, not $N$ individuals. For X-linked loci it is $2N_f + N_m$.
- **Counting degrees of freedom incorrectly.** The Hardy–Weinberg chi-square for a biallelic locus has 1 degree of freedom, not 2, because $p$ is estimated from the data.
- **Equating census size with $N_e$.** Unequal sex ratios, variance in reproductive success, and fluctuating population size lower the effective population size.
- **Ignoring population structure.** Pooling genetically distinct subpopulations changes apparent allele and genotype frequencies.

### Practice Problems

1. A sample of 200 individuals has 90 $AA$, 80 $Aa$, and 30 $aa$. Calculate $p$ and $q$.

   **Answer**: $p = (180 + 80)/400 = 0.65$ and $q = 0.35$.
2. Albinism (autosomal recessive) occurs in about 1 in 20,000 people in a population assumed to be in Hardy–Weinberg proportions. Estimate the carrier frequency.

   **Answer**: $q = \sqrt{0.00005} \approx 0.00707$, $p \approx 0.99293$, and $2pq \approx 0.0140$ (about 1 in 71).
3. A mainland population has $p_m = 0.60$ and an island population has $p = 0.20$. If 10% of the island gene pool is replaced by migrants each generation, what is $p$ after one generation?

   **Answer**: $p' = 0.9(0.20) + 0.1(0.60) = 0.24$.
4. A breeding population has 10 males and 90 females. Calculate $N_e$.

   **Answer**: $N_e = 4(10)(90)/(10 + 90) = 36$.
5. In a population, 8% of males are red–green colorblind (X-linked recessive). What fraction of females are expected to be colorblind?

   **Answer**: $q^2 = 0.08^2 = 0.0064$ (0.64%).

### Summary

**Key Points**

- The gene pool is the total of alleles in a breeding population. Allele frequency measures the share of each allele in it.
- Allele frequencies are computed by gene counting (for codominant loci) or estimated indirectly from phenotypes using Hardy–Weinberg assumptions.
- Formulas differ for autosomal, X-linked, haploid, and multiallelic loci, so use the correct denominator.
- Estimates carry sampling error, quantified by $SE(\hat{p}) = \sqrt{\hat{p}(1-\hat{p})/(2N)}$.
- Mutation, gene flow, selection, and drift change allele frequencies, while nonrandom mating changes genotype frequencies without changing allele frequencies.
- Heterozygosity and related indices summarize the amount of variation held in a gene pool.

**Related Topics**

- Hardy–Weinberg equilibrium and extensions (multiple alleles, X-linked loci)
- Genetic drift, founder effects, and population bottlenecks
- Natural selection models (directional, balancing, disruptive)
- Gene flow and population structure ($F_{ST}$)
- Effective population size and conservation genetics
- Linkage disequilibrium and haplotype analysis
- Mutation–selection balance and heterozygote advantage
- Coalescent theory and neutral theory of molecular evolution
- Allele frequency spectrum and population genomics databases