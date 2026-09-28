## Gene Pools and Allele Frequencies

### Overview

Population genetics studies how genetic variation is distributed within and among populations and how it changes over time. Its two most fundamental descriptive concepts are the **gene pool** and the **allele frequency**. The gene pool defines the collection of genetic material available to a population, and allele frequencies quantify that material. Every evolutionary force (mutation, selection, drift, gene flow, non-random mating) is ultimately expressed as a change in allele frequencies, genotype frequencies, or both, so these quantities are the "state variables" of evolutionary theory.

A **gene pool** is the total set of alleles at all loci carried by the members of a defined, interbreeding population at a given time. It is not a physical pool but a statistical abstraction: the sampling universe from which gametes are drawn to form the next generation.

**Key Points**

- Evolution, in the population genetic sense, is a change in allele frequencies in a population across generations.
- Allele frequency is a property of a **population**, whereas genotype is a property of an **individual**.
- Allele frequencies at a locus sum to 1, and genotype frequencies at that locus also sum to 1.
- Allele frequencies can be computed from genotype counts, from phenotype frequencies (given assumptions), or from sequencing data.
- Allele frequency estimates from samples carry sampling error and should be reported with confidence intervals.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Population** | A group of interbreeding individuals of the same species living in the same area at the same time |
| **Locus** (plural: loci) | A specific position on a chromosome occupied by a gene or genetic marker |
| **Allele** | An alternative form of a gene or DNA sequence at a locus |
| **Genotype** | The combination of alleles an individual carries at a locus (or loci) |
| **Phenotype** | The observable characteristics of an individual, resulting from genotype and environment |
| **Gene pool** | The complete set of alleles across all loci in a breeding population |
| **Allele frequency** | Proportion of all copies of a gene in the population that are a particular allele |
| **Genotype frequency** | Proportion of individuals in the population with a particular genotype |
| **Polymorphism** | Presence of two or more alleles at a locus, commonly defined as the most common allele having frequency below 0.99 (or 0.95, depending on convention) |
| **Monomorphic locus** | A locus with only one allele in the population (fixed) |
| **Fixation** | A state in which one allele has frequency 1 and all others have been lost |
| **Heterozygosity** | The proportion of individuals heterozygous at a locus (observed) or the expected proportion under Hardy-Weinberg |
| **Effective population size ($N_e$)** | Size of an idealized population that would experience the same rate of genetic drift as the actual population |
| **Ploidy** | Number of chromosome sets in a cell (haploid, diploid, polyploid) |
| **Allelic richness** | Number of distinct alleles at a locus, often standardized for sample size |

### Gene Pool: Properties and Boundaries

#### Defining a Population

The boundaries of a gene pool depend on how the population is defined. Common definitions include:

- **Panmictic (randomly mating) population:** Any individual can mate with any other, so the gene pool is fully mixed.
- **Deme:** A local, interbreeding subpopulation.
- **Metapopulation:** A set of spatially separated demes connected by limited gene flow.
- **Species:** Under the biological species concept, the collective gene pool of interbreeding populations, though species-level pools are usually structured and not panmictic.

[Inference] Real populations rarely satisfy perfect panmixia, so the practical definition of a gene pool involves a choice guided by the research question, spatial scale, and demonstrated gene flow.

#### Components of the Gene Pool

Consider a diploid population of $N$ individuals. At a single autosomal locus, the gene pool contains $2N$ allele copies. Across $L$ loci, the gene pool contains $2NL$ allele copies (ignoring sex chromosomes and organelles).

For sex-linked and organelle loci, copy counts differ:

| Locus type | Copies per individual | Notes |
| --- | --- | --- |
| Autosomal (diploid) | 2 | Standard case |
| X-linked (in XY systems) | 2 in females, 1 in males | Population contains $2N_f + N_m$ copies |
| Y-linked | 0 in females, 1 in males | Population contains $N_m$ copies |
| Mitochondrial | Effectively 1 (maternally inherited) in most animals | Often treated as haploid |
| Haploid organism | 1 | Population contains $N$ copies |

#### Variation Within the Gene Pool

The amount of variation in a gene pool can be described by:

- Number of polymorphic loci (proportion of polymorphic loci, $P$).
- Number of alleles per locus (allelic richness).
- Heterozygosity ($H$), the probability that two randomly drawn alleles at a locus differ.
- Nucleotide diversity ($\pi$), the average number of nucleotide differences per site between two randomly chosen sequences.

### Calculating Allele Frequencies

#### From Genotype Counts (Codominant Alleles)

For a diploid locus with two alleles, $A$ and $a$, let $n_{AA}$, $n_{Aa}$, and $n_{aa}$ be the counts of each genotype, with total $N = n_{AA} + n_{Aa} + n_{aa}$.

Genotype frequencies:

$$f_{AA} = \frac{n_{AA}}{N}, \quad f_{Aa} = \frac{n_{Aa}}{N}, \quad f_{aa} = \frac{n_{aa}}{N}$$

Allele frequencies (gene counting method):

$$p = f(A) = \frac{2n_{AA} + n_{Aa}}{2N} = f_{AA} + \tfrac{1}{2} f_{Aa}$$



$$q = f(a) = \frac{2n_{aa} + n_{Aa}}{2N} = f_{aa} + \tfrac{1}{2} f_{Aa}$$

with $p + q = 1$.

**Example**

A sample of 200 individuals has the following MN blood group genotypes (a codominant locus):

| Genotype | Count |
| --- | --- |
| $L^M L^M$ | 72 |
| $L^M L^N$ | 96 |
| $L^N L^N$ | 32 |

- $N = 200$, so the total number of alleles is $2N = 400$.
- $p(L^M) = \dfrac{2(72) + 96}{400} = \dfrac{240}{400} = 0.60$
- $q(L^N) = \dfrac{2(32) + 96}{400} = \dfrac{160}{400} = 0.40$

**Output**

The allele frequencies are $p = 0.60$ and $q = 0.40$. Observed genotype frequencies are $f_{MM} = 0.36$, $f_{MN} = 0.48$, $f_{NN} = 0.16$, which match the Hardy-Weinberg expectations $p^2 = 0.36$, $2pq = 0.48$, $q^2 = 0.16$, so this locus appears to be in equilibrium.

```python
def allele_freq_from_counts(n_AA, n_Aa, n_aa):
    """Return (p, q) for a diploid biallelic locus from genotype counts."""
    N = n_AA + n_Aa + n_aa
    p = (2 * n_AA + n_Aa) / (2 * N)
    return p, 1 - p

p, q = allele_freq_from_counts(72, 96, 32)
print(f"p = {p:.3f}, q = {q:.3f}")
print(f"Expected genotype freqs: AA={p**2:.3f}, Aa={2*p*q:.3f}, aa={q**2:.3f}")
```

#### From Phenotype Frequencies (Complete Dominance)

With complete dominance, heterozygotes cannot be distinguished from dominant homozygotes by phenotype. If the population is assumed to be in Hardy-Weinberg equilibrium, the recessive allele frequency can be estimated from the frequency of the recessive phenotype:

$$q = \sqrt{f_{aa}}, \qquad p = 1 - q$$

**Example**

In a population, 9 out of 10,000 individuals show a recessive phenotype.

- $q^2 = 0.0009$, so $q = 0.03$ and $p = 0.97$
- Carrier frequency: $2pq = 2(0.97)(0.03) = 0.0582$

**Output**

Roughly 5.8% of individuals are heterozygous carriers, which is about 65 times more than the number of affected individuals ($0.0582 / 0.0009 \approx 64.7$). Most copies of a rare recessive allele are therefore "hidden" in heterozygotes. This estimate depends on the assumption of Hardy-Weinberg proportions, which may be violated by inbreeding or selection.

#### Multiple Alleles

For a locus with $k$ alleles $A_1, \dots, A_k$ and allele frequencies $p_1, \dots, p_k$ where $\sum_{i=1}^{k} p_i = 1$, the frequency of allele $A_i$ from genotype frequencies is:

$$p_i = f_{ii} + \frac{1}{2}\sum_{j \neq i} f_{ij}$$

where $f_{ii}$ is the frequency of homozygote $A_iA_i$ and $f_{ij}$ is the frequency of the heterozygote $A_iA_j$.

**Example: ABO blood group**

