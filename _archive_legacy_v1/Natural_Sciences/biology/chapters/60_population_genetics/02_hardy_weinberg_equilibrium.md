## Hardy Weinberg Equilibrium


### Overview

The **Hardy-Weinberg principle** (also called Hardy-Weinberg equilibrium, HWE, or Hardy-Weinberg law) is the foundational null model of population genetics. It states that in a large, randomly mating population, in the absence of mutation, migration, and selection, **allele frequencies remain constant from generation to generation**, and **genotype frequencies reach the proportions $p^2 : 2pq : q^2$ (for a biallelic locus) after a single generation of random mating**.

The principle was published independently in 1908 by the English mathematician G. H. Hardy and the German physician Wilhelm Weinberg. Hardy's contribution was a short letter to *Science* responding to a question from the geneticist R. C. Punnett about why dominant alleles do not automatically increase in frequency. Weinberg presented a more general treatment, including multiple alleles and extensions, in a lecture to a scientific society in Stuttgart. The principle is sometimes referred to as the Hardy-Weinberg-Castle law, since William Castle also described related ideas in 1903.

The importance of HWE is conceptual and practical:

- **Conceptual:** It shows that Mendelian inheritance alone does not change allele frequencies and that particulate inheritance preserves variation, resolving a problem with blending inheritance (in which variation would be halved each generation).
- **Practical:** It serves as a baseline. Deviations from HWE signal that one or more of the underlying assumptions are violated, which may indicate selection, inbreeding, population structure, or technical artifacts such as genotyping errors.

**Key Points**

- HWE is a **null model**, not a description of what real populations look like. Its value lies in the predictions it generates and the deviations it reveals.
- Under HWE, allele frequencies stay constant and genotype frequencies are determined by allele frequencies alone.
- For an autosomal locus, HWE genotype proportions are established after **one generation** of random mating, regardless of the starting genotype frequencies (provided allele frequencies are equal in the two sexes).
- HWE genotype proportions do not prove the absence of evolutionary forces. Weak forces may be undetectable at typical sample sizes.
- The principle extends to multiple alleles, sex-linked loci, polyploids, and multiple loci (where equilibrium is approached gradually).

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Hardy-Weinberg equilibrium (HWE)** | The state in which genotype frequencies equal the products predicted from allele frequencies under random mating |
| **Allele frequency** | Proportion of copies of a gene in the population that are a given allele ($p$, $q$) |
| **Genotype frequency** | Proportion of individuals with a given genotype |
| **Random mating (panmixia)** | Mating in which the probability of pairing is independent of genotype at the locus |
| **Null model** | A baseline model against which observed data are compared to detect departures |
| **Wahlund effect** | Deficit of heterozygotes in a pooled sample arising from population substructure |
| **Inbreeding coefficient ($F$)** | Probability that two alleles at a locus in an individual are identical by descent; also a measure of heterozygote deficit relative to HWE |
| **Linkage equilibrium** | Random association of alleles at different loci |
| **Linkage disequilibrium (LD)** | Non-random association of alleles at different loci |
| **Null allele** | An allele that fails to be detected by a genotyping assay, often causing apparent homozygote excess |

### Assumptions of the Hardy-Weinberg Model

For a diploid, sexually reproducing organism, the classic assumptions are:

| # | Assumption | Consequence if Violated |
| --- | --- | --- |
| 1 | **No mutation** | New alleles enter, and frequencies change slowly |
| 2 | **No gene flow (migration)** | Allele frequencies shift toward the source population |
| 3 | **Random mating** | Genotype frequencies deviate from $p^2 : 2pq : q^2$ (allele frequencies unchanged by mating alone) |
| 4 | **No natural selection** | Allele frequencies change according to differential fitness |
| 5 | **Very large population size** | Genetic drift changes allele frequencies randomly |

Additional implicit assumptions include:

- **Discrete (non-overlapping) generations** in the simplest formulation.
- **Equal allele frequencies in males and females** for a single-generation approach to equilibrium at autosomal loci.
- **Equal viability and fertility of genotypes**, which restates the no-selection assumption.
- **No systematic error in genotyping or sampling.**

