## Hardy Weinberg Equilibrium


### Overview

**Hardy–Weinberg equilibrium (HWE)** is the null model of population genetics. It states that in a sufficiently idealized population, allele frequencies remain constant from generation to generation, and genotype frequencies settle into predictable proportions determined entirely by those allele frequencies. The principle was formulated independently in 1908 by G. H. Hardy (England) and Wilhelm Weinberg (Germany). Its power lies in providing a baseline: when observed data deviate from Hardy–Weinberg expectations, something biologically or technically interesting is occurring.

**Refresher (allele frequency)**: An allele frequency is the proportion of all gene copies at a locus in a population's gene pool that are a given allele. For a biallelic locus with alleles $A$ and $a$, the frequencies are $p = f(A)$ and $q = f(a)$, with $p + q = 1$.

**Key Points**

- HWE makes two claims: (1) allele frequencies do not change in the absence of evolutionary forces, and (2) genotype frequencies reach $p^2$, $2pq$, $q^2$ after a single generation of random mating (for an autosomal locus with equal allele frequencies in the sexes).
- HWE is a null model, not a description of most real populations. Its main use is detecting departures from it.
- Equilibrium genotype proportions do not imply that a population is "stable" or "optimal." They only indicate that no force is currently disturbing the proportions at that locus.
- Conformity to HWE at a locus does not prove that all assumptions hold, because a test can have low power.

### Statement of the Principle

For a biallelic autosomal locus:

$$(p + q)^2 = p^2 + 2pq + q^2 = 1$$

| Genotype | Expected frequency |
| --- | --- |
| $AA$ | $p^2$ |
| $Aa$ | $2pq$ |
| $aa$ | $q^2$ |

For a locus with $k$ alleles with frequencies $p_1, \dots, p_k$:

$$f_{ii} = p_i^2, \qquad f_{ij} = 2 p_i p_j \quad (i \neq j), \qquad \sum_{i=1}^{k} p_i = 1$$

The number of possible genotypes at a $k$-allele locus is $k(k+1)/2$.

### Assumptions

| Assumption | Why it matters | Consequence if violated |
| --- | --- | --- |
| Random mating (panmixia) with respect to the locus | Gametes combine in proportion to their frequencies | Genotype frequencies deviate (heterozygote deficit with inbreeding or positive assortative mating) |
| No mutation | New alleles or conversions alter $p$ | Slow change in $p$ |
| No gene flow | Migrants bring different allele frequencies | $p$ shifts toward that of source populations |
| No natural selection at the locus | Genotypes have equal fitness | $p$ changes, and genotype ratios among adults can deviate |
| Very large population size (negligible drift) | Sampling error in gamete union is negligible | Random fluctuation of $p$, eventual loss or fixation |
| Diploid, sexually reproducing organism with nonoverlapping generations | Simplest derivation | Overlapping generations and other ploidy require modified models |
| Equal allele frequencies in the two sexes (for autosomal loci) | Allows one-generation attainment of equilibrium | Equilibrium is approached over more than one generation |
| No population structure or sample admixture | Pooling subpopulations changes apparent frequencies | Wahlund effect: apparent heterozygote deficit |

### Derivation

Assume gametes combine at random. The gene pool is treated as a pool of gametes: a fraction $p$ carry $A$ and a fraction $q$ carry $a$.

The probability that an egg carries $A$ and a sperm carries $A$ is $p \times p = p^2$. An $Aa$ zygote arises from either an $A$ egg with an $a$ sperm or an $a$ egg with an $A$ sperm, giving $pq + qp = 2pq$. An $aa$ zygote arises with probability $q^2$.

#### Proof that allele frequency is unchanged

Start with offspring genotype frequencies $p^2$, $2pq$, $q^2$. The allele frequency in the next generation is:

$$p' = f_{AA} + \tfrac{1}{2} f_{Aa} = p^2 + pq = p(p + q) = p$$

