## Power Analysis


### Overview

Statistical power analysis determines the relationship between four interdependent quantities in hypothesis testing: sample size ($n$), effect size, significance level ($\alpha$), and statistical power ($1-\beta$). Fixing any three allows the fourth to be solved for. In biological research, power analysis serves two primary purposes: **a priori** (prospective) analysis to determine the sample size needed to detect a meaningful effect before data collection, and **post hoc** (retrospective) analysis to evaluate whether a completed study had adequate sensitivity to detect the effects it aimed to find.

### Core Concepts

**Key Points**

- **Type I error ($\alpha$)**: probability of rejecting a true null hypothesis (false positive); conventionally set at 0.05.
- **Type II error ($\beta$)**: probability of failing to reject a false null hypothesis (false negative).
- **Power ($1-\beta$)**: probability of correctly rejecting a false null hypothesis; the probability of detecting a true effect. Conventionally targeted at 0.80 (80%) or 0.90.
- Power and Type II error are complements: as one increases, the other decreases.

| Decision | $H_0$ True | $H_0$ False |
| --- | --- | --- |
| Reject $H_0$ | Type I error ($\alpha$) | Correct (Power, $1-\beta$) |
| Fail to reject $H_0$ | Correct ($1-\alpha$) | Type II error ($\beta$) |

### The Four Pillars of Power Analysis

```mermaid
flowchart TD
    A[Sample Size n] <--> B[Effect Size]
    B <--> C[Significance Level alpha]
    C <--> D[Statistical Power 1-beta]
    D <--> A
    A -.fix any 3, solve 4th.-> D
```

