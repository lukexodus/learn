## Founder Effect and Bottlenecks


### Overview

The **founder effect** and the **population bottleneck** are two special cases of genetic drift in which allele frequencies are sampled through a sharp, temporary or permanent reduction in the number of breeding individuals. Both processes cause a population's gene pool to become an unrepresentative sample of the original population's genetic variation, with consequences for allelic richness, heterozygosity, the frequency of rare alleles (including deleterious ones), and divergence among populations.

- A **bottleneck** occurs when an existing population is drastically reduced in size for one or more generations, typically by a catastrophic event (disease, habitat loss, hunting, climate change) or by demographic collapse. The survivors carry only a subset of the original variation, and the population may subsequently recover in numbers without recovering the lost diversity.
- A **founder effect** occurs when a new population is established by a small number of individuals (the **founders**) drawn from a larger source population. The new population begins with a genetic sample that differs by chance from the source, and subsequent growth does not restore variation that was not present in the founders.

The two are mathematically similar (both involve sampling a limited number of gene copies), and a founder event is often treated as a bottleneck at the moment of colonization. The conceptual distinction is that a bottleneck concerns a **reduction of an existing population in place**, whereas a founder effect concerns **the origin of a new, spatially separate population**.

**Key Points**

- Both processes are special cases of genetic drift. They alter allele frequencies randomly, reduce genetic diversity, and increase differences among populations.
- Rare alleles are lost most readily, so **allelic richness** typically declines faster than **heterozygosity** during a bottleneck.
- The long-term effect depends on the **effective population size** across the whole bottleneck, which is dominated by the **smallest** size (harmonic mean), not the recovery size.
- Reduced diversity and increased homozygosity can raise the expression of recessive deleterious alleles (**inbreeding depression**) and reduce adaptive potential.
- Some deleterious alleles may rise to high frequency by chance, while others may be purged if selection acts on newly exposed homozygotes. The net result is system-specific.
- Loss of variation is not repaired quickly by mutation, since mutation supplies new variation slowly relative to the timescale of demographic recovery.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Genetic drift** | Random change in allele frequencies due to sampling in a finite population |
| **Population bottleneck** | A sharp reduction in population size followed by recovery (or continued small size) |
| **Founder effect** | Reduced genetic variation and altered allele frequencies resulting from the establishment of a population by a small number of individuals |
| **Founder** | An individual that contributes genes to a newly established population |
| **Serial founder effect** | A succession of founder events as a species expands across space, each step sampling from the previous one |
| **Effective population size ($N_e$)** | Size of an idealized population showing the same rate of drift as the real one |
| **Allelic richness** | Number of distinct alleles at a locus, often standardized to sample size |
| **Heterozygosity ($H$)** | Probability that two randomly drawn alleles differ (expected) or fraction of heterozygous individuals (observed) |
| **Inbreeding coefficient ($F$)** | Probability that two alleles at a locus in an individual are identical by descent |
| **Inbreeding depression** | Reduced fitness of inbred offspring due to expression of recessive deleterious alleles or loss of heterozygote advantage |
| **Genetic load** | Reduction in mean fitness relative to an optimal genotype, caused by deleterious variation |
| **Purging** | Reduction in the frequency of deleterious recessive alleles as selection acts on homozygotes exposed by inbreeding |
| **Genetic rescue** | Increase in population fitness following immigration of individuals from another population |
| **Bottleneck test** | A statistical procedure to detect a recent decline in $N_e$ from genetic data |
| **Identity by descent (IBD)** | Two alleles that are copies of a single ancestral allele |
| **Runs of homozygosity (ROH)** | Long stretches of homozygous genotypes in a genome, indicating recent inbreeding or small population size |
| **Extinction vortex** | A positive feedback loop in which small size, inbreeding, and demographic stochasticity drive further decline |

### Mathematical Framework

#### Sampling Gene Copies Through a Bottleneck

Consider a diploid population passing through a bottleneck of $n$ breeding individuals in a single generation, so that the next generation's gene pool is a random sample of $2n$ gene copies from the parental gene pool (idealized Wright-Fisher sampling).

**Probability that an allele of frequency $p$ persists:**

$$P_{\text{survive}} = 1 - (1 - p)^{2n}$$

For a rare allele ($p$ small) and small $n$, this is approximately $2np$, so alleles with $p < \dfrac{1}{2n}$ are more likely than not to be lost.

**Expected number of alleles retained** at a locus with $k$ alleles of frequencies $p_1, \dots, p_k$:

$$E[\text{alleles retained}] = \sum_{i=1}^{k} \left[1 - (1 - p_i)^{2n}\right]$$

**Example**

A locus has six alleles with frequencies 0.50, 0.25, 0.15, 0.06, 0.03, 0.01. A bottleneck leaves $n = 5$ breeding individuals (so $2n = 10$ gene copies).

| Allele | $p_i$ | $P_{\text{survive}} = 1-(1-p_i)^{10}$ |
| --- | --- | --- |
| 1 | 0.50 | 0.9990 |
| 2 | 0.25 | 0.9437 |
| 3 | 0.15 | 0.8031 |
| 4 | 0.06 | 0.4614 |
| 5 | 0.03 | 0.2626 |
| 6 | 0.01 | 0.0956 |

