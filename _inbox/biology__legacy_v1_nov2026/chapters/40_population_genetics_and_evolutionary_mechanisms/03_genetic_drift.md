## Genetic Drift


### Overview

**Genetic drift** is the random change in allele frequencies from one generation to the next, caused by chance sampling of gametes and survivors in a finite population. Unlike natural selection, drift is not tied to fitness differences. Unlike mutation or gene flow, it introduces no new alleles. It changes frequencies by random sampling error, and its strength is inversely related to population size.

**Refresher (allele frequency)**: An allele frequency is the proportion of all gene copies at a locus in a population's gene pool that are a given allele. For a biallelic locus with alleles $A$ and $a$, the frequencies are $p$ and $q = 1 - p$.

**Refresher (Hardy–Weinberg equilibrium)**: In an idealized, effectively infinite, randomly mating population with no mutation, migration, or selection, allele frequencies stay constant and genotype frequencies are $p^2$, $2pq$, $q^2$. Genetic drift is the failure of the "infinite population" assumption.

**Key Points**

- Drift is a stochastic process. Its direction in any one population is unpredictable, but its statistical behavior is well characterized.
- The expected change in allele frequency per generation is zero, while the variance is nonzero and scales as $1/N_e$.
- Drift eventually leads to loss or fixation of alleles, so within-population variation declines and differences among isolated populations increase.
- A neutral allele's probability of eventual fixation equals its current frequency.
- Drift is strongest in small populations and weakest in large ones. Whether drift or selection dominates depends on the product of effective population size and the selection coefficient.
- Founder effects and population bottlenecks are special cases of drift.

### Sampling Error as the Source of Drift

Each generation is formed from a finite sample of the previous generation's gametes. Even if every genotype is equally fit and mating is random, the sampled gametes will not match the parental allele frequencies exactly, just as 20 flips of a fair coin rarely give exactly 10 heads.

#### The Wright–Fisher model

The **Wright–Fisher model** is the standard idealized model of drift. Its assumptions are:

| Assumption | Meaning |
| --- | --- |
| Constant population size | $N$ diploid individuals, so $2N$ gene copies at an autosomal locus |
| Nonoverlapping generations | Parents die as offspring are formed |
| Random union of gametes | Each of the $2N$ gene copies in the next generation is drawn independently, with replacement, from the parental gene pool |
| No selection, mutation, or migration | The only source of change is sampling |
| Monoecious random mating (selfing permitted) | The simplest version of the model |

Under these assumptions, the number of copies of $A$ in the next generation, $K$, follows a binomial distribution:

$$K \sim \text{Binomial}(2N,\; p), \qquad p' = \frac{K}{2N}$$

The mean and variance of the new allele frequency are:

$$E[p'] = p, \qquad \text{Var}(p') = \frac{p\,q}{2N}$$

Hence the expected change is $E[\Delta p] = 0$ (no systematic direction), and the variance of the change is:

$$\text{Var}(\Delta p) = \frac{p\,q}{2N}$$

The standard deviation $\sqrt{pq/(2N)}$ is the typical size of the random per-generation fluctuation.

**Example**

Take $N = 10$ diploid individuals (20 gene copies) and $p = 0.5$.

- Standard deviation of $\Delta p$: $\sqrt{0.25/20} \approx 0.112$.
- Probability that the next generation has exactly $p' = 0.5$ (that is, $K = 10$): $\binom{20}{10}/2^{20} = 184756/1048576 \approx 0.176$.
- Probability that $p'$ lies between 0.4 and 0.6 (that is, $8 \le K \le 12$): $772616/1048576 \approx 0.737$.

**Conclusion**: Even with no selection at all, about a quarter of the time $p$ moves by more than 0.1 in a single generation in a population of only 10 individuals.