[Inference] No natural population satisfies all assumptions exactly, so HWE should be viewed as an approximation whose adequacy depends on how strong the departures are relative to the resolution of the data.

### Mathematical Derivation

#### Two Alleles at One Autosomal Locus

Consider a locus with alleles $A$ and $a$ in a diploid population. Let $p$ denote the frequency of $A$ and $q$ the frequency of $a$, with:

$$p + q = 1$$

Under random mating, gametes unite at random, so the frequency of each zygotic genotype is the product of the frequencies of the gametes forming it.

- $AA$ requires an $A$ from each parent: $p \times p = p^2$
- $aa$ requires an $a$ from each parent: $q \times q = q^2$
- $Aa$ can form in two ways ($A$ from mother and $a$ from father, or the reverse): $2pq$

This gives the Hardy-Weinberg genotype frequencies:

$$(p + q)^2 = p^2 + 2pq + q^2 = 1$$

#### Proof That Allele Frequencies Remain Constant

Starting from HWE genotype frequencies $f_{AA} = p^2$, $f_{Aa} = 2pq$, $f_{aa} = q^2$, the frequency of $A$ in the next generation's gametes is:

$$p' = f_{AA} + \tfrac{1}{2} f_{Aa} = p^2 + pq = p(p + q) = p$$

Therefore $p' = p$, and the allele frequency is unchanged.

#### Proof That Equilibrium Is Reached in One Generation

Suppose the initial genotype frequencies are arbitrary: $D$ for $AA$, $H$ for $Aa$, and $R$ for $aa$, with $D + H + R = 1$. The allele frequencies are:

$$p = D + \tfrac{1}{2}H, \qquad q = R + \tfrac{1}{2}H$$

Random union of gametes drawn from a pool with these frequencies produces offspring in proportions $p^2 : 2pq : q^2$, regardless of the values of $D$, $H$, and $R$. The offspring allele frequency remains $p$, so equilibrium is maintained thereafter.

**Example**

A population starts with $f_{AA} = 0.50$, $f_{Aa} = 0.20$, $f_{aa} = 0.30$.

- $p = 0.50 + 0.10 = 0.60$, $q = 0.30 + 0.10 = 0.40$
- After one generation of random mating: $f_{AA} = 0.36$, $f_{Aa} = 0.48$, $f_{aa} = 0.16$
- Allele frequencies of the new generation: $p' = 0.36 + 0.24 = 0.60$

**Output**

Despite a very different starting genotype distribution (excess homozygotes), the population reaches HWE proportions in a single generation, and $p$ is unchanged at 0.60.

```python
def hwe_one_generation(f_AA, f_Aa, f_aa):
    """Return allele frequencies and post-random-mating genotype frequencies."""
    p = f_AA + 0.5 * f_Aa
    q = 1 - p
    return p, q, (p**2, 2 * p * q, q**2)

p, q, geno = hwe_one_generation(0.50, 0.20, 0.30)
print(f"p = {p:.2f}, q = {q:.2f}")
print(f"HWE genotype freqs: AA={geno[0]:.2f}, Aa={geno[1]:.2f}, aa={geno[2]:.2f}")
```

### Geometric and Graphical Views

#### The Punnett Square Representation

|  | $A$ ($p$) | $a$ ($q$) |
| --- | --- | --- |
| **$A$ ($p$)** | $AA$: $p^2$ | $Aa$: $pq$ |
| **$a$ ($q$)** | $Aa$: $pq$ | $aa$: $q^2$ |

The two off-diagonal cells sum to $2pq$.

#### Heterozygosity as a Function of Allele Frequency

The heterozygote frequency $2pq$ is maximized at $p = q = 0.5$, where it equals 0.5. It approaches zero as either allele becomes rare. For a rare allele with frequency $q$, the heterozygote frequency is approximately $2q$, whereas the homozygote frequency is $q^2$, so rare alleles reside mostly in heterozygotes.

| $q$ | $q^2$ (aa) | $2pq$ (Aa) | Carrier-to-affected ratio ($2pq / q^2$) |
| --- | --- | --- | --- |
| 0.5 | 0.2500 | 0.5000 | 2.0 |
| 0.1 | 0.0100 | 0.1800 | 18.0 |
| 0.01 | 0.0001 | 0.0198 | 198 |
| 0.001 | 0.000001 | 0.001998 | about 1998 |

