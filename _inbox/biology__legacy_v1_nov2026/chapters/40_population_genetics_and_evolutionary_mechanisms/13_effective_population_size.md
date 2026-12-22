## Effective Population Size


### Overview

The **effective population size** ($N_e$) is the size of an idealized population that would experience the same rate of genetic change (genetic drift, loss of heterozygosity, or increase in inbreeding) as the real population under study. It was introduced by Sewall Wright in 1931 and 1938 to translate the messy demography of real populations into the single parameter that governs drift in population genetic theory.

The census size $N_c$ (the number of individuals) is almost always larger than $N_e$. The ratio $N_e/N_c$ is typically well below 1 in natural populations, and published compilations report values on the order of 0.1 for many wild species, though estimates vary widely by taxon, method, and definition.

**Key Points**

- $N_e$ measures the strength of genetic drift, not the number of individuals.
- Drift scales as $1/(2N_e)$ per generation for diploids, so small $N_e$ means faster loss of variation and faster inbreeding.
- Selection is effective against an allele when $|N_e s|\gtrsim 1$. Below this, alleles behave as effectively neutral.
- $N_e$ depends on which process is being measured (inbreeding, variance, or eigenvalue), on the time scale, and on the locus (autosome, X, Y, mitochondrion).
- Many violations of the ideal model (unequal sex ratio, variance in reproductive success, fluctuating size, overlapping generations, subdivision, selection at linked sites) reduce $N_e$, so $N_e<N_c$ is the norm.

---

### Prerequisite Refreshers

- **Genetic drift:** Random change in allele frequencies caused by finite sampling of gametes from one generation to the next. For an allele at frequency $p$ in a population of $N$ diploid individuals, the variance in the change in frequency in one generation is $p(1-p)/(2N)$.
- **Wright–Fisher model:** The idealized population with constant size $N$, discrete non-overlapping generations, random mating (including selfing), equal sex ratio or hermaphroditism, no selection, mutation, or migration, and Poisson-like variance in offspring number. Each of the $2N$ gene copies in the next generation is drawn independently with replacement from the parental pool.
- **Heterozygosity ($H$):** The probability that two alleles drawn at random are different. In the Wright–Fisher model, heterozygosity declines by a factor of $(1-1/2N)$ per generation.
- **Inbreeding coefficient ($F$):** The probability that two alleles at a locus in an individual are identical by descent.
- **Coalescent:** The genealogical process describing the ancestry of sampled gene copies. In the Wright–Fisher model, two lineages coalesce in the previous generation with probability $1/(2N)$.

---

### Concept and Definitions

#### The Idealized Reference Population

All definitions of $N_e$ compare a real population to the idealized Wright–Fisher population. The real population's $N_e$ is the $N$ of the ideal population that would show the same value of the relevant drift quantity.

#### Three Classical Definitions

Different aspects of the same population can give different $N_e$ values.

| Definition | Quantity matched | Basic relation |
| --- | --- | --- |
| **Inbreeding effective size** ($N_e^{(F)}$) | Rate of increase in inbreeding per generation | $\Delta F = \dfrac{1}{2N_e^{(F)}}$ |
| **Variance effective size** ($N_e^{(V)}$) | Variance of allele-frequency change per generation | $\operatorname{Var}(\Delta p)=\dfrac{p(1-p)}{2N_e^{(V)}}$ |
| **Eigenvalue effective size** ($N_e^{(\lambda)}$) | Rate of approach to equilibrium (leading non-unit eigenvalue of the transition matrix) | $\lambda = 1-\dfrac{1}{2N_e^{(\lambda)}}$ |

For a population of constant size without subdivision, these definitions are approximately equal. They diverge when population size changes, when there are migration or immigration events, or when generations overlap, so the definition used must be stated.

**Rate of loss of heterozygosity:** In a Wright–Fisher population,

$$H_t = H_0\left(1-\frac{1}{2N_e}\right)^t \approx H_0\, e^{-t/(2N_e)}$$

**Time scales:** Under pure drift, the expected time to fixation of a neutral allele with initial frequency $p$ is approximately $-4N_e\,\dfrac{p\ln p}{1-p}$ generations. The mean time to fixation of a new neutral mutation is approximately $4N_e$ generations, and the expected coalescence time of two lineages is $2N_e$ generations for diploids.