Expected alleles retained: $0.9990 + 0.9437 + 0.8031 + 0.4614 + 0.2626 + 0.0956 \approx 3.56$

**Output**

Starting with six alleles, about 3.6 are expected to remain. Common alleles nearly always persist, whereas the two rarest are usually lost. This calculation treats the alleles as sampled independently with replacement and ignores that the number of retained alleles cannot exceed $2n$.

```python
import numpy as np

def allele_survival(freqs, n_breeders):
    freqs = np.asarray(freqs, dtype=float)
    return 1 - (1 - freqs) ** (2 * n_breeders)

freqs = [0.50, 0.25, 0.15, 0.06, 0.03, 0.01]
surv = allele_survival(freqs, n_breeders=5)
for p, s in zip(freqs, surv):
    print(f"p = {p:.2f}  ->  P(survive) = {s:.3f}")
print(f"Expected alleles retained: {surv.sum():.2f}")
```

#### Heterozygosity Loss Through a Bottleneck

For a single generation at size $N_b$ (effective bottleneck size), the expected heterozygosity is reduced by the factor:

$$H_1 = H_0\left(1 - \frac{1}{2N_b}\right)$$

For a bottleneck lasting $t$ generations at constant $N_b$:

$$H_t = H_0\left(1 - \frac{1}{2N_b}\right)^t \approx H_0\, e^{-t/(2N_b)}$$

Because heterozygosity is a function of the **inverse** of size, a brief crash to very small size can cause larger losses than a prolonged reduction to moderate size.

**Fraction of heterozygosity retained** through a bottleneck of $t$ generations at effective size $N_b$:

$$\frac{H_t}{H_0} = \exp\left(-\frac{t}{2N_b}\right)$$

**Example**

A population passes through a bottleneck of $N_b = 10$ for $t = 3$ generations.

$$\frac{H_3}{H_0} = \left(1 - \frac{1}{20}\right)^{3} = 0.95^3 = 0.857$$

**Output**

About 14% of heterozygosity is lost. The same three generations at $N_b = 2$ would retain only $0.75^3 \approx 0.42$, illustrating the disproportionate effect of extremely small sizes.

#### Long-Term Effective Size Across Fluctuating Population Sizes

For a population whose size changes across $T$ generations with sizes $N_1, N_2, \dots, N_T$, the long-term effective size is the **harmonic mean**:

$$N_e = \frac{T}{\sum_{i=1}^{T} \dfrac{1}{N_i}}$$

The harmonic mean is dominated by the smallest values, so a single generation at very small size lowers $N_e$ dramatically even if the population is large in all other generations.

**Example**

A population of 10,000 individuals crashes to 50 for two generations and then recovers over three generations (500, 5,000, 10,000). Sizes across the eight-generation window: 10,000; 50; 50; 500; 5,000; 10,000; 10,000; 10,000.

$$\sum \frac{1}{N_i} = 0.0001 + 0.02 + 0.02 + 0.002 + 0.0002 + 0.0001 + 0.0001 + 0.0001 = 0.0426$$



$$N_e = \frac{8}{0.0426} \approx 188$$

**Output**

The effective size over this window is about 188, much smaller than the arithmetic mean of about 4,514, showing that the brief crash dominates long-term drift.

```python
import numpy as np

sizes = np.array([10000, 50, 50, 500, 5000, 10000, 10000, 10000], dtype=float)
ne_harmonic = len(sizes) / np.sum(1.0 / sizes)
print(f"Arithmetic mean: {sizes.mean():.0f}")
print(f"Harmonic mean (Ne): {ne_harmonic:.0f}")
```

#### Founder Effect: Sampling From a Source Population

When $n_f$ diploid founders colonize a new area, the founding gene pool is a sample of $2n_f$ gene copies from the source.

**Expected heterozygosity of the founding population** (relative to the source, assuming random sampling of gene copies):

$$E[H_{\text{founder}}] = H_{\text{source}}\left(1 - \frac{1}{2n_f}\right)$$

**Variance in allele frequency among founding populations** (independent founder events from the same source at frequency $p$):

$$\text{Var}(p_{\text{founder}}) = \frac{p(1-p)}{2n_f}$$

**Example**

A source population has an allele at $p = 0.02$. Consider many independent colonization events, each started by $n_f = 10$ diploid founders ($2n_f = 20$ gene copies).

- Probability the allele is absent from a colony: $(1 - 0.02)^{20} = 0.98^{20} \approx 0.667$
- Probability of at least one copy: $0.333$
- Among colonies that carry it, the allele frequency is at least $\dfrac{1}{20} = 0.05$, more than double the source frequency.
- Expected frequency across all colonies remains 0.02 (sampling is unbiased), so some colonies have an elevated frequency and about two-thirds have none.

**Output**

Founder events create among-colony variance around an unchanged mean. This is how a rare allele in a source population can be at high frequency in a descendant population, or absent altogether.

#### Rate of Approach to Homozygosity and Inbreeding

After $t$ generations at effective size $N_e$, the inbreeding coefficient relative to the initial population is:

$$F_t = 1 - \left(1 - \frac{1}{2N_e}\right)^t$$

The **rate of inbreeding per generation** is $\Delta F = \dfrac{1}{2N_e}$. Conservation genetics commonly targets $\Delta F$ below 1% per generation (corresponding to $N_e \geq 50$) to limit short-term inbreeding depression, and larger $N_e$ for longer-term retention of adaptive potential (see the "50/500" heuristics and their revisions). [Inference] These are heuristic thresholds, and appropriate values depend on the species and management goals.