The **De Finetti diagram** (a ternary plot of the three genotype frequencies) shows HWE proportions as a parabola inside a triangle: for each value of $p$, the equilibrium genotype frequencies lie on the curve $f_{Aa}^2 = 4 f_{AA} f_{aa}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif">
<title>Genotype Frequencies Versus Allele Frequency (svg_diagram)</title>
<rect width="640" height="340" fill="#fbfcff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Genotype Frequencies Versus Allele Frequency (svg_diagram)</text>

<line x1="80" y1="290" x2="580" y2="290" stroke="#333" stroke-width="2" />
<line x1="80" y1="290" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="330" y="325" text-anchor="middle" font-size="13">Frequency of allele A (p)</text>
<text x="30" y="175" font-size="13" transform="rotate(-90 30 175)" text-anchor="middle">Genotype frequency</text>
<text x="80" y="306" text-anchor="middle" font-size="11">0</text>
<text x="330" y="306" text-anchor="middle" font-size="11">0.5</text>
<text x="580" y="306" text-anchor="middle" font-size="11">1.0</text>
<text x="68" y="294" text-anchor="end" font-size="11">0</text>
<text x="68" y="174" text-anchor="end" font-size="11">0.5</text>
<text x="68" y="64" text-anchor="end" font-size="11">1.0</text>

<path d="M80,290 C250,285 420,230 580,64" fill="none" stroke="#1565c0" stroke-width="3" />

<path d="M80,64 C240,230 410,285 580,290" fill="none" stroke="#2e7d32" stroke-width="3" />

<path d="M80,290 C180,200 250,175 330,174 C410,175 480,200 580,290" fill="none" stroke="#c62828" stroke-width="3" />
<text x="520" y="120" font-size="13" fill="#1565c0">AA (p²)</text>
<text x="110" y="120" font-size="13" fill="#2e7d32">aa (q²)</text>
<text x="335" y="160" font-size="13" fill="#c62828">Aa (2pq)</text>
</svg>

### Extensions of the Hardy-Weinberg Principle

#### Multiple Alleles

For a locus with $k$ alleles $A_1, \dots, A_k$ with frequencies $p_1, \dots, p_k$ (where $\sum p_i = 1$), the equilibrium genotype frequencies are:

$$f(A_iA_i) = p_i^2, \qquad f(A_iA_j) = 2p_ip_j \quad (i \neq j)$$

The sum over all genotypes is $\left(\sum_i p_i\right)^2 = 1$.

**Example: ABO blood group**

With allele frequencies $p(I^A) = 0.3$, $p(I^B) = 0.1$, $p(i) = 0.6$:

| Phenotype | Frequency |
| --- | --- |
| Type A ($I^AI^A + I^Ai$) | $0.09 + 0.36 = 0.45$ |
| Type B ($I^BI^B + I^Bi$) | $0.01 + 0.12 = 0.13$ |
| Type AB ($I^AI^B$) | $0.06$ |
| Type O ($ii$) | $0.36$ |

**Output**

The four phenotype frequencies sum to 1.00. Observed phenotype frequencies deviating markedly from these expectations would indicate a departure from the model or an error in allele frequency estimation.

#### X-Linked Loci

For a locus on the X chromosome in an XY sex-determination system, females are diploid and males hemizygous. Let $q_f$ and $q_m$ denote the frequency of allele $a$ in females and males.

- Male phenotype frequency equals $q_m$ (hemizygous).
- Female genotype frequencies under HWE: $p_f^2$, $2p_fq_f$, $q_f^2$ (after equilibrium).

If allele frequencies differ between the sexes, equilibrium is not reached in one generation. Males inherit their X from their mother, and females inherit one X from each parent, so the sex-specific frequencies in the next generation are:

$$q_m' = q_f, \qquad q_f' = \tfrac{1}{2}(q_f + q_m)$$

The difference between the sexes halves and changes sign every generation:

$$q_f' - q_m' = \tfrac{1}{2}(q_m - q_f)$$

