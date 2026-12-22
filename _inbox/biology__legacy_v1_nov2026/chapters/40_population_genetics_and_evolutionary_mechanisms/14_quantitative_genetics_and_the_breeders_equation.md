## Quantitative Genetics and the Breeder's Equation


### Overview

Quantitative genetics studies traits whose variation is continuous or graded, such as height, body mass, milk yield, grain oil content, and bristle number. These traits are influenced by many loci of small effect plus environmental variation. The field provides statistical tools to:

- Partition phenotypic variation into genetic and environmental components.
- Estimate how much of that variation is heritable.
- Predict the evolutionary or breeding response to selection.

The central predictive result is the **breeder's equation**:

$$R = h^2 S$$

Here $R$ is the response to selection (the change in the trait mean between generations), $h^2$ is the narrow-sense heritability, and $S$ is the selection differential. The same equation underlies artificial selection in agriculture and models of adaptive evolution in natural populations.

### Quantitative Traits

#### Types of Quantitative Traits

| Trait Class | Description | Examples |
| --- | --- | --- |
| Continuous | Measured on a real-valued scale | Height, body mass, enzyme activity |
| Meristic | Countable integer values with approximately continuous underlying variation | Bristle number, litter size, vertebrae count |
| Threshold | Discrete (present/absent) outcomes governed by an underlying continuous *liability* | Many disease susceptibilities, some developmental defects |

#### The Polygenic and Infinitesimal Models

Fisher (1918) showed that Mendelian inheritance at many loci, each with a small effect, produces continuous variation and a near-normal phenotype distribution (by the central limit theorem). The **infinitesimal model** treats a trait as influenced by a very large number of loci, each of negligible individual effect. This implies that:

- The distribution of breeding values within a family is approximately normal.
- Offspring breeding values equal the midparent breeding value plus a random Mendelian sampling term with variance $V_A/2$ (in a non-inbred population).
- Allele-frequency change at any single locus is small, so short-term response depends mainly on variance components rather than on individual loci.

### Partitioning Phenotypic Variation

The phenotype of an individual is modelled as the sum of a genotypic value and an environmental deviation:

$$P = G + E$$

The genotypic value can be decomposed further:

$$G = A + D + I$$

- $A$ is the **additive (breeding) value**, the part transmitted predictably to offspring.
- $D$ is the **dominance deviation**, from interactions between alleles at the same locus.
- $I$ is the **epistatic deviation**, from interactions between alleles at different loci.

For the population variance:

$$V_P = V_A + V_D + V_I + V_E + V_{G \times E} + 2\,\mathrm{Cov}(G,E)$$

```mermaid
flowchart TD
    VP["Phenotypic variance V_P"] --> VG["Genetic variance V_G"]
    VP --> VE["Environmental variance V_E"]
    VP --> VGE["G x E interaction V_GxE"]
    VG --> VA["Additive V_A"]
    VG --> VD["Dominance V_D"]
    VG --> VI["Epistatic V_I"]
    VA --> H2N["Narrow-sense h2 = V_A / V_P"]
    VG --> H2B["Broad-sense H2 = V_G / V_P"]
```

### Single-Locus Model of Genetic Effects

Consider a biallelic locus with alleles $A_1$ (frequency $p$) and $A_2$ (frequency $q = 1-p$) in Hardy–Weinberg proportions. Assign genotypic values, measured from the midpoint of the two homozygotes:

| Genotype | Frequency | Genotypic Value | Breeding Value |
| --- | --- | --- | --- |
| $A_1A_1$ | $p^2$ | $+a$ | $2q\alpha$ |
| $A_1A_2$ | $2pq$ | $d$ | $(q-p)\alpha$ |
| $A_2A_2$ | $q^2$ | $-a$ | $-2p\alpha$ |

The population mean contributed by the locus is:

$$M = a(p-q) + 2pqd$$

The **average effect of an allele substitution** is:

$$\alpha = a + d(q-p)$$

The variance components at this locus are:

$$V_A = 2pq\alpha^2 \qquad V_D = (2pqd)^2$$

For a polygenic trait with loci in linkage equilibrium and no epistasis, the variances sum across loci: $V_A = \sum_k 2p_kq_k\alpha_k^2$.

**Key Points**

- Additive variance $V_A$ is not the same as "variance from additive gene action." Even with complete dominance ($d = a$), $V_A$ is usually the largest component because it depends on $\alpha$ and allele frequencies.
- $V_A$ is maximized at intermediate allele frequencies and shrinks as an allele approaches fixation.
- Only $V_A$ is transmitted reliably from parents to offspring in randomly mating populations, which is why it governs the response to selection.

### Heritability

**Broad-sense heritability** is the proportion of phenotypic variance due to all genetic effects:

$$H^2 = \frac{V_G}{V_P}$$

**Narrow-sense heritability** is the proportion due to additive genetic effects:

$$h^2 = \frac{V_A}{V_P}$$

Narrow-sense heritability is the quantity that appears in the breeder's equation. It is also the regression of breeding value on phenotype: $b_{A,P} = \mathrm{Cov}(A,P)/V_P = V_A/V_P$.

#### Approximate Heritability Values

These values are illustrative. They vary with population, environment, age, and estimation method.

| Trait | Approximate $h^2$ |
| --- | --- |
| Human adult height (twin and family studies) | ~0.8 |
| Six-week body weight, laboratory mice | ~0.3–0.4 |
| Milk yield, dairy cattle | ~0.25–0.35 |
| Backfat thickness, pigs | ~0.4–0.5 |
| Litter size, pigs | ~0.05–0.15 |
| Abdominal bristle number, *Drosophila* | ~0.4–0.5 |
| Egg production, chickens | ~0.1–0.2 |

Across many taxa, morphological traits tend to show higher heritabilities than life-history and fitness-related traits [Inference: this is a general empirical tendency, not a rule for any particular population].

#### Properties and Misconceptions

- Heritability is a **population-level, context-specific** statistic. It depends on allele frequencies, the environmental variance, and the conditions under which it was measured.
- It does **not** measure the proportion of an individual's trait "caused by genes."
- A high $h^2$ does not imply that a trait is immune to environmental change. Between-group differences cannot be inferred from within-group heritability.
- Reducing $V_E$ (for example, with more uniform husbandry) increases $h^2$ without altering $V_A$.
- A heritability of zero does not imply the absence of genetic influence. It means there is no additive genetic variance in that population for that trait.

### Estimating Heritability

#### Resemblance Between Relatives

Covariances between relatives depend on the additive and dominance variances. Under random mating, no inbreeding, no epistasis, and no shared-environment effects beyond those listed:

| Relationship | Covariance |
| --- | --- |
| Parent–offspring (one parent) | $\tfrac{1}{2}V_A$ |
| Half-sibs | $\tfrac{1}{4}V_A$ |
| Full-sibs | $\tfrac{1}{2}V_A + \tfrac{1}{4}V_D + V_{Ec}$ |
| Monozygotic twins | $V_A + V_D + V_I + V_{Ec}$ |

Here $V_{Ec}$ is the common-environment variance.

Estimators derived from these relationships:

- **Single-parent regression:** the slope of offspring on one parent is $b = \tfrac{1}{2}h^2$, so $h^2 = 2b$.
- **Midparent regression:** the slope of offspring on the mean of both parents is $b = h^2$.
- **Half-sib correlation:** $h^2 = 4t_{HS}$, where $t_{HS}$ is the intraclass correlation among half-sibs. This design avoids dominance and common-environment bias.
- **Full-sib correlation:** $2t_{FS}$ is an *upper bound* on $h^2$, because dominance and common environment inflate it.

#### Modern Approaches