#### Equilibrium Diversity

Under the infinite-alleles or infinite-sites model, at mutation–drift equilibrium the expected heterozygosity and nucleotide diversity are:

$$\theta = 4N_e\mu, \qquad H_{eq}=\frac{\theta}{1+\theta}, \qquad \pi \approx \theta$$

where $\mu$ is the per-site (or per-locus) mutation rate per generation. Neutral nucleotide diversity therefore provides a long-term estimate of $N_e$ if $\mu$ is known: $\hat N_e=\pi/(4\mu)$. This estimate reflects an average over the coalescent time scale (on the order of $2N_e$ to $4N_e$ generations) and is strongly affected by past demography and linked selection.

---

### Factors That Reduce $N_e$ Below $N_c$

#### 1. Unequal Sex Ratio

With $N_m$ breeding males and $N_f$ breeding females:

$$N_e=\frac{4N_mN_f}{N_m+N_f}$$

**Example:** Consider a captive herd with 5 breeding males and 45 breeding females. The census breeding number is 50, but

$$N_e=\frac{4\times5\times45}{5+45}=\frac{900}{50}=18$$

So the herd behaves, for drift purposes, like an ideal population of 18. When $N_m=N_f$, the formula returns $N_e=N_m+N_f=N$.

#### 2. Variance in Reproductive Success

For constant population size $N$ with non-overlapping generations, monoecious or dioecious with random mating, mean offspring number per parent $\bar k=2$, and variance in offspring number $V_k$ (Wright 1938; Crow and Kimura 1970):

$$N_e=\frac{4N-2}{2+V_k}$$

In the ideal Poisson case $V_k=2$, so $N_e\approx N$. If $V_k>2$ (overdispersed, as in species with high reproductive skew), $N_e<N$. If $V_k<2$ (as in managed populations that equalize family sizes), $N_e$ can approach $2N$.

**Example:** Consider $N=100$ and $V_k=10$.

$$N_e=\frac{4(100)-2}{2+10}=\frac{398}{12}\approx 33$$

Equalizing family size ($V_k=0$) in a captive program gives $N_e=(4N-2)/2=2N-1=199$, nearly doubling $N_e$ at no cost in census size. This is the basis of the management strategy of equalizing founder contributions.

Species with very high variance in reproductive success (sweepstakes reproduction in many marine organisms with high fecundity and high juvenile mortality) can have extremely low $N_e/N_c$ ratios, potentially several orders of magnitude below 1 [Inference for any particular species, since estimates are method-dependent and debated].

#### 3. Fluctuating Population Size

When population size varies among generations, long-term $N_e$ is the **harmonic mean** of the sizes over $t$ generations:

$$\frac{1}{N_e}=\frac{1}{t}\sum_{i=1}^{t}\frac{1}{N_i}$$

The harmonic mean is dominated by the smallest values, so a single bottleneck can govern long-term drift.

**Example:** Population sizes over five generations are 1000, 1000, 10, 1000, 1000.

$$\frac{1}{N_e}=\frac{1}{5}\left(\frac{4}{1000}+\frac{1}{10}\right)=\frac{1}{5}(0.004+0.1)=0.0208 \Rightarrow N_e\approx 48$$

The arithmetic mean is 802, but one generation at $N=10$ reduces the long-term $N_e$ to about 48.

**Founder events and recovery:** A population founded by $N_0$ individuals that grows exponentially at rate $r$ per generation has an $N_e$ that is largely determined by $N_0$ and by how rapidly it grows. Rapid growth minimizes subsequent loss of heterozygosity. This property is important for conservation translocation planning.

#### 4. Overlapping Generations (Age Structure)

With overlapping generations, $N_e$ per generation depends on generation length and the age-specific survival and fecundity. Hill (1972) showed that with the variance in lifetime reproductive success $V_{k\cdot}$ across a cohort, and generation length $T$ (mean age of parents at offspring birth), the effective number of individuals entering each year $N_1$ gives:

$$N_e \approx N_1 T \cdot \frac{4}{2+V_{k\cdot}}\quad\text{(general form depends on assumptions)}$$

