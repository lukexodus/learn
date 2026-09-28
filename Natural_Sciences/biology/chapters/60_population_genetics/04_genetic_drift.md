## Genetic Drift


### Overview

**Genetic drift** is the random change in allele frequencies from one generation to the next caused by **sampling error** in a finite population. Even when no allele has a fitness advantage, the alleles that end up in the next generation are a random sample of those in the parents, so frequencies fluctuate. Over time, these fluctuations have a directional consequence: alleles are eventually either **lost** or **fixed**, and genetic variation within populations declines while differences between isolated populations increase.

Drift is one of the four principal evolutionary forces (mutation, selection, drift, gene flow). Unlike selection, it has no direction in a given population and is not adaptive. Its strength is inversely related to population size, so it dominates in small populations and is weak, but never absent, in large ones. The concept was formalized in the work of Sewall Wright (who termed it "random genetic drift" and developed the mathematics of its effects in the 1930s) and R. A. Fisher (whose Wright-Fisher-type model became the standard idealization), and it was extended by Motoo Kimura's neutral theory in the 1960s.

**Key Points**

- Drift is caused by finite population size: random sampling of gametes and random variation in individual reproductive success.
- Drift changes allele frequencies unpredictably in direction but predictably in variance: $\text{Var}(\Delta p) = \dfrac{p(1-p)}{2N_e}$ per generation.
- The ultimate outcome of drift on a neutral allele in a closed population is fixation or loss, and the probability of fixation equals the allele's current frequency.
- Drift reduces heterozygosity at a rate of $\dfrac{1}{2N_e}$ per generation and increases divergence among isolated populations.
- Drift is governed by the **effective** population size $N_e$, which is usually smaller than the census size $N$.
- Selection and drift interact: an allele behaves as effectively neutral when $|s| \lesssim 1/(2N_e)$ (roughly $|N_e s| \lesssim 1$).

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Genetic drift** | Random change in allele frequencies due to sampling of gametes or offspring in a finite population |
| **Sampling error** | Deviation of a sample's composition from the source distribution due to chance |
| **Fixation** | A state in which an allele reaches frequency 1 and all alternatives are lost |
| **Loss** | A state in which an allele reaches frequency 0 |
| **Absorbing boundary** | A state (frequency 0 or 1) that, once reached, cannot be left without new mutation or migration |
| **Census size ($N$)** | The actual number of individuals in a population |
| **Effective population size ($N_e$)** | The size of an idealized Wright-Fisher population that would show the same rate of drift (variance in allele frequency or loss of heterozygosity) as the real population |
| **Wright-Fisher model** | An idealized model of a population with discrete generations, constant size, random mating, and binomial sampling of alleles |
| **Bottleneck** | A sharp, temporary reduction in population size |
| **Founder effect** | Reduced genetic variation in a new population established by a small number of colonists |
| **Coalescent** | The process describing how lineages sampled from a population merge backward in time into common ancestors |
| **Heterozygosity ($H$)** | Probability that two alleles drawn at random from the population differ |
| **Neutral allele** | An allele with no fitness difference from alternatives ($s = 0$) |
| **Nearly neutral allele** | An allele with $|s|$ small enough that its fate is strongly influenced by drift |
| **$F_{ST}$** | Proportion of total genetic variance attributable to differences among subpopulations |

### Causes of Sampling Variance

Drift arises whenever the composition of the next generation is a finite sample of the current one. Sources include:

1. **Gamete sampling:** Only a small fraction of the gametes produced actually form zygotes.
2. **Variation in reproductive success:** Individuals differ randomly in the number of offspring they leave, independent of genotype.
3. **Small number of breeders:** Only a subset of adults contribute to the next generation.
4. **Random events (stochastic mortality):** Chance events such as storms, fires, or disease outbreaks remove individuals without regard to genotype.

Mendelian segregation adds a further layer of randomness, since a heterozygote transmits each allele with probability 0.5, and the number of copies transmitted across multiple offspring is binomially distributed.

### The Wright-Fisher Model

#### Assumptions

The Wright-Fisher (WF) model idealizes a population as follows:

- Diploid (or haploid) organisms with **discrete, non-overlapping generations**.
- Constant population size $N$ (so $2N$ gene copies at an autosomal locus in a diploid population).
- **Random mating**, equal expected reproductive success, and no selection, mutation, or migration (in the pure drift version).
- Each of the $2N$ gene copies in generation $t+1$ is drawn independently, with replacement, from the gene copies in generation $t$.