#### Effect on Genetic Variance and Allelic Diversity

Two distinct summaries respond differently to bottlenecks.

| Measure | Sensitivity to bottleneck | Reason |
| --- | --- | --- |
| **Allelic richness (number of alleles)** | Drops quickly, especially for rare alleles | Rare alleles are lost with high probability when few gene copies are sampled |
| **Expected heterozygosity ($H_e$)** | Drops more slowly | Common alleles dominate $H_e$, and they persist |
| **Observed heterozygosity ($H_o$)** | Tracks $H_e$, but can differ due to inbreeding | Affected by mating system and pedigree |

This difference is the basis of the **heterozygosity excess** bottleneck test (Cornuet and Luikart, 1996): in a recently bottlenecked population, allelic richness declines faster than heterozygosity, so the observed $H_e$ exceeds the value expected from the observed number of alleles under mutation-drift equilibrium. The test has limited power for older bottlenecks, since the signal decays as the population re-equilibrates.

### Founder Effect in Detail

#### Mechanisms and Predictions

1. **Sampling of alleles:** The founding group carries a random subset of the source's variation.
2. **Altered frequencies:** Alleles present in founders can be at very different frequencies than in the source.
3. **Reduced diversity:** Heterozygosity, allelic richness, and haplotype diversity typically decline.
4. **Linkage disequilibrium:** Founding events generate LD because the sample contains a small number of haplotypes, and LD persists for many generations depending on recombination distance. This property is exploited for gene mapping in founder populations.
5. **Rapid divergence among colonies:** Independent founder events from the same source produce different allele frequencies among daughter populations.

#### Serial Founder Effects and Human Range Expansion

Human populations show a decline in genetic diversity with increasing distance from East Africa, consistent with a series of founder events during the out-of-Africa expansion. Heterozygosity at microsatellite and SNP loci declines roughly linearly with geographic (path) distance from Africa, and this pattern is generally interpreted as the signature of serial founder effects, although alternative models with gene flow and admixture also contribute. [Inference] The strength of the linear relationship and the relative contributions of drift, admixture, and other processes differ among studies.

**Model:** If heterozygosity at distance $d$ from the origin is $H(d)$, and each colonization step sampling reduces variation by a factor $(1 - \tfrac{1}{2n_f})$, then after $k$ steps:

$$H_k = H_0 \left(1 - \frac{1}{2n_f}\right)^k$$

**Example**

Suppose each step is founded by $n_f = 100$ individuals. After 20 successive founder steps:

$$H_{20} = H_0 \times 0.9975^{20} \approx 0.951\,H_0$$

**Output**

Even with 100 founders per step, about 5% of diversity is lost after 20 steps. With $n_f = 20$, the same 20 steps yield $0.9750^{20} \approx 0.603$, a 40% loss, showing that founder group size strongly governs cumulative loss.

#### Human Founder Populations and Disease Alleles

Founder events explain elevated frequencies of specific recessive disease alleles in some isolated human populations.

| Population | Condition (illustrative) | Notes |
| --- | --- | --- |
| Old Order Amish (Lancaster County, PA) | Ellis-van Creveld syndrome | Traced to a single founding couple who arrived in the 18th century, commonly cited in genetics texts |
| Finnish population | "Finnish disease heritage" (a set of rare recessive disorders enriched in Finland) | Attributed to founder events and subsequent isolation; other conditions are rarer than in other European populations |
| Ashkenazi Jewish population | Tay-Sachs disease and several other recessive conditions | Attributed to bottlenecks and founder effects, although [Inference] selective explanations (heterozygote advantage) have also been proposed and remain debated |
| French Canadian (Quebec, Saguenay-Lac-Saint-Jean) | Several recessive disorders | Regional founder effects |
| Afrikaner population | Variegate porphyria | Attributed to a founder carrying the mutation |
| Pingelap atoll (Micronesia) | Achromatopsia | Elevated frequency after a typhoon bottleneck in the 18th century, following the survival of a small number of individuals |

**Example: Pingelap achromatopsia.** A typhoon in the 1770s reportedly reduced the population of Pingelap to about 20 survivors, one of whom (a ruler) carried a recessive allele for a form of complete colorblindness (achromatopsia). Subsequent generations, descended from this small group, show a much higher frequency of the condition than in other populations. This is a classic textbook case that combines a bottleneck with a founder effect and possibly a reproductive advantage of the carrier. Details of the history are based on oral tradition and reconstructed accounts.

#### Founder Effects in Nature and Biological Invasions

- **Island colonizers:** Island populations often show reduced diversity compared with mainland sources. Examples include many island birds and lizards.
- **Invasive species:** Successful invaders sometimes show reduced diversity due to founder effects, yet still establish and expand, a situation known as the **genetic paradox of invasion**. Multiple introductions, admixture among sources, and rapid adaptation from limited variation are proposed resolutions.
- **Laboratory and captive populations:** Colonies started from few individuals show loss of variation over generations unless managed.

**Example: Common myna and other invasive birds** have been documented with reduced diversity in introduced ranges relative to native ranges in several studies. [Inference] The degree varies among species and introduction histories.

### Bottleneck Effects in Detail