Practical estimators are available in software such as AgeNe (Waples et al. 2011), which use vital-rate tables (survival $l_x$ and fecundity $b_x$) to compute $N_e$ per generation and the ratio $N_e/N$ [details depend on the model and the assumption about reproductive variance among age classes].

#### 5. Population Subdivision and Migration

For a metapopulation, the relevant $N_e$ depends on migration:

- In an **island model** with $d$ demes each of effective size $N_d$ and migration rate $m$, the total (metapopulation) effective size is approximately:

$$N_{e,T}\approx \frac{d\,N_d}{1-F_{ST}}$$

- For low migration, $F_{ST}\approx\dfrac{1}{1+4N_dm}$, so structure can raise the long-term global $N_e$ above the sum of the deme sizes. Subdivision slows loss of variation from the whole population while accelerating differentiation among demes.
- Extinction–recolonization dynamics tend to decrease $N_e$ relative to the sum of local sizes, and results depend on the number of colonists and whether they come from one or many source demes (Whitlock and Barton 1997).

#### 6. Selection at Linked Sites

Background selection (purging of deleterious alleles) and selective sweeps (hitchhiking) reduce local diversity in low-recombination regions, which is equivalent to a locally reduced $N_e$. Background selection in a region with deleterious mutation rate $U$ and recombination rate $r$ reduces $N_e$ by a factor that is approximately $e^{-U/(s+r)}$ (Hudson and Kaplan 1995; Charlesworth et al. 1993; exact forms depend on assumptions). This effect explains the correlation between recombination rate and neutral diversity in many species, such as *Drosophila* and humans.

#### 7. Mating System

- **Selfing:** Partial selfing at rate $\sigma$ reduces $N_e$ relative to random mating. At equilibrium, a commonly used approximation is $N_e\approx \dfrac{N}{1+F}$, where $F=\dfrac{\sigma}{2-\sigma}$.
- **Assortative mating and polygyny:** Increase variance in reproductive success and lower $N_e$.
- **Haplodiploidy and sex linkage:** See the next section.

---

### $N_e$ for Different Genomic Compartments

Because transmission differs, loci in different genomic compartments experience drift at different rates, even in the same population. For a population with $N_m$ breeding males and $N_f$ breeding females and Wright–Fisher-like variance:

| Locus | Number of copies in the breeding population | Effective size (ideal case) |
| --- | --- | --- |
| Autosome | $2(N_m+N_f)$ | $N_e=\dfrac{4N_mN_f}{N_m+N_f}$ |
| X chromosome (XX/XY) | $2N_f+N_m$ | $N_{e,X}=\dfrac{9N_mN_f}{4N_m+2N_f}$ |
| Y chromosome | $N_m$ | $N_{e,Y}=N_m$ |
| Mitochondrion (maternally inherited) | $N_f$ | $N_{e,mt}=N_f$ |

With an equal sex ratio ($N_m=N_f=N/2$), the autosomal, X, Y, and mitochondrial effective sizes are in the ratio **4 : 3 : 1 : 1** (autosomal $N_e=N$, X $=\tfrac{3}{4}N$, Y and mtDNA $=\tfrac{1}{4}N$ in units of $N$, with $N=N_m+N_f$). This is the expected relative diversity at neutral sites under equal mutation rates. Observed deviations (for example, higher male-biased mutation rates, sex-biased demography, or selection) can be informative about sex-biased processes.

---

### Estimating $N_e$

#### Overview of Approaches

| Approach | Data required | What it estimates | Notes |
| --- | --- | --- | --- |
| Demographic | Sex ratio, age structure, vital rates, variance in reproductive success | Contemporary $N_e$ (per generation) | Needs detailed field data; pedigree-based variants are possible |
| Temporal (variance) method | Allele frequency change between samples separated by $t$ generations | Variance $N_e$ over the interval | Requires two or more samples from the same population |
| Linkage disequilibrium (LD) method | Single-sample genotypes at many loci | Contemporary $N_e$ (recent few generations) | Widely used (for example, NeEstimator, GONE) |
| Heterozygote-excess method | Single sample, many loci | Very recent $N_e$ of small populations | Works only for small $N_e$ |
| Sibship (parentage) method | Single-sample genotypes | Effective number of breeders $N_b$ | Used in fisheries |
| Coalescent / SFS-based methods | Genome sequences | Historical $N_e(t)$ trajectories | PSMC, MSMC, SMC++, Stairway Plot, $\partial a\partial i$ |
| IBD / ROH-based methods | Phased genomes or SNP arrays | Recent $N_e$ trajectories | IBDNe |