#### Binomial Sampling

If allele $A$ has frequency $p_t$ in generation $t$, then the number of $A$ copies in generation $t+1$ follows a binomial distribution:

$$X_{t+1} \sim \text{Binomial}(2N,\; p_t), \qquad p_{t+1} = \frac{X_{t+1}}{2N}$$

The expected frequency is unchanged:

$$E[p_{t+1} \mid p_t] = p_t$$

so drift does not change the expected allele frequency. However, the variance is:

$$\text{Var}(p_{t+1} \mid p_t) = \frac{p_t(1 - p_t)}{2N}$$

The change in frequency in one generation, $\Delta p = p_{t+1} - p_t$, therefore has mean zero and variance $\dfrac{p(1-p)}{2N}$.

**Example**

A population of $N = 50$ diploids ($2N = 100$ gene copies) has $p = 0.5$.

- $\text{Var}(\Delta p) = \dfrac{0.5 \times 0.5}{100} = 0.0025$, so the standard deviation is $0.05$.
- Roughly 95% of the time, $p_{t+1}$ lies within $0.5 \pm 0.10$, that is, between about 0.40 and 0.60.

For $N = 5{,}000$, the standard deviation is $\sqrt{0.25/10000} = 0.005$, ten times smaller.

**Output**

A tenfold increase in the number of gene copies reduces the standard deviation of allele frequency change by a factor of $\sqrt{10} \approx 3.2$, with the exact figures above reflecting the specific $N$ values chosen (a 100-fold increase in $N$ gives a 10-fold reduction).

```python
import numpy as np

rng = np.random.default_rng(5)

def wright_fisher(N, p0, generations):
    """Pure-drift Wright-Fisher trajectory for a diploid population of size N."""
    p = p0
    traj = [p]
    for _ in range(generations):
        p = rng.binomial(2 * N, p) / (2 * N)
        traj.append(p)
        if p in (0.0, 1.0):
            traj.extend([p] * (generations - len(traj) + 1))
            break
    return np.array(traj)

for N in (10, 100, 1000):
    trajs = np.array([wright_fisher(N, 0.5, 200) for _ in range(200)])
    fixed = np.mean(trajs[:, -1] == 1.0)
    lost = np.mean(trajs[:, -1] == 0.0)
    print(f"N={N:>5}: fixed={fixed:.2f}, lost={lost:.2f}, still segregating={1 - fixed - lost:.2f}")
```

**Output**

Results depend on the random seed, but with $N = 10$ nearly all replicates have fixed or lost the allele within 200 generations, whereas with $N = 1000$ almost none have.

### Consequences of Drift

#### 1. Fixation and Loss of Alleles

In a closed finite population with no mutation, every neutral allele is eventually lost or fixed, because 0 and 1 are absorbing states.

**Probability of fixation:** For a neutral allele at frequency $p$, the probability of eventual fixation equals its current frequency:

$$P_{fix} = p$$

For a new mutation appearing as a single copy in a diploid population, $p = \dfrac{1}{2N}$, so:

$$P_{fix} = \frac{1}{2N}$$

**Expected time to fixation and loss:** For a neutral allele (Kimura and Ohta, 1969), approximate expected times (in generations) are:

- Conditional time to **fixation** of a new neutral mutation: $\bar{t}_{fix} \approx 4N_e$
- Conditional time to **loss** of a new neutral mutation with initial frequency $p$: $\bar{t}_{loss} \approx -\dfrac{4N_e\,p}{1-p}\ln p$, which for a single new copy is short (on the order of $2\ln(2N)$ generations)

The result is that most new neutral mutations are lost within a few generations, while the rare ones that fix take a long time (on the order of $4N_e$ generations).

**Example**

For $N_e = 10{,}000$: the conditional fixation time of a neutral mutation is about $4 \times 10^4 = 40{,}000$ generations. For a species with a 20-year generation time, that is roughly 800,000 years.

#### 2. Loss of Heterozygosity

Expected heterozygosity declines each generation because drift increases the chance that two randomly drawn alleles are identical by descent:

$$H_{t+1} = H_t\left(1 - \frac{1}{2N_e}\right)$$

so after $t$ generations:

$$H_t = H_0\left(1 - \frac{1}{2N_e}\right)^t \approx H_0\, e^{-t/(2N_e)}$$

The time for heterozygosity to fall to half its initial value is:

$$t_{1/2} = \frac{\ln 2}{-\ln\left(1 - \frac{1}{2N_e}\right)} \approx 2N_e \ln 2 \approx 1.39\,N_e \text{ generations}$$

**Example**

A population with $N_e = 25$ and $H_0 = 0.6$ after 20 generations:

$$H_{20} = 0.6 \times \left(1 - \frac{1}{50}\right)^{20} = 0.6 \times 0.98^{20} \approx 0.6 \times 0.668 = 0.401$$

**Output**

About 33% of the initial heterozygosity is lost in 20 generations. For a population of $N_e = 2500$, the same calculation gives $0.6 \times (1 - 1/5000)^{20} \approx 0.598$, a loss of only 0.4%.

The inbreeding coefficient, defined as the probability that two alleles are identical by descent, accumulates as:

$$F_t = 1 - \left(1 - \frac{1}{2N_e}\right)^t, \qquad H_t = H_0 (1 - F_t)$$

#### 3. Divergence Among Populations

If a population is subdivided into isolated subpopulations, drift acts independently in each, so allele frequencies diverge among them. The variance among $K$ replicate populations, each starting at $p_0$, increases over time:

$$\text{Var}(p_t) = p_0(1 - p_0)\left[1 - \left(1 - \frac{1}{2N_e}\right)^t\right] = p_0(1-p_0)\,F_t$$

so the standardized variance $\dfrac{\text{Var}(p_t)}{p_0(1-p_0)}$ equals $F_t$, which is Wright's $F_{ST}$ for this idealized model. At long times, variance approaches $p_0(1-p_0)$, at which point each subpopulation has fixed one allele or the other, with fraction $p_0$ fixed for $A$.

**Example**

Ten isolated subpopulations each start at $p_0 = 0.5$ with $N_e = 100$.

- After 100 generations: $F = 1 - (1 - 1/200)^{100} = 1 - 0.995^{100} \approx 0.394$
- Among-population variance in $p$: $0.25 \times 0.394 \approx 0.0985$, so the standard deviation is about 0.31.

**Output**

After 100 generations, allele frequencies among the subpopulations spread across a wide range (standard deviation about 0.31), with some near fixation and others still intermediate. This divergence is a purely stochastic outcome that arises without differences in selection.

#### 4. Reduction of Effective Diversity and Random Allele Frequency Change Without Selection

Drift can change the frequency of both neutral and mildly deleterious or beneficial alleles. Consequently, an observed change in allele frequency does not by itself demonstrate selection. Tests for selection therefore compare the observed pattern with predictions under a drift-only null model.

### Effective Population Size

#### Definition

The **effective population size**, $N_e$, is the size of an ideal Wright-Fisher population that would experience the same magnitude of drift as the real population, as measured by variance in allele frequency change, loss of heterozygosity, or the inbreeding accumulation rate. In practice $N_e$ is usually smaller than the census size $N$, often much smaller (in some species, $N_e/N$ is on the order of $10^{-2}$ or lower, especially for species with high variance in reproductive success).

[Inference] The ratio $N_e/N$ varies widely across species and populations, and empirical estimates are sensitive to the method and the temporal scale used.

#### Factors That Reduce $N_e$

| Factor | Formula or Effect |
| --- | --- |
| **Unequal sex ratio** | $N_e = \dfrac{4N_mN_f}{N_m + N_f}$ |
| **Variance in family size** | $N_e = \dfrac{4N - 2}{2 + \sigma_k^2}$ (for constant $N$, where $\sigma_k^2$ is the variance in offspring number and $\sigma_k^2 = 2$ for the Poisson case) |
| **Fluctuating population size** | $N_e$ is the harmonic mean of $N_t$ across generations |
| **Overlapping generations and age structure** | Reduced relative to census counts, depending on life history |
| **Population structure and spatial subdivision** | Effects vary with migration; can raise or lower total $N_e$ |
| **Linked selection (background selection, hitchhiking)** | Reduces effective size locally in the genome |

**Unequal sex ratio example**

A population of 10 males and 90 females ($N = 100$):

$$N_e = \frac{4 \times 10 \times 90}{100} = 36$$

The effective size is only 36% of the census size, because the small number of males contributes half the genes.

**Fluctuating size example**

A population with sizes over four generations of 1000, 100, 1000, 1000:

$$N_e = \frac{4}{\frac{1}{1000} + \frac{1}{100} + \frac{1}{1000} + \frac{1}{1000}} = \frac{4}{0.013} \approx 308$$