#### Causes

| Cause | Examples |
| --- | --- |
| **Overharvest and hunting** | Northern elephant seal, American bison, passenger pigeon (extinct) |
| **Habitat loss and fragmentation** | Many endangered species with fragmented ranges |
| **Disease outbreaks** | Tasmanian devil facial tumor disease, epidemics in wildlife |
| **Climate or environmental change** | Ice-age bottlenecks in many temperate species |
| **Natural catastrophes** | Volcanic eruptions, storms, wildfires |
| **Demographic collapse in human history** | Proposed ancient bottlenecks in early modern human populations |

#### Documented Examples

**Northern elephant seal (*Mirounga angustirostris*).** Commercial hunting in the 19th century reduced the species to a very small number of animals (often cited as roughly 20 to 100, with estimates varying by source). The population has since recovered to well over 100,000, but genetic surveys show very low variation at many loci compared with the southern elephant seal, which experienced a less severe reduction. This is a classic example of a severe bottleneck followed by demographic recovery without genetic recovery.

**Cheetah (*Acinonyx jubatus*).** Low genetic diversity, including acceptance of skin grafts between unrelated individuals in early studies, has been interpreted as evidence of historical bottlenecks, possibly at the end of the Pleistocene and more recently. Interpretations of timing and severity are debated, and some later studies emphasize that the species remains viable despite low diversity.

**Greater prairie chicken (Illinois).** Habitat loss reduced the Illinois population from millions of birds in the 19th century to fewer than 50 by the 1990s. Egg hatching rates declined, coinciding with loss of genetic diversity measured in comparison with museum specimens. Translocation of birds from other states in the 1990s increased hatching rates and population size, a widely cited case of **genetic rescue**.

**Florida panther (*Puma concolor coryi*).** Reduced to roughly 20 to 30 individuals by the 1990s, the population showed signs of inbreeding depression, including kinked tails, cardiac defects, and low sperm quality. Introduction of pumas from Texas in 1995 was followed by increased genetic variation, improved survival, and population growth, although interpretation of the causal role of genetic rescue versus habitat and demographic factors has been discussed.

**Isle Royale wolves.** An isolated wolf population started from a small number of founders, experienced inbreeding, and declined, with immigration events changing trajectories. It is a much-studied natural experiment. In 2018 and later, managers introduced new wolves to counter inbreeding and low numbers, with follow-up monitoring.

**Tasmanian devil.** Devil populations have low diversity at immune-related loci, which may contribute to susceptibility to devil facial tumor disease. [Inference] The relative role of low diversity versus other factors in the spread of the disease is still under investigation.

**Human evolutionary history.** Genomic analyses of modern humans (for example, using pairwise sequentially Markovian coalescent methods) suggest a substantial reduction in effective size in non-African populations associated with the out-of-Africa migration. Some analyses have also proposed a severe bottleneck in the ancestral human lineage in the Middle Pleistocene. [Inference] The size, timing, and even the reality of some proposed bottlenecks remain debated, since inference from genetic data depends on model assumptions and mutation rates.

#### Genetic Consequences of Bottlenecks

1. **Reduced allelic richness and heterozygosity.**
2. **Shift in allele frequency spectrum:** After a bottleneck, the site frequency spectrum shows a deficit of rare alleles and an excess of intermediate-frequency alleles, reflected in a positive Tajima's $D$ shortly after the event. As the population recovers and new mutations accumulate, the spectrum gradually returns toward equilibrium, with a transient pattern of excess rare variants (negative $D$) following expansion.
3. **Increased inbreeding and identity by descent:** Longer runs of homozygosity appear in genomes of individuals from recently bottlenecked populations.
4. **Increased LD:** Especially between loci at short genetic distances.
5. **Changes in genetic load:** Composition of load shifts (see the section on deleterious variation below).
6. **Reduced adaptive potential:** Less standing variation available for selection to act on when the environment changes.

### Deleterious Variation Through Bottlenecks and Founder Events

The effect of a bottleneck on deleterious alleles is not uniform.

| Process | Effect | Comment |
| --- | --- | --- |
| **Drift increases fixation of mildly deleterious alleles** | Increases realized (fixed) load | When $\lvert N_e s \rvert$ falls below about 1, selection cannot efficiently remove mildly deleterious alleles |
| **Loss of rare alleles** | Reduces total number of segregating deleterious alleles | Many deleterious alleles are rare, so they are lost by chance |
| **Increased homozygosity** | Increases expression of recessive deleterious alleles (realized load) | Inbreeding converts hidden (masked) load into expressed load |
| **Purging** | Selection removes strongly deleterious recessive alleles when exposed in homozygotes | Efficacy depends on the strength of selection, bottleneck duration, and dominance; often partial |
| **Random increase in frequency of individual deleterious alleles** | Some rise to high frequency | Explains high frequency of specific diseases in founder populations |

The distinction between **masked load** (deleterious alleles hidden in heterozygotes, not reducing fitness now) and **realized load** (expressed in homozygotes) is central. A bottleneck can reduce the masked load through loss of rare alleles while increasing the realized load through inbreeding, with the net fitness effect depending on the balance.