Therefore $p' = p$ and $q' = q$, so allele frequencies are constant, and the same genotype proportions are regenerated every generation.

#### Attainment from arbitrary starting genotype frequencies

Suppose initial genotype frequencies are $D = f_{AA}$, $H = f_{Aa}$, $R = f_{aa}$, which need not be in Hardy–Weinberg proportions. Allele frequencies are:

$$p = D + \tfrac{1}{2}H, \qquad q = R + \tfrac{1}{2}H$$

After one generation of random mating, genotype frequencies become $p^2$, $2pq$, $q^2$ regardless of the starting values of $D$, $H$, and $R$. This is why a single generation of random mating suffices for a biallelic autosomal locus.

```mermaid
flowchart TD
    A["Parental genotype frequencies D, H, R (any values)"] --> B["Compute allele frequencies p = D + H/2, q = R + H/2"]
    B --> C["Random union of gametes"]
    C --> D["Offspring genotypes: p^2 (AA), 2pq (Aa), q^2 (aa)"]
    D --> E["Allele frequency in offspring: p' = p^2 + pq = p"]
    E --> F["Equilibrium reached; same proportions every generation"]
```

### Punnett-Style Gamete Pool Visualization

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 330" width="560" height="330" role="img">
<title>Hardy–Weinberg Gamete Union Square (svg_diagram)</title>
<rect x="0" y="0" width="560" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Hardy–Weinberg Gamete Union Square, p = 0.6, q = 0.4 (svg_diagram)</text>
<text x="215" y="70" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Sperm: A (0.6)</text>
<text x="405" y="70" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Sperm: a (0.4)</text>
<text x="105" y="140" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Egg: A (0.6)</text>
<text x="105" y="250" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Egg: a (0.4)</text>
<rect x="150" y="80" width="130" height="100" fill="#2b6cb0" />
<text x="215" y="125" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff" text-anchor="middle">AA</text>
<text x="215" y="148" font-family="sans-serif" font-size="13" fill="#ffffff" text-anchor="middle">p² = 0.36</text>
<rect x="280" y="80" width="250" height="100" fill="#805ad5" />
<text x="405" y="125" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff" text-anchor="middle">Aa</text>
<text x="405" y="148" font-family="sans-serif" font-size="13" fill="#ffffff" text-anchor="middle">pq = 0.24</text>
<rect x="150" y="180" width="130" height="100" fill="#805ad5" />
<text x="215" y="225" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff" text-anchor="middle">aA</text>
<text x="215" y="248" font-family="sans-serif" font-size="13" fill="#ffffff" text-anchor="middle">pq = 0.24</text>
<rect x="280" y="180" width="250" height="100" fill="#dd6b20" />
<text x="405" y="225" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff" text-anchor="middle">aa</text>
<text x="405" y="248" font-family="sans-serif" font-size="13" fill="#ffffff" text-anchor="middle">q² = 0.16</text>
<text x="280" y="310" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Total Aa = 2pq = 0.48; areas are not drawn to exact scale</text>
</svg>

### Using HWE to Calculate Frequencies

#### Estimating allele frequencies from a recessive phenotype

When a recessive phenotype is observed, its frequency estimates $q^2$:

$$\hat{q} = \sqrt{f_{\text{recessive}}}, \qquad \hat{p} = 1 - \hat{q}, \qquad \text{carrier frequency} = 2\hat{p}\hat{q}$$

**Example**

Phenylketonuria (PKU) affects about 1 in 10,000 newborns in many populations (approximate; varies by region).

$$q^2 = 0.0001 \Rightarrow q = 0.01, \quad p = 0.99, \quad 2pq = 2(0.99)(0.01) = 0.0198$$

**Conclusion**: About 2% of individuals (roughly 1 in 50) are carriers, about 200 times as common as affected individuals. Most copies of the allele sit in heterozygotes, hidden from selection.

#### Predicting genotype counts

