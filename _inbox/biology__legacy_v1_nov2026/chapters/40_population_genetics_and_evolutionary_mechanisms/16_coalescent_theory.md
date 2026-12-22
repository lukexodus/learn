## Coalescent Theory


### Overview

**Coalescent theory** is a retrospective model of gene genealogies. Instead of tracking allele frequencies forward through time, it starts from a sample of sequences in the present and follows their ancestral lineages backward in time until they merge ("coalesce") into common ancestors. The process ends at the **most recent common ancestor (MRCA)** of the whole sample.

The framework was introduced by Kingman (1982) as a limiting approximation to the Wright–Fisher model, and was extended by Hudson, Tajima, and Griffiths, among others. Its main strengths are:

- It simulates genetic data efficiently, because only lineages ancestral to the sample need to be tracked.
- It separates the genealogy (shaped by demography, selection, and recombination) from the mutation process (which is overlaid on the genealogy).
- It yields analytical expectations for diversity, the site frequency spectrum, and linkage disequilibrium.
- It provides the likelihood framework behind many methods for inferring population size, divergence times, migration, and recombination rates.

Topics covered:

- The Wright–Fisher model and its genealogical view
- The standard (Kingman) coalescent
- Coalescent times and tree properties
- Mutations on the genealogy and the infinite-sites model
- Summary statistics and estimators of $\theta$
- Demography: size changes, structure, and migration
- Recombination and the ancestral recombination graph
- Selection and the structured coalescent
- Simulation and inference software
- Assumptions, limitations, and extensions

### Foundations: Genealogy of the Wright–Fisher Model

#### The Wright–Fisher Model

The **Wright–Fisher model** describes a population of constant size with non-overlapping generations, random mating, and no selection. For a diploid population of $N$ individuals, there are $2N$ gene copies. Each gene copy in generation $t+1$ chooses its parent uniformly at random, with replacement, from the $2N$ copies in generation $t$.

The **effective population size** $N_e$ is the size of an idealized Wright–Fisher population that has the same rate of genetic drift as the real population. Coalescent results are usually written in terms of $N_e$, which absorbs the effects of unequal sex ratio, variance in offspring number, and fluctuating size [Inference: for real populations, the mapping from census size to $N_e$ depends on the biology and on which timescale is being considered].

#### Probability of Coalescence in One Generation

Consider two distinct gene copies in the current generation. The probability that they pick the same parent in the previous generation is:

$$P(\text{coalesce}) = \frac{1}{2N}$$

The probability that they have *not* coalesced for $t$ generations is $\left(1 - \frac{1}{2N}\right)^t$. The time to coalescence $T_2$ (in generations) is geometrically distributed with mean $2N$:

$$P(T_2 = t) = \frac{1}{2N}\left(1 - \frac{1}{2N}\right)^{t-1}$$

For a sample of $k$ lineages, the probability that exactly one pair coalesces in a generation is approximately $\binom{k}{2}/(2N)$, provided $k \ll N$ so that triple coalescences and simultaneous double coalescences are negligible.

### The Standard (Kingman) Coalescent

#### Continuous-Time Limit

Measure time in units of $2N$ generations (diploid) and let $N \to \infty$ with sample size $n$ fixed. The discrete geometric waiting times converge to exponential waiting times. When $k$ lineages exist, the waiting time $T_k$ until the next coalescence is exponential with rate $\binom{k}{2}$:

$$T_k \sim \mathrm{Exp}\!\left(\binom{k}{2}\right), \qquad E[T_k] = \frac{2}{k(k-1)}$$

In generations, multiply by $2N$ (diploid) or $N$ (haploid):

$$E[T_k] = \frac{4N}{k(k-1)} \quad \text{generations (diploid, } 2N \text{ gene copies)}$$

At each coalescent event, the pair of lineages that merge is chosen uniformly at random from the $\binom{k}{2}$ possible pairs. This uniform pairing means the **tree topology** (ignoring branch lengths) is independent of the branch lengths and has the distribution of a random bifurcating "ranked" tree (Yule-like topology with labeled leaves).

#### Algorithm for Generating a Coalescent Tree

1. Start with $k = n$ lineages at time 0.
2. Draw $T_k \sim \mathrm{Exp}\!\left(\binom{k}{2}\right)$ and advance time by $T_k$.
3. Choose two lineages uniformly at random and merge them. Set $k \leftarrow k - 1$.
4. Repeat until $k = 1$.

