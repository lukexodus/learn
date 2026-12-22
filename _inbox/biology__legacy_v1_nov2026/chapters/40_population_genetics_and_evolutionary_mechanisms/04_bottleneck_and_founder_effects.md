## Bottleneck and Founder Effects


### Overview

A **population bottleneck** is a sharp, temporary reduction in the size of a population, after which the survivors (usually through reproduction) rebuild the population. A **founder effect** is the loss of genetic variation, and the shift in allele frequencies, that occurs when a new population is established by a small number of individuals from a larger source population. Both are special cases of **genetic drift**, the random change in allele frequencies caused by finite sampling, and both produce a random subsample of the original gene pool.

**Refresher (genetic drift)**: Genetic drift is the random fluctuation of allele frequencies caused by chance sampling of gametes and survivors in a finite population. For a biallelic locus with allele frequency $p$ and effective population size $N_e$, the variance of the per-generation change is $pq/(2N_e)$, where $q = 1 - p$.

**Refresher (effective population size)**: The effective population size $N_e$ is the size of an idealized Wright–Fisher population that experiences the same rate of drift as the real population. It is usually smaller than the census size because of unequal sex ratios, fluctuating size, and variance in reproductive success.

**Key Points**

- Both effects sample a small number of individuals (or gene copies) at random from a larger gene pool, so the sample is unlikely to match the original allele frequencies.
- Rare alleles are the most likely to be lost. Common alleles tend to persist.
- Allelic richness (number of alleles) declines faster than heterozygosity after a bottleneck.
- Lost alleles are not restored by population recovery. Only mutation, gene flow, or recombination can rebuild variation, and these processes are slow.
- Reduced variation, increased inbreeding, and higher frequencies of formerly rare recessive disease alleles are common consequences.
- Bottlenecks happen in an existing population at the same location. Founder events create a new, separate population.
- Interpreting a genetic signature as bottleneck or founder effect requires care, since other processes (selection, structure, migration) can produce similar patterns.

### Conceptual Comparison

| Feature | Bottleneck | Founder effect |
| --- | --- | --- |
| Trigger | Catastrophe, overhunting, disease, habitat loss, climate shift | Colonization of a new area, island, or habitat by few individuals |
| Population identity | Same population, reduced in size | New population, separated from the source |
| Sampling event | Survivors are a random subset of the former population | Founders are a random subset of the source population |
| Duration | Temporary reduction, followed by possible recovery | Initial small size, often followed by growth |
| Typical genetic outcome | Loss of alleles, reduced heterozygosity, shifted frequencies | Same, plus divergence from the source |
| Typical subsequent history | Recovery to large size with low diversity | Expansion into large population with low diversity |

```mermaid
flowchart TD
    A["Large source population with high allelic richness"] --> B{"Type of event"}
    B -->|"Catastrophic reduction in place"| C["Bottleneck: survivors are a random sample"]
    B -->|"Colonization by few individuals"| D["Founder event: founders are a random sample"]
    C --> E["Loss of rare alleles, shifted frequencies"]
    D --> E
    E --> F["Increased drift and inbreeding while population is small"]
    F --> G["Population grows: reduced diversity persists"]
    G --> H["Consequences: lower adaptive potential, higher frequency of some recessive disorders, divergence from source"]
```

### Visualizing Sampling Loss