**Example**

If $p = 0.7$ and $q = 0.3$ in a population of 1,000 individuals:

| Genotype | Frequency | Expected count |
| --- | --- | --- |
| $AA$ | $0.49$ | 490 |
| $Aa$ | $0.42$ | 420 |
| $aa$ | $0.09$ | 90 |

#### Relationship between heterozygote frequency and allele frequency

The heterozygote frequency $2pq$ is maximized at $p = q = 0.5$, where it equals 0.5. A biallelic locus therefore cannot have more than 50% heterozygotes under HWE.

$$\frac{d}{dp}\,[2p(1-p)] = 2 - 4p = 0 \Rightarrow p = 0.5$$

For rare alleles, $2pq \approx 2q$, which means that nearly all copies of a rare allele are in heterozygotes. The proportion of copies of $a$ found in heterozygotes is $pq / q = p$, which approaches 1 as $q \to 0$.

### Extensions of HWE

#### Multiple alleles

For three alleles with frequencies $p$, $q$, $r$:

$$(p + q + r)^2 = p^2 + q^2 + r^2 + 2pq + 2pr + 2qr = 1$$

The ABO blood group is the standard case, with alleles $I^A$ ($p$), $I^B$ ($q$), and $i$ ($r$). Phenotype frequencies are:

| Phenotype | Expected frequency |
| --- | --- |
| A | $p^2 + 2pr$ |
| B | $q^2 + 2qr$ |
| AB | $2pq$ |
| O | $r^2$ |

**Example**: If $r = 0.6$, $p = 0.3$, and $q = 0.1$, the predicted frequency of type O is $0.36$, type A is $0.09 + 0.36 = 0.45$, type B is $0.01 + 0.12 = 0.13$, and type AB is $0.06$. These sum to $1.00$.

#### X-linked loci

Males are hemizygous, so equilibrium behaves differently. Let $p_f$ and $p_m$ be the frequencies of allele $A$ among females and males.

- Male genotype frequencies equal the allele frequencies in the female gametes that produced them: male frequency of $A$ in the next generation equals $p_f$ of the previous generation.
- Female allele frequency in the next generation is the average of the parents: $p_f' = \tfrac{1}{2}(p_f + p_m)$.

The sex difference therefore oscillates and halves each generation:

$$p_f' - p_m' = \tfrac{1}{2}(p_f + p_m) - p_f = -\tfrac{1}{2}(p_f - p_m)$$

The difference $p_f - p_m$ shrinks by half and changes sign each generation. The overall X-linked allele frequency is:

$$p = \tfrac{2}{3}\,p_f + \tfrac{1}{3}\,p_m$$

This overall value is conserved. Equilibrium ($p_f = p_m = p$) is approached asymptotically rather than being reached in one generation.

At equilibrium:

| Group | Genotype | Frequency |
| --- | --- | --- |
| Females | $X^AX^A$ | $p^2$ |
| Females | $X^AX^a$ | $2pq$ |
| Females | $X^aX^a$ | $q^2$ |
| Males | $X^AY$ | $p$ |
| Males | $X^aY$ | $q$ |

**Example**: If 1 in 12 males is affected by an X-linked recessive condition ($q \approx 0.083$), then about $q^2 \approx 0.0069$ (about 1 in 145) of females are affected, and about $2pq \approx 0.152$ of females are carriers.

#### Polyploids and other ploidy

For autosomal loci in tetraploids with random chromosome segregation, the equilibrium is not reached in one generation and the genotype proportions follow a binomial expansion, $(p+q)^4$, only under specific assumptions (for example, random chromosome segregation and no double reduction). In practice, double reduction and other cytological features modify these expectations, so behavior varies by species.

#### Two or more loci

For two loci, allele frequencies at each locus reach Hardy–Weinberg proportions after one generation, but joint genotype frequencies (gametic phase) approach linkage equilibrium gradually. Let $D$ be the linkage disequilibrium coefficient:

$$D = p_{AB} - p_A p_B$$

With recombination fraction $r$, linkage disequilibrium decays by a factor of $(1 - r)$ per generation:

$$D_t = D_0\,(1 - r)^t$$

Tightly linked loci ($r$ near 0) approach linkage equilibrium very slowly, so Hardy–Weinberg proportions at each locus can hold while multilocus association persists.

### Testing for Hardy–Weinberg Equilibrium

#### Chi-square goodness-of-fit test

1. Estimate $\hat{p}$ and $\hat{q}$ from observed genotype counts.
2. Compute expected counts $N\hat{p}^2$, $2N\hat{p}\hat{q}$, and $N\hat{q}^2$.
3. Compute the statistic $\chi^2 = \sum (O - E)^2 / E$.
4. Compare with a chi-square distribution.

The degrees of freedom are:

$$df = (\text{number of genotype classes}) - (\text{number of independent alleles estimated}) - 1$$

For a biallelic locus: $df = 3 - 1 - 1 = 1$. For a locus with $k$ alleles: $df = \dfrac{k(k+1)}{2} - k = \dfrac{k(k-1)}{2}$.

The critical value for $df = 1$ at $\alpha = 0.05$ is 3.84.

**Example**

In 1,000 individuals at a codominant locus: $MM = 298$, $MN = 489$, $NN = 213$.

$$\hat{p} = \frac{2(298) + 489}{2000} = 0.5425, \qquad \hat{q} = 0.4575$$

| Genotype | Observed | Expected | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| $MM$ | 298 | $1000 \times 0.5425^2 = 294.3$ | 0.046 |
| $MN$ | 489 | $2 \times 1000 \times 0.5425 \times 0.4575 = 496.4$ | 0.110 |
| $NN$ | 213 | $1000 \times 0.4575^2 = 209.3$ | 0.065 |

$$\chi^2 \approx 0.221 < 3.84$$

**Conclusion**: The null hypothesis of Hardy–Weinberg proportions is not rejected ($p \approx 0.64$). Non-rejection indicates consistency with HWE, not proof of it.

#### Exact test

When expected counts are small (commonly any expected count below about 5), as for rare alleles or small samples, the chi-square approximation is unreliable. The Hardy–Weinberg **exact test** (Wigginton, Cutler, and Abecasis, 2005) conditions on the observed number of each allele and computes the probability of the observed heterozygote count directly. It is the standard in genome-wide association study (GWAS) quality control.

For a sample of $N$ individuals with $n_A$ copies of $A$ and $n_a$ copies of $a$ ($n_A + n_a = 2N$), the probability of observing $n_{Aa}$ heterozygotes is:

$$P(n_{AA}, n_{Aa}, n_{aa}) = \frac{N!\; n_A!\; n_a!\; 2^{n_{Aa}}}{n_{AA}!\; n_{Aa}!\; n_{aa}!\; (2N)!}$$

#### Inbreeding coefficient as a test statistic

The deviation can be summarized by the fixation index:

$$F = 1 - \frac{H_o}{H_e} = 1 - \frac{n_{Aa}/N}{2\hat{p}\hat{q}}$$

Positive $F$ indicates a heterozygote deficit, and negative $F$ indicates a heterozygote excess. An approximate test uses $\chi^2 = N F^2$ with 1 degree of freedom.

#### Code Implementation

The script below runs a chi-square test and an exact test for HWE using the Wigginton et al. recurrence. Numerical output may vary slightly with floating-point implementation.