**Empirical evidence is mixed.** Some studies find evidence of purging of highly deleterious mutations in small populations (e.g., in certain island or bottlenecked mammals), while others find an increase in load of mildly deleterious variants (e.g., comparisons between humans of non-African and African ancestry suggesting increased frequency of some deleterious alleles in populations that went through the out-of-Africa bottleneck, though the interpretation of this pattern is debated). [Inference] The net effect on fitness varies across species and studies, and conclusions depend on how load is measured and on demographic history.

**Quantitative illustration: inbreeding depression from drift**

If a locus has a recessive deleterious allele with frequency $q$ and selection coefficient $s$ against homozygotes, the expected fitness reduction attributable to that locus in a population with inbreeding coefficient $F$ is approximately:

$$\Delta w \approx s\,\left(q^2 + F\,pq\right)$$

The term $F\,pq$ represents the increase in homozygosity due to inbreeding. For a lethal recessive ($s = 1$) at $q = 0.05$: at $F = 0$, $\Delta w = 0.0025$; at $F = 0.25$, $\Delta w = 0.0025 + 0.25 \times 0.95 \times 0.05 = 0.0025 + 0.0119 \approx 0.0144$, roughly a sixfold increase at this single locus.

### Detecting Bottlenecks and Founder Effects from Data

| Method | Principle | Limitations |
| --- | --- | --- |
| **Heterozygosity excess test** | After a bottleneck, allelic richness falls faster than heterozygosity | Detects recent bottlenecks only; sensitive to mutation model assumptions |
| **Mode-shift test** | Rare alleles are lost, shifting the allele frequency distribution away from an L-shape | Qualitative; limited power |
| **M-ratio (Garza-Williamson)** | Ratio of number of alleles to range in allele size at microsatellites; declines after a bottleneck | Depends on the mutation model |
| **Tajima's $D$ and site frequency spectrum** | Bottlenecks produce a deficit of rare variants and positive $D$ | Not specific: selection and structure produce similar signals |
| **Temporal sampling (change in allele frequency)** | Compare samples across generations to estimate $N_e$ | Needs historical or museum samples |
| **Linkage disequilibrium methods** | Estimate contemporary $N_e$ from LD among unlinked loci | Sensitive to sample size and population structure |
| **Runs of homozygosity (ROH)** | Long ROH indicate recent inbreeding or small $N_e$ | Requires dense genomic data and phasing or high-quality genotypes |
| **Coalescent-based demographic inference (e.g., PSMC, MSMC, $\partial a\partial i$, fastsimcoal2, SMC++)** | Fit demographic models to sequence data | Sensitive to mutation rate, generation time, and model choice; confidence intervals can be wide |
| **Ancient or historical DNA** | Directly compare pre- and post-bottleneck variation | Sample availability and DNA quality |

**Example: Heterozygosity excess logic.** In a population at mutation-drift equilibrium, heterozygosity $H_{eq}$ corresponds to the observed number of alleles $k$. After a bottleneck, $k$ has fallen but heterozygosity has fallen less, so $H_e > H_{eq}(k)$ at many loci. A one-tailed Wilcoxon signed-rank test across loci evaluates whether the excess is significant.

### Simulation: Bottleneck and Founder Dynamics

```python
import numpy as np

rng = np.random.default_rng(42)

def simulate_bottleneck(N_pre, N_bottle, N_post, t_bottle, t_recover, t_pre, k_alleles=10, replicates=200):
    """
    Track allele count and expected heterozygosity through a bottleneck.
    Alleles start at equal frequency; pure drift (Wright-Fisher multinomial sampling).
    Population size schedule: N_pre for t_pre gens, N_bottle for t_bottle gens,
    then N_post for t_recover gens.
    """
    schedule = [N_pre] * t_pre + [N_bottle] * t_bottle + [N_post] * t_recover
    n_alleles_out = np.zeros((replicates, len(schedule) + 1))
    het_out = np.zeros((replicates, len(schedule) + 1))
    for r in range(replicates):
        p = np.full(k_alleles, 1.0 / k_alleles)
        n_alleles_out[r, 0] = np.sum(p > 0)
        het_out[r, 0] = 1 - np.sum(p**2)
        for g, N in enumerate(schedule, start=1):
            counts = rng.multinomial(2 * N, p)
            p = counts / (2 * N)
            n_alleles_out[r, g] = np.sum(p > 0)
            het_out[r, g] = 1 - np.sum(p**2)
    return n_alleles_out.mean(axis=0), het_out.mean(axis=0), len(schedule)

k = 10
n_alleles, het, total = simulate_bottleneck(
    N_pre=5000, N_bottle=10, N_post=5000, t_bottle=3, t_recover=20, t_pre=2, k_alleles=k
)
H0 = 1 - k * (1.0 / k) ** 2
for g in (0, 2, 5, 10, 25):
    print(f"gen {g:>2}: mean alleles = {n_alleles[g]:.2f}, mean H = {het[g]:.3f} ({het[g]/H0:.2f} of initial)")
```

**Output**

Results depend on the seed, but the typical pattern is that the number of alleles drops sharply during the three generations at $N = 10$ (often losing several of the ten alleles), whereas expected heterozygosity declines more modestly. After the population returns to 5,000, neither recovers, since no mutation is included in the model. This demonstrates demographic recovery without genetic recovery.

**Founder effect simulation**