- **Animal model (mixed model) with REML:** fits $\mathbf{y} = \mathbf{X}\mathbf{b} + \mathbf{Z}\mathbf{a} + \mathbf{e}$ with $\mathbf{a} \sim N(\mathbf{0}, \mathbf{A}\sigma_A^2)$, where $\mathbf{A}$ is the numerator relationship matrix from the pedigree. This approach uses all relationships simultaneously and yields **BLUP** breeding values.
- **Genomic approaches:** replace $\mathbf{A}$ with a genomic relationship matrix $\mathbf{G}$ computed from SNP markers (GBLUP, GREML). The resulting estimate is often called **SNP heritability** and typically captures only the variance tagged by genotyped variants.
- **Realized heritability:** estimated from a selection experiment as $h^2_{realized} = R/S$. In divergent (two-way) selection, $h^2 = (R_{up} + R_{down})/(S_{up} + S_{down})$, or the regression of cumulative response on cumulative selection differential.

### The Breeder's Equation

#### Definitions

- **Selection differential** $S$: the difference between the mean phenotype of the selected parents and the mean of the whole population before selection, $S = \bar{z}_{selected} - \bar{z}$.
- **Response to selection** $R$: the difference between the mean of the offspring generation and the mean of the parental generation before selection, $R = \bar{z}_{offspring} - \bar{z}$.

#### Derivation by Parent–Offspring Regression

Assume offspring phenotype is linearly related to the midparent phenotype $\bar{P}_{mp}$:

$$E\left[O - \mu \mid \bar{P}_{mp}\right] = b\left(\bar{P}_{mp} - \mu\right)$$

The slope is:

$$b = \frac{\mathrm{Cov}(O, \bar{P}_{mp})}{\mathrm{Var}(\bar{P}_{mp})} = \frac{\tfrac{1}{2}V_A}{V_P/2} = \frac{V_A}{V_P} = h^2$$

If both sexes are selected with the same differential, the mean midparent deviation of the selected group is $S$. The expected offspring deviation is therefore:

$$R = h^2 S$$

If the sexes are selected with different intensities (differentials $S_m$ and $S_f$):

$$R = h^2\,\frac{S_m + S_f}{2}$$

#### Derivation via the Robertson–Price Identity

Let $w$ denote relative fitness (or relative reproductive success). The change in the mean breeding value due to selection equals the covariance between breeding value and relative fitness:

$$\Delta \bar{z} = \mathrm{Cov}(A, w)$$

If $A$ is linearly regressed on $P$ with slope $h^2$, then $\mathrm{Cov}(A,w) = h^2\,\mathrm{Cov}(P,w) = h^2 S$, because $S = \mathrm{Cov}(P,w)$. This equivalence shows the breeder's equation applies to both artificial and natural selection.

#### Selection Intensity under Truncation Selection

When the top proportion $p$ of a normally distributed trait is retained, the selection differential scales with the phenotypic standard deviation:

$$S = i\,\sigma_P \qquad i = \frac{\phi(x)}{p}$$

Here $x$ is the standardized truncation point satisfying $P(Z > x) = p$, and $\phi$ is the standard normal density. The response in standardized form is:

$$R = i\,h^2\sigma_P = i\,h\,\sigma_A$$

| Proportion Selected $p$ | Intensity $i$ |
| --- | --- |
| 0.50 | 0.798 |
| 0.20 | 1.400 |
| 0.10 | 1.755 |
| 0.05 | 2.063 |
| 0.01 | 2.665 |

#### Accuracy and Genetic Gain per Unit Time

In animal and plant breeding, selection is often based on estimated breeding values with accuracy $r$ (the correlation between true and estimated breeding value). The generalized form is:

$$R = i\,r\,\sigma_A$$

Genetic gain per year divides by the generation interval $L$:

$$\Delta G_{year} = \frac{i\,r\,\sigma_A}{L}$$

