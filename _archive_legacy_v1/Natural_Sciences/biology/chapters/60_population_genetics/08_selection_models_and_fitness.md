## Selection Models and Fitness


### Overview

**Natural selection** is the differential survival and reproduction of individuals due to heritable differences in phenotype. In population genetics, selection is formalized by assigning each genotype a **fitness** and tracking how allele frequencies change as a consequence. Selection is the only evolutionary force that reliably produces **adaptation**, because it is the only one that systematically favors variants that improve reproductive success in a given environment.

The theoretical foundation was laid in the 1920s and 1930s by R. A. Fisher, J. B. S. Haldane, and Sewall Wright, who showed that even small fitness differences (a fraction of a percent) can drive large evolutionary change over many generations. Selection models describe **how** allele frequencies change under different fitness patterns (directional, balancing, disruptive), **how fast**, and **toward what equilibrium**. Because fitness is defined relative to other genotypes in the same population, selection models are inherently comparative.

**Key Points**

- **Fitness** is the relative reproductive contribution of a genotype (or phenotype) to future generations, not physical strength or health.
- The **selection coefficient ($s$)** measures the relative reduction in fitness of a genotype compared with a reference (usually the fittest) genotype.
- Selection changes allele frequencies at a rate that depends on **genetic variation**, **the strength of selection**, and **dominance**.
- Different fitness patterns produce qualitatively different outcomes: fixation (directional), stable polymorphism (heterozygote advantage, negative frequency dependence), unstable equilibria (underdominance), or maintenance of variance (stabilizing).
- Selection acts on **phenotypes**, but evolutionary response requires **heritable** variation: $R = h^2 S$.
- The effectiveness of selection relative to drift depends on the product $N_e s$.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Fitness ($w$)** | Relative reproductive success of a genotype, usually expressed relative to the fittest genotype |
| **Absolute fitness ($W$)** | Expected number of offspring (or surviving offspring) of a genotype per individual per generation |
| **Relative fitness ($w$)** | Absolute fitness divided by a reference value (often the maximum or the population mean) |
| **Selection coefficient ($s$)** | Reduction in relative fitness of a genotype: $s = 1 - w$ |
| **Dominance coefficient ($h$)** | Fraction of the homozygous fitness effect expressed in heterozygotes |
| **Mean fitness ($\bar{w}$)** | Population average fitness: $\bar{w} = \sum_i f_i w_i$ |
| **Viability selection** | Selection through differential survival to reproductive age |
| **Fecundity selection** | Selection through differential number of offspring produced |
| **Sexual selection** | Selection through differential mating success |
| **Gametic selection** | Selection acting on gametes (e.g., meiotic drive, sperm competition) |
| **Directional selection** | Selection favoring one extreme, shifting the mean |
| **Stabilizing selection** | Selection favoring intermediate phenotypes, reducing variance |
| **Disruptive selection** | Selection favoring both extremes over intermediates |
| **Balancing selection** | Selection maintaining polymorphism (heterozygote advantage, frequency dependence, spatially or temporally varying selection) |
| **Overdominance (heterozygote advantage)** | Heterozygote fitness exceeds both homozygotes |
| **Underdominance (heterozygote disadvantage)** | Heterozygote fitness is lower than both homozygotes |
| **Frequency-dependent selection** | Fitness of a genotype depends on its frequency in the population |
| **Selection differential ($S$)** | Difference between the mean of selected parents and the mean of the population |
| **Selection gradient ($\beta$)** | Partial regression of relative fitness on a trait |
| **Adaptive landscape** | Surface describing mean fitness as a function of allele frequencies or mean phenotypes |
| **Genetic load** | Reduction in mean fitness relative to the optimum genotype due to deleterious variation |
| **Malthusian parameter ($m$ or $r$)** | Intrinsic per-capita growth rate, an alternative measure of fitness for continuous-time models |

### Fitness: Definitions and Components

#### Measuring Fitness

Fitness is a property of a **genotype (or phenotype) in a specific environment**. In practice, several proxies are used:

| Component | Description | Example measurement |
| --- | --- | --- |
| **Survival (viability)** | Probability of surviving to reproductive age | Fraction of offspring surviving to adulthood |
| **Fecundity** | Number of gametes, eggs, seeds, or offspring produced | Clutch size, seed set |
| **Mating success** | Number of successful matings or fertilizations | Number of mates, paternity share |
| **Fertility** | Probability that gametes produce viable zygotes | Hatching rate, germination rate |
| **Longevity and reproductive lifespan** | Number of breeding seasons | Age at first and last reproduction |
| **Lifetime reproductive success (LRS)** | Total offspring produced over the lifetime | Pedigree-based counts |

The most complete measures of fitness combine all components across the life cycle. In age-structured populations, fitness is often measured by the **intrinsic rate of increase** $r$ (the dominant root of the Euler-Lotka equation):

$$1 = \sum_{x} e^{-r x}\, l_x\, m_x$$

where $l_x$ is survivorship to age $x$ and $m_x$ is fecundity at age $x$.

[Inference] Measuring lifetime fitness in wild populations is difficult, so studies often rely on components of fitness, which may not perfectly represent total fitness, especially when trade-offs exist between components.

#### Absolute and Relative Fitness

**Absolute fitness** ($W$) is the expected number of offspring of a genotype. **Relative fitness** ($w$) is scaled so that the fittest genotype has $w = 1$ (or the mean has $\bar{w} = 1$). Population genetic models use relative fitness, since only differences among genotypes change allele frequencies, whereas population growth depends on absolute fitness.

**Example**

Genotypes $AA$, $Aa$, $aa$ leave on average 2.0, 1.8, and 1.2 surviving offspring. Setting the maximum to 1:

$$w_{AA} = 1.00, \quad w_{Aa} = 0.90, \quad w_{aa} = 0.60$$

so $s_{Aa} = 0.10$ and $s_{aa} = 0.40$.

#### Fitness Landscapes and Mean Fitness

Mean fitness in a population with genotype frequencies $f_{AA}$, $f_{Aa}$, $f_{aa}$ is:

$$\bar{w} = f_{AA}\,w_{AA} + f_{Aa}\,w_{Aa} + f_{aa}\,w_{aa}$$

Under random mating, this becomes:

$$\bar{w}(p) = p^2 w_{AA} + 2pq\,w_{Aa} + q^2 w_{aa}$$

Wright's **adaptive landscape** plots $\bar{w}$ against allele frequency. Under simple constant selection, allele frequency change moves the population uphill on this surface, and equilibria correspond to peaks (stable), valleys (unstable), or points where $d\bar{w}/dp = 0$.

### The Basic Single-Locus Selection Model

#### Setup

Consider one autosomal locus with two alleles, $A$ (frequency $p$) and $a$ (frequency $q = 1 - p$), in a large, randomly mating population with discrete generations and viability selection. Genotype frequencies at birth are $p^2$, $2pq$, $q^2$. Relative fitnesses are $w_{AA}$, $w_{Aa}$, $w_{aa}$.

After selection, the frequency of $A$ among survivors is:

$$p' = \frac{p^2 w_{AA} + pq\,w_{Aa}}{\bar{w}}$$

where $\bar{w} = p^2 w_{AA} + 2pq\,w_{Aa} + q^2 w_{aa}$.

The change in allele frequency per generation is:

$$\Delta p = p' - p = \frac{pq\,\left[\,p\,(w_{AA} - w_{Aa}) + q\,(w_{Aa} - w_{aa})\,\right]}{\bar{w}}$$

An equivalent and illuminating form is:

$$\Delta p = \frac{p\,q}{2\bar{w}}\,\frac{d\bar{w}}{dp}$$

