## Effective Population Size

### Overview

The **effective population size** ($N_e$) is the size of an idealized population that would experience the same amount of genetic drift as the real population. **Genetic drift** is the random change in allele frequencies from one generation to the next, caused by finite sampling of gametes and individuals. Sewall Wright introduced the concept in 1931, and it is one of the central parameters of population genetics.

The **census population size** ($N$ or $N_c$) is the number of individuals counted. $N_e$ is a genetic and demographic abstraction, not a headcount. It is usually smaller than $N$, because real populations violate the assumptions of the idealized model through unequal sex ratios, uneven reproductive success, fluctuating size, population structure, and selection on linked sites.

**Key Points**

- $N_e$ is defined relative to a reference model, the idealized Wright–Fisher population. It answers the question "how large would an ideal population be that drifts at the same rate as this one?"
- $N_e$ sets the rate of loss of heterozygosity, the rate of accumulation of inbreeding, the variance in allele-frequency change, and the expected neutral genetic diversity ($\theta = 4N_e\mu$ for diploids).
- Several formal definitions exist (variance, inbreeding, eigenvalue, coalescent). They coincide in the ideal model but can diverge in real populations.
- Fluctuating population size makes $N_e$ approximately the **harmonic mean** of the sizes, so bottlenecks dominate.
- Unequal sex ratio and high variance in offspring number sharply reduce $N_e$. A typical wild-population $N_e/N$ ratio is on the order of 0.1 (reported estimates vary widely by taxon and method).
- $N_e$ can be estimated from demographic data, pedigrees, temporal allele-frequency change, linkage disequilibrium, sibship reconstruction, and coalescent analysis of genome sequences. Each method targets a different time scale.
- $N_e$ determines how efficiently selection can act: selection on an allele with selection coefficient $s$ is effective roughly when $\lvert s\rvert \gg 1/N_e$.
- $N_e$ is a practical benchmark in conservation (for example the 50/500 and 100/1000 rules of thumb) and in genetic-diversity monitoring.

### Conceptual Foundations

#### Census Size versus Effective Size

| Property | Census Size ($N_c$) | Effective Size ($N_e$) |
| --- | --- | --- |
| What it measures | Number of individuals (or breeding adults) | Genetic drift and inbreeding rate expressed as an equivalent ideal population |
| How it is obtained | Counting, mark–recapture, surveys | Demographic formulas, pedigrees, or genetic data |
| Sensitivity to reproductive variance | None | High |
| Time scale | Instantaneous | Usually per generation or an average over many generations |
| Typical relationship | — | $N_e \le N_c$ in most real populations (exceptions exist) |

#### The Idealized Wright–Fisher Population

The **Wright–Fisher model** is the standard reference population. Its assumptions are:

1. Constant population size of $N$ diploid individuals ($2N$ gene copies).
2. Discrete, non-overlapping generations.
3. Random mating (panmixia), with sexes equal in number or hermaphroditic, and no (or random) selfing.
4. Each offspring chooses its parental gene copies independently and at random, so the number of offspring per parent is approximately Poisson-distributed with mean 2 and variance 2.
5. No selection, no mutation, no migration, and no population subdivision.

In this model $N_e = N$. A real population has effective size $N_e$ if its drift behavior matches that of a Wright–Fisher population of size $N_e$.

#### Consequences of Drift Governed by $N_e$

For a diploid biallelic locus with allele frequency $p$, the variance in allele-frequency change per generation is:

$$\operatorname{Var}(\Delta p) = \frac{p(1-p)}{2N_e}$$

Expected **heterozygosity** (the probability that two randomly drawn alleles differ, $H = 2p(1-p)$ at a biallelic locus) decays as:

$$H_t = H_0\left(1 - \frac{1}{2N_e}\right)^t \approx H_0\,e^{-t/(2N_e)}$$

The **inbreeding coefficient** $F$ (the probability that two alleles in an individual are identical by descent) accumulates as:

$$F_t = 1 - \left(1 - \frac{1}{2N_e}\right)^t \quad\Rightarrow\quad \Delta F = \frac{1}{2N_e}$$

Under the infinite-sites or low-mutation approximation, expected neutral nucleotide diversity at equilibrium is:

$$\pi \approx \theta = 4N_e\mu$$

where $\mu$ is the mutation rate per site per generation (for haploid genomes the expression is $\theta = 2N_e\mu$).

In **coalescent** terms (the backward-in-time description of how lineages in a sample merge into common ancestors), the probability that two gene copies share a parent copy in the previous generation is $1/(2N_e)$. The expected time to coalescence of two lineages is $2N_e$ generations, and the expected time to the most recent common ancestor of a sample of $n$ lineages is:

$$E[T_{MRCA}] = 4N_e\left(1 - \frac{1}{n}\right) \text{ generations}$$

For a new neutral mutation, the probability of eventual fixation is $1/(2N)$ in the ideal population. The mean time to fixation of a neutral allele that does fix is approximately $4N_e$ generations.