When phenotypic selection on a single individual's own record is used, $r = h$ and this reduces to $R = i\,h\,\sigma_A$ per generation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" role="img" aria-label="Breeder's equation schematic (svg_diagram)">
<title>Breeder's Equation: Selection Differential and Response (svg_diagram)</title>
<text x="340" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Breeder's Equation: R = h²S (svg_diagram)</text>
<line x1="40" y1="240" x2="640" y2="240" stroke="currentColor" stroke-width="1.5" />
<path d="M60 240 C140 240 180 70 250 70 C320 70 360 240 440 240 Z" fill="#3b82f6" fill-opacity="0.25" stroke="#3b82f6" stroke-width="2" />
<path d="M60 240 C140 240 180 70 250 70 C320 70 360 240 440 240 Z" fill="#f97316" fill-opacity="0.55" stroke="none" clip-path="url(#selected)" />
<path d="M120 240 C200 240 240 70 310 70 C380 70 420 240 500 240" fill="none" stroke="#16a34a" stroke-width="2" stroke-dasharray="6 4" />
<line x1="250" y1="70" x2="250" y2="240" stroke="currentColor" stroke-width="1.2" />
<line x1="310" y1="70" x2="310" y2="240" stroke="#16a34a" stroke-width="1.2" stroke-dasharray="3 3" />
<line x1="370" y1="120" x2="370" y2="240" stroke="#f97316" stroke-width="1.2" stroke-dasharray="3 3" />
<text x="250" y="258" text-anchor="middle" font-size="13" fill="currentColor">μ</text>
<text x="310" y="258" text-anchor="middle" font-size="13" fill="currentColor">μ′</text>
<text x="370" y="258" text-anchor="middle" font-size="13" fill="currentColor">μ_s</text>
<line x1="250" y1="294" x2="370" y2="294" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="380" y="298" font-size="13" fill="currentColor">S = selection differential (μ_s − μ)</text>
<line x1="250" y1="318" x2="310" y2="318" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="320" y="322" font-size="13" fill="currentColor">R = response = h²S (μ′ − μ)</text>
<rect x="470" y="90" width="14" height="14" fill="#3b82f6" fill-opacity="0.25" stroke="#3b82f6" />
<text x="492" y="102" font-size="13" fill="currentColor">Parental population</text>
<rect x="470" y="114" width="14" height="14" fill="#f97316" fill-opacity="0.55" stroke="#f97316" />
<text x="492" y="126" font-size="13" fill="currentColor">Selected parents</text>
<line x1="470" y1="145" x2="484" y2="145" stroke="#16a34a" stroke-width="2" stroke-dasharray="4 3" />
<text x="492" y="150" font-size="13" fill="currentColor">Offspring generation</text>
</svg>

The schematic uses $h^2 = 0.5$: the offspring mean $\mu'$ moves halfway from the parental mean $\mu$ toward the selected-parent mean $\mu_s$.

```mermaid
flowchart LR
    A["Base population: mean mu, variance V_P"] --> B["Measure phenotypes"]
    B --> C["Truncation selection: top proportion p"]
    C --> D["Selection differential S = i x sigma_P"]
    D --> E["Random mating of selected parents"]
    E --> F["Offspring generation: mean mu + R"]
    F -->|"R = h2 x S"| G["Re-estimate h2 and V_A"]
    G --> B
```

### Worked Examples

**Example**

A laboratory mouse population has a mean six-week body weight of $\mu = 30$ g, phenotypic standard deviation $\sigma_P = 4$ g, and narrow-sense heritability $h^2 = 0.4$.

*Case A: Selected parents have mean weight 38 g.*

$$S = 38 - 30 = 8 \text{ g}$$



$$R = h^2 S = 0.4 \times 8 = 3.2 \text{ g}$$

The expected offspring mean is $30 + 3.2 = 33.2$ g.

*Case B: The heaviest 10% of mice are chosen as parents.*

From the intensity table, $i = 1.755$ for $p = 0.10$.

$$S = i\,\sigma_P = 1.755 \times 4 = 7.02 \text{ g}$$



$$R = h^2 S = 0.4 \times 7.02 \approx 2.81 \text{ g}$$

The expected offspring mean is about 32.81 g. The same answer follows from $R = i\,h\,\sigma_A$ with $V_A = h^2V_P = 0.4 \times 16 = 6.4$ and $\sigma_A \approx 2.53$ g:

$$R = 1.755 \times 0.632 \times 2.53 \approx 2.81 \text{ g}$$

*Genetic gain per year.* Suppose breeders select on estimated breeding values with accuracy $r = 0.7$ and a generation interval $L = 2$ years:

$$\Delta G_{year} = \frac{1.755 \times 0.7 \times 2.53}{2} \approx 1.55 \text{ g per year}$$

#### Computing Intensity and Response in Python

```python
from scipy.stats import norm

def selection_intensity(p):
    """Standardized selection differential for truncation selection of the top proportion p."""
    x = norm.isf(p)            # truncation point
    return norm.pdf(x) / p

sigma_P = 4.0
h2 = 0.4

for p in [0.5, 0.2, 0.1, 0.05, 0.01]:
    i = selection_intensity(p)
    S = i * sigma_P
    R = h2 * S
    print(f"p={p:<5} i={i:.3f} S={S:.2f} R={R:.2f}")
```

**Output**



```
p=0.5   i=0.798 S=3.19 R=1.28
p=0.2   i=1.400 S=5.60 R=2.24
p=0.1   i=1.755 S=7.02 R=2.81
p=0.05  i=2.063 S=8.25 R=3.30
p=0.01  i=2.665 S=10.66 R=4.26
```

#### Estimating $h^2$ by Midparent Regression (Simulation)

```python
import numpy as np

rng = np.random.default_rng(1)
n = 100_000
V_A, V_E = 2.0, 3.0                    # true h2 = 2 / 5 = 0.4

A_f = rng.normal(0, np.sqrt(V_A), n)   # sire breeding values
A_m = rng.normal(0, np.sqrt(V_A), n)   # dam breeding values
P_f = A_f + rng.normal(0, np.sqrt(V_E), n)
P_m = A_m + rng.normal(0, np.sqrt(V_E), n)

# Infinitesimal model: offspring A = midparent A + Mendelian sampling (variance V_A / 2)
A_o = (A_f + A_m) / 2 + rng.normal(0, np.sqrt(V_A / 2), n)
P_o = A_o + rng.normal(0, np.sqrt(V_E), n)

midparent = (P_f + P_m) / 2
slope = np.polyfit(midparent, P_o, 1)[0]
print(f"Midparent-offspring slope (estimate of h2): {slope:.3f}")
```

**Output**

The printed slope is approximately 0.40, with a sampling error on the order of 0.005 at this sample size. The exact digits depend on the random seed and the NumPy version.

### Extensions of the Breeder's Equation

#### Multi-Generation Response and Loss of Variance

The breeder's equation is a one-generation prediction. Naively compounding the Case B result ($R \approx 2.81$ g per generation) over five generations suggests a gain of about 14 g, but that extrapolation is unrealistic for several reasons:

- **Bulmer effect:** selection generates negative linkage disequilibrium among loci, which reduces genetic variance among selected parents. Under truncation selection, the variance of breeding values among selected parents is:

$$V_A^{*} = V_A\left(1 - k h^2\right) \qquad k = i(i - x)$$

Recombination and Mendelian segregation restore part of this variance each generation, and the population settles toward a lower equilibrium $V_A$.

- **Allele fixation and drift:** selected alleles approach fixation, and in small populations drift further erodes $V_A$.
- **Plateaus:** once favourable alleles are fixed, response stalls unless new mutational variance or standing variation supplies new additive variance.
- **Correlated fitness costs:** selection on one trait can reduce fitness-related traits through pleiotropy [Inference: the magnitude is trait- and population-specific].

#### Correlated Response to Selection

When selection acts on trait $X$, a genetically correlated trait $Y$ changes as well:

$$CR_Y = i\,h_X\,h_Y\,r_A\,\sigma_{P_Y}$$

Here $r_A$ is the additive genetic correlation between $X$ and $Y$. It is a statistical property arising from pleiotropy and linkage disequilibrium, and it can be positive or negative.

