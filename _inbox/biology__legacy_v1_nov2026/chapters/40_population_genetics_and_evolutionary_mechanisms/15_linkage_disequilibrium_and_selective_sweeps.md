## Linkage Disequilibrium and Selective Sweeps


### Overview

**Linkage disequilibrium (LD)** is the non-random association of alleles at two or more loci in a population. When alleles at different loci occur together on the same haplotype more or less often than expected from their individual frequencies, those loci are in LD. LD is a population-level statistical property, not a property of physical linkage alone: tightly linked loci can be in equilibrium, and unlinked loci can be in disequilibrium.

A **selective sweep** is the reduction or elimination of genetic variation at neutral sites linked to a locus under positive selection. As a beneficial allele rises in frequency, the haplotype on which it arose is carried along with it ("genetic hitchhiking"), generating a characteristic pattern of reduced diversity, a skewed site frequency spectrum, and elevated LD around the selected site.

The two topics are closely connected: sweeps create LD signatures that are exploited by many genome-scan methods, and LD itself determines how far the footprint of selection extends and how well it can be detected.

Topics covered:

- Definitions and measures of LD
- Forces that create and erode LD
- Expected decay of LD with recombination
- Hard, soft, and partial sweeps
- Signatures of sweeps in genomic data
- Detection statistics and software
- Confounders, alternatives, and limitations

### Linkage Disequilibrium: Definitions and Measures

#### Two-Locus, Two-Allele Framework

Consider two biallelic loci. Locus 1 has alleles $A$ and $a$; locus 2 has alleles $B$ and $b$. There are four possible haplotypes.

| Haplotype | Frequency |
| --- | --- |
| $AB$ | $x_{11}$ |
| $Ab$ | $x_{12}$ |
| $aB$ | $x_{21}$ |
| $ab$ | $x_{22}$ |

Allele frequencies are $p_A = x_{11} + x_{12}$ and $p_B = x_{11} + x_{21}$, with $p_a = 1 - p_A$ and $p_b = 1 - p_B$. Under linkage equilibrium, haplotype frequency equals the product of allele frequencies: $x_{11} = p_A p_B$.

The basic **disequilibrium coefficient** is:

$$D = x_{11} - p_A p_B = x_{11}x_{22} - x_{12}x_{21}$$

The two expressions are algebraically equivalent. $D = 0$ means linkage equilibrium. $D > 0$ means the $AB$ and $ab$ haplotypes are overrepresented; $D < 0$ means $Ab$ and $aB$ are overrepresented.

#### Normalized Measures

The raw $D$ depends on allele frequencies, so it is not directly comparable across locus pairs. Two normalizations are standard.

**Lewontin's $D'$:**

$$D' = \frac{D}{D_{max}}$$

where

$$D_{max} = \begin{cases} \min(p_A p_b,\; p_a p_B) & D > 0 \\ \min(p_A p_B,\; p_a p_b) & D < 0 \end{cases}$$

(For $D < 0$, $D'$ is often reported as $|D'|$.) $|D'| = 1$ indicates **complete LD**: at least one of the four possible haplotypes is absent, which is consistent with no historical recombination between the loci (under the infinite-sites model). $D'$ is sensitive to small sample sizes and can be inflated when allele frequencies are low.

**Squared correlation $r^2$:**

$$r^2 = \frac{D^2}{p_A\,p_a\,p_B\,p_b}$$

$r^2$ is the squared Pearson correlation between the allelic states at the two loci. It equals 1 only when the two loci have identical allele frequencies and are perfectly associated, so that one SNP is a perfect proxy for the other. $r^2$ is the quantity relevant to GWAS power, because the sample size required to detect an association at a tag SNP is inflated by roughly $1/r^2$ relative to the causal variant.