The harmonic mean is much closer to the smallest value than to the arithmetic mean (775), showing that bottlenecks dominate long-term drift.

```python
import numpy as np

def ne_sex_ratio(n_m, n_f):
    return 4 * n_m * n_f / (n_m + n_f)

def ne_fluctuating(sizes):
    sizes = np.asarray(sizes, dtype=float)
    return len(sizes) / np.sum(1.0 / sizes)

def ne_family_size(N, var_k):
    """Ne under non-Poisson variance in offspring number (constant N, diploid)."""
    return (4 * N - 2) / (2 + var_k)

print("Sex ratio 10:90 ->", ne_sex_ratio(10, 90))
print("Fluctuating [1000,100,1000,1000] ->", round(ne_fluctuating([1000, 100, 1000, 1000]), 1))
print("Family size N=100, var_k=4 ->", round(ne_family_size(100, 4), 1))
```

#### Estimating $N_e$

Approaches include:

- **Temporal method:** Measures allele frequency change between samples separated by known generations, since variance in change reflects drift.
- **Linkage disequilibrium method:** Uses the extent of LD between unlinked loci, which increases as $N_e$ decreases. Widely used in single-sample estimates.
- **Heterozygote excess method and sibship assignment:** Additional approaches based on sample structure.
- **Coalescent-based and site-frequency-spectrum methods:** Infer historical $N_e$ trajectories from genomic data (e.g., PSMC, MSMC, and related approaches).
- **Demographic (pedigree-based) methods:** Calculate $N_e$ from life-history data.

[Inference] Estimates from different methods often disagree, since they measure $N_e$ over different timescales (contemporary versus long-term coalescent), and estimates depend on model assumptions.

### Special Cases: Founder Effect and Bottleneck

#### Founder Effect

When a small number of individuals establish a new population, the colonists carry only a sample of the source population's alleles, and their allele frequencies can differ substantially from the source. Subsequent growth does not restore lost variation except through mutation and migration.

**Examples**

- **Human isolated populations:** Populations founded by small numbers of individuals often show elevated frequencies of particular recessive disorders relative to the source population. For example, the Old Order Amish of Lancaster County, Pennsylvania, have a high frequency of Ellis-van Creveld syndrome, traced to a founding couple. Finnish heritage disease patterns and Afrikaner populations show related effects. [Inference] The relative roles of founder drift and selection (e.g., heterozygote advantage) in specific cases are debated.
- **Island colonization:** Island populations frequently carry reduced genetic variation relative to mainland sources.

#### Bottleneck Effect

A population reduced to a small size for one or more generations loses alleles and heterozygosity, particularly rare alleles. After recovery, the reduced variation persists.

**Example: Northern elephant seal.** Hunting in the 19th century reduced the species to roughly 20 to 100 individuals, according to commonly cited estimates. The recovered population has very low genetic variation at many loci compared with the southern elephant seal, which did not experience as severe a bottleneck. [Inference] The exact bottleneck size is uncertain and varies by source.

**Example: Cheetahs.** Cheetahs show low genetic diversity, consistent with one or more historical bottlenecks, although the timing and severity are debated.

**Loss of alleles during a bottleneck:** The probability that an allele of frequency $p$ survives a bottleneck of $n$ founders (diploid, $2n$ gene copies drawn) is:

$$P_{\text{survive}} = 1 - (1 - p)^{2n}$$

**Example**

A rare allele with $p = 0.02$ passes through a bottleneck of $n = 5$ individuals ($2n = 10$ gene copies):

$$P_{\text{survive}} = 1 - 0.98^{10} = 1 - 0.817 = 0.183$$

**Output**

Only about 18% of such rare alleles are expected to persist. Alleles with $p = 0.30$ have survival probability $1 - 0.7^{10} \approx 0.97$, so common alleles are likely retained but often at altered frequencies.

The expected proportion of heterozygosity retained through a bottleneck of $n$ founders lasting one generation is approximately $1 - \dfrac{1}{2n}$, and for allelic diversity, rare alleles are disproportionately lost.

### Interaction of Drift with Other Forces

#### Drift and Selection

The relative importance of drift and selection depends on the product $N_e s$:

| Condition | Regime | Behavior |
| --- | --- | --- |
| $\lvert N_e s \rvert \ll 1$ | Effectively neutral | Fate governed mainly by drift |
| $\lvert N_e s \rvert \approx 1$ | Nearly neutral | Drift and selection both matter |
| $\lvert N_e s \rvert \gg 1$ | Selection-dominated | Beneficial alleles tend to fix, deleterious alleles tend to be lost |

