## Modes of Natural Selection


### Overview

**Natural selection** is the differential survival and reproduction of individuals owing to heritable differences in phenotype. It is not a single process with a single outcome. Its evolutionary consequences depend on how fitness relates to the trait or genotype, whether the relationship is constant, and which component of the life cycle it acts on. Population geneticists and evolutionary biologists therefore classify selection into **modes**, each with characteristic effects on trait means, variances, allele frequencies, and genetic diversity.

**Key Points**

- The three classical modes, **directional**, **stabilizing**, and **disruptive** selection, are defined by how selection reshapes the phenotypic distribution of a quantitative trait.
- At the level of a single locus, selection is classified as **positive (directional)**, **purifying (negative)**, or **balancing**, each leaving distinct signatures in genetic variation.
- Selection can also be classified by the source of fitness differences: viability, fecundity, sexual selection, kin selection, and multilevel selection.
- Which mode operates, and how strongly, depends on the environment. Changing environments can switch the mode over time or space.
- The outcome always depends on heritability, population size, and competing forces such as drift, mutation, and gene flow.

### Foundational Concepts (Refreshers)

- **Fitness**: the expected contribution of a genotype or phenotype to the next generation. **Relative fitness** $w$ scales fitness against a reference (often the population mean $\bar{w}$ or the fittest type). The **selection coefficient** is $s = 1 - w$ for a type less fit than the reference.
- **Allele frequency**: the proportion of gene copies in a population that are a given allele. For a biallelic locus, the two frequencies are $p$ and $q = 1 - p$.
- **Quantitative trait**: a continuously varying phenotype (such as body size or beak depth) influenced by many loci and the environment. Its phenotypic variance is $V_P$.
- **Narrow-sense heritability**: $h^2 = V_A/V_P$, the fraction of phenotypic variance due to additive genetic effects. It determines how much of the phenotypic shift from selection is transmitted to the next generation.
- **Selection differential** $S$: the difference between the mean phenotype of the individuals that reproduce (weighted by fitness) and the mean of the whole population before selection.
- **Genetic drift**: random change in allele frequency due to finite population size, with strength governed by the effective population size $N_e$.

### Classification Frameworks

Selection can be classified along several independent axes.

| Axis | Categories |
| --- | --- |
| Effect on phenotype distribution | Directional, stabilizing, disruptive |
| Effect on allelic variation at a locus | Positive (directional), purifying (negative), balancing |
| Source or component of fitness | Viability, fecundity, sexual, gametic, kin, group (multilevel) |
| Strength of environmental feedback | Hard selection, soft selection |
| Dependence on frequency | Frequency-independent, positive and negative frequency-dependent |
| Dependence on density | Density-independent, density-dependent ($r$- and $K$-selection) |
| Agent | Natural, sexual, artificial |

```mermaid
flowchart TD
    NS["Modes of Natural Selection"]
    NS --> PH["By effect on phenotype distribution"]
    NS --> GE["By effect on allelic variation"]
    NS --> SO["By source of fitness differences"]
    NS --> DE["By dependence on context"]

    PH --> DIR["Directional"]
    PH --> STA["Stabilizing"]
    PH --> DIS["Disruptive"]

    GE --> POS["Positive selection"]
    GE --> PUR["Purifying selection"]
    GE --> BAL["Balancing selection"]
    BAL --> OD["Overdominance"]
    BAL --> NFD["Negative frequency dependence"]
    BAL --> SPT["Spatial or temporal variation"]

    SO --> VIA["Viability"]
    SO --> FEC["Fecundity"]
    SO --> SEX["Sexual selection"]
    SO --> KIN["Kin and group selection"]

    DE --> FD["Frequency dependence"]
    DE --> DD["Density dependence"]
    DE --> HS["Hard vs soft selection"]
```

### Modes Based on Effect on the Phenotypic Distribution