```python
import math

def hwe_chi_square(n_AA, n_Aa, n_aa):
    n = n_AA + n_Aa + n_aa
    p = (2 * n_AA + n_Aa) / (2 * n)
    q = 1 - p
    expected = [n * p * p, 2 * n * p * q, n * q * q]
    observed = [n_AA, n_Aa, n_aa]
    chi2 = sum((o - e) ** 2 / e for o, e in zip(observed, expected))
    p_value = math.erfc(math.sqrt(chi2 / 2))  # df = 1
    return p, expected, chi2, p_value

def hwe_exact(n_AA, n_Aa, n_aa):
    """Exact two-sided HWE test (Wigginton et al., 2005)."""
    n_a = 2 * n_aa + n_Aa
    n_A = 2 * n_AA + n_Aa
    rare, common = (n_a, n_A) if n_a <= n_A else (n_A, n_a)
    n = n_AA + n_Aa + n_aa
    probs = [0.0] * (rare + 1)
    mid = rare * (2 * n - rare) // (2 * n)
    if (mid % 2) != (rare % 2):
        mid += 1
    probs[mid] = 1.0
    total = 1.0
    # Move down from the midpoint
    curr_hets = mid
    curr_homr = (rare - mid) // 2
    curr_homc = n - curr_hets - curr_homr
    while curr_hets > 1:
        probs[curr_hets - 2] = (
            probs[curr_hets] * curr_hets * (curr_hets - 1.0)
            / (4.0 * (curr_homr + 1.0) * (curr_homc + 1.0))
        )
        total += probs[curr_hets - 2]
        curr_hets -= 2
        curr_homr += 1
        curr_homc += 1
    # Move up from the midpoint
    curr_hets = mid
    curr_homr = (rare - mid) // 2
    curr_homc = n - curr_hets - curr_homr
    while curr_hets <= rare - 2:
        probs[curr_hets + 2] = (
            probs[curr_hets] * 4.0 * curr_homr * curr_homc
            / ((curr_hets + 2.0) * (curr_hets + 1.0))
        )
        total += probs[curr_hets + 2]
        curr_hets += 2
        curr_homr -= 1
        curr_homc -= 1
    obs_hets = n_Aa
    p_obs = probs[obs_hets] / total
    return sum(pr / total for pr in probs if pr / total <= p_obs + 1e-12)

p, exp, chi2, pv = hwe_chi_square(298, 489, 213)
print(f"p(M) = {p:.4f}")
print("Expected:", [round(e, 1) for e in exp])
print(f"chi-square = {chi2:.3f}, p-value = {pv:.3f}")
print(f"Exact test p-value = {hwe_exact(298, 489, 213):.3f}")
```

**Output**

```text
p(M) = 0.5425
Expected: [294.3, 496.4, 209.3]
chi-square = 0.221, p-value = 0.638
Exact test p-value = 0.639
```

The exact-test value shown is illustrative of the expected close agreement with the chi-square result for a large sample [Inference]. Run the script to confirm the exact figure in a given environment.

### Why Populations Deviate from HWE

| Cause | Typical signature | Notes |
| --- | --- | --- |
| Inbreeding or self-fertilization | Heterozygote deficit, $F > 0$ | Affects all loci genome-wide |
| Positive assortative mating | Heterozygote deficit at loci related to the assortment trait | Locus-specific |
| Negative assortative mating, balancing selection | Heterozygote excess | Examples include self-incompatibility loci in plants |
| Population structure (Wahlund effect) | Heterozygote deficit in pooled sample | Pooled subpopulations with different $p$ |
| Selection (viability) | Departures in adults, depending on mode | Selection on early life stages may skew adult proportions |
| Genotyping error, null alleles, allelic dropout | Apparent heterozygote deficit at specific loci | Null alleles are common in microsatellite data |
| Copy-number variation or paralog mapping | Apparent excess of heterozygotes | Reads from duplicated regions are miscalled as heterozygous |
| Small population and drift | Random departures | Detected only with replication across loci |
| Sampling of relatives | Heterozygote deficit or inflated variance | Violates independence |

#### Wahlund effect

Pooling subpopulations $i = 1, \dots, s$ with equal weights, mean allele frequency $\bar{p}$, and variance of allele frequency among subpopulations $\sigma_p^2$ gives the pooled homozygote excess:

$$f_{AA} = \bar{p}^2 + \sigma_p^2, \qquad f_{aa} = \bar{q}^2 + \sigma_p^2, \qquad f_{Aa} = 2\bar{p}\bar{q} - 2\sigma_p^2$$

**Example**: Two equally sized subpopulations have $p = 0.2$ and $p = 0.8$, each in HWE internally. Pooled $\bar{p} = 0.5$, and $\sigma_p^2 = 0.09$. Expected heterozygosity based on the pooled $\bar{p}$ is $0.50$, but observed is $0.50 - 0.18 = 0.32$. A naive test on the pooled sample would show a heterozygote deficit even though each subpopulation is in HWE.

### Applications

**Genetic counseling and public health**

HWE converts disease prevalence into carrier frequency. For recessive disorders, carrier frequency is $\approx 2\sqrt{q^2}$ when $q$ is small, which informs screening programs and risk estimates.

**Forensic genetics**

DNA profile match probabilities multiply genotype frequencies across independent loci. Each locus uses HWE expectations ($p_i^2$ for homozygotes and $2p_ip_j$ for heterozygotes), often with a correction (the $\theta$ or $F_{ST}$ adjustment) to account for population substructure.

**Genome-wide association studies and quality control**

Markers with strong HWE departures in controls are commonly filtered out as likely genotyping errors. Typical thresholds, such as p-values below $10^{-6}$ in controls, are conventions that vary among studies and software.

**Conservation genetics**

Deviations from HWE (for example, heterozygote deficits) can indicate inbreeding, fragmentation, or hidden structure in endangered populations.

**Evolutionary inference**

Departures from HWE at specific loci, combined with allele frequency shifts across generations, can be used to detect selection, assortative mating, or gene flow.

### Effect of Evolutionary Forces on HWE

| Force | Effect on $p$ | Effect on genotype proportions |
| --- | --- | --- |
| Mutation | Small, directional change ($\Delta p = \nu q - \mu p$) | Genotype proportions track new $p$ |
| Gene flow | Changes $p$ toward source frequency ($\Delta p = m(p_m - p)$) | Immigrant admixture can cause temporary Wahlund-like deviations |
| Natural selection | Changes $p$ depending on fitness | Can shift genotype proportions among adults |
| Genetic drift | Random fluctuation, with variance $pq/(2N)$ | Proportions still approximately $p^2$, $2pq$, $q^2$ at the current $p$ |
| Inbreeding (nonrandom mating) | No direct change | Excess homozygotes: $f_{Aa} = 2pq(1 - F)$ |

**Example (selection and equilibrium)**: For a deleterious recessive with $w_{aa} = 1 - s$ and $w_{AA} = w_{Aa} = 1$, the change in $q$ per generation is:

$$\Delta q = \frac{-s\,p\,q^2}{1 - s\,q^2}$$

For $s = 0.5$ and $q = 0.2$, $\Delta q = -0.5(0.8)(0.04)/(1 - 0.02) = -0.016/0.98 \approx -0.0163$. Selection removes the allele very slowly when the allele is rare, because most copies are masked in heterozygotes.

### Common Pitfalls and Misconceptions

- **"HWE means the population is not evolving."** HWE is consistent with a stable allele frequency at one locus, but a population in HWE at one locus can be evolving at others, and genotype proportions can be at HWE even when selection or drift is acting.
- **"Genotype proportions at HWE prove random mating."** Many violations leave genotype proportions at a locus unchanged (for example, mating based on traits unrelated to that locus).
- **"The dominant allele increases over time."** Under HWE, dominance does not change allele frequency.
- **Using the square-root method on non-equilibrium data.** $\hat{q} = \sqrt{q^2}$ presumes Hardy–Weinberg proportions. Inbreeding or selection biases the estimate.
- **Miscounting degrees of freedom.** Biallelic loci have $df = 1$ because $p$ is estimated from the data.
- **Rejecting HWE based on a large sample only.** In very large samples, even trivial departures become statistically significant, so report effect size (such as $F$) along with the p-value.
- **Failing to correct for multiple testing.** In genome-wide scans, thousands of loci are tested, and some will reject by chance.
- **Treating X-linked loci as autosomal.** The sex difference in allele frequency declines by half each generation rather than vanishing immediately.
- **Applying HWE to selfing or clonal organisms without adjustment.** Self-fertilization drives heterozygosity down by half each generation, with $H_t = H_0 (1/2)^t$.

