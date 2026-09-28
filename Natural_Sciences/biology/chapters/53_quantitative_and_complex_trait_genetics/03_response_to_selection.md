## Response to Selection

### Overview

Response to selection describes how a population's mean phenotype shifts across generations when individuals with certain trait values are preferentially selected as parents. It is the central predictive tool of quantitative genetics, linking heritability, selection intensity, and phenotypic variance into a single forecast of evolutionary or breeding change.

**Key Points**

- Response to selection depends on both the strength of selection applied and the amount of additive genetic variance available
- Only the additive genetic component of variance is transmitted predictably and contributes to response
- Response to selection is a population-level, generation-over-generation prediction, not an individual outcome

### The Breeder's Equation

The foundational relationship is:

$$R = h^2 S$$

Where:

- $R$ = response to selection (change in population mean phenotype in the offspring generation)
- $h^2$ = narrow-sense heritability
- $S$ = selection differential (difference between the mean phenotype of selected parents and the mean phenotype of the whole parental population before selection)

$$S = \bar{P}_{selected} - \bar{P}_{population}$$

Since $h^2 = V_A / V_P$, the breeder's equation can also be written as:

$$R = \frac{V_A}{V_P} S$$

This shows explicitly that response scales with the proportion of phenotypic variance that is additive genetic.

### Selection Differential vs. Selection Intensity

The selection differential $S$ depends on the trait's phenotypic standard deviation, so it is often standardized as the **selection intensity** ($i$):

$$i = \frac{S}{\sigma_P}$$

$i$ is a standardized measure (in units of phenotypic standard deviations) that allows comparison of selection strength across traits and populations with different variances. It is often derived from the proportion of the population selected ($p$) using standard normal distribution truncation tables, since for a normally distributed trait:

$$i = \frac{\phi(x)}{p}$$

where $\phi(x)$ is the height of the standard normal density at the truncation point corresponding to proportion $p$ selected.

Rewriting the breeder's equation with standardized intensity:

$$R = i h^2 \sigma_P = i h \sigma_A$$

where $h = \sqrt{h^2}$ (the square root of heritability) and $\sigma_A = \sqrt{V_A}$.

```mermaid
flowchart LR
    P0["Parental Population<br/>Mean phenotype: P_bar"] --> SEL["Selection Applied<br/>(top proportion p chosen)"]
    SEL --> PS["Selected Parents<br/>Mean phenotype: P_bar_selected"]
    PS -->|"S = P_bar_selected - P_bar"| DIFF["Selection Differential (S)"]
    DIFF -->|"R = h^2 * S"| OFF["Offspring Generation<br/>Mean phenotype shifted by R"]
```

### Worked Example

Suppose a plant breeder measures seed yield in a population with:

- Population mean yield: $\bar{P} = 50$ g
- Mean yield of selected parents: $\bar{P}_{selected} = 65$ g
- Narrow-sense heritability: $h^2 = 0.4$

**Step 1 — Selection differential:**

$$S = 65 - 50 = 15 \text{ g}$$

**Step 2 — Predicted response:**

$$R = h^2 S = 0.4 \times 15 = 6 \text{ g}$$

**Output**

The offspring generation is predicted to have a mean seed yield of $50 + 6 = 56$ g, an increase of 6 g over the parental population mean.

### Realized Heritability

Heritability can also be estimated *retrospectively* by rearranging the breeder's equation after observing an actual response:

$$h^2_{realized} = \frac{R}{S}$$

This is termed **realized heritability**, obtained empirically from artificial selection experiments (e.g., long-term selection lines in *Drosophila*, maize oil content lines) rather than from pedigree or twin correlations. It provides an independent cross-check on variance-component-based heritability estimates.

### Selection Response Over Multiple Generations

The breeder's equation strictly applies per generation. Cumulative response over $t$ generations, assuming constant $h^2$, $S$, and no other confounding factors:

$$R_{cumulative} = \sum_{n=1}^{t} R_n$$

In practice, $h^2$ is **not constant** across generations of sustained selection, because:

- Additive genetic variance ($V_A$) is depleted as favorable alleles approach fixation
- Selection response typically follows a decelerating (asymptotic) curve, plateauing as $V_A \to 0$ at the loci under selection
- New mutation input and standing variation at other loci can partially replenish $V_A$ over very long timescales [Inference]

This plateauing behavior is well documented in long-term selection experiments such as the Illinois Long-Term Selection Experiment for maize oil and protein content, which has continued for over 100 generations with response still detectable, indicating a much larger and more persistent reservoir of $V_A$ than classical models initially predicted. [Unverified — specific ongoing rates depend on the particular line and generation cited]

### Correlated Response to Selection

When two traits share genetic variance (genetic covariance $Cov_A$), selection on one trait produces a correlated response in the other:

$$CR_Y = i_X h_X h_Y r_A \sigma_{P,Y}$$

Where:

- $CR_Y$ = correlated response in trait $Y$
- $i_X$ = selection intensity applied to trait $X$
- $h_X, h_Y$ = square roots of heritability for traits $X$ and $Y$
- $r_A$ = genetic correlation between $X$ and $Y$
- $\sigma_{P,Y}$ = phenotypic standard deviation of trait $Y$

**Example**

Selecting for increased milk yield in dairy cattle often produces a correlated (and often undesired) decline in fertility traits, due to negative genetic correlation between these traits — a classic case study in animal breeding trade-offs.

### Limits and Plateaus to Selection Response

**Key Points**

- Selection limits occur when $V_A$ for the trait approaches zero (fixation of favorable alleles)
- Natural selection or stabilizing selection acting in the opposite direction can counteract artificial selection, creating an equilibrium
- Antagonistic pleiotropy (a single locus affecting multiple traits in opposing directions of fitness) can impose hard limits
- Inbreeding depression from small effective population sizes during intense selection can reduce fitness and mask or reverse gains in the target trait

### Factors Affecting Rate and Magnitude of Response

| Factor | Effect on Response |
| --- | --- |
| Higher $h^2$ | Increases $R$ for a given $S$ |
| Higher selection intensity ($i$) | Increases $R$, but trades off against effective population size |
| Larger $V_A$ | Increases $R$ directly |
| Shorter generation interval | Increases *rate* of response per unit time (response per year = $R / L$, where $L$ = generation length) |
| Genetic correlation with other selected traits | Can accelerate or antagonize response depending on sign of $r_A$ |

Accounting for generation interval $L$ gives the standard breeder's **annual genetic gain** formula used in applied breeding programs:

$$\Delta G = \frac{i h^2 \sigma_P}{L}$$

### Common Misinterpretations

- **"High $h^2$ guarantees large response."** Response also requires sufficient selection differential $S$ — a trait can have high heritability but yield little response if selection intensity is weak.
- **"Response to selection is linear indefinitely."** In practice, $V_A$ depletion, natural selection counterpressure, and inbreeding effects cause response to decelerate and plateau over sustained generations.
- **"Realized heritability and pedigree/twin heritability should always match exactly."** They estimate related but not identical quantities and can diverge due to changing $V_A$, non-additive effects, or genotype-by-environment interactions across the selection experiment's duration. [Inference]

### Related Topics

- Heritability estimation (broad-sense vs. narrow-sense)
- Genetic correlation and correlated response
- Effective population size and inbreeding under selection
- Long-term selection experiments (e.g., Illinois Long-Term Selection Experiment)
- Genomic selection and estimated breeding values (EBVs/GEBVs)
- Antagonistic pleiotropy and evolutionary trade-offs
- Stabilizing, directional, and disruptive selection modes