The ABO system has three alleles: $I^A$ (frequency $p$), $I^B$ (frequency $q$), and $i$ (frequency $r$), with $p + q + r = 1$. Phenotype frequencies under Hardy-Weinberg are:

| Phenotype | Genotypes | Frequency |
| --- | --- | --- |
| Type A | $I^AI^A$, $I^Ai$ | $p^2 + 2pr$ |
| Type B | $I^BI^B$, $I^Bi$ | $q^2 + 2qr$ |
| Type AB | $I^AI^B$ | $2pq$ |
| Type O | $ii$ | $r^2$ |

If the frequency of type O is 0.36, then $r = 0.6$. If type A is 0.45, then $p^2 + 2pr = 0.45$ and $(p + r)^2 = p^2 + 2pr + r^2 = 0.45 + 0.36 = 0.81$, so $p + r = 0.9$ and $p = 0.3$. Then $q = 1 - 0.3 - 0.6 = 0.1$.

**Output**

$p(I^A) = 0.3$, $p(I^B) = 0.1$, $p(i) = 0.6$. The type B prediction is $q^2 + 2qr = 0.01 + 0.12 = 0.13$, and type AB is $2pq = 0.06$. Check: $0.45 + 0.13 + 0.06 + 0.36 = 1.00$.

#### X-Linked Loci

For an X-linked locus in an XY system, males are hemizygous, so male phenotype frequency directly reflects allele frequency. Let $q_m$ and $q_f$ be the allele frequency in males and females respectively. The overall allele frequency is a weighted average:

$$\bar{q} = \frac{2}{3}\,q_f + \frac{1}{3}\,q_m$$

(assuming an equal sex ratio, since females carry two X chromosomes for every one in males).

**Example**

For an X-linked recessive trait, if 8% of males are affected, then $q_m = 0.08$. If equilibrium has been reached, $q_f = q_m = 0.08$, and the expected frequency of affected females is $q^2 = 0.0064$ (0.64%).

#### Sequencing-Based and Pooled Estimates

With modern data, allele frequencies are computed as:

$$\hat{p} = \frac{\text{number of reads (or called alleles) carrying allele } A}{\text{total number of reads (or called alleles)}}$$

For pooled sequencing (Pool-seq), estimates depend on sequencing depth and sampling of individuals, so reported values include additional error from the pooling process.

### Sampling Error and Uncertainty

A sample allele frequency $\hat{p}$ is an estimate of the true population frequency $p$. With $n$ sampled diploid individuals (so $2n$ allele copies), the variance of the estimator (treating alleles as independent draws) is:

$$\text{Var}(\hat{p}) = \frac{p(1-p)}{2n}$$

and the standard error is:

$$SE(\hat{p}) = \sqrt{\frac{\hat{p}(1-\hat{p})}{2n}}$$

An approximate 95% confidence interval is $\hat{p} \pm 1.96\,SE(\hat{p})$. This normal approximation works poorly for small samples or frequencies near 0 or 1, where exact binomial or Wilson intervals are preferred.

**Example**

From the MN example above, $n = 200$ and $\hat{p} = 0.60$.

$$SE = \sqrt{\frac{0.60 \times 0.40}{400}} = \sqrt{0.0006} \approx 0.0245$$

95% CI: $0.60 \pm 1.96(0.0245) = 0.60 \pm 0.048$, or approximately 0.552 to 0.648.

**Output**

The true frequency of $L^M$ plausibly lies between about 0.55 and 0.65. Note that treating the two alleles within an individual as independent is strictly valid only under random mating (Hardy-Weinberg proportions), so departures from HWE (e.g., inbreeding) can make the true variance larger.

```python
import math

def allele_freq_ci(p_hat, n_individuals, z=1.96):
    """Normal-approximation CI for allele frequency from n diploid individuals."""
    se = math.sqrt(p_hat * (1 - p_hat) / (2 * n_individuals))
    return p_hat - z * se, p_hat + z * se

low, high = allele_freq_ci(0.60, 200)
print(f"95% CI: ({low:.3f}, {high:.3f})")
```

### Measures of Genetic Variation in the Gene Pool

#### Expected Heterozygosity

Expected heterozygosity (gene diversity) at a locus is the probability that two alleles drawn at random from the gene pool differ:

$$H_e = 1 - \sum_{i=1}^{k} p_i^2$$

For a biallelic locus, this reduces to $H_e = 2pq$, which is maximized at $p = q = 0.5$ (giving $H_e = 0.5$).

**Example**

A locus has four alleles with frequencies 0.5, 0.3, 0.15, 0.05.

$$H_e = 1 - (0.25 + 0.09 + 0.0225 + 0.0025) = 1 - 0.365 = 0.635$$

#### Observed Heterozygosity and the Inbreeding Coefficient

Observed heterozygosity ($H_o$) is the actual fraction of heterozygous individuals in a sample. Comparing $H_o$ to $H_e$ gives Wright's fixation index for the individual relative to the subpopulation:

$$F_{IS} = 1 - \frac{H_o}{H_e}$$

- $F_{IS} = 0$: consistent with random mating.
- $F_{IS} > 0$: deficit of heterozygotes (inbreeding, population substructure known as the Wahlund effect, or null alleles).
- $F_{IS} < 0$: excess of heterozygotes (e.g., negative assortative mating or heterozygote advantage).

#### Effective Number of Alleles

The effective number of alleles is the number of equally frequent alleles that would give the same expected homozygosity:

$$n_e = \frac{1}{\sum_{i} p_i^2}$$

For the four-allele example, $n_e = 1/0.365 \approx 2.74$, lower than the actual count of 4 because allele frequencies are unequal.

#### Nucleotide Diversity

At the DNA sequence level, nucleotide diversity is the average pairwise difference per site:

$$\pi = \sum_{i<j} \frac{x_i x_j \, \pi_{ij}}{\text{...}} \quad \text{(commonly computed as the mean pairwise difference divided by sequence length)}$$

Another commonly used estimator is Watterson's $\theta_W$, based on the number of segregating sites $S$ in a sample of $n$ sequences:

$$\theta_W = \frac{S}{a_n}, \qquad a_n = \sum_{i=1}^{n-1}\frac{1}{i}$$

Under neutrality and equilibrium, both $\pi$ and $\theta_W$ estimate $\theta = 4N_e\mu$ (for diploids), where $\mu$ is the mutation rate per site per generation. Departures between the two estimators form the basis of tests such as Tajima's $D$.

### Genotype Frequencies Versus Allele Frequencies

A key distinction: different sets of genotype frequencies can give the same allele frequencies.

| Population | $f_{AA}$ | $f_{Aa}$ | $f_{aa}$ | $p$ | $q$ |
| --- | --- | --- | --- | --- | --- |
| 1 (Hardy-Weinberg) | 0.36 | 0.48 | 0.16 | 0.60 | 0.40 |
| 2 (excess homozygotes) | 0.50 | 0.20 | 0.30 | 0.60 | 0.40 |
| 3 (all heterozygotes and one homozygote) | 0.20 | 0.80 | 0.00 | 0.60 | 0.40 |

All three populations have $p = 0.60$, but genotype frequencies differ, illustrating that allele frequencies alone do not describe mating structure. Under random mating, genotype frequencies reach Hardy-Weinberg proportions after a single generation (for an autosomal locus), which is why allele frequencies are the more informative long-term state variable.

### How Evolutionary Forces Change Allele Frequencies

```mermaid
flowchart TD
    GP[Gene pool: allele frequencies p and q] --> M[Mutation]
    GP --> S[Natural selection]
    GP --> D[Genetic drift]
    GP --> G[Gene flow]
    GP --> NR[Non-random mating]
    M -->|introduces new alleles, changes p slowly| NEW[New allele frequencies]
    S -->|differential fitness changes p| NEW
    D -->|random sampling changes p, stronger in small N| NEW
    G -->|migrants change p toward source frequency| NEW
    NR -->|changes genotype frequencies, not p directly| GEN[Altered genotype frequencies]
```

Summary of the effects:

| Force | Effect on allele frequency | Effect on genetic variation within a population |
| --- | --- | --- |
| **Mutation** | Small, directional change ($\Delta q \approx \mu p - \nu q$ for forward rate $\mu$ and reverse rate $\nu$) | Increases variation |
| **Natural selection** | Directional, balancing, or disruptive change depending on fitness pattern | Can increase or decrease variation |
| **Genetic drift** | Random change, larger in small populations | Decreases variation |
| **Gene flow** | Moves frequency toward the source population's frequency | Increases variation within, decreases differences among populations |
| **Non-random mating** | No direct change in $p$ (inbreeding); changes genotype frequencies | Alters heterozygosity |

#### Quantifying Each Force

**Mutation:** For recurrent forward mutation at rate $\mu$ ($A \to a$) and reverse mutation at rate $\nu$ ($a \to A$), the change in $q$ per generation is:

$$\Delta q = \mu p - \nu q$$

with equilibrium at $\hat{q} = \dfrac{\mu}{\mu + \nu}$.

**Selection:** With genotype fitnesses $w_{AA}$, $w_{Aa}$, $w_{aa}$ and mean fitness $\bar{w} = p^2 w_{AA} + 2pq\,w_{Aa} + q^2 w_{aa}$:

$$\Delta p = \frac{pq\left[p(w_{AA} - w_{Aa}) + q(w_{Aa} - w_{aa})\right]}{\bar{w}}$$

**Drift:** The variance in allele frequency change in one generation is:

$$\text{Var}(\Delta p) = \frac{p(1-p)}{2N_e}$$

**Gene flow:** If a proportion $m$ of the population consists of migrants from a source with allele frequency $p_m$:

$$\Delta p = m(p_m - p)$$

**Example: Gene flow**

A local population has $p = 0.20$. A source population with $p_m = 0.80$ contributes migrants at rate $m = 0.05$ per generation.

- $\Delta p = 0.05 \times (0.80 - 0.20) = 0.03$
- New $p = 0.23$

Repeated for many generations, $p$ approaches $p_m$ exponentially: $p_t - p_m = (1-m)^t (p_0 - p_m)$.

**Output**

After 10 generations: $p_{10} = 0.80 + (0.95)^{10}(0.20 - 0.80) = 0.80 - 0.60 \times 0.5987 \approx 0.441$.

### Simulation: Tracking Allele Frequencies

```python
import numpy as np

rng = np.random.default_rng(3)

def simulate_allele_freq(p0, Ne, generations, s=0.0, m=0.0, p_mig=0.0, mu=0.0):
    """
    Wright-Fisher style simulation of a biallelic locus.
    s: selection advantage of allele A (haploid approximation)
    m: migration rate, p_mig: allele frequency among migrants
    mu: forward mutation rate a->A (illustrative, one-way)
    """
    p = p0
    traj = [p]
    for _ in range(generations):
        # Selection
        p = p * (1 + s) / (p * (1 + s) + (1 - p))
        # Mutation (a -> A)
        p = p + mu * (1 - p)
        # Migration
        p = (1 - m) * p + m * p_mig
        # Drift
        p = rng.binomial(2 * Ne, p) / (2 * Ne)
        traj.append(p)
    return np.array(traj)

scenarios = {
    "Drift only (Ne=50)":       dict(Ne=50),
    "Drift only (Ne=5000)":     dict(Ne=5000),
    "Selection (s=0.02, Ne=5000)": dict(Ne=5000, s=0.02),
    "Gene flow (m=0.05)":       dict(Ne=5000, m=0.05, p_mig=0.9),
}
for name, kwargs in scenarios.items():
    finals = [simulate_allele_freq(p0=0.3, generations=200, **kwargs)[-1] for _ in range(10)]
    print(f"{name:32s} final p (10 reps): mean={np.mean(finals):.3f}, sd={np.std(finals):.3f}")
```

**Output**

Results depend on the random seed, but the expected qualitative pattern is:

- Small $N_e$ drift-only replicates spread widely (high variance, some fixation or loss).
- Large $N_e$ drift-only replicates stay near $p_0 = 0.3$.
- Selection increases $p$ consistently, with modest variance.
- Gene flow pulls $p$ toward the migrant frequency of 0.9.

### SVG Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif">
<title>Gene Pool as a Sample of Alleles (svg_diagram)</title>
<rect width="640" height="320" fill="#fbfcff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Gene Pool as a Sample of Alleles (svg_diagram)</text>