The diagram below is a schematic of how a random sample of a gene pool can lose alleles. It is an illustration, not data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="680" height="330" role="img">
<title>Bottleneck as Random Sampling of a Gene Pool (svg_diagram)</title>
<rect x="0" y="0" width="680" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="26" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Bottleneck as Random Sampling of a Gene Pool (svg_diagram)</text>
<text x="110" y="56" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Before: large population</text>
<text x="340" y="56" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Bottleneck: few survivors</text>
<text x="570" y="56" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">After: recovered population</text>
<g>
<circle cx="50" cy="90" r="12" fill="#2b6cb0" /><circle cx="85" cy="90" r="12" fill="#2b6cb0" /><circle cx="120" cy="90" r="12" fill="#2b6cb0" /><circle cx="155" cy="90" r="12" fill="#dd6b20" /><circle cx="190" cy="90" r="12" fill="#2b6cb0" />
<circle cx="50" cy="125" r="12" fill="#2b6cb0" /><circle cx="85" cy="125" r="12" fill="#2f855a" /><circle cx="120" cy="125" r="12" fill="#2b6cb0" /><circle cx="155" cy="125" r="12" fill="#2b6cb0" /><circle cx="190" cy="125" r="12" fill="#dd6b20" />
<circle cx="50" cy="160" r="12" fill="#2b6cb0" /><circle cx="85" cy="160" r="12" fill="#2b6cb0" /><circle cx="120" cy="160" r="12" fill="#805ad5" /><circle cx="155" cy="160" r="12" fill="#2b6cb0" /><circle cx="190" cy="160" r="12" fill="#2b6cb0" />
<circle cx="50" cy="195" r="12" fill="#dd6b20" /><circle cx="85" cy="195" r="12" fill="#2b6cb0" /><circle cx="120" cy="195" r="12" fill="#2b6cb0" /><circle cx="155" cy="195" r="12" fill="#2b6cb0" /><circle cx="190" cy="195" r="12" fill="#2b6cb0" />
</g>
<line x1="215" y1="143" x2="270" y2="143" stroke="#444444" stroke-width="2" />
<polygon points="270,137 282,143 270,149" fill="#444444" />
<g>
<circle cx="320" cy="120" r="12" fill="#2b6cb0" /><circle cx="355" cy="120" r="12" fill="#2b6cb0" />
<circle cx="320" cy="160" r="12" fill="#dd6b20" /><circle cx="355" cy="160" r="12" fill="#2b6cb0" />
</g>
<line x1="395" y1="143" x2="450" y2="143" stroke="#444444" stroke-width="2" />
<polygon points="450,137 462,143 450,149" fill="#444444" />
<g>
<circle cx="490" cy="90" r="12" fill="#2b6cb0" /><circle cx="525" cy="90" r="12" fill="#2b6cb0" /><circle cx="560" cy="90" r="12" fill="#dd6b20" /><circle cx="595" cy="90" r="12" fill="#2b6cb0" /><circle cx="630" cy="90" r="12" fill="#dd6b20" />
<circle cx="490" cy="125" r="12" fill="#2b6cb0" /><circle cx="525" cy="125" r="12" fill="#2b6cb0" /><circle cx="560" cy="125" r="12" fill="#2b6cb0" /><circle cx="595" cy="125" r="12" fill="#dd6b20" /><circle cx="630" cy="125" r="12" fill="#2b6cb0" />
<circle cx="490" cy="160" r="12" fill="#dd6b20" /><circle cx="525" cy="160" r="12" fill="#2b6cb0" /><circle cx="560" cy="160" r="12" fill="#2b6cb0" /><circle cx="595" cy="160" r="12" fill="#2b6cb0" /><circle cx="630" cy="160" r="12" fill="#2b6cb0" />
<circle cx="490" cy="195" r="12" fill="#2b6cb0" /><circle cx="525" cy="195" r="12" fill="#2b6cb0" /><circle cx="560" cy="195" r="12" fill="#dd6b20" /><circle cx="595" cy="195" r="12" fill="#2b6cb0" /><circle cx="630" cy="195" r="12" fill="#2b6cb0" />
</g>
<text x="340" y="215" font-family="sans-serif" font-size="12" fill="#444444" text-anchor="middle">Green and purple alleles are lost</text>
<text x="110" y="240" font-family="sans-serif" font-size="12" fill="#444444" text-anchor="middle">4 alleles (blue, orange, green, purple)</text>
<text x="570" y="240" font-family="sans-serif" font-size="12" fill="#444444" text-anchor="middle">2 alleles remain (blue, orange)</text>
<text x="340" y="290" font-family="sans-serif" font-size="12" fill="#444444" text-anchor="middle">Schematic only. Each circle is one allele copy. Rare alleles are lost most easily; recovery of numbers does not restore them.</text>
</svg>

### Quantitative Framework

#### Probability of retaining an allele

When $n$ gene copies are sampled at random with replacement from a gene pool in which an allele has frequency $p$, the probability that the allele is present at least once in the sample is:

$$P(\text{retained}) = 1 - (1 - p)^{n}$$

For a diploid sample of $N$ individuals, $n = 2N$.

**Example**

An allele has frequency 0.05 in a source population. Ten diploid founders (20 gene copies) are sampled.

$$P(\text{retained}) = 1 - 0.95^{20} \approx 0.642$$

**Conclusion**: There is about a 36% chance that the allele is lost at the founding step. If it is retained, a single copy gives a founder frequency of $1/20 = 0.05$, two copies give 0.10, and three copies give 0.15, so its frequency can rise well above the source value.