### Practice Problems

1. In a population, 36% of individuals show a recessive phenotype. Assuming HWE, find $p$, $q$, and the frequencies of all three genotypes.

   **Answer**: $q = 0.6$, $p = 0.4$. $AA = 0.16$, $Aa = 0.48$, $aa = 0.36$.
2. A locus has genotype counts $AA = 160$, $Aa = 480$, $aa = 360$ ($N = 1000$). Is the population in HWE?

   **Answer**: $p = (320 + 480)/2000 = 0.40$, $q = 0.60$. Expected counts are $160$, $480$, $360$. Observed equals expected, so $\chi^2 = 0$ and the population is in HWE.
3. In a population of 500 individuals, 5 show a recessive trait. How many carriers are expected?

   **Answer**: $q^2 = 0.01$, $q = 0.1$, $p = 0.9$, $2pq = 0.18$, so about 90 carriers.
4. Starting genotype frequencies are $AA = 0.5$, $Aa = 0$, $aa = 0.5$. What are the allele frequencies, and what are the genotype frequencies after one generation of random mating?

   **Answer**: $p = 0.5$, $q = 0.5$. After one generation: $AA = 0.25$, $Aa = 0.50$, $aa = 0.25$.
5. Two equal subpopulations have $p = 0.1$ and $p = 0.9$, each in HWE. What heterozygosity is observed in a pooled sample, and what would be expected using the pooled allele frequency?

   **Answer**: Within each subpopulation, $2pq = 0.18$, so observed pooled heterozygosity is $0.18$. Expected from pooled $\bar{p} = 0.5$ is $0.50$. This large deficit is the Wahlund effect.
6. For an X-linked locus, $p_f = 0.8$ and $p_m = 0.2$. What is the overall $p$, and what is $p_f$ after one generation?

   **Answer**: $p = \tfrac{2}{3}(0.8) + \tfrac{1}{3}(0.2) = 0.6$. $p_f' = \tfrac{1}{2}(0.8 + 0.2) = 0.5$ and $p_m' = 0.8$.

### Summary

**Key Points**

- HWE states that allele frequencies remain constant and genotype frequencies are $p^2$, $2pq$, $q^2$ for a biallelic autosomal locus under random mating, no mutation, no gene flow, no selection, and infinite population size.
- A single generation of random mating produces Hardy–Weinberg genotype frequencies for autosomal loci, whereas X-linked loci and multilocus associations converge gradually.
- HWE lets researchers estimate carrier frequencies from disease prevalence and predict genotype counts from allele frequencies.
- Departures from HWE are informative and may reflect inbreeding, population structure, selection, assortative mating, or technical artifacts.
- Statistical tests include the chi-square test (1 degree of freedom for a biallelic locus) and exact tests for small samples or rare alleles.
- HWE is the baseline for studying the mechanisms that change allele frequencies.

**Related Topics**

- Genetic drift, founder effects, and bottlenecks
- Natural selection models (directional, stabilizing, disruptive, balancing)
- Gene flow and population structure ($F_{ST}$, $F_{IS}$, $F_{IT}$)
- Inbreeding, assortative mating, and the inbreeding coefficient
- Linkage disequilibrium and haplotype blocks
- Effective population size
- Mutation–selection balance
- Genome-wide association study quality control
- Forensic DNA match probabilities and the $\theta$ correction