```mermaid
flowchart TD
    A["Generation t: 2N gene copies with allele frequency p"] --> B["Draw 2N copies at random, with replacement"]
    B --> C["K copies of allele A in the sample, K ~ Binomial of 2N and p"]
    C --> D["Generation t+1: p' = K / 2N"]
    D --> E{"p' equals 0 or 1?"}
    E -->|"No"| A
    E -->|"Yes"| F["Allele lost or fixed; absorbing state, no further change without mutation or migration"]
```

### Visualizing Drift

The schematic below shows representative allele-frequency trajectories for replicate populations that start at $p = 0.5$. It is an illustration, not simulated data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 340" width="660" height="340" role="img">
<title>Drift Trajectories in Small and Large Populations (svg_diagram)</title>
<rect x="0" y="0" width="660" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="26" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Drift Trajectories: Small vs Large Population (svg_diagram)</text>
<text x="170" y="48" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Small N (strong drift)</text>
<text x="480" y="48" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Large N (weak drift)</text>
<line x1="50" y1="60" x2="50" y2="260" stroke="#444444" />
<line x1="50" y1="260" x2="290" y2="260" stroke="#444444" />
<line x1="50" y1="160" x2="290" y2="160" stroke="#bbbbbb" stroke-dasharray="4,4" />
<line x1="360" y1="60" x2="360" y2="260" stroke="#444444" />
<line x1="360" y1="260" x2="600" y2="260" stroke="#444444" />
<line x1="360" y1="160" x2="600" y2="160" stroke="#bbbbbb" stroke-dasharray="4,4" />
<g font-family="sans-serif" font-size="11" fill="#444444">
<text x="40" y="64" text-anchor="end">1.0</text>
<text x="40" y="164" text-anchor="end">0.5</text>
<text x="40" y="264" text-anchor="end">0.0</text>
<text x="350" y="64" text-anchor="end">1.0</text>
<text x="350" y="164" text-anchor="end">0.5</text>
<text x="350" y="264" text-anchor="end">0.0</text>
<text x="170" y="284" text-anchor="middle">Generations</text>
<text x="480" y="284" text-anchor="middle">Generations</text>
</g>
<g fill="none" stroke-width="2">
<polyline points="50,160 80,140 110,120 140,150 170,100 200,80 230,70 260,60 290,60" stroke="#2b6cb0" />
<polyline points="50,160 80,180 110,200 140,170 170,210 200,230 230,250 260,260 290,260" stroke="#dd6b20" />
<polyline points="50,160 80,170 110,140 140,130 170,150 200,120 230,110 260,90 290,80" stroke="#805ad5" />
<polyline points="50,160 80,150 110,175 140,190 170,180 200,200 230,185 260,210 290,220" stroke="#2f855a" />
<polyline points="360,160 390,157 420,154 450,156 480,152 510,150 540,149 570,147 600,146" stroke="#2b6cb0" />
<polyline points="360,160 390,163 420,166 450,164 480,168 510,170 540,172 570,173 600,175" stroke="#dd6b20" />
<polyline points="360,160 390,158 420,161 450,159 480,162 510,160 540,158 570,161 600,159" stroke="#805ad5" />
<polyline points="360,160 390,162 420,159 450,157 480,155 510,157 540,156 570,154 600,152" stroke="#2f855a" />
</g>
<text x="330" y="318" font-family="sans-serif" font-size="12" fill="#444444" text-anchor="middle">Schematic only. Dashed line marks the starting frequency 0.5; flat lines at 0 or 1 indicate loss or fixation.</text>
</svg>

### Quantitative Properties of Drift

#### Variance of allele frequency over many generations

For $t$ generations in a Wright–Fisher population starting from frequency $p_0$:

$$\text{Var}(p_t) = p_0\,q_0\left[1 - \left(1 - \frac{1}{2N}\right)^{t}\right]$$

The variance among replicate populations grows toward its maximum $p_0q_0$. This maximum corresponds to a final distribution in which a fraction $p_0$ of populations are fixed for $A$ and a fraction $q_0$ for $a$.

#### Decay of heterozygosity