so the difference decays geometrically as $(-\tfrac{1}{2})^t$, and the overall frequency is $\bar{q} = \tfrac{2}{3}q_f + \tfrac{1}{3}q_m$ (constant).

**Example**

Initial $q_f = 0.0$ and $q_m = 0.6$, so $\bar{q} = 0.2$.

| Generation | $q_m$ | $q_f$ | $q_f - q_m$ |
| --- | --- | --- | --- |
| 0 | 0.600 | 0.000 | -0.600 |
| 1 | 0.000 | 0.300 | 0.300 |
| 2 | 0.300 | 0.150 | -0.150 |
| 3 | 0.150 | 0.225 | 0.075 |
| 4 | 0.225 | 0.1875 | -0.0375 |

**Output**

Both sexes converge on $\bar{q} = 0.2$ with oscillating damping. For a recessive X-linked trait at equilibrium, the frequency in males is $q$ and in females is $q^2$, so affected males are far more frequent than affected females.

```python
def x_linked_convergence(q_f, q_m, generations):
    rows = [(0, q_m, q_f)]
    for g in range(1, generations + 1):
        q_m, q_f = q_f, 0.5 * (q_f + q_m)
        rows.append((g, q_m, q_f))
    return rows

for g, qm, qf in x_linked_convergence(q_f=0.0, q_m=0.6, generations=6):
    print(f"gen {g}: q_m={qm:.4f}, q_f={qf:.4f}, diff={qf - qm:+.4f}")
```

#### Polyploids

In autotetraploids under random chromosome segregation, genotype frequencies at equilibrium follow a binomial expansion of degree 4, and the approach to equilibrium is not complete in a single generation, unlike diploids. [Inference] The exact behavior depends on the meiotic model (random chromosome versus random chromatid segregation, and the degree of double reduction).

#### Two or More Loci

For two loci, HWE proportions at each locus are reached in one generation, but the joint gamete (haplotype) frequencies approach linkage equilibrium only gradually. If $D$ is the linkage disequilibrium coefficient and $r$ is the recombination fraction, then after $t$ generations:

$$D_t = D_0 (1 - r)^t$$

Loosely linked loci ($r$ near 0.5) approach linkage equilibrium quickly, whereas tightly linked loci retain disequilibrium for many generations.

**Example**

With $D_0 = 0.2$ and $r = 0.1$, after 10 generations: $D_{10} = 0.2 \times 0.9^{10} \approx 0.0697$.

### Applications

#### 1. Estimating Allele Frequencies from Phenotypes

When one allele is completely recessive, HWE allows estimation of the recessive allele frequency from the recessive phenotype frequency $f_{aa}$:

$$q = \sqrt{f_{aa}}$$

**Example: Cystic fibrosis carrier frequency (illustrative numbers)**

Suppose a recessive disease affects 1 in 2,500 individuals in a population.

- $q^2 = 1/2500 = 0.0004$, so $q = 0.02$
- $p = 0.98$
- Carrier frequency $= 2pq = 2(0.98)(0.02) = 0.0392$, or about 1 in 26

**Output**

About 3.9% of the population would be carriers, roughly 1 in 26. These figures are illustrative; actual frequencies differ among populations, and estimates from phenotype depend on the HWE assumption holding for the disease locus.

#### 2. Genetic Counseling and Risk Calculation

Given a population carrier frequency $2pq$, the probability that a couple with no family history has an affected child is approximately:

$$P(\text{affected}) = (2pq)^2 \times \tfrac{1}{4}$$

Using the previous example: $(0.0392)^2 \times 0.25 \approx 3.84 \times 10^{-4}$, consistent with $q^2 = 4 \times 10^{-4}$ (the small discrepancy arises because the calculation used the rounded carrier frequency and the approximation that $p \approx 1$; the exact relation yields $q^2$ when all genotype combinations are considered).

#### 3. Quality Control in Genotyping and GWAS

Deviation from HWE in control samples at a marker is a standard quality-control check for genotyping error, since systematic calling errors (e.g., heterozygotes miscalled as homozygotes) produce departures. Typical GWAS pipelines filter markers with very small HWE $p$-values in controls (thresholds such as $10^{-6}$ are used in many studies, though thresholds vary). In cases, HWE deviation in **cases** can reflect true association with disease, so filtering is usually applied to controls only.