```python
import numpy as np

rng = np.random.default_rng(7)

source_freqs = np.array([0.55, 0.25, 0.10, 0.05, 0.03, 0.02])
H_source = 1 - np.sum(source_freqs**2)

def found_colony(source_freqs, n_founders):
    counts = rng.multinomial(2 * n_founders, source_freqs)
    return counts / counts.sum()

for n_f in (2, 5, 10, 50):
    results = [found_colony(source_freqs, n_f) for _ in range(2000)]
    H_mean = np.mean([1 - np.sum(p**2) for p in results])
    k_mean = np.mean([np.sum(p > 0) for p in results])
    print(f"n_founders={n_f:>3}: mean alleles={k_mean:.2f}, mean H={H_mean:.3f} (source H={H_source:.3f})")
```

**Output**

Mean allele number and heterozygosity increase with founder number and approach the source values. The expected heterozygosity of the sample is approximately $H_{source}\,(1 - \tfrac{1}{2n_f})$, matching the analytical expectation, and larger founder groups retain more rare alleles.

### Illustrations

```mermaid
flowchart TD
    A[Large source population with high diversity] --> B{Demographic event}
    B -->|Existing population crashes| C[Bottleneck: few survivors]
    B -->|Few individuals colonize new area| D[Founder event: small founding group]
    C --> E[Random sample of alleles retained]
    D --> E
    E --> F[Loss of rare alleles, lower heterozygosity]
    E --> G[Altered allele frequencies vs source]
    F --> H[Population grows or persists]
    G --> H
    H --> I[Increased homozygosity and inbreeding]
    H --> J[Elevated frequency of some deleterious alleles]
    H --> K[Reduced adaptive potential]
    I --> L[Possible inbreeding depression]
    L --> M{Intervention or gene flow?}
    M -->|Yes| N[Genetic rescue: diversity and fitness recover]
    M -->|No| O[Persistent low diversity or extinction vortex]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif">
<title>Bottleneck and Founder Effect (svg_diagram)</title>
<rect width="640" height="340" fill="#fbfcff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Bottleneck and Founder Effect (svg_diagram)</text>

<text x="150" y="56" text-anchor="middle" font-size="13" font-weight="bold">Bottleneck</text>
<rect x="40" y="70" width="220" height="60" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="70" cy="90" r="6" fill="#1565c0" /><circle cx="100" cy="105" r="6" fill="#c62828" />
<circle cx="130" cy="88" r="6" fill="#2e7d32" /><circle cx="160" cy="108" r="6" fill="#f9a825" />
<circle cx="190" cy="90" r="6" fill="#6a1b9a" /><circle cx="220" cy="106" r="6" fill="#00838f" />
<text x="150" y="150" text-anchor="middle" font-size="11">Original: many alleles</text>
<line x1="150" y1="158" x2="150" y2="178" stroke="#333" stroke-width="2" />
<polygon points="150,182 144,172 156,172" fill="#333" />
<rect x="120" y="186" width="60" height="30" rx="6" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<circle cx="140" cy="201" r="6" fill="#1565c0" /><circle cx="160" cy="201" r="6" fill="#2e7d32" />
<text x="150" y="236" text-anchor="middle" font-size="11">Few survivors: alleles lost</text>
<line x1="150" y1="244" x2="150" y2="264" stroke="#333" stroke-width="2" />
<polygon points="150,268 144,258 156,258" fill="#333" />
<rect x="40" y="272" width="220" height="40" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<circle cx="90" cy="292" r="6" fill="#1565c0" /><circle cx="120" cy="292" r="6" fill="#2e7d32" />
<circle cx="150" cy="292" r="6" fill="#1565c0" /><circle cx="180" cy="292" r="6" fill="#2e7d32" /><circle cx="210" cy="292" r="6" fill="#1565c0" />

<text x="490" y="56" text-anchor="middle" font-size="13" font-weight="bold">Founder effect</text>
<rect x="380" y="70" width="220" height="60" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="410" cy="90" r="6" fill="#1565c0" /><circle cx="440" cy="105" r="6" fill="#c62828" />
<circle cx="470" cy="88" r="6" fill="#2e7d32" /><circle cx="500" cy="108" r="6" fill="#f9a825" />
<circle cx="530" cy="90" r="6" fill="#6a1b9a" /><circle cx="560" cy="106" r="6" fill="#00838f" />
<text x="490" y="150" text-anchor="middle" font-size="11">Source population</text>
<line x1="490" y1="158" x2="490" y2="178" stroke="#333" stroke-width="2" />
<polygon points="490,182 484,172 496,172" fill="#333" />
<rect x="460" y="186" width="60" height="30" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<circle cx="480" cy="201" r="6" fill="#c62828" /><circle cx="500" cy="201" r="6" fill="#f9a825" />
<text x="490" y="236" text-anchor="middle" font-size="11">Few colonists: a different sample</text>
<line x1="490" y1="244" x2="490" y2="264" stroke="#333" stroke-width="2" />
<polygon points="490,268 484,258 496,258" fill="#333" />
<rect x="380" y="272" width="220" height="40" rx="8" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<circle cx="430" cy="292" r="6" fill="#c62828" /><circle cx="460" cy="292" r="6" fill="#f9a825" />
<circle cx="490" cy="292" r="6" fill="#c62828" /><circle cx="520" cy="292" r="6" fill="#f9a825" /><circle cx="550" cy="292" r="6" fill="#c62828" />
</svg>

### Management and Conservation Implications

#### Assessment

- Estimate contemporary $N_e$ and the rate of inbreeding $\Delta F = 1/(2N_e)$.
- Compare diversity with reference populations or historical samples.
- Screen for inbreeding depression through fitness traits (survival, fertility, hatchability, disease susceptibility).
- Estimate the genome-wide burden of deleterious variation where genomic data are available.

#### Interventions

| Strategy | Rationale | Considerations |
| --- | --- | --- |
| **Increase population size and connectivity** | Raises $N_e$, reduces drift, restores gene flow | Habitat availability and threats must be addressed first |
| **Equalize family size and sex ratio in managed populations** | Increases $N_e$ toward the census size | Requires pedigree management; feasible in captive programs |
| **Genetic rescue (translocation of unrelated individuals)** | Introduces new alleles, masks recessive deleterious alleles, and can increase fitness rapidly | Risks include outbreeding depression and disruption of local adaptation; guidelines suggest assessing divergence and adaptation before translocation |
| **Minimize mean kinship breeding in captivity** | Preserves founder genomes and reduces loss of diversity | Requires accurate pedigrees or genomic relatedness estimates |
| **Cryopreservation of gametes or tissue** | Preserves diversity for future use | Technical and logistical constraints |
| **Genomic monitoring** | Tracks diversity, ROH, and load over time | Cost and analytical expertise |

[Inference] Best practices for genetic rescue continue to evolve, and decisions should consider species biology, degree of population divergence, and evidence of adaptation.

### Worked Example: Complete Analysis of a Captive Founder Population

**Scenario:** A captive breeding program is founded with 4 males and 6 females taken from a wild population with expected heterozygosity $H_0 = 0.65$ and a locus with allele frequencies 0.60, 0.25, 0.10, 0.05. The population is expanded rapidly to 200 animals in three generations and then maintained at 200.

**Step 1: Founder effective size**

$$N_e = \frac{4 N_m N_f}{N_m + N_f} = \frac{4 \times 4 \times 6}{10} = 9.6$$

**Step 2: Founder gene copies and expected heterozygosity retained from founding alone**

The founders provide $2 \times 10 = 20$ gene copies (the sampling used above is for the diploid count of founders, though the effective number of founder genomes is reduced by unequal sex ratio):

$$H_{\text{founder}} \approx H_0\left(1 - \frac{1}{2N_e}\right) = 0.65 \times \left(1 - \frac{1}{19.2}\right) = 0.65 \times 0.948 \approx 0.616$$

**Step 3: Probability that each allele at the example locus is retained** (using $2N_e = 19.2$ effective gene copies as an approximation):

| Allele | $p$ | $P_{\text{retain}} = 1-(1-p)^{19.2}$ |
| --- | --- | --- |
| 1 | 0.60 | approx. 1.000 |
| 2 | 0.25 | 0.997 |
| 3 | 0.10 | 0.867 |
| 4 | 0.05 | 0.627 |

Expected alleles retained: about $3.49$ of 4.

**Step 4: Heterozygosity after the expansion phase and long-term maintenance**

During three generations of expansion from 10 to 200, the harmonic-mean-based effective size is roughly determined by the small early sizes. Suppose the sizes across the three generations are 10, 40, 200: $N_e \approx \dfrac{3}{1/10 + 1/40 + 1/200} = \dfrac{3}{0.13} \approx 23$.

$$\frac{H_3}{H_{\text{founder}}} \approx \left(1 - \frac{1}{2 \times 23}\right)^3 \approx 0.936$$

so heterozygosity is $0.616 \times 0.936 \approx 0.577$, about 89% of the wild value. Thereafter, maintenance at $N_e = 200$ (assuming equalized sex ratio and family sizes) loses about $\dfrac{1}{400} = 0.25\%$ per generation.

**Step 5: Inbreeding coefficient**

$F_{\text{after expansion}} \approx 1 - 0.89 \approx 0.11$ relative to the wild population.

**Output**

The captive population retains roughly 89% of the wild heterozygosity and most common alleles, but rare alleles at frequencies below about 5% are at substantial risk of loss. Managers can slow further loss with pedigree-based mate selection, and introducing additional wild founders would reintroduce lost alleles. Numbers here are illustrative approximations that combine simplified models, and real programs use pedigree analysis and simulation.

```python
import numpy as np