The expected heterozygosity (gene diversity) at a biallelic locus is $H = 2pq$. Under pure drift:

$$E[H_t] = H_0\left(1 - \frac{1}{2N}\right)^{t} \approx H_0\,e^{-t/(2N)}$$

Heterozygosity is lost at a rate of $1/(2N)$ per generation, so the time scale for halving diversity is about $2N\ln 2 \approx 1.39N$ generations.

**Example**

For $N = 50$ and $t = 50$ generations:

$$\frac{E[H_t]}{H_0} = \left(1 - \frac{1}{100}\right)^{50} = 0.99^{50} \approx 0.605$$

**Conclusion**: About 40% of the starting heterozygosity is lost in 50 generations in a population of 50 diploid individuals.

#### Drift and the inbreeding coefficient

The inbreeding coefficient $F$ that accumulates due to finite population size follows:

$$F_t = 1 - \left(1 - \frac{1}{2N}\right)^{t} = 1 - \frac{H_t}{H_0}$$

Here $F$ is the probability that two alleles in an individual are identical by descent. In small populations, even random mating among all members produces inbreeding because any two individuals share ancestors within a few generations.

#### Fixation and loss of neutral alleles

For a selectively neutral allele with current frequency $p$:

| Quantity | Result |
| --- | --- |
| Probability of eventual fixation | $p$ |
| Probability of eventual loss | $1 - p$ |
| New mutation (one copy in $2N$ gene copies) | Fixation probability $1/(2N)$ |
| Mean time to fixation (given fixation) from frequency $p$ | $\bar{t}_{\text{fix}}(p) = -\dfrac{4N_e(1-p)\ln(1-p)}{p}$ |
| Mean time to loss (given loss) from frequency $p$ | $\bar{t}_{\text{loss}}(p) = -\dfrac{4N_e\,p\ln p}{1-p}$ |
| Mean fixation time for a new neutral mutation (conditional on fixation) | $\approx 4N_e$ generations |

These are diffusion-approximation results (Kimura and Ohta) for large populations, and exact values vary with model details.

**Example**

For $N_e = 1000$, a new neutral mutation that is destined to fix takes about $4N_e = 4000$ generations on average. Most new neutral mutations are lost within a handful of generations, and only $1/(2N)$ of them fix.

#### Substitution rate of neutral mutations

If $\mu$ is the neutral mutation rate per gene copy per generation, then $2N\mu$ new mutations arise each generation and each fixes with probability $1/(2N)$:

$$\text{rate of neutral substitution} = 2N\mu \times \frac{1}{2N} = \mu$$

Under neutrality, the long-term substitution rate equals the mutation rate and does not depend on population size. This is the theoretical basis of the molecular clock under the neutral theory.

#### Mutation–drift balance

If every new mutation creates a new allele (infinite-alleles model), the equilibrium expected heterozygosity is:

$$H_{eq} = \frac{\theta}{1 + \theta}, \qquad \theta = 4N_e\mu$$

This shows that genetic diversity within a species reflects the balance between mutational input and loss by drift. Larger $N_e$ supports higher equilibrium diversity.

#### Divergence among populations

Isolated populations drift apart. The fixation index $F_{ST}$ measures the fraction of total genetic variance attributable to differences among subpopulations. For isolated subpopulations of constant size, $F_{ST}$ rises as:

$$F_{ST}(t) \approx 1 - \left(1 - \frac{1}{2N}\right)^{t} \approx \frac{t}{2N} \quad \text{(small } t\text{)}$$

With migration at rate $m$ per generation in an island model, drift and gene flow balance at approximately:

$$F_{ST} \approx \frac{1}{1 + 4N_e m}$$

**Key Points**

- When $N_em \gg 1$ (many migrants per generation), populations remain genetically similar. Roughly one migrant per generation is often cited as sufficient to prevent strong differentiation, but this rule of thumb depends on the model's assumptions.
- When $N_em \ll 1$, drift dominates and populations diverge.

### Effective Population Size