### Formal Definitions

Different aspects of drift give rise to different formal definitions of $N_e$.

| Definition | Basis | Formula | Notes |
| --- | --- | --- | --- |
| Variance effective size, $N_e^{(v)}$ | Variance of allele-frequency change | $N_e^{(v)} = \dfrac{p(1-p)}{2\operatorname{Var}(\Delta p)}$ | Directly tied to drift in allele frequencies |
| Inbreeding effective size, $N_e^{(i)}$ | Rate of increase of inbreeding | $N_e^{(i)} = \dfrac{1}{2\Delta F}$ | Pedigree-friendly; used in breeding programs |
| Eigenvalue effective size, $N_e^{(e)}$ | Leading non-unit eigenvalue $\lambda$ of the allele-frequency transition matrix | $N_e^{(e)} = \dfrac{1}{2(1-\lambda)}$ | Governs the asymptotic rate of loss of variation |
| Coalescent effective size | Pair coalescence rate | $N_e^{(c)} = \dfrac{1}{2\,P(\text{coalescence per generation})}$ | Used in sequence-based inference |
| Mutation-drift (long-term) effective size | Observed diversity at equilibrium | $N_e = \dfrac{\theta}{4\mu}$ | Reflects an average over roughly the coalescent time scale |

**Practical note:** In a population of constant size these definitions agree. When population size is changing, they can differ. Following the classical treatment of Crow and Kimura, the inbreeding effective size tends to be governed by the size of the parental generation, and the variance effective size by the size of the offspring generation. Studies should therefore state which definition and which generation they use.

### Factors That Determine $N_e$

```mermaid
flowchart TD
    N["Census size N"] --> NE["Effective size Ne"]
    SR["Unequal sex ratio"] -->|"reduces"| NE
    VK["High variance in family size"] -->|"reduces"| NE
    FL["Fluctuating size and bottlenecks"] -->|"reduces: harmonic mean"| NE
    INB["Inbreeding and selfing"] -->|"reduces"| NE
    ST["Population structure"] -->|"can raise or lower"| NE
    SEL["Background selection and sweeps"] -->|"reduces locally"| NE
    SW["Sweepstakes reproduction"] -->|"reduces strongly"| NE
    EQ["Equalized family sizes"] -.->|"can raise up to about 2N"| NE
```

#### Unequal Sex Ratio

With $N_m$ breeding males and $N_f$ breeding females, an autosomal locus has:

$$N_e = \frac{4N_mN_f}{N_m + N_f}$$

This equals $N_m + N_f$ only when the sexes are equal in number. It is dominated by the rarer sex. For example, 1 male and 99 females give $N_e = 3.96$, not 100.

#### Variance in Reproductive Success

For a population of $N$ parents with mean offspring number $\bar k$ and variance in offspring number $V_k$, a standard approximation (Crow and Denniston) is:

$$N_e = \frac{N\bar{k} - 1}{\bar{k} - 1 + V_k/\bar{k}}$$

For a stable population ($\bar k = 2$) this reduces to:

$$N_e = \frac{4N - 2}{V_k + 2}$$

- If $V_k = 2$ (Poisson, the Wright–Fisher case), $N_e \approx N - \tfrac{1}{2}$.
- If $V_k > 2$ (overdispersed, common in nature), $N_e < N$.
- If $V_k < 2$ (for example, managed breeding with equalized family sizes), $N_e$ can approach $2N - 1$, nearly double the census number. At $V_k = 0$, $N_e = 2N - 1$.

Equalizing contributions among families is therefore a standard strategy in captive breeding.

#### Fluctuating Population Size

When the size varies across $t$ generations ($N_1,\dots,N_t$), the long-term effective size is the **harmonic mean**:

$$\frac{1}{N_e} = \frac{1}{t}\sum_{i=1}^{t}\frac{1}{N_i}$$