#### 4. Detecting Population Structure and Inbreeding

Systematic heterozygote deficits across many loci suggest inbreeding or population substructure (Wahlund effect). Wright's inbreeding coefficient generalizes the HWE proportions:

$$f_{AA} = p^2 + Fpq, \qquad f_{Aa} = 2pq(1 - F), \qquad f_{aa} = q^2 + Fpq$$

where $F$ ranges from 0 (random mating) to 1 (complete inbreeding). The estimator based on observed and expected heterozygosity is:

$$\hat{F} = 1 - \frac{H_o}{H_e}$$

**Example**

A sample has $p = 0.6$, $q = 0.4$ ($H_e = 0.48$) and observed heterozygosity $H_o = 0.36$.

$$\hat{F} = 1 - \frac{0.36}{0.48} = 0.25$$

**Output**

The heterozygote deficit corresponds to $F = 0.25$, equivalent to the inbreeding coefficient of offspring from full-sibling mating. Expected genotype frequencies are $AA = 0.36 + 0.25(0.24) = 0.42$, $Aa = 0.48(0.75) = 0.36$, $aa = 0.16 + 0.06 = 0.22$.

#### 5. Forensics and Population Databases

DNA profile match probabilities multiply genotype frequencies across loci, using HWE proportions at each locus and linkage equilibrium among loci. Corrections (such as the $\theta$ or $F_{ST}$ correction) adjust for population substructure.

### Statistical Testing for Hardy-Weinberg Equilibrium

#### Chi-Square Goodness-of-Fit Test

1. Compute allele frequencies from observed genotype counts.
2. Compute expected genotype counts under HWE.
3. Compute the test statistic:

$$\chi^2 = \sum_{g} \frac{(O_g - E_g)^2}{E_g}$$

4. Compare with a $\chi^2$ distribution with degrees of freedom:

$$df = (\text{number of genotype classes}) - (\text{number of independent allele frequencies estimated}) - 1$$

For a biallelic locus, there are 3 genotype classes and 1 independent allele frequency estimated, so $df = 3 - 1 - 1 = 1$. For $k$ alleles, $df = \dfrac{k(k-1)}{2}$.

**Example**

A sample of 1,000 individuals has counts $AA = 298$, $Aa = 489$, $aa = 213$.

- $p = (2 \times 298 + 489) / 2000 = 1085/2000 = 0.5425$, $q = 0.4575$
- Expected: $AA = 1000 \times 0.5425^2 = 294.3$, $Aa = 1000 \times 2(0.5425)(0.4575) = 496.4$, $aa = 1000 \times 0.4575^2 = 209.3$
- $\chi^2 = \dfrac{(298 - 294.3)^2}{294.3} + \dfrac{(489 - 496.4)^2}{496.4} + \dfrac{(213 - 209.3)^2}{209.3} \approx 0.046 + 0.110 + 0.065 = 0.221$
- Critical value at $\alpha = 0.05$ with $df = 1$ is 3.84.

**Output**

$\chi^2 \approx 0.22 < 3.84$, so there is no evidence of departure from HWE. The result does not prove equilibrium, only that any departure is not detectable at this sample size.

#### Exact Test

For small samples or rare alleles, chi-square approximations are poor because expected counts are small. The exact test for HWE (Wigginton, Cutler, and Abecasis, 2005, among others) conditions on the observed allele counts and computes the probability of the observed heterozygote count, summing probabilities of outcomes as or less probable. It is widely used in genomic pipelines.

```python
import numpy as np
from scipy.stats import chi2

def hwe_chisq(n_AA, n_Aa, n_aa):
    N = n_AA + n_Aa + n_aa
    p = (2 * n_AA + n_Aa) / (2 * N)
    q = 1 - p
    obs = np.array([n_AA, n_Aa, n_aa], dtype=float)
    exp = N * np.array([p**2, 2 * p * q, q**2])
    stat = ((obs - exp) ** 2 / exp).sum()
    pval = chi2.sf(stat, df=1)
    return p, q, exp, stat, pval

p, q, exp, stat, pval = hwe_chisq(298, 489, 213)
print(f"p={p:.4f}, q={q:.4f}")
print("Expected:", np.round(exp, 1))
print(f"chi-square={stat:.3f}, p-value={pval:.3f}")

# Exact test (Wigginton et al. 2005 algorithm) is available in libraries such as
# statsmodels or specialized genetics packages; implementations and defaults vary.
```