The **effective population size** $N_e$ is the size of an idealized Wright–Fisher population that would show the same rate of drift (variance of allele-frequency change or loss of heterozygosity) as the real population. Real populations nearly always have $N_e < N$ (the census size), and often $N_e \ll N$. The $N_e/N$ ratio in wild populations is frequently reported well below 1, with averages near 0.1 to 0.3 depending on the method (approximate).

| Factor | Formula | Note |
| --- | --- | --- |
| Unequal sex ratio | $N_e = \dfrac{4N_mN_f}{N_m + N_f}$ | Dominated by the rarer sex |
| Fluctuating population size | $\dfrac{1}{N_e} = \dfrac{1}{T}\displaystyle\sum_{i=1}^{T}\dfrac{1}{N_i}$ | Harmonic mean over $T$ generations, dominated by the smallest sizes |
| Variance in offspring number | $N_e = \dfrac{4N - 2}{\sigma_k^2 + 2}$ | For constant size; $\sigma_k^2$ is the variance in offspring number, and a Poisson-distributed $\sigma_k^2 = 2$ gives $N_e \approx N$ |
| Overlapping generations | Depends on age-specific survival and fecundity | Requires life-table methods |
| Linked selection (hitchhiking, background selection) | Reduces local $N_e$ in regions of low recombination | Often called genetic draft |

**Example (sex ratio)**: With 10 breeding males and 90 breeding females, $N_e = 4(10)(90)/100 = 36$.

**Example (fluctuating size)**: Population sizes over five generations are 1000, 100, 1000, 1000, 1000.

$$\frac{1}{N_e} = \frac{1}{5}\left(\frac{4}{1000} + \frac{1}{100}\right) = 0.0028 \;\Rightarrow\; N_e \approx 357$$

**Conclusion**: A single bottleneck generation reduces the long-term effective size to roughly one third of the arithmetic mean (840).

```mermaid
flowchart LR
    A["Census size N"] --> E["Effective size Ne"]
    B["Unequal sex ratio"] --> E
    C["Fluctuating size over time"] --> E
    D["High variance in offspring number"] --> E
    L["Linked selection at the locus"] --> E
    E --> F["Strength of drift: Var of change in p equals pq / 2Ne"]
    F --> G["Loss of heterozygosity at rate 1 / 2Ne"]
    F --> H["Fixation or loss of alleles"]
    F --> I["Divergence among isolated populations"]
    F --> J["Reduced efficacy of selection when Ne s is small"]
```

### Special Cases of Drift

#### Founder effect

The **founder effect** occurs when a new population is established by a small number of individuals. The founders carry a random subset of the source population's alleles, so the new population can differ sharply in allele frequencies.

The expected allele frequency among founders equals the source frequency $p$, but the variance is large when few founders are sampled. The probability that an allele with source frequency $p$ is present at least once among $n$ sampled gene copies is:

$$P(\text{retained}) = 1 - (1 - p)^{n}$$

**Example**

An allele with source frequency 0.05 is sampled by 10 diploid founders (20 gene copies):

$$1 - 0.95^{20} \approx 0.64$$

**Conclusion**: There is about a 36% chance that the allele is absent from the new population, and if it is present, its frequency in the founders may be much higher than 0.05 (for example, a single copy has frequency $1/20 = 0.05$, and two copies have frequency 0.10).

| Case | Description | Notes |
| --- | --- | --- |
| Old Order Amish (Lancaster County, Pennsylvania) | Ellis–van Creveld syndrome (autosomal recessive) is unusually frequent, traced to a founding couple in the 18th century | Classic human example |
| Pingelap Atoll (Micronesia) | Achromatopsia (maskun) reported at elevated frequency after a typhoon around 1775 left a small number of survivors | Reported frequencies are approximate and vary by source |

#### Population bottleneck

A **bottleneck** is a sharp, temporary reduction in population size. The surviving individuals are a random sample of the previous population, so rare alleles are likely to be lost and heterozygosity declines.