which shows that allele frequency change is proportional to the slope of the mean fitness surface, so selection climbs the fitness gradient (Wright's formulation). Consequently, mean fitness increases each generation under constant genotype fitnesses in this model ($\Delta \bar{w} \geq 0$), a result known as Fisher's fundamental theorem for the single-locus case.

#### Selection Coefficient Notation

A common parameterization uses $s$ and $h$:

| Genotype | $AA$ | $Aa$ | $aa$ |
| --- | --- | --- | --- |
| Fitness | $1$ | $1 - hs$ | $1 - s$ |

where $s$ is the selection coefficient against $aa$ and $h$ is the dominance coefficient of the deleterious allele $a$.

- $h = 0$: allele $a$ is completely recessive (heterozygotes have full fitness).
- $h = 1$: allele $a$ is completely dominant in its deleterious effect.
- $h = 0.5$: additive (codominant) effect.

#### Numerical Example

Fitnesses $w_{AA} = 1$, $w_{Aa} = 0.9$, $w_{aa} = 0.6$, and $p = 0.3$ ($q = 0.7$).

- $\bar{w} = 0.09(1) + 0.42(0.9) + 0.49(0.6) = 0.09 + 0.378 + 0.294 = 0.762$
- $p' = \dfrac{0.09(1) + 0.21(0.9)}{0.762} = \dfrac{0.09 + 0.189}{0.762} = \dfrac{0.279}{0.762} = 0.366$
- $\Delta p = 0.066$

**Output**

Allele $A$ rises from 0.30 to 0.366 in one generation. Mean fitness rises in the next generation as $p$ increases.

```python
import numpy as np

def selection_step(p, w_AA, w_Aa, w_aa):
    q = 1 - p
    w_bar = p**2 * w_AA + 2 * p * q * w_Aa + q**2 * w_aa
    p_new = (p**2 * w_AA + p * q * w_Aa) / w_bar
    return p_new, w_bar

def trajectory(p0, w_AA, w_Aa, w_aa, generations):
    p = p0
    ps, ws = [p], []
    for _ in range(generations):
        p, w_bar = selection_step(p, w_AA, w_Aa, w_aa)
        ps.append(p)
        ws.append(w_bar)
    return np.array(ps), np.array(ws)

ps, ws = trajectory(0.3, 1.0, 0.9, 0.6, 60)
for g in (0, 1, 10, 30, 60):
    print(f"gen {g:>2}: p = {ps[g]:.4f}")
print("Mean fitness increases monotonically:", bool(np.all(np.diff(ws) >= -1e-12)))
```

### Modes of Selection at a Single Locus

The pattern of genotype fitnesses determines the dynamics. The following cases cover the standard classification.

#### 1. Directional Selection

One allele is consistently favored. Either the fitness ordering is $w_{AA} \geq w_{Aa} \geq w_{aa}$ (with at least one strict inequality) or the reverse. The favored allele increases to fixation, and the other is eliminated.

**Special cases**

| Case | Fitnesses ($AA$, $Aa$, $aa$) | $\Delta p$ (approximate for the favored allele $A$) |
| --- | --- | --- |
| **Additive (codominant)** | $1,\; 1 - s/2,\; 1 - s$ | $\dfrac{s\,pq}{2\bar{w}}$ |
| **Advantageous dominant $A$** | $1,\; 1,\; 1 - s$ | $\dfrac{s\,p q^2}{\bar{w}}$ |
| **Advantageous recessive $A$** | $1,\; 1 - s,\; 1 - s$ | $\dfrac{s\,p^2 q}{\bar{w}}$ |

When the favored allele is rare and recessive, its frequency changes very slowly because selection acts only on the rare homozygotes ($\Delta p \approx s\,p^2$ for small $p$). When the favored allele is dominant and common, the disfavored recessive allele declines slowly because it hides in heterozygotes. These asymmetries explain why recessive deleterious alleles persist at low frequencies.

**Haploid selection (or a useful approximation for small $s$).** For a haploid model with allele $A$ having relative fitness $1 + s$ relative to $a$:

$$p' = \frac{p(1 + s)}{1 + s p}, \qquad \Delta p = \frac{s\,p\,(1 - p)}{1 + s p}$$

The **log-odds** (logit) of allele frequency changes linearly with time:

$$\ln\frac{p_t}{q_t} = \ln\frac{p_0}{q_0} + t\,\ln(1 + s) \approx \ln\frac{p_0}{q_0} + s\,t$$

The time required for $p$ to change from $p_0$ to $p_t$ is therefore:

$$t \approx \frac{1}{s}\left[\ln\frac{p_t}{q_t} - \ln\frac{p_0}{q_0}\right]$$

**Example**

An allele with $s = 0.01$ (a 1% advantage) starts at $p_0 = 0.001$. How long to reach $p_t = 0.5$?

$$t \approx \frac{1}{0.01}\left[\ln(1) - \ln\left(\frac{0.001}{0.999}\right)\right] = 100 \times 6.907 \approx 691 \text{ generations}$$

**Output**

Even a 1% advantage takes about 700 generations to carry an allele from 0.1% to 50%, most of that time spent while the allele is rare. This illustrates why selection can produce large evolutionary change over geological timescales but not over a few generations when $s$ is small. For $s = 0.1$, the same change takes about 69 generations.

```python
import numpy as np

def generations_to_reach(p0, p_target, s):
    """Haploid/additive approximation using logit-linear growth."""
    logit = lambda x: np.log(x / (1 - x))
    return (logit(p_target) - logit(p0)) / np.log(1 + s)

for s in (0.001, 0.01, 0.05, 0.1):
    print(f"s={s:<6} generations from 0.001 to 0.5: {generations_to_reach(0.001, 0.5, s):.0f}")
```

#### 2. Selection Against a Deleterious Recessive Allele

For $w_{AA} = w_{Aa} = 1$ and $w_{aa} = 1 - s$:

$$q' = \frac{q - s q^2}{1 - s q^2}, \qquad \Delta q = -\frac{s\,q^2(1 - q)}{1 - s q^2}$$

For a **recessive lethal** ($s = 1$):

$$q' = \frac{q}{1 + q}, \qquad q_t = \frac{q_0}{1 + t\,q_0}$$

**Example**

For $q_0 = 0.5$: $q_1 = 0.333$, $q_2 = 0.25$, $q_{10} = 0.5/6 = 0.083$, $q_{100} = 0.5/51 = 0.0098$. Reducing $q$ from 0.01 to 0.005 takes about $\dfrac{1}{0.005} - \dfrac{1}{0.01} = 100$ generations.

**Output**

The decline slows dramatically as $q$ falls, because most copies of a rare recessive allele reside in heterozygotes and are shielded from selection. This is why eliminating a recessive genetic disease through selection alone (e.g., preventing affected individuals from reproducing) is extremely slow.

#### 3. Selection Against a Deleterious Dominant Allele

For $w_{AA} = 1$ (with $A$ being the deleterious dominant allele), $w_{Aa} = w_{aa} = 1 - s$ (the deleterious allele is dominant in its effect), selection acts on every carrier, so it removes the allele rapidly: $\Delta p \approx -s\,p\,(1-p)^2 \cdots$ for small $p$, approximately $-s\,p$ per generation, so decline is geometric.

#### 4. Overdominance (Heterozygote Advantage)

Fitnesses: $w_{AA} = 1 - s$, $w_{Aa} = 1$, $w_{aa} = 1 - t$ with $s, t > 0$.

The equilibrium allele frequency (where $\Delta p = 0$, with $0 < \hat{p} < 1$) is:

$$\hat{p} = \frac{t}{s + t}, \qquad \hat{q} = \frac{s}{s + t}$$

This equilibrium is **stable**, since selection pushes the frequency back toward $\hat{p}$ from either side. Mean fitness at equilibrium is:

$$\bar{w}(\hat{p}) = 1 - \frac{s\,t}{s + t}$$

which is the **segregation load**: the fitness cost of continually producing less fit homozygotes.

**Example: Sickle-cell allele.** In malarial regions, $HbA/HbA$ individuals are susceptible to severe malaria, $HbA/HbS$ heterozygotes are relatively protected and healthy, and $HbS/HbS$ homozygotes suffer sickle-cell disease. Using illustrative values $s = 0.15$ against $AA$ (malaria) and $t = 0.85$ against $SS$ (disease):

$$\hat{p}(A) = \frac{0.85}{1.0} = 0.85, \qquad \hat{q}(S) = 0.15$$

**Output**

The predicted equilibrium frequency of the $S$ allele is 15%, which is within the range observed in some parts of West and Central Africa. [Inference] The selection coefficients used here are illustrative, and actual estimates depend on the region, the intensity of malaria transmission, and access to healthcare. Frequencies of $S$ vary among populations from near zero to above 0.15.

Other examples of heterozygote advantage are discussed in the literature (MHC diversity, cystic fibrosis carrier hypotheses), but many proposed cases are contested. True overdominance at the molecular level is less common than pseudo-overdominance or associative overdominance, where linked deleterious alleles mimic the pattern.

```python
def overdominant_equilibrium(s, t):
    p_hat = t / (s + t)
    w_bar = 1 - s * t / (s + t)
    return p_hat, 1 - p_hat, w_bar

p_hat, q_hat, w_bar = overdominant_equilibrium(s=0.15, t=0.85)
print(f"Equilibrium p(A) = {p_hat:.3f}, q(S) = {q_hat:.3f}, mean fitness = {w_bar:.3f}")
```

#### 5. Underdominance (Heterozygote Disadvantage)

Fitnesses: $w_{Aa} < w_{AA}$ and $w_{Aa} < w_{aa}$. The interior equilibrium is **unstable**: if $p$ exceeds the equilibrium, it rises to fixation, and if below, it falls to loss. The outcome depends on the starting frequency, and the population is drawn toward one of the two homozygote peaks. Underdominance produces **bistability** and is relevant for chromosomal rearrangements (heterokaryotypes with reduced fertility) and for models of speciation and gene drive spread.

**Example:** With $w_{AA} = 1$, $w_{Aa} = 0.8$, $w_{aa} = 1$, the unstable equilibrium is at $\hat{p} = 0.5$ (symmetric case). A population at $p = 0.55$ moves toward $p = 1$, and at $p = 0.45$ toward $p = 0$.

#### 6. Frequency-Dependent Selection

Fitness of a genotype depends on its frequency.

- **Negative frequency dependence:** Rare genotypes are favored. This maintains polymorphism. Examples include host-pathogen coevolution (rare host resistance alleles are favored because pathogens adapt to common ones), Batesian mimicry, predator search image effects, and self-incompatibility (S) alleles in plants.
- **Positive frequency dependence:** Common genotypes are favored, leading to fixation of the locally common form. Examples include Müllerian mimicry (a common warning pattern is more effectively learned by predators) and some conformist behaviors.

A simple model of negative frequency dependence: $w_A = 1 + c\,(1 - 2p)$ and $w_a = 1 - c\,(1 - 2p)$ gives a stable equilibrium at $p = 0.5$, and its strength scales with $c$.

**Example: Side-blotched lizard (*Uta stansburiana*)** throat-color morphs (orange, blue, yellow) show a rock-paper-scissors dynamic with cyclic frequency changes, an often-cited example of negative frequency dependence. [Inference] The cyclic dynamics and their causes are supported by field studies, but the details of mechanism have been debated.

#### 7. Spatially and Temporally Varying Selection

- **Spatial heterogeneity:** If selection favors different alleles in different habitats and migration connects them, polymorphism can be maintained (Levene's multiple-niche model). Stable polymorphism is more likely with habitat selection or partial dominance.
- **Temporal fluctuation:** If the environment alternates, polymorphism can persist when the **geometric mean fitness** of the heterozygote exceeds that of both homozygotes:

$$\bar{w}_{G} = \left(\prod_{t=1}^{T} w_t\right)^{1/T}$$

Geometric mean fitness governs long-term growth in fluctuating environments, so variance in fitness across time reduces effective fitness, favoring bet-hedging strategies.

**Example**

A genotype has fitness 1.5 in wet years and 0.5 in dry years, alternating equally. Arithmetic mean $= 1.0$, but the geometric mean $= \sqrt{1.5 \times 0.5} = 0.866 < 1$, so this genotype declines in the long run unless another genotype has a higher geometric mean.

#### 8. Summary of Single-Locus Outcomes

| Fitness pattern | Equilibrium | Stability | Outcome |
| --- | --- | --- | --- |
| $w_{AA} > w_{Aa} > w_{aa}$ | $p = 1$ | Stable | Fixation of $A$ |
| $w_{Aa} > w_{AA}, w_{aa}$ | Interior $\hat{p} = t/(s+t)$ | Stable | Balanced polymorphism |
| $w_{Aa} < w_{AA}, w_{aa}$ | Interior point | Unstable | Fixation of one allele depending on start |
| Recessive deleterious | $q \to 0$ slowly | Stable | Slow elimination |
| Negative frequency dependence | Interior | Stable | Maintained polymorphism |
| Fluctuating selection | Depends on geometric means | Varies | Polymorphism possible |

```mermaid
flowchart TD
    A[Genotype fitnesses: w_AA, w_Aa, w_aa] --> B{Ordering of fitnesses}
    B -->|w_AA > w_Aa > w_aa or reverse| C[Directional selection]
    B -->|w_Aa greater than both homozygotes| D[Overdominance]
    B -->|w_Aa less than both homozygotes| E[Underdominance]
    C --> F[Fixation of favored allele]
    D --> G[Stable polymorphism at p = t/s+t]
    E --> H[Unstable equilibrium: fixation of one allele]
    A --> I{Does fitness depend on frequency?}
    I -->|Rare advantage| J[Negative frequency dependence: polymorphism]
    I -->|Common advantage| K[Positive frequency dependence: fixation]
    A --> L{Does environment vary?}
    L -->|Space or time| M[Polymorphism if geometric mean of heterozygote exceeds homozygotes]
```

### Quantitative Traits and Selection

#### The Response to Selection

For a quantitative trait $z$, the evolutionary change in the mean in one generation is given by the **breeder's equation**:

$$R = h^2 S$$

with $h^2 = V_A/V_P$. The selection differential $S$ can also be written in terms of the **selection gradient** $\beta$ (the slope of relative fitness on the trait) as:

$$S = \beta\,V_P$$

so that:

$$R = V_A\,\beta$$

**Multivariate form (Lande equation):**

$$\Delta \bar{\mathbf{z}} = \mathbf{G}\,\boldsymbol{\beta}$$

where $\mathbf{G}$ is the additive genetic covariance matrix and $\boldsymbol{\beta}$ is the vector of selection gradients. Genetic correlations between traits can deflect the response from the direction of selection, or constrain it.

**Example**

Body mass has $V_P = 100$ g$^2$, $h^2 = 0.4$. Selection favors larger individuals: selected parents average 8 g above the population mean ($S = 8$).

- $R = 0.4 \times 8 = 3.2$ g
- Equivalent: $\beta = S/V_P = 0.08$ per g, $V_A = 40$, and $R = V_A \beta = 3.2$ g

**Output**

The next generation is expected to have a mean about 3.2 g above the previous one, under the assumptions of additive variance and a stable environment.

#### Selection Intensity and the Truncation Model

If the top fraction $P$ of individuals is selected (truncation selection), the standardized selection differential is the **selection intensity** $i = S/\sigma_P$, which for a normally distributed trait is:

$$i = \frac{\phi(x)}{P}$$

where $\phi$ is the standard normal density evaluated at the truncation point $x$ (the value cutting off the upper tail of proportion $P$). Then:

$$R = i\,h^2\,\sigma_P = i\,h\,\sigma_A$$

**Example**

Selecting the top 20% of a normally distributed trait: $x \approx 0.842$, $\phi(0.842) \approx 0.280$, so $i \approx 1.40$. With $h^2 = 0.3$ and $\sigma_P = 10$: $R = 1.40 \times 0.3 \times 10 = 4.2$ units per generation.

```python
from scipy.stats import norm

def selection_intensity(top_fraction):
    x = norm.ppf(1 - top_fraction)
    return norm.pdf(x) / top_fraction

def response(top_fraction, h2, sigma_p):
    return selection_intensity(top_fraction) * h2 * sigma_p

for P in (0.5, 0.2, 0.1, 0.05):
    print(f"top {P:.0%}: i = {selection_intensity(P):.3f}, R (h2=0.3, sigma_P=10) = {response(P, 0.3, 10):.2f}")
```

#### Modes of Selection on Quantitative Traits

| Mode | Fitness function | Effect on mean | Effect on variance |
| --- | --- | --- | --- |
| **Directional** | Monotonic increase (or decrease) with trait value | Shifts mean | Reduces $V_P$ modestly |
| **Stabilizing** | Peak at intermediate value | Little change if at optimum | Reduces variance |
| **Disruptive** | Minimum at intermediate value | Little change | Increases variance, may promote polymorphism or speciation |
| **Correlational** | Favors particular trait combinations | Changes covariances | Alters genetic correlations |

A common model of stabilizing selection is the **Gaussian fitness function**:

$$w(z) = \exp\left[-\frac{(z - \theta)^2}{2\omega^2}\right]$$

where $\theta$ is the optimum and $\omega^2$ is the width (strength inversely related). With $\omega^2$ large relative to $V_P$, selection is weak. In this model, the selection gradient is $\beta = -\dfrac{\bar{z} - \theta}{\omega^2 + V_P}$, so it is linear in the distance from the optimum.

**Empirical example: human birth weight.** Survival is highest at intermediate birth weights, with mortality rising at both extremes, a classic case of stabilizing selection (historically documented by Karn and Penrose, 1951, with subsequent refinements as neonatal care improved). [Inference] Strength of selection has weakened in populations with modern medical care.

**Measuring selection in nature.** Lande and Arnold (1983) formalized the regression of relative fitness on traits: linear coefficients $\beta$ estimate directional selection, and quadratic coefficients $\gamma$ estimate stabilizing (negative) or disruptive (positive) selection. Reviews of published estimates (e.g., Kingsolver et al., 2001) suggest that directional selection gradients are typically modest in magnitude (median absolute $|\beta|$ around 0.1 to 0.2 in standardized units, with substantial variation), and that quadratic selection estimates are weaker and more variable. [Inference] Estimates depend on the fitness component, sample size, and publication bias.

### Fisher's Fundamental Theorem and Mean Fitness

Fisher (1930) stated that **the rate of increase in mean fitness of a population at any time is equal to its additive genetic variance in fitness at that time:**

$$\Delta \bar{w} \approx \frac{V_A(w)}{\bar{w}}$$

For the single-locus model, this reduces to the statement that mean fitness never decreases under constant genotype fitnesses and random mating. The theorem's precise interpretation has been debated: it refers only to the component of change in mean fitness due to natural selection changing allele frequencies, holding the environment and genetic effects constant. It does not claim that total mean fitness always increases, since environmental change, mutation, and deterioration of the environment (Fisher's "deterioration of the environment") can reduce mean fitness. [Inference] Modern reinterpretations (e.g., by Price, 1972, and Ewens, 1989) clarify this partial-change reading.

**Example (single locus):** For $w_{AA} = 1$, $w_{Aa} = 0.9$, $w_{aa} = 0.6$, mean fitness rises across generations in the earlier simulation as $p$ increases toward 1, consistent with the theorem's implication for constant fitnesses.

### Selection and Genetic Variation

#### Selection Depletes Variation, Mutation and Balancing Selection Restore It

- **Directional selection** reduces additive genetic variance as favorable alleles approach fixation.
- **Stabilizing selection** reduces variance by removing extremes.
- **Balancing selection** maintains variance.
- **Mutation** replenishes variance, and mutation-selection balance keeps deleterious alleles at low equilibrium frequency ($\hat{q} \approx \sqrt{\mu/s}$ for a recessive allele).

The **maintenance of variance** in fitness-related traits under strong selection remains an active topic (the "paradox of variation"). Proposed resolutions include mutation-selection balance with many loci (the large mutational target of fitness), balancing selection, spatial and temporal heterogeneity, antagonistic pleiotropy, and sexually antagonistic selection.

#### Genetic Load

Mean fitness relative to the fittest genotype defines the **genetic load**:

$$L = 1 - \frac{\bar{w}}{w_{max}}$$

| Type of load | Source | Approximate magnitude at equilibrium |
| --- | --- | --- |
| **Mutation load** | Recurrent deleterious mutation | $\approx \mu$ for recessive alleles per locus; approx. $2\mu$ for dominant alleles (Haldane-Muller principle, independent of $s$) |
| **Segregation load** | Heterozygote advantage produces less fit homozygotes | $\dfrac{st}{s + t}$ |
| **Substitution load** (Haldane's dilemma) | Cost of replacing one allele with another during adaptation | Debated; depends on the rate of substitution and reproductive excess |
| **Migration (gene flow) load** | Immigrant maladapted alleles | Proportional to $m$ |
| **Lag load** | Environment changes faster than adaptation | Depends on the rate of environmental change |

[Inference] Haldane's substitution load argument (1957) suggested a limit on the rate of adaptive substitution given limited reproductive excess, and it was invoked by Kimura in support of neutral theory. Later work has shown that the constraint is much weaker when selection is soft or when fitness is not multiplicative across loci (e.g., truncation selection), so the "dilemma" is not regarded as a hard limit.

### Selection in Interaction With Other Forces

#### Selection and Drift

The relative importance is set by $N_e s$:

| Condition | Behavior |
| --- | --- |
| $\lvert N_e s \rvert \ll 1$ | Effectively neutral, drift dominates |
| $\lvert N_e s \rvert \approx 1$ | Nearly neutral |
| $\lvert N_e s \rvert \gg 1$ | Selection dominates |

Kimura's fixation probability for a new mutation with additive selection coefficient $s$ (heterozygote advantage $s$ over the wild type):

$$P_{fix} = \frac{1 - e^{-2 s N_e/N}}{1 - e^{-4 N_e s}}$$

For a large population with $N_e s \gg 1$ and $s > 0$, $P_{fix} \approx 2s$ (Haldane's approximation), so most beneficial mutations are lost by drift while rare. For deleterious mutations ($s < 0$), $P_{fix}$ is very small unless $|N_e s|$ is small.

**Example**

For $N_e = N = 10{,}000$ and $s = 0.01$: $P_{fix} \approx 2(0.01) = 0.02$. About 50 independent beneficial mutations are needed on average for one to fix.

#### Selection and Mutation

At mutation-selection balance, deleterious allele frequencies are:

| Model | Equilibrium frequency |
| --- | --- |
| Recessive, $s$ | $\hat{q} \approx \sqrt{\mu/s}$ |
| Partially dominant, $hs$ | $\hat{q} \approx \mu/(hs)$ |

#### Selection and Gene Flow

Migration-selection balance determines whether local adaptation persists. For weak migration ($m \ll s$), local adaptation is maintained. For strong migration ($m \gg s$), swamping occurs. Cline width scales as $\sigma/\sqrt{s}$.

#### Selection and Linkage

Selection on one locus affects linked neutral loci:

- **Selective sweep (hitchhiking):** A beneficial allele that spreads carries linked variation with it, reducing diversity in the surrounding region. The affected region scales with $s/r$, where $r$ is the recombination rate.
- **Background selection:** Purifying selection against deleterious alleles removes linked neutral variation, effectively reducing local $N_e$.
- **Hill-Robertson interference:** Selection at linked loci reduces the efficacy of selection at each other, particularly in low-recombination regions and asexual populations.

Signatures of selection in genomic data include reduced diversity, excess of high-frequency derived alleles, extended haplotype homozygosity (e.g., EHH, iHS), and elevated $F_{ST}$ at loci under local selection. [Inference] Demographic history (bottlenecks, expansions) can mimic some of these signals, so tests generally require comparison with demographic null models.

### Selection on Multiple Loci

- **Multiplicative fitness across loci** (no epistasis in fitness): total fitness is the product of locus fitnesses, and loci evolve independently except for linkage.
- **Epistasis in fitness:** The effect of an allele depends on the genetic background. Synergistic epistasis (each additional deleterious mutation reduces fitness more than the last) makes load lower than multiplicative expectations and favors recombination; antagonistic epistasis has the opposite effect.
- **Linkage disequilibrium under selection:** Epistatic selection generates LD between loci, and the change in LD per generation is affected by recombination.
- **Truncation selection** (for example, in artificial breeding) and **threshold traits** treat fitness as a function of the total of many small effects, providing an alternative to multiplicative models.

### Fitness Landscapes

Wright's **adaptive landscape** metaphor represents fitness as elevation over a space of genotypes. Key features:

- **Peaks** correspond to locally optimal genotypes, and valleys to low-fitness combinations.
- Under selection alone, populations climb the landscape by the steepest local ascent and can become trapped on local peaks.
- **Drift** in small populations, **fluctuating environments**, and **recombination** can allow crossing of fitness valleys (see Wright's shifting balance theory).
- **Rugged landscapes** arise from epistasis, especially sign epistasis (an allele's effect changes sign depending on background), which limits the number of accessible mutational paths.

Experimental studies (for example, combinatorial mutant libraries of antibiotic resistance enzymes, and deep mutational scanning) have mapped small empirical fitness landscapes, revealing substantial epistasis and constrained paths in some systems. [Inference] Whether most natural adaptive landscapes are smooth or rugged is debated, and high dimensionality may provide more paths than low-dimensional pictures suggest.

**Fisher's geometric model** treats phenotype as a point in a multi-dimensional space with a single fitness optimum. Mutations are random vectors, and the probability that a mutation is beneficial decreases with its size relative to the distance from the optimum. The model predicts that small mutations are more likely beneficial, that the distribution of fitness effects depends on the number of dimensions ("cost of complexity"), and that populations far from the optimum can benefit from larger-effect mutations. Empirical tests have given mixed results.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif">
<title>Fitness Versus Allele Frequency for Three Selection Regimes (svg_diagram)</title>
<rect width="640" height="340" fill="#fbfcff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Fitness Versus Allele Frequency for Three Selection Regimes (svg_diagram)</text>

<text x="110" y="56" text-anchor="middle" font-size="12" font-weight="bold">Directional</text>
<line x1="30" y1="260" x2="190" y2="260" stroke="#333" stroke-width="2" />
<line x1="30" y1="260" x2="30" y2="80" stroke="#333" stroke-width="2" />
<path d="M30,230 C90,200 140,130 190,95" fill="none" stroke="#1565c0" stroke-width="3" />
<circle cx="190" cy="95" r="5" fill="#1565c0" />
<text x="110" y="285" text-anchor="middle" font-size="11">Allele frequency p</text>
<text x="110" y="302" text-anchor="middle" font-size="11">Peak at p = 1</text>

<text x="320" y="56" text-anchor="middle" font-size="12" font-weight="bold">Overdominance</text>
<line x1="240" y1="260" x2="400" y2="260" stroke="#333" stroke-width="2" />
<line x1="240" y1="260" x2="240" y2="80" stroke="#333" stroke-width="2" />
<path d="M240,200 C290,110 350,100 400,190" fill="none" stroke="#2e7d32" stroke-width="3" />
<circle cx="322" cy="112" r="5" fill="#2e7d32" />
<text x="320" y="285" text-anchor="middle" font-size="11">Allele frequency p</text>
<text x="320" y="302" text-anchor="middle" font-size="11">Stable interior peak</text>

<text x="530" y="56" text-anchor="middle" font-size="12" font-weight="bold">Underdominance</text>
<line x1="450" y1="260" x2="610" y2="260" stroke="#333" stroke-width="2" />
<line x1="450" y1="260" x2="450" y2="80" stroke="#333" stroke-width="2" />
<path d="M450,110 C500,200 560,200 610,110" fill="none" stroke="#c62828" stroke-width="3" />
<circle cx="530" cy="180" r="5" fill="#c62828" />
<text x="530" y="285" text-anchor="middle" font-size="11">Allele frequency p</text>
<text x="530" y="302" text-anchor="middle" font-size="11">Unstable interior valley</text>
</svg>

### Empirical Examples of Selection

| Example | Selection type | Key observation |
| --- | --- | --- |
| **Peppered moth (*Biston betularia*)** | Directional, environment-dependent | Dark morph rose in industrial Britain, then declined after pollution controls; genetic basis traced to the *cortex* locus |
| **Sickle-cell allele (*HbS*)** | Overdominance (in malarial areas) | Heterozygotes are protected against severe malaria |
| **Lactase persistence** | Directional (gene-culture coevolution) | Alleles near *LCT* spread with dairying in several human populations, with estimated selection coefficients among the strongest in the human genome |
| **Antibiotic and pesticide resistance** | Strong directional | Resistance alleles rise rapidly under drug or pesticide exposure |
| **Darwin's finches beak size** | Directional (fluctuating in time) | Beak depth shifted following drought (1976 to 1977) and later reversed |
| **Human birth weight** | Stabilizing | Highest survival at intermediate weights |
| **MHC polymorphism** | Balancing (pathogen-mediated, frequency-dependent, possibly heterozygote advantage) | Extremely high allelic diversity and trans-species polymorphism |
| **S-locus in self-incompatible plants** | Negative frequency dependent | Rare S-alleles are favored, leading to large numbers of alleles |
| **Side-blotched lizard morphs** | Negative frequency dependent | Cyclical morph frequencies |
| **Sexual selection (e.g., peacock tail, widowbird tail length)** | Directional (mate choice), opposed by viability selection | Mate preference drives elaboration until costs balance |

### Simulation: Comparing Selection Regimes

```python
import numpy as np

def step(p, w_AA, w_Aa, w_aa):
    q = 1 - p
    w_bar = p**2 * w_AA + 2 * p * q * w_Aa + q**2 * w_aa
    return (p**2 * w_AA + p * q * w_Aa) / w_bar, w_bar

scenarios = {
    "Directional (additive), s=0.05":   (1.00, 0.975, 0.95),
    "Recessive deleterious a, s=0.5":   (1.00, 1.00, 0.50),
    "Overdominance (s=0.2, t=0.4)":     (0.80, 1.00, 0.60),
    "Underdominance":                   (1.00, 0.80, 1.00),
}

for name, (wAA, wAa, waa) in scenarios.items():
    print(name)
    for p0 in (0.2, 0.5, 0.8):
        p = p0
        for _ in range(500):
            p, wbar = step(p, wAA, wAa, waa)
        print(f"   start p={p0:.1f} -> p after 500 gens = {p:.3f}, mean fitness = {wbar:.3f}")
```

**Output**

Results are deterministic. Typical patterns: under directional selection, all starting points converge to $p = 1$. Under overdominance, all starting points converge to $\hat{p} = t/(s+t) = 0.4/0.6 \approx 0.667$. Under underdominance, $p_0 = 0.2$ goes to 0, $p_0 = 0.8$ goes to 1, and $p_0 = 0.5$ stays at the unstable equilibrium (numerically it may drift away due to rounding). For the recessive deleterious allele, the frequency of $A$ goes to 1 slowly. Exact numbers depend on the chosen parameters.

### Worked Example: Full Analysis of a Selection Scenario

**Scenario:** In a large randomly mating population, a locus has genotype survival rates to adulthood of $AA = 0.70$, $Aa = 0.90$, $aa = 0.45$. The starting frequency of $A$ is $p_0 = 0.2$.

**Step 1: Relative fitnesses.** Scale to the maximum (Aa): $w_{AA} = 0.70/0.90 = 0.778$, $w_{Aa} = 1.000$, $w_{aa} = 0.45/0.90 = 0.500$. This is a heterozygote advantage pattern with $s = 1 - 0.778 = 0.222$ against $AA$ and $t = 1 - 0.500 = 0.500$ against $aa$.

**Step 2: Equilibrium.**

$$\hat{p} = \frac{t}{s + t} = \frac{0.500}{0.722} = 0.692$$

**Step 3: Segregation load at equilibrium.**

$$L = \frac{st}{s + t} = \frac{0.222 \times 0.500}{0.722} = 0.154$$

so mean fitness at equilibrium is $\bar{w} = 1 - 0.154 = 0.846$.

**Step 4: First-generation change from $p_0 = 0.2$.**

- $\bar{w} = 0.04(0.778) + 0.32(1.000) + 0.64(0.500) = 0.0311 + 0.32 + 0.32 = 0.6711$
- $p_1 = \dfrac{0.04(0.778) + 0.16(1.000)}{0.6711} = \dfrac{0.0311 + 0.16}{0.6711} = 0.2847$

**Step 5: Approach to equilibrium.** Iterating gives $p$ approaching 0.692 over roughly 20 to 30 generations. Local stability: near the equilibrium, deviations shrink by a factor approximately $1 - \dfrac{st}{s + t}\cdot\dfrac{1}{\bar{w}}$ per generation... in practice the leading eigenvalue is $\lambda = 1 - \dfrac{st}{\bar{w}_{eq}\,(s+t)}\times(\ldots)$; numerical iteration is more reliable than the closed form here.

**Step 6: Equilibrium genotype frequencies at birth.** $AA = 0.692^2 = 0.479$, $Aa = 2(0.692)(0.308) = 0.426$, $aa = 0.308^2 = 0.095$. After selection, adult proportions shift toward heterozygotes.

```python
import numpy as np

wAA, wAa, waa = 0.70 / 0.90, 1.0, 0.45 / 0.90
s, t = 1 - wAA, 1 - waa
p_hat = t / (s + t)
L = s * t / (s + t)
print(f"s={s:.3f}, t={t:.3f}, equilibrium p={p_hat:.3f}, load={L:.3f}, mean fitness={1-L:.3f}")

p = 0.2
for g in range(1, 41):
    q = 1 - p
    w_bar = p**2 * wAA + 2 * p * q * wAa + q**2 * waa
    p = (p**2 * wAA + p * q * wAa) / w_bar
    if g in (1, 5, 10, 20, 40):
        print(f"gen {g:>2}: p = {p:.4f}, mean fitness = {w_bar:.4f}")
```

**Output**

The allele frequency rises from 0.20 toward the stable equilibrium near 0.69, and the population maintains both alleles because heterozygotes are fittest. The persistent segregation load of about 15% reflects the fact that Mendelian segregation continually regenerates less-fit homozygotes.

### Common Misconceptions

- **Misconception:** "Fitness means being strong, fast, or healthy."

  **Clarification:** Fitness is relative reproductive contribution to future generations. A small, cryptic, or short-lived organism can be highly fit if it leaves many surviving offspring.
- **Misconception:** "Selection always produces the best possible organism."

  **Clarification:** Selection increases mean fitness locally but is limited by available variation, trade-offs, drift, gene flow, linkage, and changing environments. Populations can become trapped on local peaks.
- **Misconception:** "Selection eliminates harmful recessive alleles quickly."

  **Clarification:** When a recessive allele is rare, most copies are in heterozygotes and escape selection, so decline is slow ($q_t = q_0/(1 + tq_0)$ for a recessive lethal).
- **Misconception:** "A beneficial allele will inevitably fix."

  **Clarification:** New beneficial alleles are usually lost by drift while rare, with fixation probability of about $2s$ in large populations.
- **Misconception:** "A selection coefficient of 1% is negligible."

  **Clarification:** Even $s = 0.01$ can change allele frequencies substantially over hundreds of generations, and it is effective when $N_e s \gg 1$.
- **Misconception:** "Polymorphism implies neutrality."

  **Clarification:** Polymorphism can be actively maintained by balancing selection (heterozygote advantage, frequency dependence, environmental heterogeneity).
- **Misconception:** "Selection acts for the good of the species."

  **Clarification:** Selection acts on differences in reproductive success among individuals (and genes), so traits spread when they raise reproductive success, even if they reduce population fitness (e.g., some sexually antagonistic or selfish genetic elements).
- **Misconception:** "Selection acts on genes directly."

  **Clarification:** Selection acts on phenotypes (and therefore genotypes as they map to phenotypes), and allele frequencies change as a consequence.

### Limitations and Caveats

- Single-locus models assume large populations, random mating, discrete generations, constant fitnesses, and no mutation or migration. Real systems violate these assumptions, so predictions are approximations.
- Fitness is environment-dependent and can change with density, frequency, and time, so estimates of $s$ from one context may not generalize.
- Measuring fitness in nature is difficult, and estimates from fitness components can be biased by trade-offs and by unmeasured episodes of selection.
- Estimates of selection coefficients from time-series or genomic data depend on demographic models, linkage, and assumptions about dominance, and confidence intervals are often wide.
- Interpretations of Fisher's fundamental theorem and of Haldane's dilemma have been debated, and the statements given here reflect commonly accepted readings.
- Numerical examples (for example, for the sickle-cell allele or selection intensities) are illustrative, and empirical values differ among populations and studies.
- Simulation outputs depend on parameters and implementation, and results may vary across software and random seeds.

### Study Summary Table

| Concept | Formula or Statement | Notes |
| --- | --- | --- |
| Mean fitness | $\bar{w} = p^2w_{AA} + 2pqw_{Aa} + q^2w_{aa}$ | Population average |
| Allele frequency after selection | $p' = (p^2w_{AA} + pqw_{Aa})/\bar{w}$ | Viability selection |
| Change in frequency | $\Delta p = \dfrac{pq[p(w_{AA}-w_{Aa}) + q(w_{Aa}-w_{aa})]}{\bar{w}}$ | General single-locus |
| Gradient form | $\Delta p = \dfrac{pq}{2\bar{w}}\dfrac{d\bar{w}}{dp}$ | Selection climbs the fitness surface |
| Haploid selection | $\Delta p = \dfrac{spq}{1 + sp}$ | Logit-linear in time |
| Recessive lethal | $q_t = q_0/(1 + tq_0)$ | Slow decline when rare |
| Overdominance equilibrium | $\hat{p} = t/(s + t)$ | Stable polymorphism |
| Segregation load | $L = st/(s + t)$ | At overdominance equilibrium |
| Underdominance | Interior equilibrium unstable | Bistability |
| Breeder's equation | $R = h^2S = V_A\beta$ | Quantitative traits |
| Lande equation | $\Delta\bar{\mathbf{z}} = \mathbf{G}\boldsymbol{\beta}$ | Multivariate response |
| Selection intensity | $i = \phi(x)/P$ | Truncation selection |
| Fisher's fundamental theorem | $\Delta\bar{w} \approx V_A(w)/\bar{w}$ | Partial change due to selection |
| Fixation probability (Kimura) | $\dfrac{1 - e^{-2sN_e/N}}{1 - e^{-4N_es}}$ | Approximately $2s$ for large $N_es$ |
| Geometric mean fitness | $\left(\prod w_t\right)^{1/T}$ | Fluctuating environments |
| Genetic load | $L = 1 - \bar{w}/w_{max}$ | Reduction in mean fitness |

**Conclusion**

Selection models translate differences in fitness among genotypes into predictions about how allele frequencies change. The single-locus framework shows that the qualitative outcome depends on the ordering of genotype fitnesses: directional selection drives fixation, heterozygote advantage and negative frequency dependence maintain polymorphism, and underdominance produces bistability, with rates governed by the selection coefficient and dominance. For quantitative traits, the breeder's and Lande equations connect selection to evolutionary response through heritable variation. The efficacy of selection relative to drift depends on $N_es$, its interaction with mutation, gene flow, and linkage shapes genetic variation and genetic load, and fitness landscapes provide a geometric picture of the constraints on adaptation. Applying these models responsibly requires attention to how fitness is measured, the assumptions of idealized dynamics, and the demographic and environmental context.

**Related Topics**

- Hardy Weinberg Equilibrium
- Mutation as an Evolutionary Force
- Genetic Drift
- Gene Flow and Migration
- Nonrandom Mating and Inbreeding
- Quantitative Genetics and Heritability
- Balancing Selection and the Maintenance of Polymorphism
- Selective Sweeps and Hitchhiking
- Fitness Landscapes and Epistasis
- Sexual Selection and Mating Systems