| Source allele frequency $p$ | Retained with 20 gene copies ($N = 10$) | Retained with 100 gene copies ($N = 50$) |
| --- | --- | --- |
| 0.01 | $1 - 0.99^{20} \approx 0.182$ | $1 - 0.99^{100} \approx 0.634$ |
| 0.05 | $\approx 0.642$ | $\approx 0.994$ |
| 0.10 | $\approx 0.878$ | $\approx 1.000$ |
| 0.30 | $\approx 0.999$ | $\approx 1.000$ |

#### Expected number of alleles retained

For a locus with $k$ alleles of frequencies $p_1, \dots, p_k$, the expected number of alleles present in a sample of $n$ gene copies is:

$$E[A] = \sum_{i=1}^{k}\left[1 - (1 - p_i)^{n}\right]$$

**Example**

A locus has five alleles with frequencies 0.60, 0.25, 0.10, 0.04, and 0.01. A sample of 10 gene copies ($N = 5$ diploid founders) is drawn.

| Allele frequency | Probability retained |
| --- | --- |
| 0.60 | $1 - 0.4^{10} \approx 1.000$ |
| 0.25 | $1 - 0.75^{10} \approx 0.944$ |
| 0.10 | $1 - 0.9^{10} \approx 0.651$ |
| 0.04 | $1 - 0.96^{10} \approx 0.335$ |
| 0.01 | $1 - 0.99^{10} \approx 0.096$ |

$$E[A] \approx 1.000 + 0.944 + 0.651 + 0.335 + 0.096 = 3.03$$

**Conclusion**: Of five alleles, about three are expected to survive in this sample of 10 gene copies. The loss falls on the rarest alleles.

#### Variance of the founder allele frequency

If $n = 2N_f$ gene copies are sampled from a source population with frequency $p$, the founder allele frequency $\hat{p}$ has:

$$E[\hat{p}] = p, \qquad \text{Var}(\hat{p}) = \frac{p\,q}{2N_f}$$

where $N_f$ is the number of diploid founders. The expected value is unbiased, but the variance is large for small founder numbers, so the founding population is a random draw whose frequency typically differs from the source.

**Example**: With $p = 0.1$ and $N_f = 5$, $\text{Var}(\hat{p}) = 0.09/10 = 0.009$ and the standard deviation is about 0.095. The standard deviation nearly equals the source frequency itself.

#### Loss of heterozygosity through a bottleneck

Under pure drift, expected heterozygosity (gene diversity) $H$ declines each generation by a factor of $1 - 1/(2N_i)$, where $N_i$ is the effective size in generation $i$:

$$\frac{H_t}{H_0} = \prod_{i=1}^{t}\left(1 - \frac{1}{2N_i}\right)$$

**Example**

A population falls to $N = 10$ for 3 generations:

$$\frac{H_3}{H_0} = \left(1 - \frac{1}{20}\right)^3 = 0.95^3 \approx 0.857$$

About 14% of heterozygosity is lost, whereas the number of alleles typically falls by a larger proportion because rare alleles are lost first.

**Key Points**

- Short, severe bottlenecks may remove relatively little heterozygosity but a large number of rare alleles.
- A prolonged bottleneck, even at moderate size, loses substantial heterozygosity.
- The effect of a single founding generation of size $N_f$ is a loss of about $1/(2N_f)$ of the heterozygosity, so very small founding groups lose a lot.

#### Effective size over a fluctuating history

Long-term drift is governed by the harmonic mean of population size over time, which is dominated by the smallest values:

$$\frac{1}{N_e} = \frac{1}{T}\sum_{i=1}^{T}\frac{1}{N_i}$$

**Example**

A population has sizes 10000, 10000, 20, 10000, 10000 over five generations:

$$\frac{1}{N_e} = \frac{1}{5}\left(\frac{4}{10000} + \frac{1}{20}\right) = \frac{0.0004 + 0.05}{5} = 0.01008 \;\Rightarrow\; N_e \approx 99$$

**Conclusion**: A single generation at size 20 reduces the long-term effective size from 10,000 to about 99, roughly 1% of the arithmetic mean (8,004).

#### Founder effect with expansion

Subsequent rapid growth reduces further drift, so the effective loss of diversity is governed mostly by the founding size. For a founding group of $N_f$ individuals that then grows quickly to a large size, the fraction of heterozygosity retained is approximately:

$$\frac{H}{H_0} \approx 1 - \frac{1}{2N_f}$$

If the population stays small for several generations before growing, the product formula above applies. Growth that is fast and sustained reduces the extra loss, though details depend on reproductive variance.

**Example**: A colony founded by 20 diploid individuals that expands quickly retains about $1 - 1/40 = 97.5\%$ of the source heterozygosity. In contrast, a colony founded by 2 individuals retains about $1 - 1/4 = 75\%$.

#### Allele frequency after founding: gene-copy sampling distribution

The number of copies $K$ of allele $A$ in the founder sample is binomially distributed, $K \sim \text{Binomial}(2N_f,\, p)$. For small $N_f$ the probability of specific outcomes is:

$$P(K = k) = \binom{2N_f}{k}\,p^{k}(1-p)^{2N_f - k}$$

**Example**

With $N_f = 5$ (10 copies) and $p = 0.05$:

| $k$ copies of the rare allele | Probability | Founder frequency |
| --- | --- | --- |
| 0 | $0.95^{10} \approx 0.599$ | 0.00 |
| 1 | $10(0.05)(0.95)^9 \approx 0.315$ | 0.10 |
| 2 | $45(0.05)^2(0.95)^8 \approx 0.075$ | 0.20 |
| 3 or more | $\approx 0.012$ | 0.30 or more |

**Conclusion**: There is a 60% chance the rare allele is absent, but conditional on its presence, the frequency is at least twice the source value (0.10 versus 0.05).

### Genetic Consequences

#### Reduced allelic richness and heterozygosity

Allelic richness (the number of distinct alleles) is more sensitive to bottlenecks than heterozygosity, because heterozygosity depends mainly on common alleles whereas richness counts all alleles equally. This differential response underlies several detection methods.

#### Shifts in allele frequencies

Surviving or founding individuals carry allele frequencies that differ from the source in random directions. Some alleles drift to higher frequency, some to lower, and many are lost. When the population later expands, these altered frequencies are carried forward in a large population, so they can persist for long periods.

#### Increased inbreeding

In a small population, mates are likely to share recent ancestors, so inbreeding rises. After $t$ generations of drift in a population of effective size $N_e$, the inbreeding coefficient (probability that two alleles in an individual are identical by descent) is:

$$F_t = 1 - \left(1 - \frac{1}{2N_e}\right)^{t}$$

Inbreeding raises homozygosity, exposing recessive deleterious alleles, which can cause **inbreeding depression** (reduced survival or fertility).

#### Change in frequency of recessive deleterious alleles

Recessive deleterious alleles that were rare and shielded from selection in heterozygotes can rise in frequency by drift, or be exposed by inbreeding. Two opposing outcomes are possible:

- **Increase**: A rare recessive allele sampled by chance at elevated frequency causes a higher incidence of the associated disorder (typical in human founder populations).
- **Purging**: When inbreeding exposes recessive deleterious alleles to selection, some are removed. Purging has been observed in some systems, but it is incomplete and varies strongly among species, populations, and types of mutation [Unverified for generalization across taxa].

The net effect on **genetic load** (the reduction in mean fitness caused by deleterious alleles) depends on the severity of the bottleneck, how long it lasts, and the dominance and selection coefficients of the alleles. Mildly deleterious alleles are more likely to drift to higher frequency because selection is weak against them when $N_e$ is small.

#### Reduced adaptive potential

Fewer alleles mean less standing genetic variation for selection to act on when the environment changes. Loss of variation at immune loci, such as the major histocompatibility complex (MHC), can increase susceptibility to disease. The actual consequence for a given species depends on its ecology and the loci involved.

#### Divergence from the source and from other founded populations

Independently founded populations differ from the source and from each other in random directions. For isolated populations, divergence measured by the fixation index $F_{ST}$ rises approximately as $t/(2N_e)$ in the early generations (small $t$).

#### Interaction with selection

Drift dominates when $N_e s$ is small. During a bottleneck or founding event, selection is less effective, so:

- mildly deleterious alleles may increase in frequency;
- mildly beneficial alleles may be lost;
- after the population grows, selection becomes more effective again.

A **non-equilibrium** period follows, during which diversity and allele frequency spectra differ from those in a population at mutation–drift equilibrium.

### Special Phenomena Related to Founder Events

#### Serial founder effect

**Refresher (serial founder effect)**: When a species expands over a large range through repeated colonization events, each new population is founded by a small subset of the previous one, so diversity declines progressively with distance from the origin.