```mermaid
flowchart TD
    A["Sample of n sequences (present)"] --> B["k = n lineages"]
    B --> C["Draw waiting time T_k ~ Exp(k choose 2)"]
    C --> D["Pick a random pair of lineages and merge"]
    D --> E["k = k - 1"]
    E --> F{"k = 1?"}
    F -- "No" --> C
    F -- "Yes" --> G["MRCA reached"]
    G --> H["Overlay mutations along branches (Poisson, rate theta/2 per unit length)"]
```

#### Key Properties of Coalescent Times

For a sample of size $n$, with times in coalescent units (units of $2N$ generations):

| Quantity | Expression |
| --- | --- |
| Expected waiting time with $k$ lineages | $E[T_k] = \dfrac{2}{k(k-1)}$ |
| Expected time to MRCA | $E[T_{MRCA}] = \displaystyle\sum_{k=2}^{n}\frac{2}{k(k-1)} = 2\left(1 - \frac{1}{n}\right)$ |
| Variance of $T_{MRCA}$ | $\displaystyle\sum_{k=2}^{n}\frac{4}{k^2(k-1)^2}$ |
| Expected total tree length | $E[L_{tot}] = \displaystyle\sum_{k=2}^{n} k\,E[T_k] = 2\sum_{i=1}^{n-1}\frac{1}{i}$ |
| Expected length of external branches | $E[L_{ext}] = 2$ (independent of $n$) |
| Expected time for last two lineages | $E[T_2] = 1$ |

The sum $\sum_{k=2}^{n} \frac{2}{k(k-1)}$ is a telescoping series equal to $2(1 - 1/n)$. As $n \to \infty$, the expected time to the MRCA approaches 2 (that is, $4N$ generations for a diploid), and more than half of this time is the final stretch when only two lineages remain ($E[T_2]=1$). This explains why a small sample captures most of the genealogical depth of a population.

**Worked Example**

For $n = 5$ in coalescent units:

$$E[T_5]=\frac{2}{20}=0.1,\quad E[T_4]=\frac{2}{12}\approx 0.1667,\quad E[T_3]=\frac{2}{6}\approx 0.3333,\quad E[T_2]=1$$



$$E[T_{MRCA}] = 0.1 + 0.1667 + 0.3333 + 1 = 1.6 = 2\left(1-\tfrac{1}{5}\right)$$



$$E[L_{tot}] = 5(0.1) + 4(0.1667) + 3(0.3333) + 2(1) = 0.5 + 0.6667 + 1 + 2 = 4.1667 = 2\left(1 + \tfrac12 + \tfrac13 + \tfrac14\right)$$

#### Python Simulation of Coalescent Times

```python
import numpy as np

rng = np.random.default_rng(7)

def simulate_times(n):
    """Return waiting times T_n, ..., T_2 for one coalescent tree (units of 2N generations)."""
    return np.array([rng.exponential(1.0 / (k * (k - 1) / 2)) for k in range(n, 1, -1)])

n, reps = 5, 200_000
tmrca = np.empty(reps)
ltot = np.empty(reps)
ks = np.arange(n, 1, -1)
for r in range(reps):
    t = simulate_times(n)
    tmrca[r] = t.sum()
    ltot[r] = (ks * t).sum()

print(f"E[TMRCA]  simulated = {tmrca.mean():.3f}, theory = {2 * (1 - 1 / n):.3f}")
print(f"E[Ltot]   simulated = {ltot.mean():.3f}, theory = {2 * sum(1 / i for i in range(1, n)):.3f}")
```

**Output**