The **fixation probability** of a new mutation with additive selective advantage $s$ (Kimura, 1962) is:

$$P_{fix} = \frac{1 - e^{-2 s N_e / N}}{1 - e^{-4 N_e s}}$$

which reduces to $\dfrac{1}{2N}$ when $s \to 0$ and to approximately $2s$ when $N_e s \gg 1$, $s > 0$. For slightly deleterious mutations ($s < 0$), fixation probability is substantially above zero when $|N_e s|$ is small, which is why small populations accumulate mildly deleterious alleles.

**Example**

For $N = N_e = 1000$ and $s = 0.001$ (so $N_e s = 1$):

$$P_{fix} = \frac{1 - e^{-0.002}}{1 - e^{-4}} = \frac{0.001998}{0.98168} \approx 0.00204$$

compared with the neutral value $1/(2N) = 0.0005$. The beneficial allele is about four times as likely to fix as a neutral allele, yet still has only about a 0.2% chance, so most such mutations are lost.

#### Drift and Mutation

Mutation replenishes variation that drift removes. At equilibrium under the infinite-alleles model, expected heterozygosity is:

$$H = \frac{\theta}{1 + \theta}, \qquad \theta = 4N_e\mu$$

(See the chapter item on mutation as an evolutionary force.) When $4N_e\mu \ll 1$, drift dominates and most loci are monomorphic. When $4N_e\mu \gg 1$, mutation maintains high diversity.

#### Drift and Gene Flow

Migration counteracts the divergence caused by drift. In the island model, the equilibrium level of differentiation is approximately:

$$F_{ST} \approx \frac{1}{1 + 4N_e m}$$

where $m$ is the migration rate. If $N_e m \gtrsim 1$ (about one migrant per generation), drift-driven divergence is limited. This heuristic depends on the model assumptions (island model, equilibrium, equal subpopulation sizes).

**Example**

With $N_e = 100$ and $m = 0.01$ (so $N_e m = 1$): $F_{ST} \approx \dfrac{1}{1 + 4} = 0.20$.

**Output**

Moderate differentiation ($F_{ST} = 0.20$) persists at one migrant per generation, and higher migration rates would reduce it further.

#### Drift and Linked Selection

Selection at one locus reduces diversity at linked neutral sites (background selection and selective sweeps), which is equivalent to a reduction in local $N_e$. This is one reason that genome-wide diversity is often lower and less variable across species than expected from census population sizes (the Lewontin paradox), and why neutral diversity correlates with recombination rate in many species.

### Genetic Drift in Modern Genomic Analysis

| Application | Description |
| --- | --- |
| **Neutral theory of molecular evolution (Kimura)** | Most molecular differences among species are neutral or nearly neutral, fixed by drift; provides null model for tests of selection |
| **Tests of neutrality** | Tajima's $D$, Fu and Li's tests, McDonald-Kreitman test compare observed patterns with drift-mutation expectations |
| **Population history inference** | Site-frequency spectra and coalescent methods estimate historical $N_e$, bottlenecks, and expansions |
| **Conservation genetics** | Monitor $N_e$, inbreeding, and loss of diversity in small populations; minimum $N_e$ guidelines (e.g., the "50/500 rule" and its revisions) |
| **Experimental evolution** | Replicate populations diverge through drift; used to distinguish drift from selection |
| **Ancient DNA** | Time-series allele frequency data allow direct detection of drift and selection |
| **Human genetics** | Founder populations, isolated groups, and homozygosity by descent influence disease allele frequencies |

**Conservation genetics guidelines.** The "50/500 rule" (Franklin, 1980; Soulé, 1980) proposed that $N_e \geq 50$ is needed to avoid short-term inbreeding depression and $N_e \geq 500$ for retention of long-term adaptive potential. Later analyses have proposed larger thresholds (e.g., $N_e \geq 100$ and $N_e \geq 1000$). [Inference] These thresholds are heuristics, and appropriate values depend on species biology, mutation rates, and management objectives.

### Simulation: Drift, Fixation, and Heterozygosity Loss