Each method makes assumptions (closed population, discrete generations, neutral markers), and estimates can be biased when these assumptions are violated. Confidence intervals can be wide, especially with large $N_e$.

#### Temporal Method

Compare allele frequencies $x_i$ and $y_i$ in samples taken $t$ generations apart. A standardized variance in frequency change is:

$$F_c=\frac{1}{K}\sum_{i=1}^{K}\frac{(x_i-y_i)^2}{(x_i+y_i)/2-x_iy_i}$$

Waples (1989) gives the corrected estimator, with $S_0$ and $S_t$ sample sizes (number of diploid individuals) at the two time points:

$$\hat N_e=\frac{t}{2\left[F_c-\dfrac{1}{2S_0}-\dfrac{1}{2S_t}\right]}$$

This estimator requires subtracting the sampling variance. Estimates are unreliable when $N_e$ is large relative to sample size because sampling noise exceeds drift signal.

#### Linkage Disequilibrium Method

Under random mating in a closed population of size $N_e$ with unlinked loci, the expected squared correlation of alleles at pairs of loci ($r^2$) is approximately:

$$E(r^2)\approx\frac{1}{3N_e}+\frac{1}{S}$$

where $S$ is the sample size. For a diploid population of $N_e$ with unlinked loci, Waples's bias-corrected estimator is:

$$\hat N_e=\frac{1}{3\left(r^2-\dfrac{1}{S}\right)}$$

(approximate; more refined bias corrections apply for small $S$ and for allele-frequency thresholds). For pairs of loci with recombination fraction $c$, the expected LD reflects $N_e$ at approximately $1/(2c)$ generations in the past (Hayes et al. 2003). This lets methods that bin SNP pairs by genetic distance reconstruct recent $N_e$ trajectories.

**Example (Python):** Compute the LD-based $N_e$ from an $r^2$ summary.

```python
import numpy as np

def ne_ld(r2_mean, sample_size):
    """Approximate LD-based Ne for unlinked loci (Waples-style simplification)."""
    r2_adj = r2_mean - 1.0 / sample_size
    if r2_adj <= 0:
        return np.inf     # no detectable signal; Ne large relative to sample
    return 1.0 / (3.0 * r2_adj)

print(ne_ld(r2_mean=0.0125, sample_size=100))
```

**Output**

```text
133.33333333333331
```

(Here $r^2-1/S=0.0125-0.01=0.0025$, giving $\hat N_e = 1/(3\times0.0025)=133.3$. Real analyses apply additional corrections and require many loci. This snippet is a didactic simplification.)

#### Coalescent and Sequence-Based Estimates

- **Equilibrium estimate:** $\hat N_e = \dfrac{\pi}{4\mu}$ for diploids.

**Example:** Human neutral nucleotide diversity is about $\pi\approx 1\times10^{-3}$ per site. With $\mu\approx1.2\times10^{-8}$ per site per generation (approximate, varies by estimate):

$$\hat N_e=\frac{10^{-3}}{4\times1.2\times10^{-8}}\approx 2.1\times10^{4}$$

This is of the order of $10^4$, consistent with the commonly cited long-term human $N_e$ (roughly $10^4$), far below the current census size of billions. The discrepancy reflects population growth that is recent relative to the coalescent time scale, together with past bottlenecks and structure. The exact value depends on the mutation rate used.

- **PSMC (Pairwise Sequentially Markovian Coalescent):** Uses the density of heterozygous sites along a single diploid genome to infer $N_e(t)$ through time. The method has reduced resolution for recent times (more recent than a few tens of thousands of years) and for ancient times, and its output is sensitive to mutation rate, generation time, coverage, and population structure.
- **MSMC, SMC++, and Stairway Plot:** Extensions that use multiple genomes or the site frequency spectrum to improve resolution for more recent periods.

**Example (shell):** A typical PSMC workflow. Behavior and parameters vary by version and dataset.