#### Power and Interpretation

- Tests have low power when departures from HWE are small or samples are limited, so failure to reject does not confirm equilibrium.
- With very large samples (e.g., biobanks), even trivial departures become statistically significant, so effect-size measures such as $\hat{F}$ should accompany $p$-values.
- Multiple testing correction is required when testing thousands or millions of loci.

### Causes of Deviation from Hardy-Weinberg Proportions

| Cause | Typical signature |
| --- | --- |
| **Inbreeding or assortative mating (positive)** | Heterozygote deficit, homozygote excess; allele frequencies unchanged |
| **Negative assortative mating** | Heterozygote excess |
| **Population substructure (Wahlund effect)** | Heterozygote deficit in pooled samples when subpopulations have different allele frequencies |
| **Selection (e.g., against a genotype)** | Genotype frequencies differ from expectation; allele frequencies change across generations |
| **Heterozygote advantage** | Possible heterozygote excess in adults |
| **Genotyping error or allelic dropout** | Apparent heterozygote deficit; more common at low-quality sites |
| **Null alleles** | Apparent excess of homozygotes |
| **Copy-number variation or paralogous mapping** | Apparent excess of heterozygotes |
| **Recent admixture** | Genotype frequency departures until mixing proceeds |
| **Gene flow** | Allele frequency changes, and mixtures of source populations create Wahlund-like patterns |
| **Small population size (drift)** | Random departures, particularly at rare alleles |
| **Sampling bias (e.g., related individuals in the sample)** | Spurious deviations |

**The Wahlund effect quantified**

For a pooled sample from $K$ equal-sized subpopulations with allele frequencies $p_i$, the pooled heterozygosity expected under random mating within each subpopulation is:

$$H_{obs} = 2\overline{pq}_{\text{within}} = 2\bar{p}\bar{q} - 2\,\text{Var}(p)$$

so the deficit relative to the pooled HWE expectation $2\bar{p}\bar{q}$ is $2\,\text{Var}(p)$, where $\text{Var}(p)$ is the variance of allele frequency among subpopulations.

**Example**

Two equally sized subpopulations with $p_1 = 0.2$ and $p_2 = 0.8$, each in HWE internally.

- $\bar{p} = 0.5$, $\text{Var}(p) = 0.09$
- Pooled $H_{obs} = 0.5 \times (2 \times 0.2 \times 0.8) + 0.5 \times (2 \times 0.8 \times 0.2) = 0.32$
- Expected under pooled HWE: $2(0.5)(0.5) = 0.50$
- Deficit: $0.50 - 0.32 = 0.18 = 2 \times 0.09$

**Output**

The pooled sample shows a heterozygote deficit of 0.18, yielding $\hat{F} = 1 - 0.32/0.50 = 0.36$, even though random mating occurs within each subpopulation. This is why population structure must be ruled out before interpreting an $F$ deficit as inbreeding.

### How Violations Change the Model

#### Selection

If genotypes differ in fitness, allele frequencies change:

$$\Delta p = \frac{pq\left[p(w_{AA} - w_{Aa}) + q(w_{Aa} - w_{aa})\right]}{\bar{w}}, \qquad \bar{w} = p^2 w_{AA} + 2pq\, w_{Aa} + q^2 w_{aa}$$

Genotype frequencies in zygotes still follow $p^2 : 2pq : q^2$ under random mating, but adult frequencies (after selection) differ from these proportions.

**Example**

Recessive lethal: $w_{AA} = w_{Aa} = 1$, $w_{aa} = 0$. Then $\bar{w} = 1 - q^2$ and:

$$q' = \frac{q(1 - q)}{1 - q^2} = \frac{q}{1 + q}$$