| Property | $D$ | $D'$ | $r^2$ |
| --- | --- | --- | --- |
| Range | $[-0.25, 0.25]$ | $[0, 1]$ in magnitude | $[0, 1]$ |
| Depends on allele frequency | Yes | Weakly | Yes |
| Indicates historical recombination | Indirectly | Yes (when $|D'|=1$) | No |
| Indicates tagging/proxy quality | No | No | Yes |
| Bias at small sample size | Low | High (upward) | Moderate |

**Worked Example**

Suppose haplotype counts in a sample of 100 chromosomes are $AB = 40$, $Ab = 10$, $aB = 10$, $ab = 40$.

$$p_A = 0.5,\quad p_B = 0.5,\quad x_{11} = 0.40$$



$$D = 0.40 - 0.5 \times 0.5 = 0.15$$



$$D_{max} = \min(0.25,\,0.25) = 0.25 \quad\Rightarrow\quad D' = 0.6$$



$$r^2 = \frac{0.15^2}{0.5 \times 0.5 \times 0.5 \times 0.5} = \frac{0.0225}{0.0625} = 0.36$$

#### Python Implementation

```python
import numpy as np

def ld_stats(h_AB, h_Ab, h_aB, h_ab):
    """Compute D, D', and r^2 from four haplotype counts."""
    n = h_AB + h_Ab + h_aB + h_ab
    x11, x12, x21, x22 = h_AB / n, h_Ab / n, h_aB / n, h_ab / n
    pA, pB = x11 + x12, x11 + x21
    pa, pb = 1 - pA, 1 - pB

    D = x11 * x22 - x12 * x21
    if D >= 0:
        Dmax = min(pA * pb, pa * pB)
    else:
        Dmax = min(pA * pB, pa * pb)
    Dprime = D / Dmax if Dmax > 0 else np.nan
    r2 = D**2 / (pA * pa * pB * pb) if (pA * pa * pB * pb) > 0 else np.nan
    return D, Dprime, r2

D, Dp, r2 = ld_stats(40, 10, 10, 40)
print(f"D = {D:.3f}, D' = {Dp:.3f}, r^2 = {r2:.3f}")
```

**Output**



```
D = 0.150, D' = 0.600, r^2 = 0.360
```

#### Multi-Locus and Haplotype-Based Measures

- **Haplotype blocks:** genomic regions with high pairwise $|D'|$ and limited haplotype diversity, bounded by recombination hotspots. Block definitions are algorithm-dependent (for example, confidence-interval, four-gamete, or solid-spine criteria) and are not unique.
- **Extended haplotype homozygosity (EHH):** the probability that two randomly chosen chromosomes carrying a given core allele are identical by descent over an extended interval from the core site. It decays with distance as recombination breaks down the shared haplotype.
- **Genotype-based LD:** when phase is unknown, composite LD measures (for example, the covariance of genotype dosages) are used; they combine within-chromosome and between-chromosome association.

### Forces That Create and Erode LD

#### Forces That Generate LD

| Force | Mechanism |
| --- | --- |
| Mutation | A new mutation arises on a single haplotype, creating complete association with the alleles of neighboring variants on that background |
| Genetic drift | Finite population size causes random fluctuations in haplotype frequencies; the expected $r^2$ from drift is approximately $1/n$ for sample size $n$ and larger for smaller effective sizes |
| Population admixture | Mixing of populations with different allele frequencies creates LD, even between unlinked loci, that decays over generations |
| Population structure and bottlenecks | Reduced $N_e$ increases drift-generated LD; founder events fix haplotypes |
| Selection | Positive selection (sweeps), epistatic selection favoring particular allele combinations, and background selection all change LD |
| Non-random mating | Assortative mating and inbreeding increase associations among loci |
| Gene conversion and structural variation | Local effects that can create or break haplotype patterns |

#### Forces That Erode LD

The dominant eroding force is **recombination**. For two loci separated by recombination fraction $c$ in a randomly mating population of infinite size without other forces, the disequilibrium in generation $t$ is:

$$D_t = D_0\,(1 - c)^t$$

For small $c$, this is approximately $D_t \approx D_0 e^{-ct}$. Loosely linked loci ($c$ near 0.5) approach equilibrium rapidly, with $D$ halving each generation when $c = 0.5$. Tightly linked loci retain LD for many generations.

**Example**

Two loci with $c = 0.01$ have initial disequilibrium $D_0 = 0.2$.

$$D_{100} = 0.2 \times (0.99)^{100} \approx 0.2 \times 0.366 = 0.0732$$

After 100 generations, about 37% of the initial LD remains. For $c = 0.1$, the remaining fraction after 100 generations is $0.9^{100} \approx 2.7\times10^{-5}$, which is effectively zero.

#### Equilibrium Expectation under Drift and Recombination

In a finite population of effective size $N_e$ at mutation–drift–recombination equilibrium, the expected $r^2$ between two loci with scaled recombination rate $\rho = 4N_ec$ is approximated by the classical Sved (1971) result:

$$E[r^2] \approx \frac{1}{1 + 4N_ec}$$

An extended form that accounts for finite sample size $n$ is often written:

$$E[r^2] \approx \frac{1}{1 + 4N_ec} + \frac{1}{n}$$

This approximation holds for small $c$ and assumes constant $N_e$; it deviates for rare alleles and for populations with changing size [Inference: the magnitude of the deviation depends on demographic history]. Because $E[r^2]$ depends on $N_e c$, LD decay curves have been used to estimate historical effective population size as a function of time, with larger distances reflecting more recent history.

#### LD Decay Across Physical Distance

Because $c$ increases with physical distance, LD declines with distance between sites. The distance at which $r^2$ falls to half its maximum, or below a threshold such as 0.2, is a common summary of local LD extent. Typical values differ widely among species and populations, reflecting differences in $N_e$, recombination rate, mating system, and demographic history:

| Population type | Typical LD extent (qualitative) |
| --- | --- |
| Large outbreeding populations (for example, *Drosophila melanogaster*) | Very short, often under a kilobase to a few kilobases |
| Human non-African populations | Tens of kilobases |
| Domesticated livestock breeds with small $N_e$ | Often hundreds of kilobases or more |
| Selfing species (for example, *Arabidopsis thaliana*, many crops) | Long, from tens to hundreds of kilobases |

These values are approximate and vary by genomic region and cohort.

```python
import numpy as np

def expected_r2(Ne, c, n=None):
    """Sved (1971) approximation for expected r^2 under drift and recombination."""
    r2 = 1.0 / (1.0 + 4.0 * Ne * c)
    if n is not None:
        r2 += 1.0 / n
    return r2

Ne = 10_000
for c in [1e-6, 1e-5, 1e-4, 1e-3, 1e-2]:
    print(f"c={c:<7} E[r^2]={expected_r2(Ne, c):.4f}")
```

**Output**



```
c=1e-06   E[r^2]=0.9615
c=1e-05   E[r^2]=0.7143
c=0.0001  E[r^2]=0.2000
c=0.001   E[r^2]=0.0244
c=0.01    E[r^2]=0.0025
```

### Recombination, Hitchhiking, and the Basis of Sweeps

#### Genetic Hitchhiking

Maynard Smith and Haigh (1974) introduced the term **genetic hitchhiking**. A new beneficial mutation arises on one chromosome. As selection raises its frequency, the specific combination of alleles at linked sites on that chromosome rises in frequency along with it. Neutral variants on other haplotypes are lost. Recombination can transfer the beneficial allele onto new backgrounds during the sweep, allowing some variation to escape. Sites farther from the selected locus (larger $c$) are more likely to recombine away.

#### Width of the Sweep Footprint

For a hard sweep from a single new mutation with additive selection coefficient $s$ in a diploid population of effective size $N_e$, the size of the affected region is approximately proportional to $s/c$ per unit recombination distance. Kaplan, Hudson, and Langley (1989) and Stephan, Wiehe, and Lenz (1992) gave the relevant derivations. A commonly cited approximation for the expected reduction in diversity at a neutral site with recombination rate $r$ per base pair at distance $d$ from the selected site is:

$$\frac{\pi}{\pi_0} \approx \frac{1}{1 + \dfrac{\alpha}{\;\;\cdot\;\;}}\quad\text{(see the explicit form below)}$$

The explicit form is:

$$\frac{\pi}{\pi_0} \approx \frac{d_{\text{eff}}}{d_{\text{eff}} + \dfrac{\bar{\alpha}}{\;\;}}$$

These shorthand expressions vary across papers, so a more careful statement is used here. In the commonly used parameterization of Kaplan et al. (1989), diversity at a neutral site at recombination distance $r d$ from the sweep is reduced by a factor that depends on the ratio:

$$\frac{\rho d}{\alpha}\qquad \text{with}\qquad \alpha = 2N_es$$

where $\rho = 4N_er$ is the population-scaled recombination rate per base pair, $d$ is distance in base pairs, and $\alpha = 2N_es$ is the scaled selection strength. The width of the swept region scales roughly as:

$$L_{sweep} \propto \frac{s}{r\,\ln(2N_es)}$$

In words: stronger selection (larger $s$), lower recombination rates, and smaller $\ln(2N_es)$ all widen the footprint. The sweep takes roughly $\dfrac{2\ln(2N_es)}{s}$ generations to complete, which defines the window of time during which recombination can break up the hitchhiking haplotype [Inference: constants in these approximations vary with dominance and the details of the model, so they should be treated as scaling relations rather than exact predictions].

```mermaid
flowchart TD
    A["New beneficial mutation arises on one haplotype"] --> B["Positive selection raises allele frequency"]
    B --> C["Linked neutral variants hitchhike on the same haplotype"]
    B --> D["Recombination moves the beneficial allele onto new backgrounds"]
    C --> E["Reduced diversity near selected site"]
    D --> F["Diversity recovers with distance from selected site"]
    E --> G["Selective sweep footprint"]
    F --> G
    G --> H["Mutation and recombination gradually restore variation and erode LD"]
```

### Types of Selective Sweeps

#### Classic (Hard) Sweeps

A **hard sweep** occurs when a single copy of a beneficial mutation, arising once, rises to fixation. Almost all chromosomes in the post-sweep population descend from the one carrying the mutation, so a single haplotype dominates the region. Hard sweeps leave:

- Strongly reduced nucleotide diversity ($\pi$) around the selected site.
- A single high-frequency haplotype.
- An excess of rare variants (from new mutations after the sweep).
- Extended LD on each *side* of the selected site, but low LD *across* the site (see below).

#### Soft Sweeps

Soft sweeps involve multiple haplotypes carrying the beneficial allele. Two main routes produce them:

1. **Soft sweep from standing genetic variation (SGV):** the beneficial allele was already present, possibly on several haplotypes, before the environment changed.
2. **Soft sweep from recurrent mutation:** the beneficial mutation arises independently multiple times, on different backgrounds, during the sweep.

Pennings and Hermisson (2006) showed that the relevant parameter is $\theta = 4N_e\mu$ for the beneficial mutation rate. When $\theta \ll 1$, hard sweeps are expected; when $\theta \gtrsim 1$, soft sweeps become common because multiple origins appear before the first copy fixes. The consequence is that diversity is reduced less than in a hard sweep and multiple haplotypes persist.

#### Partial Sweeps

A **partial (incomplete) sweep** occurs when the beneficial allele has risen to intermediate frequency but has not yet fixed. Causes include recent onset of selection, balancing selection acting at higher frequency, or negative frequency dependence. Partial sweeps are best detected using haplotype-based methods that compare long haplotypes carrying the derived allele to the background, because diversity-based methods lose power when the allele is not at high frequency.

#### Comparison

| Feature | Hard sweep | Soft sweep (SGV) | Soft sweep (recurrent mutation) | Partial sweep |
| --- | --- | --- | --- | --- |
| Origin of beneficial allele | Single new mutation | Pre-existing variant, several backgrounds | Multiple independent mutations | Any |
| Number of sweeping haplotypes | One | Several | Several | One or more, not yet fixed |
| Reduction in $\pi$ | Strong | Moderate to weak | Moderate to weak | Variable |
| Haplotype diversity | Low | Higher | Higher | Depends on frequency |
| Detection by $\pi$/Tajima's D | Good | Poor | Poor | Poor |
| Detection by haplotype methods ($H12$, EHH) | Good | Good (with $H12$/$H2/H1$) | Good | Good (iHS, XP-EHH) |

#### Related Selection Models

- **Selective sweeps from complete selection** are one end of a continuum that includes **polygenic adaptation**, in which many loci of small effect each shift slightly in frequency and no single locus shows a sweep-like footprint [Inference: the relative contribution of sweeps versus polygenic shifts to adaptation is an active research question].
- **Background selection (BGS):** recurrent purifying selection removes deleterious variants and the neutral variants linked to them, reducing diversity in regions with a high density of functional sites or low recombination. BGS also reduces diversity and can distort the site frequency spectrum, so it is an important alternative explanation for sweep-like patterns.
- **Balancing selection:** maintains variants at intermediate frequency; it produces the opposite signature, with elevated diversity and old haplotypes around the selected site.

### Signatures of Selective Sweeps

#### Reduced Diversity

Under a hard sweep, nucleotide diversity ($\pi$ or Watterson's $\theta_W$) is reduced near the selected site, with recovery toward the genomic background at increasing distance. The depth and width of the "valley" depend on $s$, $N_e$, and the local recombination rate. Because mutation rate variation also changes diversity, a standard control is the ratio of polymorphism to divergence (the HKA test; Hudson, Kreitman, and Aguadé 1987), since neutral divergence is unaffected by sweeps within a species.

#### Skewed Site Frequency Spectrum

After a sweep, new mutations arise on the swept haplotype and are initially rare. The resulting site frequency spectrum has:

- An **excess of rare variants**, so Tajima's $D$ is negative.
- An **excess of high-frequency derived alleles** immediately next to the selected site, so Fay and Wu's $H$ becomes negative. This pattern results from hitchhiking of derived alleles to high frequency and is not strongly produced by demographic expansion, making $H$ useful for distinguishing sweeps from simple population growth.

$$D = \frac{\hat\theta_\pi - \hat\theta_W}{\sqrt{\widehat{\mathrm{Var}}(\hat\theta_\pi - \hat\theta_W)}}$$



$$H = \hat\theta_\pi - \hat\theta_H$$

Here $\hat\theta_\pi$ is the average number of pairwise differences, $\hat\theta_W$ is Watterson's estimator based on the number of segregating sites, and $\hat\theta_H$ is Fay and Wu's estimator that weights sites by the square of the derived allele count.

#### Linkage Disequilibrium Pattern

The LD signature of a hard sweep has a distinctive spatial structure, described by Kim and Nielsen (2004) and Stephan et al. (2006):

- **High LD on each side** of the selected site, because all chromosomes on one side share the same hitchhiking haplotype segment.
- **Low LD across** the selected site, because recombination between the two flanks during the sweep recombines the left and right flanks with different histories. Each flank is nearly monomorphic but their association is weak.

This asymmetric structure is used in the $\omega$ statistic (Kim and Nielsen 2004), defined for a window of $S$ SNPs split at a position $\ell$ into left and right sets:

$$\omega_\ell = \frac{\left[\dbinom{\ell}{2} + \dbinom{S-\ell}{2}\right]^{-1}\left(\sum_{i,j \in L} r^2_{ij} + \sum_{i,j \in R} r^2_{ij}\right)}{\left[\ell(S-\ell)\right]^{-1}\sum_{i \in L,\, j \in R} r^2_{ij}}$$

The numerator is the mean LD *within* each side; the denominator is the mean LD *between* the two sides. A large $\omega$ means high within-side LD relative to between-side LD, consistent with a sweep.

#### Extended Haplotype Homozygosity

For a core site with alleles $c$, EHH at distance $x$ from the core is:

$$\mathrm{EHH}_c(x) = \frac{\sum_{h=1}^{k}\binom{n_h}{2}}{\binom{n_c}{2}}$$

where $n_c$ is the number of chromosomes with core allele $c$, $k$ is the number of distinct extended haplotypes at distance $x$, and $n_h$ is the count of each haplotype $h$. EHH starts at 1 at the core and decays toward 0. A beneficial allele that has risen quickly retains a high EHH over a long distance relative to the ancestral allele, because recombination has had little time to break up the haplotype.

#### Summary of Signatures

| Signature | Hard sweep | Soft sweep | Partial sweep |
| --- | --- | --- | --- |
| Reduced $\pi$ | Strong | Weak to moderate | Weak |
| Negative Tajima's $D$ | Yes | Weaker | Weak |
| Negative Fay and Wu's $H$ | Yes | Weaker | Yes (high-frequency derived alleles) |
| Elevated LD flanking selected site | Yes | Moderate | Yes (on the derived haplotype) |
| Low LD across selected site | Yes | Reduced | Variable |
| Long shared haplotype | One dominant | Several | One on the derived background |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img" aria-label="Selective sweep diversity valley (svg_diagram)">
<title>Hard Sweep Diversity Valley and LD Pattern (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Hard Sweep: Diversity Valley and LD (svg_diagram)</text>
<line x1="60" y1="170" x2="680" y2="170" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="170" stroke="currentColor" stroke-width="1.5" />
<text x="20" y="115" font-size="12" fill="currentColor" transform="rotate(-90 20 115)" text-anchor="middle">Diversity (π)</text>
<path d="M60 70 L200 70 C260 70 290 150 370 150 C450 150 480 70 540 70 L680 70" fill="none" stroke="#3b82f6" stroke-width="2.5" />
<line x1="370" y1="50" x2="370" y2="180" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="370" y="196" text-anchor="middle" font-size="12" fill="#dc2626">Selected site</text>
<text x="130" y="62" text-anchor="middle" font-size="11" fill="currentColor">Neutral background</text>
<text x="610" y="62" text-anchor="middle" font-size="11" fill="currentColor">Neutral background</text>
<text x="370" y="140" text-anchor="middle" font-size="11" fill="currentColor">Valley</text>
<line x1="60" y1="300" x2="680" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="215" x2="60" y2="300" stroke="currentColor" stroke-width="1.5" />
<text x="20" y="258" font-size="12" fill="currentColor" transform="rotate(-90 20 258)" text-anchor="middle">LD (r²)</text>
<path d="M200 300 L230 240 L290 228 L350 232 L360 300" fill="#f97316" fill-opacity="0.35" stroke="#f97316" stroke-width="2" />
<path d="M380 300 L390 232 L450 228 L510 240 L540 300" fill="#f97316" fill-opacity="0.35" stroke="#f97316" stroke-width="2" />
<line x1="370" y1="215" x2="370" y2="305" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="290" y="320" text-anchor="middle" font-size="11" fill="currentColor">High LD within flank</text>
<text x="450" y="320" text-anchor="middle" font-size="11" fill="currentColor">High LD within flank</text>
<text x="370" y="340" text-anchor="middle" font-size="11" fill="currentColor">Low LD across the selected site</text>
</svg>

### Detection Methods

#### Overview of Approaches

| Class | Principle | Representative Methods |
| --- | --- | --- |
| Site frequency spectrum (SFS)-based | Detect an excess of rare and high-frequency derived alleles | Tajima's $D$, Fay and Wu's $H$, composite likelihood ratio (CLR; SweepFinder, SweeD) |
| LD-based | Detect the characteristic pattern of LD flanking the site | $\omega$ statistic (OmegaPlus) |
| Haplotype-based (single population) | Long, high-frequency haplotypes | iHS, nSL, $H1$, $H12$, $H2/H1$ |
| Cross-population | Compare haplotype length or differentiation between populations | XP-EHH, XP-CLR, $F_{ST}$, PBS |
| Machine learning | Train classifiers on simulated sweeps | diploS/HIC, evoNet, SWIF(r) |

#### Composite Likelihood Ratio Tests

The method of Kim and Stephan (2002) and Nielsen et al. (2005) compares the likelihood of the observed local SFS under a sweep model with its likelihood under the genome-wide background SFS. For each genomic position, the composite likelihood ratio is:

$$\mathrm{CLR}(x) = 2\left[\ln \mathcal{L}_{sweep}(x) - \ln \mathcal{L}_{neutral}\right]$$

Here likelihoods are composite because they treat sites as independent, ignoring LD among them. Because sites are not independent, the CLR does not follow a standard $\chi^2$ distribution, and significance is obtained by comparison with neutral simulations. Using the empirical genome-wide SFS as the null makes the test more robust to demography than a purely theoretical neutral model.

#### Integrated Haplotype Score (iHS)

Voight et al. (2006) defined iHS using the integrated EHH (iHH) of each allele:

$$\mathrm{iHS} = \ln\left(\frac{\mathrm{iHH}_A}{\mathrm{iHH}_D}\right)$$

Here $\mathrm{iHH}_A$ and $\mathrm{iHH}_D$ are the areas under the EHH decay curve (integrated over distance, often against genetic or physical position) for the ancestral and derived alleles. Values are standardized in frequency bins of the derived allele, so that large positive or negative scores indicate unusually long haplotypes on one allele relative to the other. iHS has the most power for partial sweeps where the allele is at intermediate frequency (roughly 0.2–0.8) and has little power once the allele is fixed, because there is no within-population comparison available when only one core allele remains. Its cross-population counterpart, XP-EHH (Sabeti et al. 2007), compares EHH between two populations and detects sweeps that are fixed or nearly fixed in one population.

#### Haplotype Homozygosity Statistics: H12 and H2/H1

Garud et al. (2015) introduced statistics based on haplotype frequencies. Let $p_1 \ge p_2 \ge \dots \ge p_n$ be the frequencies of distinct haplotypes in a window.

$$H1 = \sum_{i=1}^{n} p_i^2$$



$$H12 = (p_1 + p_2)^2 + \sum_{i=3}^{n} p_i^2$$



$$H2/H1 = \frac{H1 - p_1^2}{H1}$$

$H1$ is expected haplotype homozygosity. $H12$ merges the two most frequent haplotypes into one class, which keeps power for soft sweeps with two high-frequency haplotypes. The ratio $H2/H1$, where $H2 = H1 - p_1^2$, is used after a significant $H12$ signal to distinguish hard sweeps (small $H2/H1$, since one haplotype dominates) from soft sweeps (larger $H2/H1$, since several haplotypes are common).

**Example**

A window contains 20 chromosomes with haplotype counts 12, 4, 2, 1, 1.

Frequencies: $p = (0.60,\,0.20,\,0.10,\,0.05,\,0.05)$.

$$H1 = 0.36 + 0.04 + 0.01 + 0.0025 + 0.0025 = 0.415$$



$$H12 = (0.80)^2 + 0.01 + 0.0025 + 0.0025 = 0.655$$



$$H2/H1 = \frac{0.415 - 0.36}{0.415} \approx 0.133$$

The small $H2/H1$ together with elevated $H12$ would be consistent with a hard sweep.

```python
import numpy as np

def garud_stats(counts):
    counts = np.sort(np.asarray(counts, dtype=float))[::-1]
    p = counts / counts.sum()
    H1 = np.sum(p**2)
    H12 = (p[0] + p[1])**2 + np.sum(p[2:]**2) if len(p) > 1 else H1
    H2 = H1 - p[0]**2
    return H1, H12, H2 / H1

H1, H12, ratio = garud_stats([12, 4, 2, 1, 1])
print(f"H1 = {H1:.4f}, H12 = {H12:.4f}, H2/H1 = {ratio:.4f}")
```

**Output**



```
H1 = 0.4150, H12 = 0.6550, H2/H1 = 0.1325
```

#### Computing LD Decay from Genotype Data

The following example uses `scikit-allel`, a standard Python library for population genomics, to compute pairwise $r^2$ for a block of SNPs and plot the decay. This is a sketch: replace the file name and genomic region with your own data.

```python
import numpy as np
import allel

# Load a VCF region into memory (placeholder path and region)
callset = allel.read_vcf("population.vcf.gz", region="chr1:1-1000000",
                         fields=["calldata/GT", "variants/POS"])
gt = allel.GenotypeArray(callset["calldata/GT"])
pos = callset["variants/POS"]

# Keep biallelic SNPs; convert to alternate-allele counts (n_variants x n_samples)
ac = gt.count_alleles()
keep = ac.is_biallelic_01() & (ac.min(axis=1) >= 5)
gn = gt.compress(keep, axis=0).to_n_alt()
pos = pos[keep]

# Pairwise r (Rogers-Huff approximation for unphased genotypes)
r = allel.rogers_huff_r(gn)
r2 = squareform_r2 = None  # placeholder removed below

from scipy.spatial.distance import squareform
r2 = squareform(r**2)

# Distance matrix and decay summary
dist = np.abs(pos[:, None] - pos[None, :])
iu = np.triu_indices_from(r2, k=1)
d, v = dist[iu], r2[iu]

bins = np.logspace(2, 5.5, 20)
idx = np.digitize(d, bins)
for b in range(1, len(bins)):
    sel = idx == b
    if sel.sum() > 0:
        print(f"{bins[b-1]:>9.0f}-{bins[b]:>9.0f} bp  mean r2 = {v[sel].mean():.3f}")
```

Output depends entirely on the dataset. Expect mean $r^2$ to decline with distance, with the rate of decline determined by the species, the population, and local recombination.

#### Tools and Software

| Tool | Purpose | Notes |
| --- | --- | --- |
| PLINK / PLINK 2 | LD calculation, LD pruning, clumping | Widely used for GWAS preprocessing |
| PopLDdecay | LD decay curves | Fast, VCF-based |
| scikit-allel | LD, EHH, iHS, nSL, SFS statistics in Python | Programmatic and scriptable |
| selscan | iHS, XP-EHH, nSL | Command-line EHH-based scans |
| rehh | EHH, iHS, XP-EHH in R | Includes visualization |
| SweepFinder2 / SweeD | CLR-based sweep detection | SFS-based; scale to whole genomes |
| OmegaPlus | $\omega$ statistic | LD-based; efficient on large data |
| H12 (Garud et al. software) | $H12$ and $H2/H1$ scans | Haplotype-based |
| msprime / SLiM / discoal | Simulation under sweep and neutral models | Used for null distributions and training sets |
| diploS/HIC, SWIF(r) | Machine-learning classification | Trained on simulations |

Version-specific command-line options and defaults change between releases, so consult each tool's current documentation.

### Simulating Sweeps for Null Distributions

Because demography, background selection, and recombination variation can all mimic sweeps, genome-scan thresholds are usually set by simulation. A typical workflow:

1. Infer a demographic model from genome-wide data.
2. Simulate neutral data under that model matching sample size, window size, and recombination map.
3. Simulate sweep scenarios (hard and soft, with ranges of $s$, sweep age, and starting frequency).
4. Compute the chosen statistics for all simulated datasets.
5. Set thresholds on the neutral distribution and estimate power from the sweep distribution.

```python
import msprime
import numpy as np

# Neutral simulation under a simple bottleneck demography
demography = msprime.Demography()
demography.add_population(name="pop", initial_size=10_000)
demography.add_population_parameters_change(time=200, initial_size=1_000)
demography.add_population_parameters_change(time=300, initial_size=10_000)

ts = msprime.sim_ancestry(
    samples=50,                # 50 diploid individuals
    demography=demography,
    sequence_length=100_000,
    recombination_rate=1e-8,
    random_seed=42,
)
ts = msprime.sim_mutations(ts, rate=1e-8, random_seed=42)

print("Segregating sites:", ts.num_sites)
print("Pairwise diversity (pi):", ts.diversity())
print("Tajima's D:", ts.Tajimas_D())
```

**Output**

The numbers depend on the random seed and library version. Under this bottleneck, Tajima's $D$ may differ from 0 even though no selection is present, which illustrates why demography must be modelled when interpreting sweep scans.

### Confounding Factors and Alternative Explanations

| Confounder | Effect | Mitigation |
| --- | --- | --- |
| Population bottlenecks and expansions | Shift the SFS genome-wide (negative or positive $D$) and inflate LD | Compare with genome-wide empirical distribution; simulate demography; use outlier approaches |
| Background selection | Reduces diversity and skews the SFS in regions of low recombination and high gene density | Include recombination rate and functional density as covariates; model BGS explicitly; use methods like SFS-conditioned on BGS maps |
| Population structure and admixture | Generates long-range LD and haplotype sharing | Analyze within homogeneous populations; use local ancestry inference |
| Variation in mutation rate | Changes diversity without selection | Normalize by divergence (HKA-type approaches) |
| Variation in recombination rate | Low-recombination regions show reduced diversity and extended haplotypes | Use accurate genetic maps; use recombination-aware statistics |
| Genotyping, phasing, and ascertainment bias | Distorts the SFS and haplotype structure | Use whole-genome sequencing data; apply careful filtering; test sensitivity to phasing error |
| Alignment and structural variation errors | Create false diversity valleys or peaks | Mask low-mappability regions; filter by coverage |
| Ghost selection and incomplete sweeps | Reduce or distort expected signals | Use multiple complementary statistics |
| Sweep age | Signatures decay as mutation and recombination restore variation; the detectable window is on the order of $0.1$–$0.5\times 4N_e$ generations [Inference: this is an approximate rule that varies by statistic and selection strength] | Match methods to the plausible time scale |

An important debate concerns how common **hard sweeps** are in natural populations. Some analyses of *Drosophila* have reported abundant sweep signals, whereas analyses of humans have argued that classic hard sweeps are rare and that soft sweeps, partial sweeps, or polygenic adaptation are more prevalent [Inference: published conclusions differ with the methods and demographic models used, and the question remains unresolved].

### Empirical Examples

- **Lactase persistence in humans:** variants regulating *LCT* expression have risen to high frequency in populations with a history of dairying. These variants show long haplotypes and elevated EHH relative to the ancestral allele. Different causal variants have risen in European, African, and Middle Eastern populations, an example of convergent adaptation with partial or soft-sweep features across populations.
- **Malaria resistance (*HbS*, *G6PD*, Duffy-null):** malaria-protective alleles show extended haplotypes consistent with recent positive selection, although the underlying selection regime (balancing versus directional) varies among them.
- **Insecticide resistance in *Drosophila melanogaster* (*Ace*, *Cyp6g1*):** classic examples of sweeps in a species with very large $N_e$. *Cyp6g1* shows evidence of a hard sweep involving an insertion of a transposable element, whereas some resistance mutations at *Ace* occurred recurrently and produced soft-sweep patterns.
- **Domestication loci in crops (for example, *teosinte branched1* in maize; *Waxy* in rice):** strong artificial selection produced reduced diversity and extended LD around key genes, and sweep scans have been used to identify candidate domestication genes.
- **Adaptive coat color in mice (*Mc1r*, *Agouti*):** population-specific selection on pigmentation alleles with local sweep signals in several species.
- **Antimalarial drug resistance in *Plasmodium falciparum* (*pfcrt*, *dhfr*, *dhps*):** among the best-documented sweeps, with very large, extended low-diversity regions because of low recombination in this parasite and strong drug-driven selection. Soft sweeps appear for some resistance loci.

### Applications of LD and Sweeps

- **Association mapping (GWAS):** LD between genotyped SNPs and unobserved causal variants lets array and sequencing studies detect associations. LD structure determines SNP tagging efficiency and fine-mapping resolution.
- **Genotype imputation:** LD from a reference panel predicts unobserved genotypes in study samples.
- **Inference of effective population size:** the slope and level of LD decay encode historical $N_e$.
- **Estimating recombination rates:** population-based LD methods (for example, LDhat, pyrho, LDhelmet) infer fine-scale recombination maps.
- **Detecting adaptation:** genome scans for sweeps identify candidate loci for functional follow-up, including genes under selection in pathogens, crops, and domesticated animals.
- **Conservation genetics:** LD-based estimates of contemporary $N_e$ are used to monitor small and endangered populations.
- **Admixture dating:** the decay of ancestry-induced LD with distance provides an estimate of the number of generations since admixture.

**Key Points**

- LD measures non-random association among alleles. $D$, $D'$, and $r^2$ capture different aspects, and $r^2$ is the relevant measure for tagging and GWAS power.
- In a randomly mating population, recombination erodes LD at rate $c$ per generation: $D_t = D_0(1-c)^t$. Drift, admixture, mutation, selection, and non-random mating generate LD.
- Under drift–recombination balance, $E[r^2] \approx 1/(1+4N_ec)$, which links LD decay to effective population size.
- A hard sweep arises from one new beneficial mutation; soft sweeps arise from multiple haplotypes (standing variation or recurrent mutation); partial sweeps are incomplete.
- Sweep signatures include reduced diversity, an excess of rare and high-frequency derived alleles, elevated LD on each side of the selected site with low LD across it, and extended haplotype homozygosity.
- Different statistics target different sweep types: SFS-based tests for hard sweeps, iHS for partial sweeps, $H12$ and $H2/H1$ for hard versus soft sweeps, and XP-EHH for population-specific sweeps.
- Demography, background selection, and recombination and mutation rate variation can mimic sweeps. Robust inference relies on simulation-based nulls, multiple statistics, and functional validation.

**Conclusion**

Linkage disequilibrium records the history of mutation, recombination, drift, demography, and selection in the genome, and selective sweeps are one of the clearest cases where selection reshapes that pattern. The width and depth of a sweep footprint depend on the strength of selection, the recombination rate, and the time since the sweep. Because the signature of a sweep depends on its type (hard, soft, or partial), no single statistic detects them all, and confident inference of adaptation requires combining complementary statistics, modelling demography and background selection, and testing candidates with functional evidence.

**Related Topics**

- Hardy–Weinberg equilibrium and allele-frequency change
- Genetic drift, effective population size, and the coalescent
- Background selection and genetic hitchhiking models
- Site frequency spectrum and neutrality tests (Tajima's $D$, Fay and Wu's $H$)
- Recombination rate variation and hotspots
- Balancing selection and its genomic signatures
- Polygenic adaptation and the breeder's equation
- Association mapping, fine-mapping, and genotype imputation
- Admixture and local ancestry inference
- Machine-learning methods for detecting selection
- Convergent evolution and parallel adaptation