```python
import numpy as np

rng = np.random.default_rng(21)

def simulate_drift(N, p0, generations, replicates):
    """Return array (replicates, generations+1) of allele frequency trajectories."""
    out = np.empty((replicates, generations + 1))
    for r in range(replicates):
        p = p0
        out[r, 0] = p
        for t in range(1, generations + 1):
            p = rng.binomial(2 * N, p) / (2 * N)
            out[r, t] = p
    return out

N, p0, G, R = 50, 0.5, 300, 500
traj = simulate_drift(N, p0, G, R)

# Expected heterozygosity across replicates: mean of 2p(1-p)
H_sim = np.mean(2 * traj * (1 - traj), axis=0)
t = np.arange(G + 1)
H_theory = 2 * p0 * (1 - p0) * (1 - 1 / (2 * N)) ** t

for g in (0, 50, 100, 200, 300):
    print(f"gen {g:>3}: H simulated = {H_sim[g]:.3f}, H theory = {H_theory[g]:.3f}")

fixed_A = np.mean(traj[:, -1] == 1.0)
print(f"Fraction fixed for A after {G} generations: {fixed_A:.2f} (expected about {p0:.2f} at long times)")
```

**Output**

Simulated mean heterozygosity closely tracks the theoretical decay $H_0(1 - 1/2N)^t$, and the proportion of replicates fixed for allele $A$ approaches the starting frequency $p_0 = 0.5$ (with sampling error from 500 replicates). Exact numbers depend on the random seed.

### Illustrations