For $q_0 = 0.5$: $q_1 = 0.333$, $q_2 = 0.25$, $q_3 = 0.20$. After $t$ generations, $q_t = \dfrac{q_0}{1 + t\,q_0}$, so the allele declines slowly when rare because most copies reside in heterozygotes, which are shielded from selection.

#### Drift

In a finite population of effective size $N_e$, allele frequency changes randomly with variance $p(1-p)/(2N_e)$ per generation, and heterozygosity decays as:

$$H_t = H_0\left(1 - \frac{1}{2N_e}\right)^t$$

#### Non-Random Mating

Partial self-fertilization with selfing rate $s$ gives an equilibrium inbreeding coefficient:

$$F = \frac{s}{2 - s}$$

so a population with 50% selfing has $F = 0.5/1.5 \approx 0.333$ at equilibrium. Allele frequencies remain unchanged by inbreeding alone.

```mermaid
flowchart TD
    A[Sample genotypes at a locus] --> B[Estimate allele frequencies p and q]
    B --> C[Compute expected genotype counts: p2, 2pq, q2]
    C --> D[Compare with observed counts: chi-square or exact test]
    D --> E{Significant departure?}
    E -->|No| F[Consistent with HWE at this power]
    E -->|Yes| G[Investigate causes]
    G --> H[Genotyping error or null alleles]
    G --> I[Population structure or admixture]
    G --> J[Inbreeding or assortative mating]
    G --> K[Selection or true biological effect]
    F --> L[Proceed with analysis assuming HWE]
```

### Worked Example: Comprehensive HWE Analysis

**Scenario:** A recessive phenotype occurs in 1 in 1,600 newborns of a large, randomly mating population.

**Step 1: Estimate $q$**

$$q^2 = \frac{1}{1600} = 0.000625 \;\Rightarrow\; q = 0.025, \quad p = 0.975$$

**Step 2: Genotype frequencies**

| Genotype | Frequency |
| --- | --- |
| $AA$ | $p^2 = 0.950625$ |
| $Aa$ | $2pq = 0.04875$ |
| $aa$ | $q^2 = 0.000625$ |

**Step 3: Carrier frequency**

About 4.9% of individuals are carriers, roughly 1 in 20.5, which is about 78 times the number of affected individuals.

**Step 4: Effect of selection against the recessive homozygote**

If affected individuals do not reproduce ($s = 1$), the equilibrium between mutation and selection satisfies $\hat{q} \approx \sqrt{\mu/s}$. With $\hat{q} = 0.025$ and $s = 1$, the implied recessive mutation rate is $\mu \approx \hat{q}^2 = 6.25 \times 10^{-4}$, which is high for a typical single locus, suggesting that other forces (such as heterozygote advantage or founder effects) may contribute. [Inference] This is a hypothetical calculation, and real disease alleles vary in the balance of forces maintaining them.

**Step 5: Simulate allele frequency change if affected individuals cannot reproduce**

```python
def recessive_lethal_trajectory(q0, generations):
    q = q0
    out = [q]
    for _ in range(generations):
        q = q / (1 + q)
        out.append(q)
    return out

traj = recessive_lethal_trajectory(0.025, 100)
for g in (0, 10, 25, 50, 100):
    print(f"gen {g:>3}: q = {traj[g]:.4f}")
```

**Output**

Starting from $q_0 = 0.025$, the allele frequency falls to $q_{100} = \dfrac{0.025}{1 + 100(0.025)} \approx 0.0071$. Removal of a rare recessive allele through selection against homozygotes alone is very slow, halving the frequency requires about 40 generations at this starting point.

### Common Misconceptions

- **Misconception:** "HWE means a population is not evolving."

  **Clarification:** HWE proportions can be present even when evolutionary forces are acting weakly, and genotype proportions after a single generation of random mating hold regardless of whether allele frequencies were changing in previous generations. The principle states that Mendelian inheritance alone does not change frequencies.
- **Misconception:** "Real populations must be in HWE."

  **Clarification:** HWE is a null hypothesis. Real populations frequently depart from it, and the departures are informative.
- **Misconception:** "Dominant alleles increase in frequency over time."

  **Clarification:** Dominance does not change allele frequency. Under HWE, frequencies remain constant regardless of dominance.