#### The Multivariate Breeder's Equation (Lande Equation)

For a vector of traits $\bar{\mathbf{z}}$:

$$\Delta\bar{\mathbf{z}} = \mathbf{G}\,\mathbf{P}^{-1}\mathbf{S} = \mathbf{G}\boldsymbol{\beta}$$

- $\mathbf{G}$ is the additive genetic variance–covariance matrix.
- $\mathbf{P}$ is the phenotypic variance–covariance matrix.
- $\mathbf{S}$ is the vector of selection differentials.
- $\boldsymbol{\beta} = \mathbf{P}^{-1}\mathbf{S}$ is the vector of **selection gradients** (Lande and Arnold 1983), the direct selection on each trait after accounting for phenotypic correlations.

In the single-trait case this reduces to $\Delta\bar{z} = V_A\beta = h^2 S$ with $\beta = S/V_P$.

**Example**

Two traits have:

$$\mathbf{G} = \begin{pmatrix} 0.4 & 0.3 \\ 0.3 & 0.5 \end{pmatrix}, \quad \mathbf{P} = \begin{pmatrix} 1.0 & 0.2 \\ 0.2 & 1.0 \end{pmatrix}, \quad \mathbf{S} = \begin{pmatrix} 0.5 \\ 0 \end{pmatrix}$$

```python
import numpy as np

G = np.array([[0.4, 0.3], [0.3, 0.5]])
P = np.array([[1.0, 0.2], [0.2, 1.0]])
S = np.array([0.5, 0.0])

beta = np.linalg.solve(P, S)   # selection gradient
delta_z = G @ beta             # predicted response
print("beta   =", np.round(beta, 4))
print("delta  =", np.round(delta_z, 4))
```

**Output**



```
beta   = [ 0.5208 -0.1042]
delta  = [0.1771 0.1042]
```

Trait 2 is not directly selected ($S_2 = 0$), yet its mean changes by about 0.104 because of the positive genetic covariance with trait 1. The selection gradient $\beta_2$ is negative because trait 2 is phenotypically correlated with trait 1, which isolates direct selection from correlation-induced selection.

#### Genetic Constraints and Lines of Least Resistance

The $\mathbf{G}$ matrix has major axes of variation. The leading eigenvector, $\mathbf{g}_{max}$, is the direction with the most additive genetic variance. Evolutionary response is biased toward directions with abundant additive variance and deflected away from the direction of selection when $\mathbf{G}$ is strongly elongated [Inference: the strength of this bias over long time scales is debated and depends on how stable $\mathbf{G}$ is].

#### Threshold Traits and the Liability Scale

For binary traits (for example, disease presence), a continuous underlying **liability** is assumed to follow a normal distribution, and affection occurs above a threshold. Heritability estimated on the observed 0/1 scale converts to the liability scale with the Dempster–Lerner transformation:

$$h^2_{liab} = h^2_{obs}\,\frac{K(1-K)}{z^2}$$

Here $K$ is the population prevalence and $z$ is the height of the standard normal density at the truncation point corresponding to $K$.

#### Evolvability

Heritability can mislead when comparing the evolutionary potential of different traits. Standardizing additive variance by the squared trait mean gives **evolvability**:

$$I_A = \frac{V_A}{\bar{z}^2}$$

Evolvability estimates the proportional change expected per unit selection gradient on a mean-scaled trait. It can be uncorrelated with $h^2$, because $h^2$ depends on $V_E$ while $I_A$ does not.

#### Genomic Era

- **GWAS and polygenic scores:** associate many small-effect variants with trait variation and aggregate them into a polygenic score.
- **Missing heritability:** the gap between pedigree-based $h^2$ and the variance explained by genome-wide significant variants. It narrows when all common SNPs are modelled together (SNP heritability) and when rare variants are included [Inference: the relative contribution of rare variants, epistasis, and estimation bias is still debated].
- **Genomic selection:** predicts breeding values from dense markers using a training population (Meuwissen et al. 2001 introduced the approach). It can shorten generation intervals and raise the accuracy $r$ for young animals or plants, increasing $\Delta G_{year}$ in the extended breeder's equation.