```mermaid
flowchart TD
    P[Parental generation: allele frequency p] --> S[Random sampling of 2N gametes]
    S --> O[Offspring generation: p' = p + random deviation]
    O --> Q{Small N_e?}
    Q -->|Yes| BIG[Large random fluctuations]
    Q -->|No| SMALL[Small random fluctuations]
    BIG --> FIX[Rapid fixation or loss of alleles]
    SMALL --> SLOW[Slow loss of variation]
    FIX --> DIV[Divergence among isolated populations]
    FIX --> LOSSH[Loss of heterozygosity within populations]
    SLOW --> LOSSH
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif">
<title>Drift Trajectories in Small and Large Populations (svg_diagram)</title>
<rect width="640" height="340" fill="#fbfcff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Drift Trajectories in Small and Large Populations (svg_diagram)</text>

<text x="170" y="52" text-anchor="middle" font-size="13" font-weight="bold">Small N: rapid fixation or loss</text>
<line x1="50" y1="290" x2="290" y2="290" stroke="#333" stroke-width="2" />
<line x1="50" y1="290" x2="50" y2="70" stroke="#333" stroke-width="2" />
<line x1="50" y1="70" x2="290" y2="70" stroke="#bbb" stroke-dasharray="4 3" />
<text x="44" y="74" text-anchor="end" font-size="10">1</text>
<text x="44" y="294" text-anchor="end" font-size="10">0</text>
<text x="44" y="184" text-anchor="end" font-size="10">0.5</text>
<path d="M50,180 L80,150 L110,190 L140,120 L170,90 L200,70 L290,70" fill="none" stroke="#1565c0" stroke-width="2.5" />
<path d="M50,180 L80,210 L110,170 L140,230 L170,260 L200,290 L290,290" fill="none" stroke="#c62828" stroke-width="2.5" />
<path d="M50,180 L80,200 L110,160 L140,200 L170,150 L200,190 L240,120 L290,90" fill="none" stroke="#2e7d32" stroke-width="2.5" />

<text x="470" y="52" text-anchor="middle" font-size="13" font-weight="bold">Large N: small fluctuations</text>
<line x1="350" y1="290" x2="590" y2="290" stroke="#333" stroke-width="2" />
<line x1="350" y1="290" x2="350" y2="70" stroke="#333" stroke-width="2" />
<line x1="350" y1="70" x2="590" y2="70" stroke="#bbb" stroke-dasharray="4 3" />
<text x="344" y="74" text-anchor="end" font-size="10">1</text>
<text x="344" y="294" text-anchor="end" font-size="10">0</text>
<text x="344" y="184" text-anchor="end" font-size="10">0.5</text>
<path d="M350,180 L380,176 L410,184 L440,178 L470,186 L500,180 L530,174 L560,182 L590,178" fill="none" stroke="#1565c0" stroke-width="2.5" />
<path d="M350,180 L380,186 L410,178 L440,184 L470,176 L500,182 L530,188 L560,180 L590,184" fill="none" stroke="#c62828" stroke-width="2.5" />
<path d="M350,180 L380,182 L410,174 L440,180 L470,188 L500,178 L530,184 L560,176 L590,180" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<text x="170" y="322" text-anchor="middle" font-size="12">Generations</text>
<text x="470" y="322" text-anchor="middle" font-size="12">Generations</text>
</svg>

### Predictions and Empirical Tests

| Prediction | Test or Observation |
| --- | --- |
| Replicate small populations diverge in allele frequency without selection | Buri (1956) experiment with *Drosophila melanogaster*: 107 replicate populations of 16 flies each, started at allele frequency 0.5 at the *bw75* locus, showed increasing variance among lines, with many lines fixing for one allele or the other within 19 generations |
| Heterozygosity declines as $(1 - 1/2N_e)^t$ | Confirmed in experimental populations and in conservation datasets |
| Founder populations have elevated frequencies of some rare alleles | Observed in isolated human groups and island populations |
| Bottlenecks reduce allelic richness more than heterozygosity | Observed empirically, forming the basis of bottleneck tests |
| Neutral substitution rate equals mutation rate | Basis of the molecular clock; supported by synonymous-site divergence |
| Small populations accumulate mildly deleterious alleles | Supported by comparative genomic studies (e.g., higher ratios of nonsynonymous to synonymous polymorphism in small-$N_e$ species) |

**Buri's experiment** (1956) is a classic demonstration. Each of the 107 populations consisted of 8 males and 8 females (so $2N = 32$ gene copies with $N_e$ near 16 given the design). Starting from $p = 0.5$ for the *bw75* allele in all lines, by generation 19 about 30 lines had fixed the *bw75* allele and about 28 had lost it, with the remainder still segregating, consistent with drift theory. [Inference] Exact figures vary in secondary sources, and selection at the locus may have contributed to some observed patterns.

### Worked Example: Comprehensive Drift Analysis

**Scenario:** A conservation program manages an isolated captive population of an endangered species with 12 breeding males and 28 breeding females. Initial expected heterozygosity is $H_0 = 0.70$. The population is maintained at this breeding size.

**Step 1: Effective size**

$$N_e = \frac{4 N_m N_f}{N_m + N_f} = \frac{4 \times 12 \times 28}{40} = 33.6$$

**Step 2: Rate of heterozygosity loss per generation**

$$\frac{1}{2N_e} = \frac{1}{67.2} \approx 0.0149$$

so about 1.5% of heterozygosity is lost per generation.

**Step 3: Heterozygosity after 10 generations**

$$H_{10} = 0.70 \times (1 - 0.0149)^{10} \approx 0.70 \times 0.860 \approx 0.602$$

**Step 4: Inbreeding coefficient after 10 generations**

$$F_{10} = 1 - 0.860 = 0.140$$

**Step 5: Probability that a rare allele of frequency 0.05 in the founders persists for one generation of sampling (approximation using $2N_e$ gene copies)**

$$1 - (1 - 0.05)^{67.2} \approx 1 - 0.0318 \approx 0.968$$

which shows that in a single generation most rare alleles at this frequency persist, but cumulative loss over many generations is substantial.

**Step 6: Management implications**

- Equalizing the sex ratio to 20 males and 20 females gives $N_e = 40$, a 19% increase without adding any animals.
- Equalizing family sizes (reducing variance in offspring number) can raise $N_e$ toward $2N$ in the ideal case.
- Introducing occasional migrants from other populations counteracts drift, following the heuristic of about one migrant per generation. [Inference] Managers must weigh gene flow benefits against risks such as outbreeding depression, and appropriate migration rates depend on species and context.

**Output**

With $N_e \approx 34$, roughly 14% of the initial heterozygosity is lost in 10 generations, and management actions targeting sex ratio and family size can slow this decline.

### Common Misconceptions

- **Misconception:** "Genetic drift only happens in tiny populations."

  **Clarification:** Drift occurs in every finite population. Its magnitude scales as $1/(2N_e)$, so it is weak but not zero in large populations and can still matter over long timescales or for alleles with very small selective effects.
- **Misconception:** "Drift is a type of natural selection."

  **Clarification:** Drift is random with respect to fitness, whereas selection is a non-random process based on heritable differences in fitness.
- **Misconception:** "Drift always reduces fitness."

  **Clarification:** Drift is undirected. It can fix neutral, mildly deleterious, or occasionally beneficial alleles, but in small populations it tends to allow mildly deleterious alleles to rise in frequency because selection is less effective.
- **Misconception:** "Drift changes the expected allele frequency in a single population."

  **Clarification:** The expected change is zero. What changes is the variance among populations and the probability of loss or fixation.
- **Misconception:** "Census population size determines the strength of drift."

  **Clarification:** Drift depends on the effective population size, which is often far smaller than the census count because of unequal sex ratios, variance in reproductive success, and fluctuating size.
- **Misconception:** "The bottleneck effect and the founder effect are different from genetic drift."

  **Clarification:** Both are special cases of drift, in which sampling of alleles occurs at a sharply reduced population size.
- **Misconception:** "Loss of variation from drift is quickly repaired by mutation."

  **Clarification:** Mutation replenishes variation slowly, at rates of roughly $10^{-8}$ per site per generation, so recovery after a bottleneck can take a very long time relative to the loss.

### Limitations and Caveats

- The Wright-Fisher model is an idealization (discrete generations, constant size, random mating), and real populations depart from these assumptions. Analytical results such as $\text{Var}(\Delta p) = p(1-p)/2N_e$ hold precisely only for the idealized model, with $N_e$ acting as a correction factor.
- The concept of $N_e$ is defined differently depending on the property measured (variance $N_e$, inbreeding $N_e$, eigenvalue $N_e$), and these can differ when population size fluctuates or the population is structured.
- Estimating $N_e$ has considerable uncertainty and methods reflect different timescales, so estimates from different approaches are often not directly comparable.
- Distinguishing drift from selection in real data requires appropriate null models, and mistaking demographic effects (bottlenecks, expansions, structure) for selection is a well-known source of error.
- Heuristic thresholds (such as $N_e m \approx 1$ or the 50/500 rule) are rules of thumb, and their applicability depends on model assumptions and species biology.
- Historical numbers cited for bottleneck sizes and the results of classic experiments vary by source and should be verified against primary literature before use.
- Simulation outputs depend on the random number generator, seed, and model details, and results may vary between implementations.

### Study Summary Table

| Concept | Formula or Statement | Notes |
| --- | --- | --- |
| Sampling model | $X_{t+1} \sim \text{Binomial}(2N, p_t)$ | Wright-Fisher |
| Expected change | $E[\Delta p] = 0$ | Drift is undirected |
| Variance of change | $\text{Var}(\Delta p) = \dfrac{p(1-p)}{2N_e}$ | Larger in small populations |
| Fixation probability (neutral) | $P_{fix} = p$; new mutation $1/(2N)$ | Equal to current frequency |
| Time to fixation (neutral) | $\approx 4N_e$ generations | Conditional on fixation |
| Heterozygosity decay | $H_t = H_0(1 - 1/2N_e)^t$ | Half-life about $1.39N_e$ |
| Inbreeding accumulation | $F_t = 1 - (1 - 1/2N_e)^t$ | Identity by descent |
| Sex-ratio $N_e$ | $4N_mN_f/(N_m + N_f)$ | Reduced by unequal ratio |
| Fluctuating-size $N_e$ | Harmonic mean of $N_t$ | Dominated by smallest sizes |
| Allele survival through bottleneck | $1 - (1-p)^{2n}$ | Rare alleles lost first |
| Fixation with selection | $\dfrac{1 - e^{-2sN_e/N}}{1 - e^{-4N_es}}$ | Kimura's formula |
| Drift-migration balance | $F_{ST} \approx 1/(1 + 4N_em)$ | Island model |
| Drift-mutation balance | $H = \theta/(1+\theta)$, $\theta = 4N_e\mu$ | Infinite-alleles model |

**Conclusion**

Genetic drift is the stochastic component of evolution, arising from the finite sampling of alleles in each generation. Although it leaves expected allele frequencies unchanged, it increases their variance, drives alleles toward loss or fixation, reduces heterozygosity at a rate of $1/(2N_e)$ per generation, and causes isolated populations to diverge without selection. Its strength depends on the effective population size, which is shaped by sex ratio, variance in reproductive success, and fluctuations in size, and it interacts with selection, mutation, and gene flow through the products $N_e s$, $N_e\mu$, and $N_e m$. Founder effects and bottlenecks are special cases with pronounced consequences for genetic diversity. Understanding drift provides the null model against which selection is detected, underlies the neutral theory and the molecular clock, and informs the management of small and fragmented populations in conservation genetics.

**Related Topics**

- Gene Pools and Allele Frequencies
- Hardy Weinberg Equilibrium
- Effective Population Size and Its Estimation
- Founder Effect and Population Bottlenecks
- Neutral and Nearly Neutral Theories of Molecular Evolution
- Coalescent Theory
- Gene Flow and $F$-Statistics
- Inbreeding and Inbreeding Depression
- Mutation as an Evolutionary Force
- Conservation Genetics