The proportional loss of heterozygosity across a bottleneck of $t$ generations with sizes $N_1, \dots, N_t$ is:

$$\frac{H_t}{H_0} = \prod_{i=1}^{t}\left(1 - \frac{1}{2N_i}\right)$$

**Example**

A population falls to 10 individuals for 3 generations:

$$\frac{H_3}{H_0} = \left(1 - \frac{1}{20}\right)^3 = 0.95^3 \approx 0.857$$

About 14% of heterozygosity is lost, whereas allelic richness (the number of distinct alleles) typically drops much faster because rare alleles are the first to disappear.

**Key Points**

- Allelic richness declines faster than heterozygosity after a bottleneck, so a heterozygosity excess relative to the number of alleles is used as a bottleneck signature in genetic surveys.
- Recovery in population size does not restore lost alleles. Only mutation, gene flow, or recombination within remaining variation can rebuild diversity, and these processes are slow.
- Northern elephant seals (reduced to a few dozen animals in the 1890s, with numbers since recovering to the hundreds of thousands) and cheetahs show reduced genetic variation consistent with bottlenecks. The cheetah's exact demographic history is debated, and interpretations vary.

#### Comparison of founder effect and bottleneck

| Feature | Founder effect | Bottleneck |
| --- | --- | --- |
| Trigger | Colonization by few individuals | Catastrophic reduction of an existing population |
| Geographic outcome | New, separate population | Same population in the same location |
| Genetic outcome | Random subsample of source variation | Random subsample of the pre-bottleneck variation |
| Common features | Reduced allelic richness, shifts in allele frequencies, increased inbreeding | Same |

### Experimental Evidence

#### Buri's *Drosophila* experiment (1956)

Peter Buri established 107 replicate populations of *Drosophila melanogaster*, each founded by 8 males and 8 females that were heterozygous for two eye-color alleles (*bw* and *bw75*), so the initial frequency of each allele was 0.5. In each generation, 8 males and 8 females were randomly chosen to found the next generation. After 19 generations:

- Allele frequencies spread across the whole range from 0 to 1 in replicate lines.
- A substantial fraction of lines had become fixed for one allele or the other, and the numbers fixed for each allele were roughly equal (approximate; consult the original publication for exact counts).
- The overall mean frequency stayed near 0.5, as predicted by $E[\Delta p] = 0$.

**Conclusion**: The experiment demonstrated the central features of drift: the mean stays constant, variance among populations grows, and alleles are lost or fixed even without selection.

### Drift and Selection

Drift and selection operate simultaneously. Whether selection can overcome random sampling depends on the product of effective population size and the selection coefficient.

For an allele with fitnesses $1$, $1+s$, $1+2s$ for genotypes $aa$, $Aa$, $AA$ (additive selection), Kimura's diffusion approximation gives the fixation probability from initial frequency $p$:

$$u(p) = \frac{1 - e^{-4N_e s p}}{1 - e^{-4N_e s}}$$

For a single new mutation, $p = 1/(2N)$ and, when $N_e \approx N$ and $N_es$ is large, $u \approx 2s$. The neutral limit as $s \to 0$ is $u(p) \to p$.

| Regime | Condition (rule of thumb) | Dominant force |
| --- | --- | --- |
| Effectively neutral | $\lvert 4N_es\rvert \lesssim 1$ | Drift |
| Nearly neutral | $\lvert 4N_es\rvert$ near 1 | Both contribute |
| Selection-dominated | $\lvert 4N_es\rvert \gg 1$ | Selection |

The threshold depends on the fitness convention used, so $\lvert 2N_es\rvert$ or $\lvert N_es\rvert$ appears in other texts.

**Example**

For $N_e = N = 100$ and $s = 0.001$, a new mutation has $p = 0.005$:

$$u = \frac{1 - e^{-4(100)(0.001)(0.005)}}{1 - e^{-4(100)(0.001)}} = \frac{1 - e^{-0.002}}{1 - e^{-0.4}} \approx \frac{0.001998}{0.3297} \approx 0.0061$$