Genetic diversity in human populations declines roughly linearly with the geographic distance from East Africa, which is consistent with a series of founder events during dispersal (the "serial founder" model). Studies of microsatellites and genome-wide SNPs have reported this pattern, although admixture, selection, and demographic complexity affect the details.

#### Gene surfing (allele surfing)

During range expansion, alleles that happen to be at the leading edge of the expanding wave can increase in frequency by repeated founder events, even if they are neutral or mildly deleterious. This is called **allele surfing**. It can produce geographic clines or sectors of high frequency without any selective advantage. It increases the genetic load at the expansion front, a phenomenon called **expansion load** [Inference regarding the relative importance in specific species; empirical support exists for some systems but magnitude varies].

#### Island colonization and adaptive radiation

Colonization of oceanic islands often involves very few founders, so island populations show reduced diversity relative to the mainland. Founder events can contribute to rapid divergence and speciation in some models (such as the founder-flush model), although the importance of founder-event speciation is debated.

#### Founder effect versus bottleneck in practice

Real events often combine both. A colonizing group may undergo an initial founding sample, persist at small size for a few generations (a bottleneck), and then expand.

### Human Examples

| Population | Event | Genetic outcome |
| --- | --- | --- |
| Old Order Amish (Lancaster County, Pennsylvania) | Small number of 18th-century founders; community remained largely endogamous | Elevated frequency of Ellis–van Creveld syndrome (autosomal recessive) and some other recessive conditions |
| Ashkenazi Jewish populations | Historical bottlenecks and endogamy | Elevated carrier frequencies for several recessive disorders (for example, Tay–Sachs disease and Gaucher disease), which are subjects of community screening programs |
| Finnish population | Founder effects and bottlenecks combined with relative isolation | Overrepresentation of some rare recessive disorders (the "Finnish disease heritage") and underrepresentation of others |
| Pingelap Atoll (Micronesia) | A typhoon around 1775 reduced the population to a few dozen survivors | Elevated frequency of achromatopsia (maskun), reported at roughly 5% prevalence among islanders [approximate; reported figures vary by source] |
| Afrikaners in South Africa | Founding by a small number of Dutch settlers in the 17th century | Elevated frequency of variegate porphyria and some other conditions |
| French Canadians (Quebec, Saguenay–Lac-Saint-Jean) | Founding by a relatively small number of settlers followed by rapid growth | Elevated frequency of several recessive disorders in the region |

These examples are widely discussed in the literature. Exact frequencies depend on the study, the criteria used, and the time period.

**Key Points**

- Founder effects in humans raise the frequency of specific recessive disorders but do not mean the population is generally less healthy.
- Elevated carrier frequency in a founder population often justifies targeted carrier screening and counseling.

### Non-Human Examples

| Species | Event | Genetic outcome |
| --- | --- | --- |
| Northern elephant seal (*Mirounga angustirostris*) | Overhunting in the 1800s reduced the population to a few dozen to roughly 100 animals; numbers have since recovered to well over 100,000 | Very low genetic variation at the loci examined, compared with the southern elephant seal, which had a less severe bottleneck |
| Cheetah (*Acinonyx jubatus*) | A proposed severe bottleneck, often associated with late Pleistocene events and more recent declines | Low genetic diversity, including low MHC variation. The timing and severity of the bottleneck(s) remain debated |
| Greater prairie chicken (Illinois, USA) | Habitat loss reduced the population from millions to dozens by the 1990s | Reduced allelic diversity and lower egg hatchability compared with larger populations, and hatchability recovered after translocation of birds from other states |
| Florida panther (*Puma concolor coryi*) | Small, isolated population with high inbreeding | Inbreeding-associated problems (such as kinked tails and cardiac defects), and an introduction of Texas pumas in 1995 was followed by increased heterozygosity and improved survival indicators |
| Isle Royale wolves (Michigan, USA) | A very small island population with severe inbreeding | Reduced fitness, with later supplementation of wolves introduced from the mainland |
| Darwin's finches and other island birds | Founding by few mainland colonists | Reduced diversity relative to mainland relatives, with subsequent adaptive diversification |
| Invasive species (for example, some invasive ants and the Argentine ant) | Introduction of a small number of individuals | Reduced genetic diversity in introduced ranges. Some invasive populations nevertheless thrive, showing that reduced diversity does not always prevent success |

Details such as exact bottleneck size, dates, and the causal link between low variation and fitness vary by study. Rely on primary literature for specific claims.