```bash
# 1. Build diploid consensus from a BAM
samtools mpileup -C 50 -uf ref.fa sample.bam | bcftools call -c --ploidy 2 | \
    vcfutils.pl vcf2fq -d 10 -D 100 > diploid.fq

# 2. Convert to PSMC input
fq2psmcfa -q20 diploid.fq > diploid.psmcfa

# 3. Run PSMC
psmc -N25 -t15 -r5 -p "4+25*2+4+6" -o diploid.psmc diploid.psmcfa

# 4. Plot (requires scaling by mutation rate and generation time)
psmc_plot.pl -u 1.2e-8 -g 25 out_prefix diploid.psmc
```

#### Effective Number of Breeders ($N_b$)

For species with overlapping generations, estimates from a single cohort of offspring (using LD or sibship methods) measure $N_b$, the effective number of parents that produced that cohort, not $N_e$ per generation. In many species $N_b$ differs from $N_e$ and can vary between years. The relationship depends on life history. For iteroparous species with moderate adult lifespan, $N_b$ is often close to or slightly smaller than $N_e$ per generation, while for semelparous species it can differ substantially [details depend on life history and on the ratio of generation length to reproductive lifespan].

---

### $N_e$ and Evolutionary Processes

#### Drift vs. Selection

The fate of an allele with selection coefficient $s$ depends on the product $N_es$:

| Regime | Condition | Behavior |
| --- | --- | --- |
| Effectively neutral | $|N_es|\ll1$ | Drift dominates; allele behaves as neutral |
| Nearly neutral | $|N_es|\sim1$ | Both processes matter |
| Selection-dominated | $|N_es|\gg1$ | Selection determines fate; beneficial alleles fix, deleterious are purged |

For a new mutation with additive effect $s$ in a diploid population (initial frequency $1/2N$), the fixation probability under the Kimura approximation is:

$$u=\frac{1-e^{-2N_es/N}}{1-e^{-4N_es}}$$

When $N_e=N$ this reduces to $\dfrac{1-e^{-2s}}{1-e^{-4Ns}}\approx 2s$ for large positive $Ns$, and to $\dfrac{1}{2N}$ for neutrality ($s\to0$).

The **nearly neutral theory** (Ohta) proposes that species with smaller $N_e$ accumulate more slightly deleterious substitutions. Genome-wide correlations between body size (a proxy for lower $N_e$), genome size, and non-coding or deleterious variation support this idea in many comparisons, as in the "drift-barrier hypothesis" (Lynch) for mutation-rate evolution and genome architecture. Interpretations remain debated, and confounding variables such as life history, effective recombination, and mutation rate are common.

#### Inbreeding and Genetic Load

- The expected increase in inbreeding per generation is $\Delta F=\dfrac{1}{2N_e}$, so the rate of inbreeding depression depends on $N_e$.
- Small $N_e$ increases drift load (fixation of mildly deleterious alleles) and, in the extreme, can lead to mutational meltdown or extinction vortex dynamics.

#### Retention of Genetic Variation

The fraction of heterozygosity retained after $t$ generations is $e^{-t/(2N_e)}$. A common conservation guideline is to retain 90% of source heterozygosity over 100 years:

$$0.9=\exp\left(-\frac{100/T}{2N_e}\right)\Rightarrow N_e=\frac{100/T}{2\ln(1/0.9)}\approx\frac{100}{0.2107\,T}$$

**Example:** For a species with generation length $T=5$ years, 100 years is 20 generations.

$$N_e=\frac{20}{2\ln(1/0.9)}=\frac{20}{0.2107}\approx 95$$

So an $N_e$ of about 95 is required for this retention goal.

#### Adaptive Potential

Long-term adaptive potential depends on the supply of new mutations ($\propto N_e\mu$) and on the efficacy of selection ($\propto N_es$). Standing variation in quantitative traits is maintained by a balance between mutation input and loss through drift and selection, and is thus proportional to $N_e$ under some models. The rule of thumb of $N_e=50$ (short-term inbreeding avoidance) and $N_e=500$ (long-term evolutionary potential) from Franklin (1980) and Soulé (1980) has been revisited by Frankham et al. (2014), who argue for 100 and 1000 to account for the typical $N_e/N_c$ ratios and for accumulation of mutations. These values are heuristics, not thresholds.

---

### Visualizing the Concept