**Conclusion**: The fixation probability (0.0061) is only about 1.2 times the neutral value (0.005). Although the allele is beneficial, drift largely governs its fate.

**Consequences for small populations**

- Mildly deleterious alleles can drift to fixation, increasing genetic load.
- Beneficial alleles can be lost by chance, slowing adaptation.
- Inbreeding depression increases as drift raises homozygosity for recessive deleterious alleles.
- In very small populations, loss of fitness, demographic stochasticity, and further decline can reinforce each other (the extinction vortex).

### Drift in Related Models

| Model | Variance of $\Delta p$ per generation | Comment |
| --- | --- | --- |
| Diploid Wright–Fisher, $N$ individuals | $pq/(2N)$ | Standard model |
| Haploid Wright–Fisher, $N$ individuals | $pq/N$ | Mitochondrial or bacterial loci |
| Any model with effective size $N_e$ | $pq/(2N_e)$ | Replace $N$ by $N_e$ |
| Moran model (overlapping generations, one birth and one death per step) | Continuous-time analog; drift rate depends on the time-scaling convention | Used in many theory papers |

#### Diffusion approximation

For large $N$ and small per-generation changes, the allele-frequency process is approximated by a diffusion with mean and variance of change per generation:

$$M(p) = 0 \;\;(\text{pure drift}), \qquad V(p) = \frac{p\,q}{2N_e}$$

Kolmogorov's backward and forward equations for this process yield the fixation probabilities, fixation times, and heterozygosity decay formulas above.

#### Coalescent view of drift

**Refresher (coalescent)**: The coalescent is a model that traces the ancestry of sampled gene copies backward in time until they merge into common ancestors.

In a diploid Wright–Fisher population of $N$ individuals, two gene copies sampled at random share a common ancestor in the previous generation with probability $1/(2N)$. The expected time to coalescence of two lineages is therefore $2N$ generations, and the expected time to the most recent common ancestor of a sample of $n$ lineages is:

$$E[T_{MRCA}] = 4N\left(1 - \frac{1}{n}\right) \text{ generations}$$

Drift and coalescence are the forward and backward descriptions of the same random sampling process.

### Estimating Drift from Data

#### Temporal method

Allele frequencies are sampled at two time points, $t$ generations apart. The standardized variance of allele-frequency change, $F_c$, is averaged over alleles. With sample sizes $S_0$ and $S_t$ (diploid individuals), a commonly used estimator is:

$$\hat{N}_e = \frac{t}{2\left[F_c - \dfrac{1}{2S_0} - \dfrac{1}{2S_t}\right]}$$

The subtracted terms correct for sampling noise. Estimates are inflated or unreliable when migration, selection, or overlapping generations are important, and the correction terms matter when $S$ is small.

#### Other approaches

| Approach | What it uses | Typical limitations |
| --- | --- | --- |
| Linkage-disequilibrium $N_e$ | Random association between unlinked loci | Biased by population structure and recent admixture |
| Heterozygote excess or bottleneck tests | Excess heterozygosity relative to number of alleles | Sensitive to mutation-model assumptions |
| Coalescent-based demographic inference (for example, from whole-genome data) | Distribution of coalescent times or allele-frequency spectrum | Requires model assumptions about mutation and recombination |
| Pedigree-based $N_e$ | Records of reproductive success | Requires complete pedigrees |

### Code Implementation

The first script runs a Wright–Fisher simulation across replicate populations. It compares the average loss of heterozygosity and the fraction of populations that fix with the theoretical expectation. Results are stochastic, so exact values depend on the seed and NumPy version.