Because small values of $N_i$ make large contributions to $1/N_i$, the harmonic mean is always less than or equal to the arithmetic mean and is dominated by the smallest sizes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="700" height="380" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Fluctuating Census Size vs Effective Size (svg_diagram)</text>
<line x1="80" y1="80" x2="520" y2="80" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="190" x2="520" y2="190" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="70" x2="80" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="80" y1="300" x2="520" y2="300" stroke="#333333" stroke-width="1.5" />
<text x="72" y="304" text-anchor="end" fill="#111111">0</text>
<text x="72" y="194" text-anchor="end" fill="#111111">500</text>
<text x="72" y="84" text-anchor="end" fill="#111111">1000</text>
<text transform="rotate(-90 26 190)" x="26" y="190" text-anchor="middle" fill="#111111">Census size N</text>
<rect x="110" y="278" width="60" height="22" fill="#cfe3f7" stroke="#2a5d8f" stroke-width="1.5" />
<rect x="220" y="297.8" width="60" height="2.2" fill="#cfe3f7" stroke="#2a5d8f" stroke-width="1.5" />
<rect x="330" y="80" width="60" height="220" fill="#cfe3f7" stroke="#2a5d8f" stroke-width="1.5" />
<rect x="440" y="190" width="60" height="110" fill="#cfe3f7" stroke="#2a5d8f" stroke-width="1.5" />
<text x="140" y="272" text-anchor="middle" fill="#111111">100</text>
<text x="250" y="291" text-anchor="middle" fill="#111111">10</text>
<text x="360" y="74" text-anchor="middle" fill="#111111">1000</text>
<text x="470" y="184" text-anchor="middle" fill="#111111">500</text>
<text x="140" y="318" text-anchor="middle" fill="#111111">Gen 1</text>
<text x="250" y="318" text-anchor="middle" fill="#111111">Gen 2</text>
<text x="360" y="318" text-anchor="middle" fill="#111111">Gen 3</text>
<text x="470" y="318" text-anchor="middle" fill="#111111">Gen 4</text>
<line x1="80" y1="211.5" x2="520" y2="211.5" stroke="#a33a3a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="528" y="208" fill="#a33a3a">Arithmetic mean</text>
<text x="528" y="222" fill="#a33a3a">= 402.5</text>
<line x1="80" y1="292.2" x2="520" y2="292.2" stroke="#2a7a2a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="528" y="280" fill="#2a7a2a">Harmonic mean</text>
<text x="528" y="294" fill="#2a7a2a">= Ne ≈ 35.4</text>
<text x="350" y="354" text-anchor="middle" fill="#111111">1/Ne = (1/4)(1/100 + 1/10 + 1/1000 + 1/500) = 0.02825</text>
</svg>

#### Bottlenecks and Founder Events

A **bottleneck** is a temporary severe reduction in population size. A **founder event** is a bottleneck caused by colonization of a new area or population by a few individuals. Even a short bottleneck can dominate the long-term $N_e$ because of the harmonic-mean effect. A bottleneck of size $N_b$ lasting $t$ generations leaves a fraction of heterozygosity:

$$\frac{H_t}{H_0} = \left(1 - \frac{1}{2N_b}\right)^t$$

Rare alleles are lost more quickly than heterozygosity declines, so allelic richness is more sensitive to bottlenecks than expected heterozygosity.

#### Overlapping Generations and Age Structure

In species with overlapping generations (most vertebrates, perennial plants), $N_e$ per generation depends on the number of new individuals recruited per year, the generation length, and the variance in lifetime reproductive success. An approximation due to Hill (1972) for a stable population is:

$$N_e \approx \frac{4N_1T}{V_k^{*} + 2}$$

where $N_1$ is the number of individuals entering the breeding population each year, $T$ is the generation length, and $V_k^{*}$ is the variance in lifetime reproductive success. This is an approximation; exact formulations involve age-specific survival and fecundity and the covariance of reproduction across ages, and they vary by author.

The **effective number of breeders** ($N_b$) is the effective size applying to a single reproductive season or cycle. It is often much easier to estimate than the per-generation $N_e$, and the two are related through life-history features such as the generation length and age-specific variation in reproduction.

#### Mating System and Inbreeding

Non-random mating changes the effective size. A widely used approximation is:

$$N_e \approx \frac{N}{1 + F}$$

where $F$ is the inbreeding coefficient of the population. For a species that self-fertilizes at rate $\alpha$, the equilibrium inbreeding coefficient is $F = \alpha/(2 - \alpha)$, which gives:

$$N_e \approx \frac{N(2-\alpha)}{2}$$

Complete selfing ($\alpha = 1$) therefore halves $N_e$ relative to $N$ [approximate; assumes equilibrium and no other effects, including the reduced effective recombination that accompanies selfing].

#### Population Structure and Metapopulations

A **metapopulation** is a set of local populations (demes) linked by migration. $F_{ST}$ measures the proportion of genetic variance among demes. Under Wright's island model with conservative migration and equilibrium, the effective size of the total metapopulation is approximately:

$$N_{e,T} \approx \frac{N_T}{1 - F_{ST}}$$

where $N_T$ is the total size of all demes. Structure can therefore *increase* the long-term effective size of the whole metapopulation relative to $N_T$, because drift acts locally and different demes retain different variants. Local extinction and recolonization, on the other hand, can reduce $N_e$ below $N_T$ by creating founder bottlenecks, and the net effect depends on migration rate, extinction rate, and how colonists are drawn. These models depend strongly on their assumptions.

#### Natural Selection and Linked Variation

Selection at one locus affects the effective size experienced by neighboring neutral loci that are physically linked to it.

- **Background selection** (purging of linked deleterious variants) reduces diversity at linked neutral sites. In the simplest case of complete linkage, the reduction factor is approximately $B = N_e/N \approx e^{-U/s}$, where $U$ is the deleterious mutation rate over the linked region and $s$ is the selection coefficient against deleterious alleles. This is an approximation, and recombination weakens the effect.
- **Selective sweeps (genetic hitchhiking)** occur when a beneficial allele rises to fixation and drags linked variation with it, reducing diversity nearby.