### Empirical Case Studies

- **Illinois Long-Term Selection Experiment (maize):** begun in 1896, it selected for high and low kernel oil and protein concentration. Response continued for more than 100 generations, which shows that additive variance can persist and that new variation can arise over long periods.
- **Selection for bristle number in *Drosophila*:** classic laboratory experiments showed an initial response well predicted by $R = h^2S$ and later plateaus caused by fixation, reduced variance, and fitness effects.
- **Beak depth in Darwin's finches (*Geospiza fortis*):** after a severe drought on Daphne Major, surviving birds had larger beaks on average (a positive $S$). Beak depth is highly heritable, and the next generation showed a corresponding shift, consistent in direction and approximate magnitude with $R = h^2S$. Reported heritability and response values vary among analyses.

### Assumptions and Limitations

The breeder's equation yields reliable predictions only when its assumptions are approximately met:

1. The parent–offspring regression is linear, and the phenotype distribution is approximately normal.
2. Mating is random, and the population is not inbred.
3. There are no maternal effects, genotype-by-environment interaction, or environmental correlations between relatives that bias the regression slope. Otherwise $h^2$ estimates are biased.
4. Selection acts on the measured phenotype. If the true target of selection is an unmeasured trait correlated with the measured one, the apparent $S$ and the observed $R$ can disagree (the "missing trait" problem; Morrissey et al. 2010).
5. $V_A$, $V_P$, and $h^2$ remain constant across the generations being predicted.
6. Epistasis, dominance, and linkage disequilibrium contribute little to the parent–offspring covariance.

Predictions often hold for a handful of generations in controlled settings but degrade over longer periods [Inference: the number of generations varies widely by trait and population]. In natural populations, comparisons of predicted and observed responses have often shown weaker evolutionary change than predicted. This is sometimes called the **stasis paradox**, and proposed explanations include environmental covariance between traits and fitness, fluctuating selection, and measurement error.

**Key Points**

- Phenotypic variance partitions into genetic ($V_A$, $V_D$, $V_I$), environmental, and interaction components.
- Narrow-sense heritability $h^2 = V_A/V_P$ is the regression of breeding value on phenotype and the quantity relevant to response.
- The breeder's equation $R = h^2S$ follows from the linear regression of offspring on midparent phenotype and is equivalent to $\Delta\bar{z} = \mathrm{Cov}(A,w)$ (Robertson–Price).
- Under truncation selection, $S = i\sigma_P$ and $R = i\,h\,\sigma_A$, so response grows with intensity, accuracy, and additive genetic standard deviation, and falls with longer generation intervals.
- The multivariate form $\Delta\bar{\mathbf{z}} = \mathbf{G}\boldsymbol{\beta}$ captures correlated responses and genetic constraints.
- Heritability is population- and environment-specific, and the equation's assumptions limit long-term prediction.

**Conclusion**

Quantitative genetics connects measurable resemblance between relatives to the predicted change in a population's trait mean. The breeder's equation expresses this connection compactly: response equals the strength of selection multiplied by the proportion of phenotypic variance that is additive and heritable. Its extensions to multiple traits, threshold traits, unequal sexes, and genomic information have made it a core tool in agriculture, evolutionary biology, and human genetics, while its assumptions define the limits of its predictive reach.

**Related Topics**

- Hardy–Weinberg equilibrium and allele-frequency change
- Selection coefficients and fitness landscapes
- Lande–Arnold selection gradients and the Price equation
- Genetic drift, effective population size, and inbreeding depression
- Linkage disequilibrium and the Bulmer effect
- QTL mapping, GWAS, and polygenic scores
- BLUP, animal models, and genomic selection
- The $\mathbf{G}$ matrix, evolvability, and evolutionary constraint
- Gene–environment interaction and reaction norms
- Heritability of threshold and disease traits