(svg_diagram) The diagram below contrasts census size with effective size across a five-generation population history.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img" aria-labelledby="ne-title ne-desc" font-family="sans-serif" font-size="12">
<title id="ne-title">Census Size vs Harmonic-Mean Effective Size (svg_diagram)</title>
<desc id="ne-desc">Bar chart of population sizes over five generations (1000, 1000, 10, 1000, 1000) with the arithmetic mean near 802 and the harmonic mean Ne near 48.</desc>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Census Size vs Harmonic-Mean Effective Size (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" fill="none">
<line x1="60" y1="40" x2="60" y2="270" />
<line x1="60" y1="270" x2="660" y2="270" />
</g>
<g fill="currentColor" font-size="11" text-anchor="end">
<text x="54" y="274">0</text>
<text x="54" y="159">500</text>
<text x="54" y="48">1000</text>
</g>
<g fill="#2e86c1" fill-opacity="0.75">
<rect x="90" y="48" width="70" height="222" />
<rect x="190" y="48" width="70" height="222" />
<rect x="290" y="268" width="70" height="2" />
<rect x="390" y="48" width="70" height="222" />
<rect x="490" y="48" width="70" height="222" />
</g>
<g fill="currentColor" font-size="11" text-anchor="middle">
<text x="125" y="288">Gen 1</text>
<text x="225" y="288">Gen 2</text>
<text x="325" y="288">Gen 3</text>
<text x="425" y="288">Gen 4</text>
<text x="525" y="288">Gen 5</text>
<text x="325" y="260">N = 10</text>
</g>
<g stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" fill="none">
<line x1="60" y1="259" x2="660" y2="259" />
</g>
<g stroke="#27ae60" stroke-width="2" stroke-dasharray="6,4" fill="none">
<line x1="60" y1="92" x2="660" y2="92" />
</g>
<g font-size="11">
<text x="575" y="86" fill="#27ae60">Arithmetic mean = 802</text>
<text x="575" y="253" fill="#c0392b">Harmonic mean Ne = 48</text>
</g>
<text x="350" y="316" text-anchor="middle" fill="currentColor" font-size="11">One bottleneck generation dominates long-term drift</text>
</svg>

The following Mermaid diagram summarizes the main determinants of $N_e$.

```mermaid
flowchart TD
    NC["Census size Nc"] --> NE["Effective size Ne"]
    SR["Unequal sex ratio"] -->|"reduces"| NE
    VK["Variance in offspring number"] -->|"reduces when above Poisson"| NE
    FL["Fluctuating size: harmonic mean"] -->|"reduces"| NE
    AG["Overlapping generations and age structure"] -->|"modifies"| NE
    SU["Subdivision and migration"] -->|"can raise global Ne, lowers local Ne"| NE
    LS["Linked selection: BGS and sweeps"] -->|"reduces locally"| NE
    NE --> DR["Strength of drift: 1 over 2Ne"]
    NE --> IN["Inbreeding rate: delta F"]
    NE --> SE["Efficacy of selection: Ne times s"]
    NE --> DV["Equilibrium diversity: 4 Ne mu"]
```

---

### Worked Example: Conservation Breeding Program

**Scenario:** A captive population of an endangered mammal with generation length $T=8$ years has 12 breeding males and 28 breeding females. Variance in family size is estimated at $V_k=6$ (mean 2). The goal is to retain 90% of founder heterozygosity for 100 years.

**Step 1: Account for sex ratio**

$$N_{e,\text{sex}}=\frac{4\times12\times28}{12+28}=\frac{1344}{40}=33.6$$

**Step 2: Account for variance in family size.** Use the general relation $N_e=\dfrac{4N-2}{2+V_k}$ with $N=40$ as a first approximation. Combining the effects of an unequal sex ratio and offspring variance exactly requires sex-specific variances, so the following is an approximation [Inference]:

$$N_{e,V}=\frac{4(40)-2}{2+6}=\frac{158}{8}\approx 19.8$$

**Step 3: Target.** The number of generations is $100/8=12.5$. The required $N_e$ for 90% heterozygosity retention is:

$$N_e=\frac{12.5}{2\ln(1/0.9)}=\frac{12.5}{0.2107}\approx 59$$

**Step 4: Interpretation.** The current estimated $N_e\approx20$ (and below 33.6) is below the target of about 59. Management actions that raise $N_e$ include equalizing family sizes (which reduces $V_k$ toward 0 and could approach $N_e\approx 2N-1=79$ under the formula's ideal assumptions), balancing sex ratio, adding founders, and using mean-kinship-based mate selection.

**Conclusion of the example:** In this scenario, managing reproductive variance may be a more effective and less costly intervention than expanding census size.

---

### Common Pitfalls

- **Treating $N_e$ as a single number.** It depends on the process (inbreeding vs. variance vs. eigenvalue), the genomic compartment, and the time scale of the estimate.
- **Confusing $N_e$ and $N_b$.** An estimate from a single cohort in an iteroparous species describes the breeders of that cohort, not the generation-level $N_e$.
- **Interpreting LD-based estimates in structured or admixed populations.** Subdivision and immigration produce LD that can bias $N_e$ downward or upward.
- **Using PSMC outputs without checking mutation-rate and generation-time scaling.** The absolute timeline and magnitude of inferred $N_e$ change proportionally with these parameters.
- **Ignoring linked selection.** Genome-wide diversity underestimates demographic $N_e$ when background selection and sweeps are pervasive, so diversity-based estimates are best interpreted as lower bounds on census-linked $N_e$ in some cases.
- **Applying the arithmetic mean to fluctuating populations.** The harmonic mean is the appropriate long-term average for drift.
- **Treating the 50/500 (or 100/1000) rule as a threshold.** These are conservation heuristics with substantial uncertainty.
- **Assuming a universal $N_e/N_c$ ratio.** Published ratios vary widely among taxa and methods, and values near 0.1 are commonly cited but not universal.

---

### Software and Resources

| Tool | Purpose |
| --- | --- |
| NeEstimator v2 | LD, heterozygote-excess, temporal, and molecular coancestry $N_e$ estimates from single or multiple samples |
| GONE | Recent $N_e$ trajectory from LD across genetic distances |
| AgeNe | Age-structured $N_e$ and $N_b$ from vital rates |
| COLONY | Sibship-based $N_b$ and parentage |
| PSMC, MSMC2, SMC++ | Sequence-based historical $N_e(t)$ |
| IBDNe | Recent $N_e$ from IBD segment length distribution |
| $\partial a\partial i$, momi2, fastsimcoal2 | Demographic inference from the SFS |
| msprime, SLiM | Forward and coalescent simulation for validating $N_e$ estimators |

Version-specific behavior and options may differ, and tool documentation should be consulted.

---

### Further Reading

- Wright, S. (1931). Evolution in Mendelian populations. *Genetics*.
- Crow, J. F. and Kimura, M. (1970). *An Introduction to Population Genetics Theory*.
- Charlesworth, B. (2009). Effective population size and patterns of molecular evolution and variation. *Nature Reviews Genetics*.
- Waples, R. S. (2022). What is $N_e$, anyway? *Journal of Heredity*.
- Wang, J., Santiago, E. and Caballero, A. (2016). Prediction and estimation of effective population size. *Heredity*.
- Frankham, R., Bradshaw, C. J. A. and Brook, B. W. (2014). Genetics in conservation management: revised recommendations for the 50/500 rules. *Biological Conservation*.

**Conclusion**

Effective population size translates the demography of a real population into the single quantity that governs genetic drift, inbreeding rate, and the efficacy of natural selection. It is reduced below the census size by unequal sex ratios, high variance in reproductive success, fluctuating population size, and linked selection, and it is modified by age structure and subdivision. It can be estimated from demographic data, allele-frequency change, linkage disequilibrium, and genome sequences, each of which captures a different time scale and has its own assumptions. Interpreting any $N_e$ value therefore requires stating the definition, the genomic compartment, the time scale, and the estimation method.

**Related Topics**

- Genetic drift and the Wright–Fisher model
- Coalescent theory and demographic inference
- Nearly neutral theory and the drift-barrier hypothesis
- Background selection and genetic hitchhiking
- Metapopulation genetics and $F_{ST}$
- Conservation genetics, genetic rescue, and minimum viable population
- Mutational meltdown and the extinction vortex
- Sex-biased demography and sex-chromosome evolution