### Detecting Bottlenecks and Founder Events

| Method | Principle | Limitations |
| --- | --- | --- |
| Comparison of allelic richness and heterozygosity | After a recent bottleneck, allelic richness falls faster than heterozygosity, so observed heterozygosity exceeds that expected from the number of alleles at mutation–drift equilibrium | Sensitive to the mutation model and sample size |
| M-ratio (Garza–Williamson) | Ratio of the number of alleles to the range of allele sizes at microsatellite loci. It is reduced after a bottleneck because gaps appear in the size range | The threshold (commonly 0.68) is a rule of thumb, not an exact cutoff |
| Allele frequency spectrum (site frequency spectrum) | A bottleneck changes the distribution of allele frequencies, typically increasing intermediate-frequency variants and reducing rare variants shortly afterward, whereas population expansion gives an excess of rare variants | Confounded by selection and population structure |
| Tajima's $D$ | Compares two estimates of the population mutation parameter. Positive values are consistent with a bottleneck or balancing selection, and negative values with expansion or purifying selection | Not specific to demography, so a single genomic locus is insufficient |
| Runs of homozygosity (ROH) | Long homozygous stretches indicate recent inbreeding, and long ROH are expected after recent bottlenecks | Genotyping density and recombination rate affect detection |
| Linkage disequilibrium–based $N_e$ | Associations among loci reflect historical effective sizes | Biased by structure and admixture |
| Coalescent-based demographic inference (for example, PSMC and related methods) | Infers population size history from the distribution of coalescent times in genome sequences | Requires model assumptions, high-quality genomes, and careful mutation-rate and generation-time calibration |
| Historical (museum) DNA comparison | Compare diversity before and after the suspected event | Requires suitable samples, and DNA degradation complicates the work |

#### Interpreting the allele-number signature

Let $H_e$ be the heterozygosity expected from the observed number of alleles under mutation–drift equilibrium, and $H_o$ the observed gene diversity. After a recent bottleneck:

$$H_{\text{observed}} > H_{\text{eq}}(\text{observed allele number})$$

This **heterozygosity excess** is used in programs such as BOTTLENECK. It is transient, typically detectable for a limited number of generations after the event (on the order of $0.2N_e$ to $4N_e$ generations depending on the marker and mutation model) [approximate; depends on the model].

### Code Implementation

The first script computes the probability of retaining alleles, expected allele counts, and heterozygosity loss. Its output is deterministic.

```python
def p_retained(p, n_copies):
    return 1 - (1 - p) ** n_copies

def expected_alleles(freqs, n_copies):
    return sum(p_retained(p, n_copies) for p in freqs)

def het_retained(sizes):
    ratio = 1.0
    for n in sizes:
        ratio *= 1 - 1 / (2 * n)
    return ratio

def ne_harmonic(sizes):
    return len(sizes) / sum(1 / n for n in sizes)

freqs = [0.60, 0.25, 0.10, 0.04, 0.01]
print(f"P(retain p=0.05, 20 copies) = {p_retained(0.05, 20):.3f}")
print(f"E[alleles], 10 copies       = {expected_alleles(freqs, 10):.2f}")
print(f"H_t/H_0, N=10 for 3 gens    = {het_retained([10, 10, 10]):.3f}")
print(f"Ne harmonic                 = {ne_harmonic([10000, 10000, 20, 10000, 10000]):.1f}")
```

**Output**

```text
P(retain p=0.05, 20 copies) = 0.642
E[alleles], 10 copies       = 3.03
H_t/H_0, N=10 for 3 gens    = 0.857
Ne harmonic                 = 99.2
```

The second script simulates a bottleneck in a Wright–Fisher population with several alleles. It tracks allelic richness and heterozygosity through three phases: a large pre-bottleneck population, a short bottleneck, and a recovery. Results are stochastic, so exact numbers depend on the seed and the NumPy version.