The simulated means are approximately 1.60 for $T_{MRCA}$ and 4.17 for $L_{tot}$, with small random deviations that depend on the seed and sample size of replicates.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Coalescent tree (svg_diagram)">
<title>Coalescent Tree for n = 5 (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Coalescent Tree, n = 5 (svg_diagram)</text>
<line x1="60" y1="330" x2="580" y2="330" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="364" text-anchor="middle" font-size="12" fill="currentColor">Sampled sequences (present)</text>
<line x1="40" y1="60" x2="40" y2="330" stroke="currentColor" stroke-width="1.5" marker-end="url(#a)" />
<text x="12" y="200" font-size="12" fill="currentColor" transform="rotate(-90 12 200)" text-anchor="middle">Time into the past</text>
<line x1="100" y1="330" x2="100" y2="270" stroke="#3b82f6" stroke-width="2.5" />
<line x1="180" y1="330" x2="180" y2="270" stroke="#3b82f6" stroke-width="2.5" />
<line x1="100" y1="270" x2="180" y2="270" stroke="#3b82f6" stroke-width="2.5" />
<line x1="260" y1="330" x2="260" y2="230" stroke="#3b82f6" stroke-width="2.5" />
<line x1="340" y1="330" x2="340" y2="230" stroke="#3b82f6" stroke-width="2.5" />
<line x1="260" y1="230" x2="340" y2="230" stroke="#3b82f6" stroke-width="2.5" />
<line x1="140" y1="270" x2="140" y2="170" stroke="#3b82f6" stroke-width="2.5" />
<line x1="300" y1="230" x2="300" y2="170" stroke="#3b82f6" stroke-width="2.5" />
<line x1="140" y1="170" x2="300" y2="170" stroke="#3b82f6" stroke-width="2.5" />
<line x1="500" y1="330" x2="500" y2="90" stroke="#3b82f6" stroke-width="2.5" />
<line x1="220" y1="170" x2="220" y2="90" stroke="#3b82f6" stroke-width="2.5" />
<line x1="220" y1="90" x2="500" y2="90" stroke="#dc2626" stroke-width="2.5" />
<circle cx="360" cy="90" r="5" fill="#dc2626" />
<text x="372" y="84" font-size="12" fill="#dc2626">MRCA</text>
<text x="100" y="348" text-anchor="middle" font-size="12" fill="currentColor">1</text>
<text x="180" y="348" text-anchor="middle" font-size="12" fill="currentColor">2</text>
<text x="260" y="348" text-anchor="middle" font-size="12" fill="currentColor">3</text>
<text x="340" y="348" text-anchor="middle" font-size="12" fill="currentColor">4</text>
<text x="500" y="348" text-anchor="middle" font-size="12" fill="currentColor">5</text>
<text x="560" y="262" font-size="11" fill="currentColor">T₅ (short)</text>
<text x="560" y="150" font-size="11" fill="currentColor">T₃</text>
<text x="560" y="115" font-size="11" fill="currentColor">T₂ (longest)</text>
</svg>

The schematic illustrates the characteristic shape: short branches near the tips and one long branch interval when only two lineages remain.

### Mutations on the Genealogy

#### The Scaled Mutation Parameter

Let $\mu$ be the per-generation mutation rate for the region of interest (per sequence). The population-scaled mutation rate is:

$$\theta = 4N_e\mu \quad \text{(diploid autosomal)}$$

Under the **infinite-sites model**, each mutation hits a previously unmutated site, so every mutation is unique and produces a segregating site. Conditional on the genealogy with total length $L_{tot}$ (in units of $2N_e$ generations), the number of mutations is Poisson distributed with mean $\tfrac{\theta}{2}L_{tot}$. Mutations fall on branches in proportion to branch length. A mutation on a branch that subtends $i$ of the $n$ sampled sequences appears in $i$ copies in the sample.

#### Expected Number of Segregating Sites

Taking the expectation of the total tree length gives Watterson's (1975) result:

$$E[S_n] = \theta\sum_{i=1}^{n-1}\frac{1}{i} = \theta\,a_n, \qquad a_n=\sum_{i=1}^{n-1}\frac{1}{i}$$

This yields the **Watterson estimator**:

$$\hat{\theta}_W = \frac{S_n}{a_n}$$

The expected number of pairwise differences between two sequences is $\theta$, because the expected coalescence time of two lineages is 1 (in $2N_e$ units) and the mutation rate along each of the two branches is $\theta/2$. This gives the **nucleotide diversity estimator** $\hat{\theta}_\pi$, the mean pairwise difference. Both are unbiased for $\theta$ under the standard neutral model.

#### Site Frequency Spectrum

Let $\xi_i$ be the number of sites at which the derived allele appears exactly $i$ times in a sample of $n$ ($1 \le i \le n-1$). Under the standard neutral model with the infinite-sites assumption (Fu 1995):

$$E[\xi_i] = \frac{\theta}{i}$$

The expected spectrum is therefore proportional to $1/i$: many singletons, fewer doubletons, and so on. Different estimators of $\theta$ correspond to different weightings of the spectrum:

| Estimator | Formula | Weighting emphasis |
| --- | --- | --- |
| Watterson $\hat\theta_W$ | $\dfrac{1}{a_n}\sum_{i=1}^{n-1}\xi_i$ | Equal weight to all classes |
| Pairwise $\hat\theta_\pi$ | $\dbinom{n}{2}^{-1}\displaystyle\sum_{i=1}^{n-1} i(n-i)\,\xi_i$ | Intermediate-frequency variants |
| Fay and Wu $\hat\theta_H$ | $\dbinom{n}{2}^{-1}\displaystyle\sum_{i=1}^{n-1} i^2\,\xi_i$ | High-frequency derived alleles |
| Singleton-based $\hat\theta_{\xi_1}$ | $\xi_1$ | External branches only |

**Example**

A sample of $n = 10$ sequences has $S_n = 36$ segregating sites.

$$a_{10} = 1 + \tfrac12 + \tfrac13 + \tfrac14 + \tfrac15 + \tfrac16 + \tfrac17 + \tfrac18 + \tfrac19 \approx 2.829$$



$$\hat\theta_W = \frac{36}{2.829} \approx 12.72$$

If the per-site mutation rate is $\mu_{site} = 1\times 10^{-8}$ per generation and the region is $L = 10{,}000$ bp, then the region rate is $\mu = 10^{-4}$ and $N_e = \hat\theta_W/(4\mu) = 12.72/(4\times10^{-4}) \approx 31{,}800$.

```python
import numpy as np

def watterson_theta(S, n):
    a_n = np.sum(1.0 / np.arange(1, n))
    return S / a_n

def pairwise_theta(sfs, n):
    """sfs[i-1] = number of sites with derived allele count i, i = 1..n-1."""
    i = np.arange(1, n)
    return np.sum(i * (n - i) * sfs) / (n * (n - 1) / 2)

n, S = 10, 36
theta_w = watterson_theta(S, n)
mu_region = 1e-8 * 10_000
Ne = theta_w / (4 * mu_region)
print(f"theta_W = {theta_w:.2f}")
print(f"Ne      = {Ne:,.0f}")
```

**Output**



```
theta_W = 12.72
Ne      = 31,805
```

The exact digits for $N_e$ depend on rounding of $a_{10}$.

### Neutrality Tests Derived from the Coalescent

Because different estimators of $\theta$ have the same expectation under the standard neutral model, their differences can be used as tests. Departures indicate selection, demographic change, or population structure.

#### Tajima's D

$$D = \frac{\hat\theta_\pi - \hat\theta_W}{\sqrt{\widehat{\mathrm{Var}}\left(\hat\theta_\pi-\hat\theta_W\right)}}$$

| Value | Typical interpretation |
| --- | --- |
| $D \approx 0$ | Consistent with the standard neutral model |
| $D < 0$ | Excess of rare variants: population expansion, purifying selection, or a recent selective sweep |
| $D > 0$ | Excess of intermediate-frequency variants: population contraction, population structure, or balancing selection |

The interpretation of $D$ is ambiguous, because demographic and selective processes produce similar departures. For this reason, demographic inference and genome-wide comparison are used to set the null.

#### Fu and Li's Tests and Fay and Wu's H

- **Fu and Li's $D^*$ and $F^*$:** compare the number of singleton mutations (external branches) with the number of internal-branch mutations.
- **Fay and Wu's $H$:** $H = \hat\theta_\pi - \hat\theta_H$, sensitive to an excess of high-frequency derived alleles, which requires knowing the ancestral state (typically by outgroup comparison).
- **Fu's $F_S$:** based on the probability of observing at least the observed number of haplotypes; sensitive to recent expansion and genetic hitchhiking.

### Extensions: Demography and Population Structure

#### Variable Population Size

If the population size changes through time as $N(t)$, the coalescent rate with $k$ lineages is $\binom{k}{2}/N(t)$ (with $N(t)$ expressed relative to a reference $N_0$ in coalescent units). Time is rescaled by the **intensity function**:

$$\Lambda(t) = \int_0^t \frac{1}{\lambda(u)}\,du, \qquad \lambda(u)=\frac{N(u)}{N_0}$$

Coalescent times in real time are obtained by applying the inverse of $\Lambda$ to the standard-coalescent times (the time-change property).

| Demographic scenario | Effect on genealogy | Effect on SFS and Tajima's $D$ |
| --- | --- | --- |
| Constant size | Standard coalescent | $D\approx 0$ |
| Exponential growth (expansion) | Star-like tree, long external branches | Excess of singletons, $D<0$ |
| Bottleneck (recent) | Many lineages coalesce during the bottleneck, then long external branches | Initially $D>0$ then $D<0$ as the population recovers [Inference: the sign depends on bottleneck timing, severity, and duration] |
| Population decline | Shorter external branches relative to internal ones | Tends toward $D>0$ |

#### Structured Coalescent and Migration

For a subdivided population with $d$ demes, lineages move between demes backward in time (migration) and can only coalesce when they are in the same deme. In the **island model** with $d$ demes of size $N$ each and per-generation migration rate $m$ (the probability a lineage's parent lies in another deme), the scaled migration rate is $M = 4Nm$.

| Event (for lineages in deme $i$ with $k_i$ lineages) | Rate (in $2N$ generation units) |
| --- | --- |
| Coalescence within deme $i$ | $\binom{k_i}{2}$ |
| Migration of a lineage out of deme $i$ | $k_i M/2$ |

Population structure lengthens the expected coalescence time between sequences sampled from different demes. For two sequences from the same deme, the expected coalescence time is shorter than for two sequences from different demes, and $F_{ST}$ can be related to expected pairwise coalescence times:

$$F_{ST} \approx \frac{\bar{T}_B - \bar{T}_W}{\bar{T}_B}$$

where $\bar{T}_B$ and $\bar{T}_W$ are the mean pairwise coalescence times between and within demes. This relationship (Slatkin 1991) connects a measurable statistic to the genealogical process.

For two populations with symmetric migration, a high migration rate ($M \gg 1$) makes the demes behave like a single panmictic population, and a low migration rate ($M \ll 1$) causes deep genealogical splits between demes.

#### Isolation-with-Migration and Divergence Models

Models of population splits specify, in addition to coalescent and migration rates, a split time $\tau$ at which two lineages in different populations are forced into a common ancestral population. Inference under such models (for example, with $\partial a\partial i$, fastsimcoal2, or IMa3) estimates ancestral population sizes, divergence times, and migration rates from the joint SFS or from genealogies [Inference: estimates are model-dependent and parameters can be poorly identified when the data are limited].

### Recombination and the Ancestral Recombination Graph

#### Recombination in the Coalescent

Without recombination, all sites share a single tree. With recombination, different genomic segments can have different genealogies, so the genealogy of a recombining region is a collection of correlated local trees. Backward in time, a recombination event splits a lineage into two, each carrying a different portion of the ancestral material. A coalescence event merges two lineages. The full structure is the **ancestral recombination graph (ARG)** (Hudson 1983; Griffiths and Marjoram 1997).

Let $\rho = 4N_er$ be the population-scaled recombination rate for the region, where $r$ is the per-generation recombination probability across the region. With $k$ lineages (in units of $2N_e$ generations):

| Event | Rate |
| --- | --- |
| Coalescence | $\binom{k}{2}$ |
| Recombination (per lineage) | $\rho/2$ per lineage, total $k\rho/2$ |

The ARG is typically represented by a sequence of **local trees** along the genome, with neighboring trees differing by a **subtree prune and regraft** operation at each recombination breakpoint.

```mermaid
flowchart LR
    A["Sample of n lineages, k = n"] --> B{"Next event backward in time"}
    B -->|"Coalescence, rate k(k-1)/2"| C["Merge two lineages: k = k - 1"]
    B -->|"Recombination, rate k*rho/2"| D["Split one lineage: k = k + 1"]
    C --> E{"k = 1 for every site?"}
    D --> B
    E -->|"No"| B
    E -->|"Yes"| F["ARG complete: one local tree per recombination-free segment"]
```

#### Consequences for Data

- **Linkage disequilibrium:** the extent of LD between two sites depends on the recombination rate relative to the coalescence rate, so expected LD (for example $E[r^2]\approx 1/(1+\rho)$ under certain approximations) provides information about $\rho$ and $N_e$ [Inference: the approximation is accurate only for small $\rho$ and large samples].
- **Four-gamete test:** under the infinite-sites model without recurrent mutation, observing all four gametes for a pair of biallelic sites implies at least one historical recombination between them (Hudson and Kaplan 1985). The minimum number of recombination events $R_M$ is a lower bound.
- **Coalescent hidden Markov models:** PSMC (Li and Durbin 2011), MSMC (Schiffels and Durbin 2014), and related methods treat the sequence of local coalescence times along the genome as a hidden Markov chain under the Sequentially Markovian Coalescent (SMC; McVean and Cardin 2005), which approximates the ARG by ignoring certain long-range dependencies.

**Example**

For a 10 kb region with $N_e = 10^4$, per-base recombination rate $r_{bp} = 10^{-8}$ and mutation rate $\mu_{bp} = 10^{-8}$:

$$\theta = 4N_e\mu_{bp}L = 4 \times 10^4 \times 10^{-8} \times 10^4 = 4$$



$$\rho = 4N_er_{bp}L = 4$$

Here $\theta/\rho = 1$, which is the ratio of the mutation to recombination rate. Humans and other species typically differ in this ratio, and for a given sample size, the information about $\rho$ is limited when $\theta$ is small.

### Selection and the Coalescent

The standard coalescent assumes neutrality. Selection is incorporated in several ways:

- **Background selection:** purifying selection against deleterious mutations reduces the effective population size experienced by linked neutral sites. To a first approximation, this rescales coalescence times by a factor $B \le 1$ (so $N_e^{local}\approx B N_e$), but the rescaling depends on the regime and can also alter the shape of the SFS [Inference: the "rescaled $N_e$" approximation fails when selection is weak relative to drift or when recombination is low].
- **Selective sweeps:** during a sweep, the genealogy near the selected site is shaped by the trajectory of the beneficial allele. Lineages are partitioned into "beneficial" and "wild-type" classes, and coalescence in the beneficial class proceeds quickly when it is at low frequency (Kaplan, Darden, and Hudson 1988; Barton 1998). The resulting genealogy is star-like, with an excess of rare variants and reduced diversity.
- **Balancing selection:** maintains two allelic classes, producing a genealogy with two deep clades separated by long branches (for example, MHC loci). Coalescence time between the two allelic classes is extended, giving elevated diversity and positive $D$ near the selected site.
- **Ancestral selection graph (ASG):** Neuhauser and Krone (1997) extended the coalescent to include selection using branching and coalescing events, where branching represents potential ancestors that may or may not be the true ancestor depending on allelic types. The ASG is computationally demanding but exact for a class of models.

| Selection regime | Genealogy shape | Diversity | Tajima's $D$ |
| --- | --- | --- | --- |
| Neutral, constant size | Standard coalescent | $\theta$ | Around 0 |
| Recent hard sweep | Star-like, short | Reduced | Negative |
| Background selection | Shorter, rescaled | Reduced | Slightly negative (depends on regime) |
| Balancing selection | Two deep clades | Elevated | Positive |

### Coalescent Variants and Generalizations

#### Multiple-Merger Coalescents

The Kingman coalescent assumes that at most two lineages merge at once. This holds when the offspring-number variance is small relative to $N$. Species with **sweepstakes reproduction** (for example, some marine broadcast spawners) can have a single parent contributing a large fraction of the next generation, which produces simultaneous multiple mergers. These are modelled by **$\Lambda$-coalescents** (Pitman 1999; Sagitov 1999; Donnelly and Kurtz 1999) and **$\Xi$-coalescents** for simultaneous mergers of several groups. Multiple-merger genealogies have more singletons and different time-scaling properties than the Kingman coalescent [Inference: whether sweepstakes reproduction explains observed diversity patterns in specific species is an active research question and cannot be assumed from the SFS alone].

#### Coalescent with Different Ploidies and Sex Chromosomes

Because $N_e$ scales with the number of gene copies, coalescence rates vary:

| Genome region | Gene copies in a population with $N_m$ males and $N_f$ females (equal sex ratio, $N$ total) | Scaled $\theta$ |
| --- | --- | --- |
| Autosome (diploid) | $2N$ | $4N_e\mu$ |
| X chromosome | $\tfrac{3}{2}N$ | $3N_e\mu$ |
| Y chromosome or mtDNA (haploid, uniparental) | $\tfrac{N}{2}$ | $N_e\mu$ |

The neutral expectation is that diversity on X is $\tfrac34$ that of autosomes and diversity on Y or mtDNA is $\tfrac14$, with equal mutation rates and equal numbers of breeding males and females. Deviations indicate differences in mutation rate, sex-specific demography, or selection.

#### Time Scales and the Coalescent Approximation

The Kingman coalescent is an approximation to the Wright–Fisher model valid when the sample size $n$ is small relative to $N$ (roughly $n = O(\sqrt{N})$ or smaller). For large samples, deviations from the standard coalescent appear in the very recent past (the first few generations before the present) [Inference: the effect is typically small for inferences about deep history but matters for analyses of rare variants in very large samples].

### Inference with the Coalescent

#### Likelihood and Approximations

The likelihood of observed sequence data $D$ under parameters $\Phi$ (for example, $\theta$, $\rho$, population sizes, migration rates) is a sum over all possible genealogies $G$:

$$\mathcal{L}(\Phi) = P(D\mid\Phi) = \int P(D\mid G,\mu)\,P(G\mid\Phi)\,dG$$

The integral is generally intractable, so several strategies are used:

| Strategy | Idea | Examples |
| --- | --- | --- |
| Importance sampling | Propose genealogies from a distribution close to the posterior | Griffiths–Tavaré, Stephens–Donnelly |
| MCMC over genealogies | Sample genealogies and parameters jointly | LAMARC, BEAST (coalescent priors), MIGRATE-n |
| Composite likelihood | Multiply likelihoods across approximately independent pieces | LDhat, pyrho, $\partial a\partial i$ |
| Approximate Bayesian computation (ABC) | Simulate under the prior and accept parameters whose summary statistics are close to the data | ABCtoolbox, abc R package |
| Sequentially Markovian approaches | Approximate the ARG as a Markov process along the genome | PSMC, MSMC, SMC++ |
| ARG inference | Reconstruct local trees and times for large samples | Relate, tsinfer and tsdate, ARGweaver |
| Machine learning | Train neural networks on simulated data | Deep learning for demography and selection |

#### Skyline Plots and Coalescent Population Size Inference

If the intervals between coalescent events are observed or estimated from a tree, the coalescent likelihood for a piecewise-constant population size gives estimates of $N(t)$. The **classic skyline plot** (Pybus et al. 2000) estimates one population size per coalescent interval, and the **Bayesian skyline plot** (Drummond et al. 2005) smooths the estimates by grouping intervals. In a pathogen genealogy with sampling through time (serial coalescent), the same framework estimates growth rates and the basic reproductive number [Inference: the relationship between coalescent effective size and epidemic prevalence depends on the transmission model and sampling].

Under a simple exponential growth model $N(t) = N_0e^{-gt}$ (time $t$ backward from the present, growth rate $g$), the coalescent rate with $k$ lineages is:

$$\binom{k}{2}\frac{1}{N(t)} = \binom{k}{2}\frac{e^{gt}}{N_0}$$

so the coalescence rate rises rapidly into the past, and most coalescences are packed near the root relative to a constant-size population. The reverse is true in time measured forward, where lineages remain separate for a long stretch near the present, producing long external branches.

### Software for Coalescent Simulation and Analysis

| Tool | Purpose | Notes |
| --- | --- | --- |
| ms / msms / msHOT | Classic coalescent simulators with demography; msms adds selection | Widely cited, command-line |
| msprime | Fast coalescent simulation with a Python API; outputs tree sequences | Supports demography, recombination maps, mutation models, and selective sweeps via structured coalescent |
| tskit | Analysis of tree sequences (statistics, tree access, SFS) | Pairs with msprime, SLiM, tsinfer |
| SLiM | Forward-in-time simulator with tree-sequence recording | Used for models with selection that are hard to simulate backward |
| discoal | Coalescent simulator with sweeps | Efficient for sweep scenarios |
| BEAST / BEAST 2 | Bayesian phylodynamic and coalescent inference | Includes coalescent and skyline priors |
| fastsimcoal2 | Demographic inference using the SFS | Composite likelihood with simulation |
| $\partial a\partial i$, moments | SFS-based demographic inference | Based on diffusion or moment equations rather than coalescent simulation |
| Relate, tsinfer/tsdate, ARGweaver | Genealogy inference | Large-sample ARG reconstruction |

Software options, defaults, and APIs change between releases, so consult each tool's current documentation.

#### Simulating a Coalescent Tree Sequence with msprime

```python
import msprime
import numpy as np

# Constant-size population, recombination and mutation
ts = msprime.sim_ancestry(
    samples=20,                 # 20 diploid individuals (40 sample genomes)
    population_size=10_000,
    sequence_length=1_000_000,
    recombination_rate=1e-8,
    random_seed=1,
)
ts = msprime.sim_mutations(ts, rate=1e-8, random_seed=1)

print("Number of local trees:", ts.num_trees)
print("Segregating sites:", ts.num_sites)
print("Diversity (pi):", ts.diversity())
print("Watterson theta:", ts.segregating_sites() / np.sum(1 / np.arange(1, ts.num_samples)))
print("Tajima's D:", ts.Tajimas_D())

# Expected values under the standard model:
theta_site = 4 * 10_000 * 1e-8
print("Expected per-bp theta:", theta_site)
```

**Output**

The values depend on the random seed and library version. The per-site diversity should be close to $4N_e\mu = 4\times10^4\times10^{-8} = 4\times10^{-4}$, and Tajima's $D$ should be near 0 on average across replicates. The number of local trees reflects the number of recombination breakpoints along the sequence.

#### Comparing Constant Size with a Bottleneck

```python
import msprime
import numpy as np

def tajimas_d_reps(demography, reps=200, n=20, L=100_000, seed=0):
    sims = msprime.sim_ancestry(
        samples={"pop": n}, demography=demography,
        sequence_length=L, recombination_rate=1e-8,
        num_replicates=reps, random_seed=seed,
    )
    out = []
    for ts in sims:
        mts = msprime.sim_mutations(ts, rate=1e-8)
        out.append(mts.Tajimas_D())
    return np.nanmean(out), np.nanstd(out)

const = msprime.Demography()
const.add_population(name="pop", initial_size=10_000)

expand = msprime.Demography()
expand.add_population(name="pop", initial_size=10_000, growth_rate=0.005)

for label, dem in [("constant", const), ("exponential growth", expand)]:
    m, s = tajimas_d_reps(dem)
    print(f"{label:<20} mean D = {m:+.3f}  sd = {s:.3f}")
```

**Output**

The constant-size scenario gives a mean Tajima's $D$ close to 0. The growth scenario gives a negative mean $D$, reflecting an excess of rare variants. Exact values depend on seeds, the size of the region, and parameter choices. In this call, `growth_rate` is the rate of growth backward in time: positive values mean the population was smaller in the past relative to the present, which corresponds to forward-time expansion.

### Assumptions and Limitations

The standard coalescent rests on assumptions that define its domain of validity:

1. **Neutrality:** no selection at or linked to the sites analysed (violated by sweeps, background selection, and balancing selection).
2. **Random mating and panmixia:** no population structure (violated in subdivided or spatially structured populations).
3. **Constant size:** or a size history that is explicitly modelled.
4. **Small sample relative to $N_e$:** so that coalescence events involve only two lineages at a time.
5. **Mutation model:** infinite sites assumes no recurrent mutation and no back mutation. Real data show recurrent mutation at hypermutable sites (for example, CpG sites), which can bias inference [Inference: the magnitude depends on the species, genomic context, and the divergence timescale].
6. **Single locus or independent loci:** multi-locus analyses require modelling or approximating recombination.
7. **Accurate data:** sequencing, genotyping, phasing, and alignment errors produce spurious singletons and spurious recombination signals.
8. **Weak identifiability:** many different demographic histories can generate similar summary statistics or SFS, so inferences rely on assumptions and priors.

**Key Points**

- The coalescent models genealogies backward in time. With $k$ lineages, the waiting time to the next coalescence is exponential with rate $\binom{k}{2}$ (in units of $2N_e$ generations).
- The expected time to the MRCA is $2(1 - 1/n)$ and is dominated by the last interval, when two lineages remain, so small samples capture most of the depth of the genealogy.
- Mutations are placed on branches as a Poisson process with intensity proportional to branch length, giving $E[S_n]=\theta a_n$ and $E[\xi_i]=\theta/i$.
- Different estimators of $\theta$ share the same expectation under the standard model, so their differences (Tajima's $D$, Fay and Wu's $H$) form neutrality tests, though the interpretation is shared between demography and selection.
- Demographic change rescales time through an intensity function; structure and migration are modelled with the structured coalescent.
- Recombination extends the genealogy to the ancestral recombination graph, with local trees along the genome.
- Selection is handled by structured-coalescent approximations for sweeps, rescaling for background selection, and the ancestral selection graph; multiple-merger coalescents cover skewed offspring distributions.
- Practical inference uses simulation (msprime, discoal, SLiM) and methods such as MCMC, composite likelihood, ABC, SMC-based approaches, and ARG inference.

**Conclusion**

Coalescent theory links the shape of genealogies to the evolutionary forces acting on a population. By reversing the viewpoint of classical population genetics, it turns questions about allele frequency change into questions about the waiting times and branching structure of ancestral lineages. The standard neutral coalescent supplies baseline expectations for diversity, the site frequency spectrum, and linkage disequilibrium. Extensions that add demography, structure, recombination, and selection make it the foundation for modern genome-scale inference, while its assumptions mark where the simple model fails and richer models are needed.

**Related Topics**

- Wright–Fisher and Moran models and genetic drift
- Effective population size and its estimators
- Site frequency spectrum and neutrality tests
- Linkage disequilibrium and selective sweeps
- Ancestral recombination graphs and tree sequences
- Sequentially Markovian coalescent methods (PSMC, MSMC, SMC++)
- Approximate Bayesian computation for demographic inference
- Phylodynamics and the coalescent in pathogen epidemiology
- Multiple-merger coalescents and sweepstakes reproduction
- Gene flow, population structure, and $F_{ST}$
- Forward-time simulation with SLiM and eco-evolutionary models