1. **Sample size ($n$)**: number of observations or biological replicates per group.
2. **Effect size**: the magnitude of the difference or association of biological interest (see Cohen's d, correlation $r$, odds ratio, etc.).
3. **Significance level ($\alpha$)**: the Type I error threshold, typically 0.05 (or corrected for multiple testing).
4. **Power ($1-\beta$)**: typically targeted at 0.80–0.90 in biological research; clinical trials sometimes require 0.90–0.95.

Increasing any one of {sample size, effect size, $\alpha$} increases power, holding the others constant. Power increases monotonically with $n$ but with diminishing returns at large $n$.

### Mathematical Formulation

#### Two-Sample t-test (Equal Variances, Equal Group Sizes)

Required sample size per group for a two-sided test:

$$n = \frac{2(z_{1-\alpha/2} + z_{1-\beta})^2 \sigma^2}{\delta^2} = \frac{2(z_{1-\alpha/2} + z_{1-\beta})^2}{d^2}$$

where $\delta$ is the raw mean difference, $\sigma$ the common standard deviation, and $d = \delta/\sigma$ is Cohen's d.

**Example**



```
alpha = 0.05 (two-sided), power = 0.80
z(1 - alpha/2) = 1.96
z(1 - beta)    = 0.84   [power = 0.80]

For d = 0.5 (medium effect):
n = 2 * (1.96 + 0.84)^2 / 0.5^2
n = 2 * 7.84 / 0.25
n = 62.7 -> round up to 63 per group
```

#### One-Sample or Paired t-test

$$n = \frac{(z_{1-\alpha/2} + z_{1-\beta})^2}{d^2}$$

(half the two-sample formula, since within-subject variance is typically smaller and only one group is involved).

#### Correlation (Pearson's r)

Uses Fisher's z-transformation: $z_r = \tfrac{1}{2}\ln\left(\tfrac{1+r}{1-r}\right)$

$$n = \left(\frac{z_{1-\alpha/2} + z_{1-\beta}}{z_r}\right)^2 + 3$$

#### One-Way ANOVA (k groups)

Uses the noncentrality parameter $\lambda$ and Cohen's $f$:

$$f = \sqrt{\frac{\eta^2}{1-\eta^2}}, \qquad \lambda = f^2 \cdot N$$

where $N$ is total sample size across all $k$ groups. Power is computed from the noncentral F-distribution with $\lambda$; closed-form solutions do not exist and numerical/software methods (e.g., `pwr.anova.test` in R) are standard.

#### Proportions (Two-Sample z-test)

$$n = \frac{(z_{1-\alpha/2}\sqrt{2\bar{p}(1-\bar{p})} + z_{1-\beta}\sqrt{p_1(1-p_1)+p_2(1-p_2)})^2}{(p_1-p_2)^2}$$

where $\bar{p} = (p_1+p_2)/2$.

#### Chi-Square Test of Independence

Uses Cohen's $w$ as the effect size:

$$w = \sqrt{\sum_{i} \frac{(p_{1i}-p_{0i})^2}{p_{0i}}}$$

Power is derived from the noncentral chi-square distribution with noncentrality $\lambda = w^2 N$.

### Standard z-values for Common Alpha/Power Combinations

| Confidence ($1-\alpha$, two-sided) | $z_{1-\alpha/2}$ |
| --- | --- |
| 90% | 1.645 |
| 95% | 1.96 |
| 99% | 2.576 |

| Power ($1-\beta$) | $z_{1-\beta}$ |
| --- | --- |
| 0.70 | 0.524 |
| 0.80 | 0.842 |
| 0.90 | 1.282 |
| 0.95 | 1.645 |

### Power Curves

Power as a function of sample size, for fixed $\alpha = 0.05$ and varying effect size:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Power Curves by Effect Size (svg_diagram)</text>
<line x1="70" y1="360" x2="650" y2="360" stroke="black" stroke-width="2" />
<line x1="70" y1="360" x2="70" y2="50" stroke="black" stroke-width="2" />
<text x="360" y="400" text-anchor="middle" font-size="13">Sample Size (n per group)</text>
<text x="25" y="210" text-anchor="middle" font-size="13" transform="rotate(-90 25 210)">Power (1 - beta)</text>
<line x1="70" y1="145" x2="650" y2="145" stroke="#999" stroke-dasharray="4,3" />
<text x="655" y="149" font-size="11" fill="#555">0.80</text>
<path d="M 70 355 C 150 350, 200 300, 260 200 C 320 100, 450 60, 650 55" stroke="#dc2626" stroke-width="3" fill="none" />
<text x="500" y="90" font-size="12" fill="#dc2626">d = 0.8 (large)</text>
<path d="M 70 358 C 200 355, 300 330, 400 250 C 500 170, 580 110, 650 90" stroke="#ea580c" stroke-width="3" fill="none" />
<text x="470" y="200" font-size="12" fill="#ea580c">d = 0.5 (medium)</text>
<path d="M 70 359 C 300 358, 450 350, 600 300 C 630 285, 645 270, 650 260" stroke="#2563eb" stroke-width="3" fill="none" />
<text x="430" y="330" font-size="12" fill="#2563eb">d = 0.2 (small)</text>

<text x="70" y="380" font-size="11">0</text>

<text x="640" y="380" font-size="11">500</text>

</svg>

Small effects require dramatically larger sample sizes to reach conventional power thresholds; the curve for $d=0.2$ remains below 0.80 power even at $n$ in the hundreds per group, while $d=0.8$ reaches high power with fewer than 30 per group.

### A Priori vs. Post Hoc Power Analysis

| Aspect | A Priori (Prospective) | Post Hoc (Retrospective/Observed) |
| --- | --- | --- |
| Timing | Before data collection | After data collection, using observed effect size |
| Purpose | Determine required $n$ | Evaluate whether a null result reflects true absence of effect or insufficient power |
| Validity | Standard, required for grant/IRB proposals | [Inference] Widely criticized in the methodological literature as circular and uninformative when computed from the study's own observed effect size, because observed power is a deterministic (monotonic) function of the observed p-value and adds no new information |
| Recommended alternative | — | Report confidence intervals around the effect size, or compute power for a range of biologically plausible effect sizes determined independently of the data |

[Unverified] The magnitude of criticism toward post hoc power in specific sub-fields (e.g., ecology vs. clinical trials) varies, but the general statistical argument against post hoc observed power is well established in the methodology literature (Hoenig & Heisey, 2001, and related work).

### Determining Effect Size for A Priori Power Analysis

Since a priori power analysis requires specifying the expected effect size before data exist, common approaches include:

1. **Pilot study data**: estimate effect size from a small preliminary experiment.
2. **Literature-derived estimates**: use effect sizes reported in comparable published studies (with caution — published effects are often inflated due to publication bias, a phenomenon sometimes called the "winner's curse").
3. **Minimum biologically meaningful effect**: specify the smallest effect size considered scientifically or clinically relevant, regardless of what might actually be observed (generally the most defensible approach).
4. **Standardized conventions**: fall back on Cohen's small/medium/large benchmarks only when no domain-specific information is available.

### Practical Example: Designing an Animal Study



```
Research question: Does a drug reduce tumor volume in a mouse xenograft model?

Step 1: Specify alpha = 0.05 (two-sided), desired power = 0.80
Step 2: Estimate effect size from pilot data or literature
        Control mean = 500 mm^3, sd = 120 mm^3
        Treated mean (minimum meaningful reduction) = 380 mm^3
        d = (500 - 380) / 120 = 1.0  (large effect)

Step 3: Apply two-sample formula
        n = 2*(1.96 + 0.84)^2 / 1.0^2 = 15.7 -> 16 per group

Step 4: Adjust for anticipated attrition (e.g., 10% mortality)
        n_adjusted = 16 / (1 - 0.10) = 17.8 -> 18 per group

Result: 18 mice per group (36 total) required.
```

This demonstrates the standard workflow: convert biological knowledge into a quantitative effect size, apply the appropriate formula, then adjust for practical constraints (attrition, dropout, technical failure rates common in wet-lab and animal studies).

### Power Analysis in High-Throughput / Multiple Testing Contexts

Standard power formulas assume a single test at a fixed $\alpha$. When many tests are performed (e.g., RNA-seq, GWAS), the effective $\alpha$ per test must be reduced to control the family-wise or false discovery rate, which correspondingly increases the required sample size for equivalent power.

$$n_{\text{corrected}} \approx \frac{2(z_{1-\alpha^*/2} + z_{1-\beta})^2}{d^2}, \quad \alpha^* = \frac{\alpha}{m} \text{ (Bonferroni-adjusted)}$$

**Example**



```
Single-test alpha = 0.05, m = 20,000 genes
Bonferroni alpha* = 0.05 / 20,000 = 2.5e-6
z(1 - alpha*/2) ≈ 4.56  (vs. 1.96 for uncorrected alpha)

For d = 1.0:
n_corrected = 2*(4.56 + 0.84)^2 / 1.0^2 ≈ 58.3 -> 59 per group

Compare to uncorrected n = 2*(1.96+0.84)^2/1.0^2 ≈ 15.7 -> 16 per group
```

This nearly fourfold increase in required sample size illustrates why genomic studies with only 3–5 replicates per condition are typically underpowered to detect anything but the largest effect sizes, motivating the widespread use of empirical Bayes variance shrinkage methods (e.g., limma, DESeq2, edgeR) that borrow information across genes to improve effective power without increasing $n$.

### Power Analysis for Complex Designs

- **Repeated measures / longitudinal designs**: power depends additionally on the number of time points, correlation structure between repeated measurements, and whether a compound symmetry or more general covariance structure is assumed; typically requires simulation-based power estimation (Monte Carlo power analysis) rather than closed-form formulas.
- **Mixed-effects models / hierarchical data** (e.g., cells nested within animals nested within litters): power depends on both within-cluster and between-cluster sample sizes and the intraclass correlation coefficient (ICC); ignoring clustering (pseudoreplication) inflates apparent power and Type I error.
- **Survival analysis**: power depends on the number of *events* observed, not merely total sample size; requires specifying expected hazard ratios and event rates (e.g., Schoenfeld's formula for the log-rank test).

$$d_{\text{events}} = \frac{4(z_{1-\alpha/2}+z_{1-\beta})^2}{(\ln \text{HR})^2}$$

where $d_{\text{events}}$ is the required number of observed events (not subjects) under the log-rank test.

### Common Software Tools

| Tool | Environment | Notes |
| --- | --- | --- |
| `pwr` package | R | Implements Cohen's formulas for t-tests, ANOVA, correlation, chi-square, proportions |
| `G*Power` | Standalone GUI | Widely used in psychology/biology; supports complex designs, provides power curves |
| `statsmodels.stats.power` | Python | `TTestPower`, `FTestAnovaPower`, `NormalIndPower` classes |
| `simr` package | R | Simulation-based power analysis for mixed-effects models (`lme4` objects) |
| RNASeqPower / PROPER | R/Bioconductor | Power analysis specific to RNA-seq differential expression, accounting for dispersion and library size |

### Common Pitfalls

1. **Post hoc power fallacy**: computing power retroactively using the observed effect size to "explain" a non-significant result; this is circular and provides no additional inferential value beyond the p-value itself.
2. **Ignoring multiple testing**: performing power analysis for a single comparison when the actual analysis involves many tests, leading to systematically underpowered studies.
3. **Using literature effect sizes uncritically**: published effect sizes are subject to publication bias and regression to the mean (the "winner's curse"), often inflating true population effect sizes.
4. **Treating power calculations as exact**: power analysis provides an approximate planning estimate under assumed conditions (distributional form, variance, effect size); actual realized power depends on how well those assumptions hold. [Inference] Sensitivity analysis across a plausible range of assumed parameters is generally advisable, though the specific range varies by field and design.
5. **Pseudoreplication**: treating technical replicates or repeated measurements from the same biological unit as independent samples, which inflates the effective $n$ used in power/sample size calculations.

**Conclusion**

Power analysis formalizes the trade-off between sample size, effect size, significance threshold, and the probability of detecting a true effect. Its primary application in biological research is a priori: determining the minimum sample size needed before an experiment to reliably detect a biologically meaningful effect, thereby avoiding both wasteful over-sampling and inconclusive underpowered studies. In high-throughput and multi-test settings, required sample sizes increase substantially once multiple testing correction is accounted for, which motivates variance-shrinkage and Bayesian approaches used in modern genomics pipelines. Post hoc power computed from observed data is generally not recommended as a substitute for proper a priori planning or confidence interval reporting.

**Related Topics**

- Multiple Testing and Effect Size (FDR/FWER correction, effect size measures)
- Sample size determination for complex/mixed-effects and longitudinal designs
- Monte Carlo simulation-based power analysis
- Publication bias and the winner's curse in effect size estimation
- Sequential and adaptive trial designs (interim power re-estimation)
- Bayesian power analysis and assurance (expected power under a prior distribution)
- Minimum Detectable Effect (MDE) in experimental design