- **Misconception:** "The 5 assumptions must all be met exactly for the model to be useful."

  **Clarification:** The model serves as an approximation and a baseline. Its usefulness depends on the magnitude of violations, and the size of resulting deviations can be evaluated statistically.
- **Misconception:** "A non-significant HWE test proves the population is in equilibrium."

  **Clarification:** Failing to reject the null does not confirm it, particularly with small samples or low power.
- **Misconception:** "HWE deviations at a marker always indicate genotyping error."

  **Clarification:** Deviations can also arise from inbreeding, substructure, selection, or true association, so the source should be evaluated rather than assumed.
- **Misconception:** "HWE applies to all loci simultaneously in one generation."

  **Clarification:** Genotype proportions at each single locus reach equilibrium in one generation, but multi-locus (haplotype) equilibrium is approached gradually depending on recombination.

### Limitations and Caveats

- The classical model assumes infinite population size, discrete generations, and equal allele frequencies between the sexes, none of which hold exactly in real populations.
- Statistical tests for HWE have limited power for detecting weak selection or modest inbreeding, and they can be overpowered in very large samples.
- The chi-square approximation is unreliable when expected counts are small, and exact tests are preferable for rare alleles.
- Estimating allele frequencies from phenotypes under dominance relies on HWE, so circular reasoning arises if the same data are used to test HWE.
- Deviations from HWE are non-specific: the same pattern can arise from different causes, so additional information (family data, geography, genome-wide patterns) is needed to distinguish them.
- Thresholds used in quality control filters (such as specific $p$-value cutoffs) are conventions that vary across studies and platforms.
- Code examples use simplified assumptions, and outputs depend on parameters and implementation.

### Study Summary Table

| Concept | Formula or Statement | Notes |
| --- | --- | --- |
| Allele frequencies | $p + q = 1$ | Two-allele case |
| HWE genotype frequencies | $p^2 + 2pq + q^2 = 1$ | Reached after one generation of random mating |
| Constancy of $p$ | $p' = p^2 + pq = p$ | Mendelian segregation preserves frequencies |
| Estimate $q$ from recessive phenotype | $q = \sqrt{f_{aa}}$ | Requires HWE |
| Carrier frequency | $2pq \approx 2q$ for rare alleles | Most rare alleles are in heterozygotes |
| Multiple alleles | $p_i^2$ and $2p_ip_j$ | Extension to $k$ alleles |
| Chi-square df (biallelic) | 1 | $df = k(k-1)/2$ for $k$ alleles |
| Inbreeding generalization | $f_{Aa} = 2pq(1 - F)$ | $F$ measures heterozygote deficit |
| Wahlund deficit | $2\,\text{Var}(p)$ | From population substructure |
| X-linked convergence | Difference halves and changes sign each generation | Overall $\bar{q} = \tfrac{2}{3}q_f + \tfrac{1}{3}q_m$ |
| Linkage disequilibrium decay | $D_t = D_0(1-r)^t$ | Approach to multi-locus equilibrium |
| Selfing equilibrium | $F = s/(2 - s)$ | Partial self-fertilization |

**Conclusion**

The Hardy-Weinberg principle establishes that random mating and Mendelian segregation, in the absence of other evolutionary forces, preserve allele frequencies and generate genotype frequencies of $p^2 : 2pq : q^2$ in a single generation. Its power lies in serving as a null model: it explains why variation persists, allows estimation of allele and carrier frequencies from limited data, supports genetic counseling and forensic calculations, and provides a diagnostic baseline for detecting selection, inbreeding, population structure, and genotyping artifacts. Applying it responsibly requires attention to its assumptions, the power of the statistical tests used, and the multiple, non-exclusive explanations for observed departures.

**Related Topics**

- Gene Pools and Allele Frequencies
- Genetic Drift and Effective Population Size
- Natural Selection Models and Fitness
- Inbreeding, Assortative Mating, and $F$-Statistics
- Population Structure and the Wahlund Effect
- Linkage Disequilibrium
- Mutation-Selection Balance
- Gene Flow and Migration Models
- Genome-Wide Association Studies and Quality Control
- Forensic Genetics and Match Probabilities