Nm, Nf = 4, 6
Ne_founder = 4 * Nm * Nf / (Nm + Nf)
H0 = 0.65
H_founder = H0 * (1 - 1 / (2 * Ne_founder))

sizes = np.array([10, 40, 200], dtype=float)
Ne_expand = len(sizes) / np.sum(1 / sizes)
H_after = H_founder * (1 - 1 / (2 * Ne_expand)) ** len(sizes)

freqs = np.array([0.60, 0.25, 0.10, 0.05])
retain = 1 - (1 - freqs) ** (2 * Ne_founder)

print(f"Founder Ne = {Ne_founder:.1f}, H_founder = {H_founder:.3f}")
print(f"Expansion Ne = {Ne_expand:.1f}, H_after expansion = {H_after:.3f} ({H_after/H0:.2%} of wild)")
print("Allele retention probabilities:", np.round(retain, 3), "-> expected alleles:", round(retain.sum(), 2))
```

### Common Misconceptions

- **Misconception:** "Once a population recovers in numbers, its genetic diversity recovers as well."

  **Clarification:** Demographic recovery does not restore lost alleles. Diversity is regained slowly through mutation and gene flow, so genetic signatures of a bottleneck can persist for thousands of generations.
- **Misconception:** "A bottleneck or founder event always causes immediate inbreeding depression or extinction."

  **Clarification:** Outcomes vary. Some bottlenecked populations persist and grow with low diversity, possibly because of purging of strongly deleterious alleles, but risk of reduced adaptive potential and inbreeding depression is elevated.
- **Misconception:** "The founder effect and genetic drift are different processes."

  **Clarification:** The founder effect and bottleneck effect are special cases of genetic drift arising from sampling at a small population size.
- **Misconception:** "Founder effects always produce harmful outcomes."

  **Clarification:** Founder effects are random. They can raise the frequency of deleterious alleles, but they can also lower it, and can contribute to divergence and speciation in some models.
- **Misconception:** "Population size at recovery determines the effect of a bottleneck."

  **Clarification:** The long-term effective size is the harmonic mean over time, which is dominated by the smallest size, so the depth and duration of the bottleneck matter more than the recovery size.
- **Misconception:** "All rare alleles are lost during a bottleneck."

  **Clarification:** Loss is probabilistic. Some rare alleles survive and may rise in frequency by chance, which is why some founder populations have unusually high frequencies of particular rare alleles.
- **Misconception:** "Low genetic diversity means a species is doomed."

  **Clarification:** Low diversity increases risk but does not by itself determine extinction. Ecological factors, demographic health, and the genetic load composition all influence viability, and some species persist for long periods with low diversity.

### Limitations and Caveats

- Models such as Wright-Fisher sampling and the harmonic mean formula are idealizations and assume random mating, no selection, and no migration. Real bottlenecks involve non-random survival, age structure, and spatial structure.
- Historical population sizes for named bottleneck examples (e.g., elephant seals, Florida panthers, Pingelap survivors) come from varied sources and estimates differ, so figures should be verified against primary literature.
- Interpretations of the causes of high disease allele frequency in founder populations (drift versus selection) are not settled for several conditions.
- Bottleneck tests have limited power and depend on the mutation model, marker type, sample size, and time since the event. Coalescent inference of demographic history depends on mutation rate and generation time assumptions and can carry wide uncertainty.
- The relationship between bottlenecks and deleterious load is complex and inconsistent across studies. Conclusions depend on the definition of load and the demographic history.
- Genetic rescue can be effective, but consequences such as outbreeding depression are possible, so case-specific assessment is required.
- Simulation results depend on parameters, seeds, and model assumptions, and outputs may vary between implementations.

### Study Summary Table

| Concept | Formula or Statement | Notes |
| --- | --- | --- |
| Allele survival through bottleneck | $1 - (1-p)^{2n}$ | Rare alleles lost first |
| Heterozygosity after $t$ generations at size $N_b$ | $H_t = H_0(1 - 1/2N_b)^t$ | Depends on $1/N_b$ |
| Long-term effective size | Harmonic mean of $N_t$ | Dominated by smallest sizes |
| Founder heterozygosity | $H_{\text{source}}(1 - 1/2n_f)$ | Expected value under random sampling |
| Variance among founder colonies | $p(1-p)/(2n_f)$ | Independent colonies diverge |
| Inbreeding after $t$ generations | $F_t = 1 - (1 - 1/2N_e)^t$ | Identity by descent |
| Sex-ratio effective size | $4N_mN_f/(N_m + N_f)$ | Reduced by unequal ratio |
| Allelic richness versus heterozygosity | Richness drops faster | Basis of heterozygosity-excess test |
| Serial founder effect | $H_k = H_0(1 - 1/2n_f)^k$ | Explains diversity gradient in humans |
| Inbreeding depression (single locus) | $\Delta w \approx s(q^2 + Fpq)$ | Increases with $F$ |
| Genetic rescue | Immigration raises heterozygosity and fitness | Potential outbreeding risk |

**Conclusion**

Founder effects and bottlenecks are drift-driven processes in which a population's gene pool is reduced to a small, chance sample of its original variation. Their hallmark consequences are the rapid loss of rare alleles, reduced heterozygosity, altered allele frequencies (including elevated frequencies of particular alleles in some founder populations), increased homozygosity and linkage disequilibrium, and reduced adaptive potential. Because the long-term effective size is governed by the harmonic mean of population sizes, brief severe reductions leave long-lasting genetic signatures even after demographic recovery. Their effects on deleterious variation are mixed, combining purging of strongly deleterious alleles, drift-driven increases in mildly deleterious ones, and greater expression of recessive load. Detection relies on combinations of allele-frequency, heterozygosity, LD, ROH, and coalescent-based methods, and conservation responses include maintaining size and connectivity, managing breeding to maximize $N_e$, and genetic rescue where appropriate.

**Related Topics**

- Genetic Drift
- Effective Population Size and Its Estimation
- Inbreeding and Inbreeding Depression
- Gene Flow and Population Structure
- Genetic Load and Purging
- Conservation Genetics and Genetic Rescue
- Coalescent Theory and Demographic Inference
- Linkage Disequilibrium and Runs of Homozygosity
- Neutral and Nearly Neutral Theories of Molecular Evolution
- Human Population Genetics and Migration