```python
import numpy as np

def wright_fisher(p0, n_diploid, generations, replicates, seed=42):
    """Simulate pure drift at a biallelic locus in replicate populations."""
    rng = np.random.default_rng(seed)
    copies = 2 * n_diploid
    p = np.full(replicates, p0, dtype=float)
    for _ in range(generations):
        p = rng.binomial(copies, p) / copies
    return p

p0, generations, replicates = 0.5, 100, 2000

for n in (20, 200, 2000):
    p_final = wright_fisher(p0, n, generations, replicates)
    h0 = 2 * p0 * (1 - p0)
    mean_h_ratio = np.mean(2 * p_final * (1 - p_final)) / h0
    theory = (1 - 1 / (2 * n)) ** generations
    fixed_A = np.mean(p_final == 1.0)
    lost_A = np.mean(p_final == 0.0)
    print(
        f"N={n:5d}  H_t/H_0 simulated={mean_h_ratio:.3f}  "
        f"theory={theory:.3f}  fixed A={fixed_A:.3f}  lost A={lost_A:.3f}"
    )
```

**Output**

The simulated values are stochastic, so they will differ slightly from run to run. Approximate theoretical expectations after 100 generations are:

| $N$ | Theoretical $H_t/H_0$ | Qualitative expectation |
| --- | --- | --- |
| 20 | about 0.080 | Most populations have lost or fixed the allele |
| 200 | about 0.779 | Substantial variation remains, with few fixations |
| 2000 | about 0.975 | Little change; essentially no fixations |

The second script computes effective population sizes and checks the bottleneck formula. Its output is deterministic.

```python
def ne_sex_ratio(n_males, n_females):
    return 4 * n_males * n_females / (n_males + n_females)

def ne_harmonic(sizes):
    return len(sizes) / sum(1 / n for n in sizes)

def heterozygosity_retained(sizes):
    ratio = 1.0
    for n in sizes:
        ratio *= 1 - 1 / (2 * n)
    return ratio

print(f"Ne (10 males, 90 females) = {ne_sex_ratio(10, 90):.1f}")
print(f"Ne (harmonic mean)        = {ne_harmonic([1000, 100, 1000, 1000, 1000]):.1f}")
print(f"H_t/H_0 after bottleneck  = {heterozygosity_retained([10, 10, 10]):.3f}")
```

**Output**

```text
Ne (10 males, 90 females) = 36.0
Ne (harmonic mean)        = 357.1
H_t/H_0 after bottleneck  = 0.857
```

### Conservation Implications

| Concern | Link to drift |
| --- | --- |
| Loss of genetic diversity | Heterozygosity declines at about $1/(2N_e)$ per generation, which erodes adaptive potential |
| Inbreeding depression | Drift increases homozygosity for deleterious recessive alleles |
| Fragmented habitats | Small isolated subpopulations diverge by drift and lose variation unless connected by gene flow |
| Genetic rescue | Introducing a few migrants can restore variation and raise fitness in small inbred populations, although outcomes depend on the populations involved |

The "50/500" guideline proposes a minimum $N_e$ of about 50 to limit short-term inbreeding and about 500 to retain long-term evolutionary potential. A later revision proposed 100 and 1000. These are heuristics, and appropriate targets vary with species biology, so they should not be treated as strict thresholds.

### Common Pitfalls and Misconceptions

- **"Drift pushes alleles toward 0.5 or toward some optimum."** Drift has no direction. The expected change is zero, and in any one population, frequencies wander until they hit 0 or 1.
- **"Drift only matters in tiny populations."** The variance scales as $1/N_e$, so drift is weaker in larger populations but never absent. Over long times, or at sites where selection is very weak, drift matters at any size.
- **"A large census size guarantees weak drift."** Drift depends on $N_e$, which can be far below the census size because of unequal sex ratios, reproductive skew, and fluctuations in size.
- **"Drift is the same as inbreeding."** Both change genotype frequencies, but inbreeding is nonrandom mating that directly alters genotype proportions without changing allele frequencies. Drift changes allele frequencies, and in finite populations it also generates inbreeding.
- **"The most common allele always wins."** A neutral allele's fixation probability equals its frequency, which means rarer alleles do fix, only less often.
- **"Drift means no selection is occurring."** The two operate together, and their relative importance depends on $N_es$.
- **"Population recovery restores diversity."** Increasing census size after a bottleneck does not bring back lost alleles.
- **Using the census $N$ in formulas.** Drift formulas should use $N_e$, and using $N$ underestimates drift.
- **Treating the founder effect as a mutation event.** A founder effect changes frequencies of alleles that already existed in the source population, although new mutations in the founding lineage can later be amplified.
- **Overinterpreting a single locus.** Drift affects all neutral loci in a population, so evidence is strongest when many loci show consistent patterns of reduced diversity or divergence.