```python
import numpy as np

def simulate_bottleneck(init_freqs, sizes, seed=1):
    """Multiallelic Wright-Fisher drift under a list of per-generation diploid sizes."""
    rng = np.random.default_rng(seed)
    freqs = np.array(init_freqs, dtype=float)
    history = []
    for n in sizes:
        counts = rng.multinomial(2 * n, freqs)
        freqs = counts / counts.sum()
        n_alleles = int(np.sum(freqs > 0))
        het = 1.0 - float(np.sum(freqs ** 2))
        history.append((n, n_alleles, het))
    return history

init = [0.50, 0.20, 0.15, 0.08, 0.04, 0.02, 0.01]
het0 = 1.0 - sum(f * f for f in init)
sizes = [1000] * 5 + [8] * 4 + [1000] * 10

reps = 500
alleles_end = []
het_end = []
for r in range(reps):
    h = simulate_bottleneck(init, sizes, seed=r)
    alleles_end.append(h[-1][1])
    het_end.append(h[-1][2])

print(f"Initial: alleles = {len(init)}, He = {het0:.3f}")
print(f"After bottleneck and recovery: mean alleles = {np.mean(alleles_end):.2f}, mean He = {np.mean(het_end):.3f}")
```

**Output**

The exact simulated values vary between runs. Typical qualitative results are a mean allele count well below 7 (rare alleles are frequently lost) and a mean heterozygosity that is reduced less, in proportion, than the allele count. Because the numbers depend on the random seed, run the script to obtain specific values.

### Conservation and Management Implications

| Concern | Link to bottlenecks and founder events | Management response |
| --- | --- | --- |
| Loss of genetic diversity | Rare alleles are lost and heterozygosity declines | Maintain large, connected populations and avoid severe declines |
| Inbreeding depression | Small size raises inbreeding | Pedigree-based mating management in captive breeding, and translocations in wild populations |
| Founder selection for reintroductions | Founders determine the initial gene pool of the new population | Use many founders from multiple source populations, balanced across sexes and families |
| Genetic rescue | A few unrelated migrants can restore variation and reduce inbreeding depression | Translocate individuals, with attention to local adaptation and outbreeding risk |
| Captive breeding | Few founders and small captive populations experience drift and adaptation to captivity | Equalize family contributions, minimize kinship, and use studbooks |
| Monitoring | Tracking diversity over time | Use microsatellites, SNPs, or genomes, and estimate $N_e$ periodically |

**Founder number guidance**

General rules of thumb in conservation genetics suggest that retaining about 90% of the source heterozygosity over several generations typically needs on the order of 20 or more well-chosen, unrelated founders, but the number depends on the target retention, time horizon, and growth rate. Equalizing founder representation and rapid population growth help retain diversity. These are heuristics and should not be treated as strict requirements.

**Example (founder retention)**

A founding group of $N_f$ individuals with equal contributions has an expected retention of source heterozygosity of about $1 - 1/(2N_f)$ for the founding step:

| $N_f$ | Expected heterozygosity retained, $1 - 1/(2N_f)$ |
| --- | --- |
| 2 | 0.750 |
| 5 | 0.900 |
| 10 | 0.950 |
| 25 | 0.980 |
| 50 | 0.990 |

**Conclusion**: Gains in retained diversity diminish with each additional founder, so the first several founders matter most. Unequal founder contributions lower the effective founder number below the census founder number.

### Common Pitfalls and Misconceptions

- **"Bottlenecks and founder effects are the same thing."** They share the mechanism (random sampling) but differ in context. A bottleneck reduces an existing population. A founder effect forms a new one.
- **"Recovery in numbers means recovery in diversity."** Lost alleles do not return when the population grows. Diversity is rebuilt only slowly through mutation, gene flow, and recombination of what remains.
- **"A bottleneck always causes inbreeding depression."** The outcome depends on the number and effect sizes of deleterious recessive alleles, the duration of the bottleneck, and the extent of purging. Some bottlenecked species persist with low diversity.
- **"Low genetic diversity proves a bottleneck."** Low diversity can also come from a persistently small $N_e$, selective sweeps, background selection, low mutation rates, or an ancestral demography.
- **"Founder effects create new alleles."** They change the frequencies of existing alleles. New alleles arise through mutation, although a mutation that occurred in a founder lineage can later reach high frequency.
- **"Rare alleles are lost, so frequency changes are small."** The alleles that are retained often have frequencies much higher than before, which can raise the incidence of recessive disorders.
- **"Heterozygosity is the best indicator of bottleneck severity."** Heterozygosity changes more slowly than allele number after a bottleneck, so allelic richness and the allele frequency spectrum are often more sensitive indicators.
- **Using census size instead of $N_e$.** Formulas for drift depend on $N_e$, and the harmonic mean means a single low generation dominates long-term loss of variation.
- **Assuming all founder events lead to speciation.** Founder-event speciation is a proposed mechanism whose importance is debated.
- **Equating human founder disorders with weaker populations.** Founder effects shift the frequencies of specific alleles and do not imply lower overall fitness.