(svg_diagram) The figure below shows the three classical modes. Gray shapes are the trait distribution, blue curves are fitness as a function of trait value, and arrows show the direction of change in the distribution.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Three Classical Modes of Selection on a Quantitative Trait (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Three Classical Modes of Selection (svg_diagram)</text>
<g transform="translate(15,40)">
<path d="M0,200 C40,200 70,70 100,70 C130,70 160,200 200,200 Z" fill="#cccccc" fill-opacity="0.7" stroke="#888888" />
<path d="M0,190 Q120,170 200,60" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<line x1="0" y1="200" x2="200" y2="200" stroke="#333333" stroke-width="1.2" />
<line x1="100" y1="215" x2="155" y2="215" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="100" y="240" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Directional</text>
<text x="100" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">mean shifts</text>
</g>
<g transform="translate(255,40)">
<path d="M0,200 C40,200 70,70 100,70 C130,70 160,200 200,200 Z" fill="#cccccc" fill-opacity="0.7" stroke="#888888" />
<path d="M0,190 Q100,20 200,190" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<line x1="0" y1="200" x2="200" y2="200" stroke="#333333" stroke-width="1.2" />
<line x1="30" y1="215" x2="85" y2="215" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="170" y1="215" x2="115" y2="215" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="100" y="240" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Stabilizing</text>
<text x="100" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">variance shrinks</text>
</g>
<g transform="translate(495,40)">
<path d="M0,200 C40,200 70,70 100,70 C130,70 160,200 200,200 Z" fill="#cccccc" fill-opacity="0.7" stroke="#888888" />
<path d="M0,70 Q100,240 200,70" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<line x1="0" y1="200" x2="200" y2="200" stroke="#333333" stroke-width="1.2" />
<line x1="90" y1="215" x2="35" y2="215" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="110" y1="215" x2="165" y2="215" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="100" y="240" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Disruptive</text>
<text x="100" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">variance grows, may become bimodal</text>
</g>

<text x="360" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#555555`">Gray = trait distribution | Blue = fitness function | Horizontal axis = trait value</text>

</svg>

#### Directional Selection

**Definition**: Fitness increases (or decreases) monotonically with trait value, so one extreme is favored. The population mean shifts toward the favored extreme over generations.

**Fitness function** (a simple exponential form, with $\beta$ the strength of selection):

$$w(z) \propto e^{\beta z}$$

**Response to selection** is given by the breeder's equation:

$$R = h^2 S$$

where $R$ is the change in the trait mean between generations and $S$ is the selection differential. The **selection gradient** is $\beta = S / V_P$ (selection differential divided by phenotypic variance, using relative fitness).

**Genetic consequences**:

- Favored alleles increase in frequency. For a beneficial new mutation, this can produce a **selective sweep** that reduces nearby neutral diversity through genetic hitchhiking.
- Genetic variance in the trait is eventually eroded as favored alleles near fixation, unless mutation or gene flow replenish variation.
- The response eventually slows or stops if the trait approaches an optimum, runs out of genetic variation, or meets trade-offs.

**Examples**:

- **Peppered moth (*Biston betularia*)**: dark morphs were favored in industrial soot-darkened habitats. The causal variant maps to a transposable-element insertion in the *cortex* gene.
- **Darwin's finch (*Geospiza fortis*) beak depth**: after a severe drought, deeper-beaked birds survived better on hard seeds, and the next generation had larger beaks, consistent with heritable variation.
- **Antibiotic resistance**: resistance alleles are favored when the drug is present, and can carry costs when it is absent.
- **Lactase persistence** in pastoralist human populations, with strong positive selection signals at the *LCT* regulatory region.

#### Stabilizing Selection

**Definition**: Intermediate phenotypes have the highest fitness and extreme phenotypes are disfavored. The mean stays near the optimum, while variance is reduced.

**Gaussian fitness function** with optimum $\theta$ and width $\omega$ (smaller $\omega$ means stronger selection):

$$w(z) = \exp\!\left(-\frac{(z - \theta)^2}{2\omega^2}\right)$$

If the trait is normally distributed with mean $\mu$ and variance $\sigma^2$, the distribution after selection is also normal, with:

$$\mu_s = \frac{\mu\,\omega^2 + \theta\,\sigma^2}{\omega^2 + \sigma^2} \qquad\qquad \sigma_s^2 = \frac{\sigma^2\,\omega^2}{\omega^2 + \sigma^2}$$

When $\mu = \theta$, the mean is unchanged and the variance is reduced. The **quadratic selection gradient** is:

$$\gamma = -\frac{1}{\omega^2 + \sigma^2} \quad (\text{when } \mu = \theta)$$

A negative $\gamma$ indicates stabilizing selection.

**Genetic consequences**:

- Phenotypic and additive genetic variance are reduced, but **mutation–selection balance** typically maintains some standing variation.
- Genetic polymorphism may persist at individual loci, with contributing alleles balancing each other so that the net phenotype stays near the optimum (for example, compensatory effects).
- It promotes **canalization**: evolution of developmental buffering that reduces phenotypic variability.
- Over long timescales it can conserve phenotypes (morphological stasis) even while underlying genetic composition changes (for example, drift among alleles with equivalent phenotypic effects).

**Examples**:

- **Human birth weight**: classic data show lowest mortality at intermediate weights, with higher mortality at very low and very high birth weights. The optimum is approximately 3 to 3.5 kg [approximate; depends on era and medical care].
- **Clutch size in birds**: Lack's hypothesis predicts the most productive clutch size maximizes surviving offspring, because very large broods reduce offspring survival.
- **Gall size in the goldenrod gall fly (*Eurosta solidaginis*)**: selection from parasitoid wasps (disfavoring small galls) and birds (disfavoring large galls) favors intermediate gall sizes.

#### Disruptive (Diversifying) Selection

**Definition**: Both extremes have higher fitness than intermediates. The variance increases and the distribution can become bimodal.

**Example fitness function** (quadratic form, convex):

$$w(z) = 1 + c\,(z - \theta)^2 \qquad (c > 0)$$

The quadratic selection gradient $\gamma$ is positive for disruptive selection.

**Genetic consequences**:

- Phenotypic variance increases, and polymorphism may be maintained.
- If combined with assortative mating or habitat preference, disruptive selection can drive evolution of reproductive isolation. Its role in **sympatric speciation** is debated, and the conditions required are considered restrictive [Inference].
- Generates **polymorphism** (discrete morphs) and **ecological character displacement**.

**Examples**:

- **Black-bellied seedcracker (*Pyrenestes ostrinus*)**: bimodal bill sizes correspond to feeding on soft or hard sedge seeds, with intermediate birds less efficient.
- **Threespine stickleback**: benthic and limnetic ecotypes in post-glacial lakes experience selection against intermediate, hybrid phenotypes in some habitats.
- **Resource polymorphisms** in cichlids, arctic charr, and other fish diversifying in lake environments.

#### Comparison

| Feature | Directional | Stabilizing | Disruptive |
| --- | --- | --- | --- |
| Favored phenotype | One extreme | Intermediate | Both extremes |
| Change in mean | Shifts | Little or none | Little or none |
| Change in variance | Little or reduced | Reduced | Increased |
| Sign of $\beta$ | Nonzero | Near zero | Near zero |
| Sign of $\gamma$ | Near zero | Negative | Positive |
| Typical trigger | New environment, new mutation | Constant environment | Multiple niches, resource polymorphism |
| Genetic outcome | Fixation, sweeps | Maintenance of optimum, canalization | Polymorphism, possible isolation |

### Modes Based on Effect on Allelic Variation

At the genetic level, selection is classified by how it affects allele frequencies at a locus.

#### Positive Selection

Positive selection increases the frequency of a beneficial allele. Under constant additive selection with $w_{11} = 1$, $w_{12} = 1 - s/2$, $w_{22} = 1 - s$, the favored allele $A$ rises most rapidly at intermediate frequency.

The general change in allele frequency for a diploid locus is:

$$\Delta p = \frac{pq\left[p\,(w_{11} - w_{12}) + q\,(w_{12} - w_{22})\right]}{\bar{w}}$$

where $\bar{w} = p^2 w_{11} + 2pq\,w_{12} + q^2 w_{22}$.

The probability that a new beneficial additive mutation escapes loss by drift is approximated by Haldane's result:

$$u \approx 2s \quad (N_e s \gg 1)$$

- **Hard sweep**: a single mutation rises to fixation, sharply reducing linked diversity.
- **Soft sweep**: multiple haplotypes carrying the beneficial allele rise together (from standing variation or recurrent mutation), leaving a weaker diversity signature.
- **Polygenic adaptation**: many loci shift in frequency slightly, with subtle genomic signals.

#### Purifying (Negative) Selection

Purifying selection removes deleterious alleles. It is the most pervasive form of selection and maintains functional conservation.

Under mutation–selection balance with mutation rate $\mu$ and selection coefficient $s$:

$$\hat{q} \approx \frac{\mu}{h\,s} \quad (\text{partially dominant, } h > 0)$$



$$\hat{q} \approx \sqrt{\frac{\mu}{s}} \quad (\text{completely recessive})$$

- **Background selection**: purifying selection against deleterious alleles at linked sites reduces diversity at neighboring neutral sites, especially in low-recombination regions.
- **Nearly neutral dynamics**: when $|N_e s| \lesssim 1$, weakly deleterious alleles behave as effectively neutral and can drift to higher frequency, particularly in small populations.
- A $d_N/d_S$ ratio below 1 in coding sequence is a common signature of purifying selection.

#### Balancing Selection

Balancing selection maintains multiple alleles in a population. Mechanisms include:

**1. Heterozygote advantage (overdominance)**

With $w_{11} = 1 - s$, $w_{12} = 1$, $w_{22} = 1 - t$, the stable interior equilibrium is:

$$\hat{p} = \frac{t}{s + t}$$

The associated segregational genetic load is $L = \dfrac{st}{s+t}$.

*Example*: sickle-cell allele (*HbS*) in malaria-endemic regions, where heterozygotes are partially protected against severe malaria and homozygotes for *HbS* suffer sickle-cell disease.

**2. Negative frequency-dependent selection**

Fitness of a type declines as it becomes common. Rare variants have an advantage, so polymorphism is maintained and frequencies oscillate around or converge to an equilibrium.

*Examples*: MHC and other host–pathogen resistance loci, plant self-incompatibility (S-locus) alleles, and predator search image effects on color morphs.

**3. Spatially varying selection**

Different habitats favor different alleles. Polymorphism is maintained when migration and selection are balanced. Clines in allele frequency across environmental gradients have a characteristic width on the order of $\sigma/\sqrt{s}$, where $\sigma$ is the per-generation dispersal distance and $s$ is the selection coefficient (the exact coefficient depends on the model).

**4. Temporally varying selection**

When selection fluctuates between generations, long-term fitness depends on the **geometric mean** of fitness across generations:

$$W_G = \left(\prod_{t=1}^{T} W_t\right)^{1/T}$$

Polymorphism can be maintained under some conditions (for example, with dominance patterns and overlapping generations or seed banks).

**5. Antagonistic pleiotropy and sexual antagonism**

An allele with opposing fitness effects on different traits, life stages, or sexes can be maintained at intermediate frequency.

**6. Heterozygote disadvantage (underdominance)** is **not** balancing selection. The interior equilibrium is unstable, so whichever allele is more common tends to fix.

#### Summary of Genomic Signatures

| Mode | Typical Signals | Caveats |
| --- | --- | --- |
| Positive (hard sweep) | Reduced diversity, extended haplotype homozygosity, excess of high-frequency derived alleles, negative Tajima's $D$ | Bottlenecks and expansions can mimic these signals |
| Positive (soft sweep, polygenic) | Subtle shifts, hard to detect with single-locus tests | Typically needs trait-level or multi-locus methods |
| Purifying | $d_N/d_S < 1$, low polymorphism at functional sites, background selection | Reduced diversity can also reflect low mutation rate |
| Balancing | Elevated local diversity, intermediate allele frequencies, positive Tajima's $D$, trans-species polymorphism | Population structure and introgression can produce similar patterns |

### Modes Based on the Source of Fitness Differences

#### Viability Selection

Differences in survival to reproductive age. This is the component most often assumed in simple population-genetic models, where genotype frequencies after selection are proportional to initial frequency times viability.

#### Fecundity Selection

Differences in the number of offspring produced by survivors. In many organisms, fecundity increases with body size, so fecundity selection can favor larger size even when viability selection favors smaller size.

#### Sexual Selection

Selection arising from differences in mating or fertilization success.

- **Intrasexual selection**: competition among members of one sex (usually males) for access to mates, favoring weapons, body size, and fighting ability.
- **Intersexual selection (mate choice)**: choosing individuals favor particular traits, leading to ornamentation. Models include Fisherian runaway (genetic correlation between trait and preference), good-genes and handicap models, and sensory bias.
- **Post-copulatory selection**: sperm competition and cryptic female choice.
- Sexual selection can oppose natural (viability) selection on the same trait, generating a trade-off and **sexual conflict** when interests of the sexes diverge.

#### Kin and Multilevel Selection

When individuals interact with relatives, traits can spread through effects on the reproductive success of relatives. **Hamilton's rule** states that a costly social behavior is favored when:

$$r\,b > c$$

where $r$ is the relatedness between actor and recipient, $b$ is the fitness benefit to the recipient, and $c$ is the cost to the actor. Multilevel selection partitions selection into within-group and between-group components, as formalized by the Price equation.

#### Artificial Selection

Selection imposed by humans on domesticated organisms or in laboratory experiments. It provides controlled tests of response to selection, and serves as a model for directional selection on quantitative traits, including with truncation selection.

#### Hard vs. Soft Selection

- **Hard selection**: absolute fitness differences affect each genotype's contribution to the next generation and population size itself. Selection depends on genotype across the whole population.
- **Soft selection**: selection acts within local groups or patches, with a fixed number of individuals contributed per patch regardless of local mean fitness. Soft selection favors maintenance of polymorphism across heterogeneous patches.

#### Density-Dependent Selection

- **$r$-selection**: favors high intrinsic growth rate in uncrowded, resource-rich conditions.
- **$K$-selection**: favors efficient use of limited resources near carrying capacity.
- These are two ends of a continuum, and real life histories respond to a variety of age-specific mortality and resource patterns.

### Quantitative Description of Selection

#### Selection Differential and Gradient

For a trait $z$ with relative fitness $w_{\text{rel}} = W/\bar{W}$:

$$S = \mathrm{Cov}(w_{\text{rel}},\, z)$$

The **linear selection gradient** is the slope of relative fitness regressed on the trait:

$$\beta = \frac{S}{V_P}$$

The **quadratic selection gradient** $\gamma$ arises from a quadratic regression:

$$w_{\text{rel}} = a + \beta\,z + \tfrac{1}{2}\gamma\,z^2 + \varepsilon$$

(the coefficient on $z^2$ is $\gamma/2$, so reported quadratic regression coefficients must be doubled to obtain $\gamma$).

| Gradient | Interpretation |
| --- | --- |
| $\beta > 0$ or $\beta < 0$ | Directional selection |
| $\gamma < 0$ | Stabilizing (concave) selection |
| $\gamma > 0$ | Disruptive (convex) selection |
| Off-diagonal $\gamma_{ij}$ (multivariate) | Correlational selection on trait combinations |

#### Multivariate Selection and Response

For several traits with additive genetic covariance matrix $\mathbf{G}$ and selection gradient vector $\boldsymbol{\beta}$:

$$\Delta\bar{\mathbf{z}} = \mathbf{G}\,\boldsymbol{\beta}$$

Genetic correlations among traits can deflect the response away from the direction of selection.

#### Price Equation

A general description of change in a trait mean:

$$\bar{w}\,\Delta\bar{z} = \mathrm{Cov}(w_i, z_i) + E(w_i\,\Delta z_i)$$

The first term is selection, and the second is transmission bias (mutation, recombination, development).

#### Estimation Caveats

- Fitness distributions are often non-normal (many zeros, skewed), so standard regression can mislead, and generalized linear models are often used.
- Quadratic coefficients have large sampling errors and often require large samples.
- Environmental covariance between traits and fitness can bias estimates (a trait may correlate with fitness through an unmeasured variable).
- Measured selection acts on phenotypes, and evolutionary response additionally depends on genetic variance.

### Interaction with Other Evolutionary Forces

| Force | Interaction with Selection |
| --- | --- |
| Genetic drift | Overwhelms selection when $\lvert N_e s \rvert \lesssim 1$. It can fix mildly deleterious alleles and lose beneficial ones |
| Mutation | Supplies variation, balances purifying selection, and determines whether adaptation is limited by mutation supply |
| Gene flow | Introduces alleles, can swamp local adaptation if migration is strong relative to selection, or spread adaptive alleles |
| Recombination | Breaks up linkage disequilibrium, limits hitchhiking, and affects efficiency of selection at linked sites |
| Environmental change | Can switch the mode (for example, stabilizing selection at an old optimum becomes directional selection toward a new one) |

### Computational Example

The following Python script simulates modes of selection on a quantitative trait (directional, stabilizing, disruptive), truncation selection with the breeder's equation, negative frequency-dependent selection, underdominance, and the effect of dominance on the rate of spread of a favored allele.

**Example**

```python
import numpy as np
rng = np.random.default_rng(42)
N = 2_000_000
z = rng.normal(0, 1, N)   # trait: mean 0, sd 1

def summarize(name, w):
    wr = w / w.mean()
    mean_before = z.mean()
    mean_after = np.average(z, weights=wr)
    var_after = np.average((z - mean_after)**2, weights=wr)
    S = mean_after - mean_before
    X = np.column_stack([np.ones(N), z, 0.5 * z**2])
    b = np.linalg.lstsq(X, wr, rcond=None)[0]
    print(f"{name:12s} S={S:7.3f}  var_after={var_after:6.3f}  "
          f"beta={b[1]:7.3f}  gamma={b[2]:7.3f}")

summarize("Directional", np.exp(0.3 * z))
summarize("Stabilizing", np.exp(-z**2 / (2 * 1.0**2)))
summarize("Disruptive", 1 + 0.2 * z**2)

# Truncation selection (top 20%) and the breeder's equation
cut = np.quantile(z, 0.80)
sel = z[z >= cut]
S_trunc = sel.mean() - z.mean()
print("\nTruncation (top 20%): S =", round(S_trunc, 3),
      " i = S/sigma =", round(S_trunc / z.std(), 3))
for h2 in (0.2, 0.5, 0.8):
    print("  h2 =", h2, " R = h2*S =", round(h2 * S_trunc, 3))

# Negative frequency-dependent selection (two alleles, haploid)
def nfds(p0, k=0.4, gens=60):
    p = p0
    out = []
    for t in range(gens + 1):
        out.append(p)
        wA = 1 + k * (0.5 - p)
        wa = 1 + k * (0.5 - (1 - p))
        wbar = p * wA + (1 - p) * wa
        p = p * wA / wbar
    return out

for p0 in (0.02, 0.9):
    tr = nfds(p0)
    print(f"\nNFDS p0={p0}: gen0={tr[0]:.3f}, gen5={tr[5]:.3f}, "
          f"gen20={tr[20]:.3f}, gen60={tr[60]:.3f}")

# Underdominance: w = (1, 0.8, 1); unstable equilibrium at p = 0.5
def under(p0, gens=200, s=0.2):
    p = p0
    for _ in range(gens):
        q = 1 - p
        wbar = p * p + 2 * p * q * (1 - s) + q * q
        p = (p * p + p * q * (1 - s)) / wbar
    return p

print()
for p0 in (0.45, 0.49, 0.51, 0.55):
    print(f"Underdominance p0={p0}: p after 200 gens = {under(p0):.4f}")

# Dominance and speed of spread of a favored allele (s = 0.1)
def traj(w, p0=0.01, gens=1000, target=0.5):
    p = p0
    for t in range(1, gens + 1):
        q = 1 - p
        wbar = p * p * w[0] + 2 * p * q * w[1] + q * q * w[2]
        p = (p * p * w[0] + p * q * w[1]) / wbar
        if p >= target:
            return t
    return None

s = 0.1
print("\nGenerations for A to reach 0.5 from 0.01, s=0.1:")
print("  A dominant  (1,1,0.9):    ", traj((1, 1, 1 - s)))
print("  additive    (1,0.95,0.9): ", traj((1, 1 - s / 2, 1 - s)))
print("  A recessive (1,0.9,0.9):  ", traj((1, 1 - s, 1 - s)))

omega2, sigma2 = 1.0, 1.0
print("\nAnalytic stabilizing: gamma =", -1 / (omega2 + sigma2),
      " var_after =", sigma2 * omega2 / (omega2 + sigma2))
```

**Output**

```text
Directional  S=  0.300  var_after= 1.000  beta=  0.300  gamma=  0.090
Stabilizing  S= -0.000  var_after= 0.500  beta=  0.000  gamma= -0.499
Disruptive   S=  0.000  var_after= 1.334  beta= -0.000  gamma=  0.333

Truncation (top 20%): S = 1.4  i = S/sigma = 1.4
  h2 = 0.2  R = h2*S = 0.28
  h2 = 0.5  R = h2*S = 0.7
  h2 = 0.8  R = h2*S = 1.12

NFDS p0=0.02: gen0=0.020, gen5=0.113, gen20=0.477, gen60=0.500
NFDS p0=0.9: gen0=0.900, gen5=0.708, gen20=0.508, gen60=0.500

Underdominance p0=0.45: p after 200 gens = 0.0000
Underdominance p0=0.49: p after 200 gens = 0.0000
Underdominance p0=0.51: p after 200 gens = 1.0000
Underdominance p0=0.55: p after 200 gens = 1.0000

Generations for A to reach 0.5 from 0.01, s=0.1:
  A dominant  (1,1,0.9):     54
  additive    (1,0.95,0.9): 86
  A recessive (1,0.9,0.9):  928

Analytic stabilizing: gamma = -0.5  var_after = 0.5
```

**Interpretation**

- **Directional**: the mean shifts by $S = 0.3$ and $\beta = 0.3$. The variance is essentially unchanged and $\gamma \approx \beta^2 = 0.09$ reflects the curvature of the exponential fitness function.
- **Stabilizing**: no shift in the mean, variance halved from 1.0 to about 0.5, and $\gamma \approx -0.5$, matching the analytic prediction $-1/(\omega^2 + \sigma^2)$.
- **Disruptive**: no shift in the mean, variance increased to about 1.33, and $\gamma \approx +0.33$.
- **Truncation selection**: selecting the top 20% gives a selection intensity of about 1.4 standard deviations. The response scales linearly with heritability, as in $R = h^2 S$.
- **Negative frequency dependence**: from either a rare or common starting frequency, $p$ converges to the stable equilibrium at 0.5.
- **Underdominance**: the equilibrium at $p = 0.5$ is unstable. Populations starting just below it lose allele $A$, and those just above it fix $A$.
- **Dominance**: a dominant favored allele spreads quickly from low frequency, because heterozygotes already show the benefit. A recessive favored allele spreads very slowly while rare, because favored homozygotes are scarce (about $q^2$ of the population).
- Results assume an infinite population, random mating, discrete generations, a single locus (for the allele-frequency models), and constant fitness functions. Sampling error in the Monte Carlo estimates is small at this sample size but nonzero, and real populations deviate through drift, linkage, epistasis, and fluctuating environments, so behavior may vary.

### Detecting and Distinguishing Modes in Practice

#### Phenotypic Approaches

- **Fitness regression** (Lande–Arnold): estimate $\beta$ and $\gamma$ from measured traits and fitness proxies in field populations.
- **Cubic splines and other nonparametric fitness surfaces**: visualize fitness landscapes without assuming a quadratic form.
- **Experimental manipulation**: alter trait values (for example, by adding artificial ornaments or removing structures) to test causal effects on fitness.
- **Experimental evolution**: replicate populations under controlled selection regimes to observe responses.
- **Time series of trait means and variances**: use changes in means versus variances to infer directional versus stabilizing selection, accounting for drift.

#### Genomic Approaches

- Scans for **reduced diversity and long haplotypes** (sweeps), **excess nonsynonymous divergence** ($d_N/d_S > 1$) and the McDonald–Kreitman test (positive selection), **$d_N/d_S < 1$** (purifying selection), and **elevated diversity and intermediate frequencies** (balancing selection).
- **Genome-wide association studies and polygenic scores** combined with allele-frequency shifts across populations or time, to detect polygenic adaptation.
- Because demographic history (bottlenecks, expansions, structure, migration) can mimic many of these signals, demographic modeling and independent validation are typically needed.

### Common Misconceptions

1. **"Selection always pushes toward extremes."** Stabilizing selection is probably very common for many traits and keeps populations near an optimum.
2. **"Stabilizing selection means no evolution."** The phenotype may stay constant while the genetic basis changes, and variance is actively reshaped.
3. **"Disruptive selection always produces new species."** It can promote divergence, but speciation also requires reproductive isolation to evolve, and conditions are restrictive.
4. **"Balancing selection means selection has stopped."** It is an active process continually acting to maintain alleles.
5. **"Directional selection always leads to fixation."** Drift, antagonistic selection, trade-offs, and changing environments can prevent it.
6. **"The mode of selection is a property of a trait."** It is a property of the trait in a particular environment and population. The same trait can experience different modes in different places or times.
7. **"Sexual selection is separate from natural selection."** It is a component of natural selection in the broad sense (differential reproductive success), though it can oppose viability selection.

### Conclusion

The modes of natural selection provide a vocabulary for describing how fitness relates to traits and alleles. Directional, stabilizing, and disruptive selection describe the effects on the phenotypic distribution, while positive, purifying, and balancing selection describe the effects on allelic variation. Additional axes (sexual, kin, hard versus soft, frequency-dependent) capture the sources and contexts of fitness differences. Quantitative tools such as the selection differential, the selection gradients $\beta$ and $\gamma$, the breeder's equation, and the Price equation turn these concepts into measurable quantities. Interpreting them rigorously requires accounting for heritability, drift, demographic history, and environmental covariance.

### Related Topics

- Fitness landscapes and adaptive peaks
- Genetic drift and effective population size
- Quantitative genetics: heritability, the G-matrix, and multivariate selection
- Selective sweeps, hitchhiking, and background selection
- Balancing selection and the maintenance of polymorphism
- Sexual selection, sexual conflict, and mate choice models
- Kin selection, inclusive fitness, and multilevel selection
- Mutation–selection balance and genetic load
- Local adaptation, gene flow, and clines
- Sympatric speciation and ecological speciation
- Genome-wide scans for selection and polygenic adaptation
- Experimental evolution