### Practice Problems

1. A population of 50 diploid individuals has an allele at frequency 0.5. What is the standard deviation of the one-generation change in frequency due to drift?

   **Answer**: $\sqrt{0.25/100} = 0.05$.
2. A population of 25 diploid individuals reproduces for 20 generations under pure drift. What fraction of the initial expected heterozygosity remains?

   **Answer**: $(1 - 1/50)^{20} = 0.98^{20} \approx 0.668$.
3. A neutral allele has frequency 0.2. What is its probability of eventual fixation? Of eventual loss?

   **Answer**: Fixation is 0.2 and loss is 0.8.
4. A population has sizes 500, 20, and 500 in three consecutive generations. What is the effective population size over these generations?

   **Answer**: $1/N_e = \tfrac{1}{3}(1/500 + 1/20 + 1/500) = 0.018$, so $N_e \approx 55.6$.
5. An allele has frequency 0.02 in a source population. A colony is founded by 25 diploid individuals (50 gene copies). What is the probability that the allele is present in the colony?

   **Answer**: $1 - 0.98^{50} \approx 0.636$.
6. For $N_e = 1000$, about how many generations does a new neutral mutation that eventually fixes take to reach fixation, on average?

   **Answer**: About $4N_e = 4000$ generations.
7. A population has 10 breeding males and 90 breeding females. Which sex limits $N_e$, and what is $N_e$?

   **Answer**: The rarer sex (males) limits it. $N_e = 4(10)(90)/100 = 36$.
8. In a population with $N_e = N = 100$, a new beneficial mutation has $s = 0.001$. Is drift or selection the dominant force, and what is the approximate fixation probability?

   **Answer**: $4N_es = 0.4$, so the allele is nearly neutral and drift dominates. $u \approx 0.0061$, about 1.2 times the neutral expectation of 0.005.

### Summary

**Key Points**

- Genetic drift is the random change in allele frequencies caused by finite sampling of gametes and individuals, modeled by binomial sampling in the Wright–Fisher framework.
- The expected change in allele frequency is zero, the variance per generation is $pq/(2N_e)$, and heterozygosity decays at a rate of $1/(2N_e)$ per generation.
- Drift leads eventually to fixation or loss of alleles. A neutral allele's fixation probability equals its frequency, and fixation of a new neutral mutation takes about $4N_e$ generations on average.
- Drift reduces variation within populations and increases differences between populations, with the balance against gene flow set by $N_em$.
- Effective population size is reduced by unequal sex ratios, fluctuating size, and variable reproductive success.
- Founder effects and bottlenecks are drift events that remove rare alleles and shift frequencies.
- Selection overcomes drift only when $\lvert N_es \rvert$ is sufficiently large, and in small populations mildly deleterious alleles can fix.
- Drift underlies the neutral theory, the molecular clock, coalescent theory, and conservation genetics.

**Related Topics**

- Effective population size estimation methods
- Founder effect and population bottleneck case studies
- Neutral theory of molecular evolution and the molecular clock
- Nearly neutral theory and the role of $N_es$
- Gene flow and population structure ($F_{ST}$, $F_{IS}$, $F_{IT}$)
- Coalescent theory and demographic inference
- Inbreeding, inbreeding depression, and genetic load
- Linked selection (hitchhiking and background selection)
- Conservation genetics and genetic rescue
- Mutation–selection–drift balance