Because these effects depend on recombination rate and gene density, the effective size varies across the genome, and genomic regions of low recombination typically show lower diversity.

#### Sweepstakes Reproduction

In many highly fecund marine organisms, a few individuals may produce most of the surviving offspring in any generation (sometimes called **sweepstakes reproductive success** or *Hedgecock's hypothesis*). The variance in offspring number $V_k$ is then enormous, and $N_e/N$ can be extremely small. Ratios far below 0.01 have been reported for some marine species [the magnitude and generality are debated]. In such cases the standard coalescent model may no longer apply, and **multiple-merger coalescents** (in which many lineages coalesce simultaneously) are used, for which the usual interpretation of $N_e$ is not straightforward.

#### Ploidy, Sex Chromosomes, and Organelles

Different genomic compartments have different effective sizes because of different numbers of copies and modes of inheritance. Under equal numbers of breeding males and females and Poisson reproductive variance, the relative expected neutral diversity (for equal mutation rates) is:

| Genomic Compartment | Relative $N_e$ (vs. autosomes) | Reason |
| --- | --- | --- |
| Autosomes | 1 | Reference |
| X chromosome (XX/XY) or haplodiploid genome | 3/4 | Three X copies for every four autosomal copies |
| Y chromosome | 1/4 | One copy per male, paternally inherited |
| Mitochondrial DNA (maternal, haploid) | 1/4 | One copy per female, maternally inherited |

For the X chromosome (and haplodiploid genomes), with $N_m$ males and $N_f$ females:

$$N_e^{X} = \frac{9N_mN_f}{4N_m + 2N_f}$$

Reproductive variance that differs between the sexes alters these ratios. In many species male reproductive variance is higher, which lowers the effective size of the Y chromosome and raises the X:autosome ratio... only in the sense that the male contribution to the X is smaller, so the ratio shifts from 3/4 in a way that depends on the sex-specific variances [details depend on the model].

#### Summary of Common Effects

| Factor | Formula or Rule | Direction |
| --- | --- | --- |
| Unequal sex ratio | $N_e = 4N_mN_f/(N_m+N_f)$ | Reduces |
| Variance in family size | $N_e = (4N-2)/(V_k+2)$ | Reduces if $V_k > 2$; raises if $V_k < 2$ |
| Fluctuating size | Harmonic mean | Reduces |
| Selfing / inbreeding | $N_e \approx N/(1+F)$ | Reduces |
| Subdivision (equilibrium, island model) | $N_{e,T} \approx N_T/(1-F_{ST})$ | Can raise |
| Extinction–recolonization | Model dependent | Typically reduces |
| Background selection | $B \approx e^{-U/s}$ (full linkage) | Reduces locally |
| Sweepstakes reproduction | Very large $V_k$ | Reduces strongly |

### The $N_e/N$ Ratio

The ratio $N_e/N$ (or $N_e/N_c$) summarizes how far a population departs from the ideal.

- Compilations of wildlife data (for example Frankham 1995; Palstra and Ruzzante 2008) report average or median $N_e/N$ ratios on the order of 0.1 to 0.15, depending on how $N$ and $N_e$ were defined and estimated.
- Ratios vary widely among taxa. Species with high variance in reproductive success, strong fluctuations, or sweepstakes reproduction (many marine fishes and invertebrates) tend to have the lowest ratios. Species with low fecundity and fairly even reproduction (some large mammals) tend to have higher ones.
- **Rule of thumb:** a population with $N_e = 500$ and $N_e/N_c \approx 0.1$ would require a census size of about 5,000. This is only a rough heuristic; the ratio should be measured where possible.

**Long-term $N_e$ for humans** is usually estimated at roughly $10^4$, even though the present census is billions. The long-term value reflects the history of the lineage, including ancient bottlenecks and long periods of smaller population size. It is a coalescent-based average over a long time scale, not a statement about present numbers.

### Estimating $N_e$

#### Overview of Approaches

| Approach | Data | What It Estimates | Time Scale |
| --- | --- | --- | --- |
| Demographic formulas | Sex ratio, family-size variance, census dynamics | Per-generation $N_e$ from life history | Current or specified generation(s) |
| Pedigree analysis | Multi-generation pedigree | Inbreeding $N_e$ from $\Delta F$ | The pedigree depth |
| Temporal method | Allele frequencies from two or more time points | Variance $N_e$ over the interval | Between samples (a few generations) |
| Linkage disequilibrium (LD) method | Genotypes from a single sample | $N_e$ of the parental generation(s) | Recent (one to a few generations) |
| Sibship / parentage methods | Genotypes of a cohort | $N_b$ or recent $N_e$ | One reproductive event or recent |
| Heterozygote excess | Genotypes from a single sample | $N_e$ in very small populations | One generation |
| Mutation-drift balance | Nucleotide diversity $\pi$ and mutation rate | Long-term $N_e$ | Of order $N_e$ generations back |
| Coalescent/SMC methods (PSMC, MSMC, SMC++, Stairway Plot) | Genome sequences | Historical $N_e(t)$ trajectory | Hundreds to hundreds of thousands of generations, depending on method and data |
| LD-decay across distances (for example GONE) | Many SNPs with a genetic map | Recent historical $N_e(t)$ trajectory | Roughly the last hundred or so generations |

#### Demographic and Pedigree Estimates

Demographic estimates apply the formulas of the previous sections to counts of breeders, sex ratios, offspring-number variance, and size fluctuations. Pedigree estimates use the realized increase in inbreeding between generations:

$$\Delta F_t = \frac{F_t - F_{t-1}}{1 - F_{t-1}}, \qquad N_e = \frac{1}{2\Delta F}$$

#### Temporal Method

If the same locus is sampled at two times $t$ generations apart, the standardized variance of allele-frequency change $F_c$ reflects drift plus sampling error. A commonly used estimator (Nei and Tajima 1981; Waples 1989; sampling-plan-specific variants exist) is:

$$\hat{N}_e = \frac{t}{2\left[F_c - \dfrac{1}{2S_0} - \dfrac{1}{2S_t}\right]}$$

where $S_0$ and $S_t$ are the numbers of individuals sampled at the two time points. The sample-size terms subtract the variance caused by sampling error. If the sample sizes are large, $\hat N_e$ is the effective size over the interval.

#### Linkage Disequilibrium Method

**Linkage disequilibrium** (LD) is the non-random association of alleles at different loci. Drift in a finite population generates LD even between unlinked loci. For unlinked loci in a random-mating population with sample size $S$, the expected squared correlation between loci is approximately:

$$E(r^2) \approx \frac{1}{3N_e} + \frac{1}{S}$$

so a first-order estimate is $\hat N_e \approx 1/[3(r^2 - 1/S)]$. Practical implementations (for example Waples 2006; Waples and Do 2008) apply bias corrections for small samples and handle low-frequency alleles. The estimate reflects roughly the effective size of the generation(s) that produced the sample. Physically linked loci complicate interpretation, and these methods assume closed populations.

#### Sibship and Heterozygote-Excess Methods

- **Sibship assignment** (for example Wang 2009) uses the frequency of full- and half-sib pairs in a cohort to estimate $N_b$ or recent $N_e$.
- **Heterozygote excess** (Pudovkin et al. 1996) exploits the excess of heterozygotes expected when few parents contribute; it is applicable only to very small populations.

#### Sequence-Based Estimation

- **Mutation-drift estimate:** $N_e = \pi/(4\mu)$ for diploids. It depends strongly on the assumed $\mu$.
- **Pairwise sequentially Markovian coalescent (PSMC)** (Li and Durbin 2011) infers $N_e$ through time from the distribution of heterozygous sites along a single diploid genome. Related methods include MSMC/MSMC2 (multiple genomes), SMC++, and Stairway Plot (based on the site frequency spectrum). Resolution is highest at intermediate depths in the past, and results depend on mutation rate, generation time, and data quality, which can shift both the vertical (size) and horizontal (time) scales.

```mermaid
flowchart TD
    START["Question about Ne"] --> Q1{"Need contemporary or historical Ne?"}
    Q1 -->|"Contemporary"| Q2{"Have pedigree or demographic data?"}
    Q1 -->|"Historical trajectory"| SEQ["Genome sequences: PSMC, MSMC, SMC++, Stairway Plot, LD-decay methods"]
    Q2 -->|"Yes"| DEMO["Demographic formulas or Delta F from pedigree"]
    Q2 -->|"No"| Q3{"Have genotypes from one sample or several time points?"}
    Q3 -->|"Single sample"| LD["LD method, sibship, heterozygote excess"]
    Q3 -->|"Two or more time points"| TEMP["Temporal method"]
    LD --> CHK["Check assumptions: closed population, discrete generations, adequate loci and sample size"]
    TEMP --> CHK
    DEMO --> CHK
    SEQ --> CHK2["Check mutation rate, generation time, and data quality"]
```

#### Time Scales and Interpretation

Estimates from different methods are not directly comparable because they refer to different time scales:

- Long-term $N_e$ from diversity reflects a harmonic-mean-like average over a period of the order of the coalescent time (hundreds of thousands of generations for large $N_e$).
- Temporal and LD estimates reflect the recent past (a few generations).
- Pedigree and demographic estimates reflect the generations observed.

Disagreement between a long-term and a contemporary estimate may reflect a real change in population size and not a methodological error.

#### Common Pitfalls

- **Overlapping generations:** methods built for discrete generations can give biased results, and sampling across cohorts mixes generations.
- **Population structure and migration:** gene flow from other populations inflates apparent $N_e$ in temporal and LD methods, and mixed samples can create spurious LD.
- **Few loci or small samples:** estimates can be imprecise or infinite (when the estimated signal falls below the sampling noise), and confidence intervals are often very wide.
- **Wrong mutation rate or generation time** in sequence-based methods causes proportional errors in $N_e$ or timing.
- **Allele-frequency thresholds:** removing rare alleles affects bias in LD-based estimates.

#### Representative Software

| Tool | Purpose |
| --- | --- |
| NeEstimator (v2) / LDNe | LD, heterozygote-excess, molecular coancestry, and temporal estimators |
| COLONY | Sibship-based $N_e$ and parentage |
| MLNE | Maximum-likelihood temporal estimates |
| GONE | Recent $N_e(t)$ from LD patterns |
| SNeP | Historical $N_e$ from LD and recombination distance |
| PSMC, MSMC2, SMC++, Stairway Plot | Historical $N_e(t)$ from genomes or site frequency spectra |

Tool features and options vary by version, so check the current documentation.

### Computational Illustration

The following Python snippet implements several formulas from this section and a Wright–Fisher simulation of heterozygosity decay.

```python
import numpy as np

def ne_sex_ratio(n_m, n_f):
    """Autosomal Ne with unequal numbers of breeding males and females."""
    return 4 * n_m * n_f / (n_m + n_f)

def ne_harmonic(sizes):
    """Long-term Ne for a sequence of generation sizes (harmonic mean)."""
    sizes = np.asarray(sizes, dtype=float)
    return len(sizes) / np.sum(1.0 / sizes)

def ne_family_size(n_parents, var_k, mean_k=2.0):
    """Ne from variance in offspring number (Crow and Denniston form)."""
    return (n_parents * mean_k - 1) / (mean_k - 1 + var_k / mean_k)

def simulate_heterozygosity(ne, p0=0.5, gens=100, reps=2000, seed=1):
    """Wright-Fisher simulation of mean 2p(1-p) at a biallelic locus."""
    rng = np.random.default_rng(seed)
    p = np.full(reps, p0)
    out = []
    for _ in range(gens):
        p = rng.binomial(2 * ne, p) / (2 * ne)
        out.append(np.mean(2 * p * (1 - p)))
    return np.array(out)

print(ne_sex_ratio(1, 99))                  # 3.96
print(ne_sex_ratio(10, 90))                 # 36.0
print(ne_sex_ratio(50, 50))                 # 100.0
print(ne_harmonic([100, 10, 1000, 500]))    # about 35.40
print(ne_family_size(100, 0.0))             # 199.0
print(ne_family_size(100, 2.0))             # 99.5
print(ne_family_size(100, 6.0))             # 49.75

h = simulate_heterozygosity(ne=50, gens=100)
print(h[-1])                                # expected near 0.5 * 0.99**100, about 0.18
```

**Output**

- The deterministic function calls return the values shown in the comments.
- The simulated final heterozygosity is stochastic. Its mean over many replicates should be close to $0.5 \times (0.99)^{100} \approx 0.183$, but the exact printed value depends on the random seed and library version.

### $N_e$ in Evolutionary Theory

#### Efficacy of Selection

For a new beneficial or deleterious mutation with selection coefficient $s$ per allele (additive effects), the fixation probability in a diploid population of census size $N$ and effective size $N_e$ is approximately (Kimura):

$$u(s) = \frac{1 - e^{-2sN_e/N}}{1 - e^{-4N_es}}$$

When $N_e = N$ and $4N_es \gg 1$, $u \approx 2s$. When $\lvert 4N_es\rvert \ll 1$, $u \approx 1/(2N)$, the neutral value, so drift dominates. The rule of thumb is that selection is effective when $\lvert s\rvert \gg 1/N_e$ and the allele is effectively neutral when $\lvert s\rvert \ll 1/N_e$.

#### Related Ideas

- **Nearly neutral theory (Ohta):** mutations with $\lvert s\rvert$ on the order of $1/N_e$ behave in intermediate fashion, so species with small $N_e$ accumulate slightly deleterious mutations that would be purged in species with large $N_e$.
- **Drift-barrier hypothesis (Lynch):** the efficiency of selection against mutation rate or other costs is limited by $N_e$, which may help explain differences in mutation rates among species [a hypothesis with supporting evidence but still discussed in the literature].
- **Lewontin's paradox:** neutral diversity across species varies over a much narrower range than census sizes do. Explanations involve linked selection, sweepstakes reproduction, and demographic history, which all make $N_e$ far smaller than $N$ and less variable. The relative contributions are debated.
- **Genome architecture:** a hypothesis by Lynch and colleagues proposes that low $N_e$ allows the accumulation of non-coding DNA and genomic complexity through weaker purifying selection. It is influential but contested, and it is not accepted as a complete explanation.

### $N_e$ in Conservation and Management

#### Inbreeding Rate and Rules of Thumb

For a population with effective size $N_e$, the expected rate of inbreeding is $\Delta F = 1/(2N_e)$ per generation.

| Guideline | Value | Rationale | Comment |
| --- | --- | --- | --- |
| Short-term | $N_e \ge 50$ | $\Delta F \le 1\%$ per generation, to limit inbreeding depression | From Franklin (1980), with later refinements |
| Long-term | $N_e \ge 500$ | Mutation–drift balance to preserve adaptive potential | From Franklin and Soulé; considered a rough threshold |
| Updated proposal | $N_e \ge 100$ and $N_e \ge 1000$ | Revised after considering the severity of inbreeding depression and adaptive variation | Frankham and colleagues (2014); the values are debated and context dependent |

These thresholds are heuristics. The values needed depend on species biology, the genetic load, the environment, and the objective. The 2022 Kunming–Montreal Global Biodiversity Framework included an indicator based on the proportion of populations with $N_e > 500$, which has made $N_e$ estimation a routine element of biodiversity reporting [details of indicator definitions may be revised].

#### Management Applications

- **Captive breeding:** equalizing family sizes and balancing founder contributions maximize $N_e$ and retained heterozygosity.
- **Fisheries:** hatchery supplementation can reduce the effective size of a wild population when a few hatchery parents contribute many offspring (the Ryman–Laikre effect).
- **Genetic rescue and translocation:** gene flow can raise local $N_e$ and relieve inbreeding.
- **Genetic monitoring:** serial estimates of $N_e$ and $N_b$ provide early warning of decline.
- **Livestock and crop breeding:** inbreeding $N_e$ calculated from pedigrees guides selection schemes that balance genetic gain against inbreeding.

#### $N_e$ in Pathogens and Other Organisms

For rapidly evolving viruses and bacteria, $N_e$ is typically far smaller than the number of infecting particles because of selection, bottlenecks at transmission, and fluctuating dynamics. Estimates of within-host effective size differ widely among studies and methods [debated].

### Worked Examples

**Example 1: Skewed sex ratio in a captive colony**

A colony has 10 breeding males and 40 breeding females, and random mating is assumed:

$$N_e = \frac{4 \times 10 \times 40}{10 + 40} = \frac{1600}{50} = 32$$

The inbreeding rate and accumulated inbreeding after 10 generations (assuming $N_e$ remains constant) are:

$$\Delta F = \frac{1}{2 \times 32} = 0.015625$$



$$F_{10} = 1 - (1 - 0.015625)^{10} \approx 0.146$$

**Output**

- $N_e = 32$ although 50 adults breed.
- $\Delta F \approx 1.6\%$ per generation, above the 1% guideline.
- After 10 generations $F \approx 0.15$.
- Adding 10 more breeding males would give $N_e = 4(20)(40)/60 \approx 53.3$ and $\Delta F \approx 0.94\%$.

**Example 2: Variance in family size**

A population has $N = 100$ parents and a stable size ($\bar k = 2$).

| $V_k$ | Situation | $N_e = (4N-2)/(V_k+2)$ | $N_e/N$ |
| --- | --- | --- | --- |
| 0 | Equalized family sizes | 199.0 | 1.99 |
| 2 | Poisson (Wright–Fisher) | 99.5 | 0.995 |
| 6 | Overdispersed | 49.75 | 0.50 |

**Output**

- Tripling $V_k$ relative to Poisson halves $N_e$. Deliberately equalizing family sizes nearly doubles it.

**Example 3: Bottleneck dominating long-term $N_e$**

A population is of size 10,000 for 95 generations and 10 for 5 generations (100 generations in total).

$$\frac{1}{N_e} = \frac{1}{100}\left(\frac{5}{10} + \frac{95}{10000}\right) = \frac{0.5095}{100} = 0.005095$$



$$N_e \approx 196$$

The fraction of heterozygosity retained through the bottleneck alone:

$$\left(1 - \frac{1}{2 \times 10}\right)^5 = 0.95^5 \approx 0.774$$

**Output**

- The long-term $N_e$ is about 196, only about 2% of the arithmetic mean size of roughly 9,500.
- The bottleneck removes about 23% of the heterozygosity even though it lasted five generations.

**Example 4: Long-term human $N_e$ from diversity**

Take nucleotide diversity $\pi \approx 0.001$ per site (an illustrative round number). Using $N_e = \pi/(4\mu)$:

| Assumed $\mu$ (per site per generation) | $N_e$ |
| --- | --- |
| $2.5 \times 10^{-8}$ | $0.001/(1.0 \times 10^{-7}) = 10{,}000$ |
| $1.2 \times 10^{-8}$ | $0.001/(4.8 \times 10^{-8}) \approx 20{,}800$ |

**Output**

- The estimate changes by about a factor of two depending on the mutation rate chosen, illustrating that mutation-rate uncertainty translates directly into uncertainty in $N_e$.

**Example 5: Inbreeding $N_e$ from a pedigree**

A livestock breed has mean inbreeding $F_{t-1} = 0.020$ and $F_t = 0.030$.

$$\Delta F = \frac{0.030 - 0.020}{1 - 0.020} = 0.010204$$



$$N_e = \frac{1}{2 \times 0.010204} \approx 49.0$$

**Output**

- The breed behaves genetically like an ideal population of about 49 individuals, even if thousands of animals exist.

**Example 6: Temporal-method estimate (hypothetical data)**

Suppose a standardized allele-frequency variance $F_c = 0.030$ is observed over $t = 5$ generations, with $S_0 = S_t = 100$ individuals sampled.

$$\hat N_e = \frac{5}{2\left[0.030 - \dfrac{1}{200} - \dfrac{1}{200}\right]} = \frac{5}{2(0.020)} = 125$$

**Output**

- $\hat N_e = 125$. Note that the correction for sampling noise (0.010) removes one third of the raw variance, so imprecise estimates of $F_c$ translate into large changes in $\hat N_e$.

**Example 7: LD-method estimate (hypothetical data)**

A sample of $S = 100$ individuals gives mean $r^2 = 0.0150$ over unlinked locus pairs.

$$\hat N_e \approx \frac{1}{3(0.0150 - 0.0100)} = \frac{1}{0.015} \approx 66.7$$

**Output**

- $\hat N_e \approx 67$. If $r^2$ were close to $1/S$, the denominator would approach zero and the estimate would be extremely large or undefined, a typical limitation when the true $N_e$ is large relative to the sample size. Published implementations apply additional bias corrections.

**Example 8: Subdivided population**

A species is spread across demes totaling $N_T = 1000$ with $F_{ST} = 0.20$. Under the island-model approximation:

$$N_{e,T} \approx \frac{1000}{1 - 0.20} = 1250$$

**Output**

- The effective size of the entire metapopulation exceeds the total census number under these idealized assumptions. Local $N_e$ within each deme remains much smaller, so local inbreeding and drift can still be strong.

**Example 9: Selection efficacy at different $N_e$**

Take a beneficial allele with $s = 0.001$, census size $N = 10{,}000$.

| Case | $4N_es$ | $u(s)$ | Neutral $1/(2N)$ | Ratio $u/(1/2N)$ |
| --- | --- | --- | --- | --- |
| $N_e = 10{,}000$ | 40 | $\approx 0.0020$ | $5 \times 10^{-5}$ | about 40 |
| $N_e = 1{,}000$ | 4 | $\approx 0.00020$ | $5 \times 10^{-5}$ | about 4 |

**Output**

- Lowering $N_e$ tenfold reduces the advantage of the beneficial allele from about 40-fold to about 4-fold over a neutral allele, showing how $N_e$ governs the strength of selection relative to drift.

**Example 10: Time for heterozygosity to halve**

For $N_e = 50$, solve $(1 - 1/100)^t = 0.5$:

$$t = \frac{\ln 0.5}{\ln 0.99} \approx 69 \text{ generations}$$

The approximation $t \approx 1.386N_e = 69.3$ gives the same result.

**Output**

- Heterozygosity halves in roughly $1.4N_e$ generations. Doubling $N_e$ doubles the halving time.

### Common Misconceptions

- $N_e$ is not the number of breeding adults. Breeders are one input to $N_e$, but the variance in reproductive success, sex ratio, and history matter as much.
- $N_e$ is not a fixed property of a species. It differs by genomic region, time scale, definition, and method.
- A large census size does not guarantee a large $N_e$, and a small $N_e$ is not necessarily an indicator of immediate endangerment, as it depends on history and genetic load.
- $N_e$ is not always smaller than $N$; equalized family sizes and some population structures can give $N_e > N$.
- Estimates from different methods are not interchangeable, because they reflect different time windows.
- A single $N_e$ value is a statistical summary under a model. Confidence intervals can be wide, and assumption violations (migration, overlapping generations, selection) can bias the result.

**Conclusion**

Effective population size connects demography to genetics. By reducing the complications of real populations to a single parameter relative to an ideal reference, $N_e$ sets the strength of genetic drift, the rate of inbreeding and loss of heterozygosity, the level of neutral diversity, and the efficiency of natural selection. Its value is shaped by sex ratio, reproductive variance, fluctuations in size, mating system, structure, and linked selection, and it can be estimated from demographic records, pedigrees, allele-frequency change, linkage disequilibrium, and genome sequences, each reflecting a different time scale. Careful definition of what is being estimated, over what time period, and with what assumptions is essential for sound use in evolutionary inference and conservation.

**Related Topics**

- Genetic drift and the Wright–Fisher model
- Coalescent theory and demographic inference
- Inbreeding, inbreeding depression, and genetic load
- Population structure, $F$-statistics, and gene flow
- Nearly neutral theory and the drift barrier
- Linkage disequilibrium and recombination-rate variation
- Background selection and genetic hitchhiking
- Conservation genetics, genetic rescue, and genetic monitoring
- Mutation rates and molecular clocks
- Multiple-merger coalescents and sweepstakes reproduction
- Pedigree analysis and optimal contribution selection in breeding programs