### Practice Problems

1. An allele has frequency 0.02 in a source population. A colony is founded by 25 diploid individuals. What is the probability that the allele is present in the colony?

   **Answer**: $1 - 0.98^{50} \approx 0.636$.
2. A population has sizes 5000, 5000, 50, 5000 over four generations. What is the long-term effective size?

   **Answer**: $1/N_e = \tfrac{1}{4}(2/5000 + 1/50 + 1/5000) = \tfrac{1}{4}(0.0004 + 0.02 + 0.0002) = 0.0051$, so $N_e \approx 196$.
3. A bottleneck reduces a population to 6 individuals for 4 generations. What fraction of initial heterozygosity is retained?

   **Answer**: $(1 - 1/12)^4 = (0.91667)^4 \approx 0.706$.
4. A locus has alleles at frequencies 0.7, 0.2, 0.08, and 0.02. How many alleles are expected to be present in a founder sample of 8 gene copies?

   **Answer**: $(1 - 0.3^8) + (1 - 0.8^8) + (1 - 0.92^8) + (1 - 0.98^8) \approx 1.000 + 0.832 + 0.487 + 0.149 = 2.47$.
5. Founder group A has 3 individuals and founder group B has 30 individuals, both drawn from the same source. Which group is expected to retain more source heterozygosity at the founding step, and by approximately how much?

   **Answer**: Group B retains more. A retains about $1 - 1/6 \approx 0.833$ and B about $1 - 1/60 \approx 0.983$, a difference of about 15 percentage points.
6. After a recent bottleneck, a microsatellite survey finds observed heterozygosity higher than that expected from the number of alleles. What does this pattern suggest, and why?

   **Answer**: It is a signature of a recent bottleneck. Rare alleles were lost, which lowers the number of alleles quickly, whereas heterozygosity is driven by common alleles and falls more slowly.
7. A rare recessive disease allele has frequency 0.005 in the source population. A founder group happens to carry it at frequency 0.05. How do the expected disease incidences compare, assuming Hardy–Weinberg proportions in each?

   **Answer**: Source: $q^2 = 0.000025$ (1 in 40,000). Colony: $q^2 = 0.0025$ (1 in 400). The incidence is 100 times higher.
8. Why does the northern elephant seal show lower diversity than the southern elephant seal?

   **Answer**: The northern elephant seal went through a more severe bottleneck (reduced to a very small number of animals in the 1800s), so more alleles were lost by drift. The southern species had a less severe reduction.

### Summary

**Key Points**

- Bottlenecks reduce the size of an existing population, and founder effects arise when a few individuals establish a new population. Both act through random sampling (genetic drift) of the gene pool.
- Consequences include loss of rare alleles, lower allelic richness and heterozygosity, shifted allele frequencies, increased inbreeding, and divergence from the source population.
- The probability that an allele with frequency $p$ survives a sample of $n$ gene copies is $1 - (1-p)^n$, so rare alleles are most vulnerable, whereas retained alleles may rise to higher frequency.
- Heterozygosity declines by a factor of $\prod (1 - 1/(2N_i))$ across generations, and long-term effective size follows the harmonic mean of population size, dominated by the smallest generations.
- Allelic richness falls faster than heterozygosity after a bottleneck, which supports detection methods based on heterozygosity excess, the M-ratio, allele frequency spectra, runs of homozygosity, and coalescent inference.
- Human founder populations (such as the Old Order Amish, Finns, and Ashkenazi Jews) show elevated frequencies of specific recessive disorders, and wildlife examples (elephant seals, prairie chickens, Florida panthers) illustrate loss of variation and the benefits of genetic rescue.
- Management strategies for bottlenecked or founded populations include using many founders, equalizing family contributions, promoting rapid growth, and introducing migrants.

**Related Topics**

- Genetic drift and the Wright–Fisher model
- Effective population size estimation
- Inbreeding, inbreeding depression, and purging of genetic load
- Serial founder effect and out-of-Africa dispersal models
- Gene surfing and expansion load
- Coalescent theory and demographic inference (PSMC, site frequency spectrum methods)
- Tajima's $D$ and tests of neutrality
- Runs of homozygosity and genomic inbreeding
- Conservation genetics, genetic rescue, and captive breeding management
- Founder-event speciation
- Gene flow and population structure ($F_{ST}$)