<rect x="30" y="70" width="230" height="200" rx="10" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="145" y="92" text-anchor="middle" font-size="13" font-weight="bold">Population (N = 5 individuals)</text>
<text x="70" y="130" font-size="13">Ind 1: A A</text>
<text x="70" y="160" font-size="13">Ind 2: A a</text>
<text x="70" y="190" font-size="13">Ind 3: A a</text>
<text x="70" y="220" font-size="13">Ind 4: a a</text>
<text x="70" y="250" font-size="13">Ind 5: A A</text>

<line x1="260" y1="170" x2="340" y2="170" stroke="#333" stroke-width="2" />
<polygon points="340,170 330,164 330,176" fill="#333" />
<text x="300" y="158" text-anchor="middle" font-size="11">pool alleles</text>

<ellipse cx="450" cy="170" rx="110" ry="90" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="450" y="115" text-anchor="middle" font-size="13" font-weight="bold">Gene pool (10 copies)</text>
<text x="450" y="150" text-anchor="middle" font-size="13">A: 6 copies</text>
<text x="450" y="175" text-anchor="middle" font-size="13">a: 4 copies</text>
<text x="450" y="205" text-anchor="middle" font-size="13" font-weight="bold">p = 0.6, q = 0.4</text>
</svg>

### Worked Example: Full Analysis of a Population Sample

**Data:** A survey of 500 individuals at a codominant biallelic locus yields the following genotype counts.

| Genotype | Count |
| --- | --- |
| $AA$ | 180 |
| $Aa$ | 240 |
| $aa$ | 80 |

**Step 1: Genotype frequencies**

- $f_{AA} = 180/500 = 0.36$
- $f_{Aa} = 240/500 = 0.48$
- $f_{aa} = 80/500 = 0.16$

**Step 2: Allele frequencies**

- $p = 0.36 + 0.24 = 0.60$
- $q = 0.16 + 0.24 = 0.40$

**Step 3: Standard error and 95% CI for $p$**

- $SE = \sqrt{(0.60)(0.40)/1000} \approx 0.0155$
- CI: $0.60 \pm 0.030$, or about (0.570, 0.630)

**Step 4: Expected and observed heterozygosity**

- $H_e = 2pq = 0.48$
- $H_o = 0.48$
- $F_{IS} = 1 - 0.48/0.48 = 0$

**Step 5: Hardy-Weinberg test (chi-square)**

Expected counts: $AA = 500(0.36) = 180$, $Aa = 500(0.48) = 240$, $aa = 500(0.16) = 80$.

$$\chi^2 = \sum \frac{(O - E)^2}{E} = 0$$

**Output**

The locus shows no detectable deviation from Hardy-Weinberg proportions, with $p = 0.60$ and $q = 0.40$. Note that failure to reject HWE does not prove that no evolutionary forces are acting, since tests have limited power with small samples or weak forces.

```python
import numpy as np
from scipy.stats import chi2

counts = np.array([180, 240, 80])
N = counts.sum()
p = (2 * counts[0] + counts[1]) / (2 * N)
q = 1 - p
expected = N * np.array([p**2, 2 * p * q, q**2])
chi_sq = ((counts - expected) ** 2 / expected).sum()
p_value = 1 - chi2.cdf(chi_sq, df=1)   # df = 3 genotype classes - 1 - 1 estimated parameter
se = np.sqrt(p * q / (2 * N))
print(f"p={p:.3f}, q={q:.3f}, SE={se:.4f}")
print(f"H_e={2*p*q:.3f}, H_o={counts[1]/N:.3f}")
print(f"chi-square={chi_sq:.3f}, p-value={p_value:.3f}")
```

### Common Misconceptions

- **Misconception:** "Allele frequency and genotype frequency are the same thing."

  **Clarification:** Allele frequency counts allele copies in the gene pool, whereas genotype frequency counts individuals with a given allele combination. Different genotype distributions can share identical allele frequencies.
- **Misconception:** "Dominant alleles are more common than recessive alleles."

  **Clarification:** Dominance describes phenotypic expression in heterozygotes, not frequency. Many harmful dominant alleles are rare, and many recessive alleles are common.
- **Misconception:** "A rare recessive phenotype means the allele is rare and few carry it."

  **Clarification:** Most copies of a rare recessive allele are carried by heterozygotes, so carrier frequency ($2pq$) is far higher than affected frequency ($q^2$).
- **Misconception:** "Allele frequencies in a large population never change."

  **Clarification:** Large size reduces drift but does not remove selection, mutation, or gene flow.
- **Misconception:** "If a population is in Hardy-Weinberg equilibrium, no evolution is occurring."

  **Clarification:** HWE describes genotype proportions at a single locus and is compatible with slow or weak forces. It also holds after a single generation of random mating even if allele frequencies are changing between generations.
- **Misconception:** "The gene pool is a well-defined physical entity."

  **Clarification:** It is a statistical abstraction whose boundaries depend on how the population is defined and how much gene flow exists.

### Limitations and Caveats

- Allele frequency estimates depend on the sample being representative of the population. Non-random sampling (e.g., sampling relatives or a single subpopulation) biases estimates.
- Estimating frequency from phenotypes under complete dominance assumes Hardy-Weinberg proportions, which may not hold under inbreeding, selection, or population structure.
- Confidence intervals based on the normal approximation are unreliable at very low or high frequencies or with small samples, and the standard error formula assumes independence of allele copies within individuals.
- Chi-square tests for Hardy-Weinberg equilibrium require adequate expected counts (commonly at least 5 per class), and exact tests are preferred for rare alleles.
- Sequencing-based frequency estimates are affected by read depth, mapping errors, genotype calling uncertainty, and reference bias, so reported values depend on the pipeline.
- Simulations use simplifying assumptions (discrete generations, constant $N_e$, no linkage), and outputs vary with the random seed, parameters, and implementation.
- The definition of "population" and the choice of effective size $N_e$ are model-dependent, and estimates can differ substantially from census size.

### Study Summary Table

| Concept | Formula or Definition | Notes |
| --- | --- | --- |
| Allele frequency (codominant) | $p = f_{AA} + \tfrac{1}{2}f_{Aa}$ | Gene counting from genotypes |
| Recessive allele from phenotype | $q = \sqrt{f_{aa}}$ | Assumes Hardy-Weinberg equilibrium |
| Genotype frequencies (HWE) | $p^2 : 2pq : q^2$ | Reached after one generation of random mating |
| Standard error of $\hat{p}$ | $\sqrt{\hat{p}(1-\hat{p})/2n}$ | Large-sample approximation |
| Expected heterozygosity | $H_e = 1 - \sum p_i^2$ | Gene diversity |
| Effective number of alleles | $n_e = 1/\sum p_i^2$ | Accounts for unequal frequencies |
| Inbreeding coefficient | $F_{IS} = 1 - H_o/H_e$ | Positive values indicate heterozygote deficit |
| Mutation | $\Delta q = \mu p - \nu q$ | Slow change, sets equilibrium $\mu/(\mu+\nu)$ |
| Gene flow | $\Delta p = m(p_m - p)$ | Homogenizes populations |
| Drift variance | $p(1-p)/2N_e$ | Larger in small populations |
| X-linked allele frequency | $\bar{q} = \tfrac{2}{3}q_f + \tfrac{1}{3}q_m$ | Assumes equal sex ratio |

**Conclusion**

The gene pool and its allele frequencies are the central descriptive framework of population genetics. Allele frequencies summarize the genetic state of a population, can be estimated from genotype counts, phenotypes, or sequence data with quantifiable uncertainty, and change through mutation, selection, drift, and gene flow. Measures such as expected heterozygosity, effective number of alleles, and the inbreeding coefficient extend this description to characterize how much variation exists and how it is structured. A clear grasp of these quantities, and of the assumptions behind their estimation, is required for interpreting Hardy-Weinberg tests and for modeling evolutionary change.

**Related Topics**

- Hardy-Weinberg Equilibrium
- Genetic Drift and Effective Population Size
- Natural Selection Models and Fitness
- Gene Flow and Population Structure ($F_{ST}$)
- Mutation and Mutation-Selection Balance
- Inbreeding and Non-Random Mating
- Linkage Disequilibrium
- Coalescent Theory and Neutrality Tests
- Genome-Wide Allele Frequency Estimation
- Conservation Genetics