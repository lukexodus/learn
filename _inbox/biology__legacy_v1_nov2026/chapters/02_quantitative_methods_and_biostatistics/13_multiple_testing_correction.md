## Multiple Testing Correction


### Overview and Learning Path

**Multiple testing correction** is a family of statistical procedures that adjust significance decisions when many hypothesis tests are performed on the same study or dataset. Every individual test carries some chance of a false positive. When hundreds, thousands, or millions of tests are run (as in genome-wide association studies, RNA sequencing, proteomics, or imaging), false positives accumulate unless the decision rule is adjusted.

**Learning progression:**

1. Prerequisites: the hypothesis-testing vocabulary the corrections are built from.
2. Concrete start: a small simulation of what happens when many true null hypotheses are tested.
3. Error-rate definitions: per-comparison error rate, familywise error rate (FWER), and false discovery rate (FDR).
4. FWER-controlling procedures: Bonferroni, Šidák, Holm, Hochberg, and closed testing.
5. FDR-controlling procedures: Benjamini–Hochberg, Benjamini–Yekutieli, and Storey's $q$-value.
6. Permutation-based methods, random field and spatial approaches, and special cases.
7. Choosing a method, worked examples, software, reporting, common errors, and practice.

---

### Prerequisites

We need these first, because every correction is defined in terms of them.

| Term | Definition | Why it is needed |
| --- | --- | --- |
| **Null hypothesis** ($H_0$) | A default claim of no effect or no difference. | Each test evaluates one $H_0$. |
| **Alternative hypothesis** ($H_1$) | The complement of $H_0$ (there is an effect). | Defines a "true discovery". |
| **Test statistic** | A number computed from data (for example, a $t$ or $F$ value) that measures departure from $H_0$. | The $p$-value is derived from it. |
| **$p$-value** | The probability of a test statistic at least as extreme as the one observed, *assuming $H_0$ is true and the model assumptions hold*. | The quantity that corrections adjust. |
| **Significance level** ($\alpha$) | A pre-chosen cutoff (commonly 0.05); reject $H_0$ when $p \leq \alpha$. | Sets the per-test false-positive rate. |
| **Type I error (false positive)** | Rejecting a true $H_0$. | The error that accumulates across many tests. |
| **Type II error (false negative)** | Failing to reject a false $H_0$. Power is $1 - \beta$. | Corrections reduce power; this is the trade-off. |
| **Uniform distribution of null $p$-values** | When $H_0$ is true and the test is valid, $p$-values are uniformly distributed on $[0, 1]$, so $P(p \leq \alpha) = \alpha$. | The basis for computing the expected number of false positives. |
| **Independence and dependence of tests** | Tests are independent if the outcome of one carries no information about another. Many biological tests (genes in a pathway, nearby genetic variants) are positively correlated. | Several procedures have different guarantees under dependence. |
| **Family of tests** | The set of tests treated jointly when controlling error. | Defining the family is a scientific decision that affects the result. |
| **Adjusted $p$-value** | A transformed $p$-value that can be compared directly with $\alpha$ to apply a correction. | The usual way results are reported by software. |

---

### Starting Concretely: A Simulation of Pure Noise

Suppose a researcher measures 20,000 genes in two groups of animals. By construction, **no gene truly differs** (every $H_0$ is true). Each gene is tested at $\alpha = 0.05$.

**Expected number of false positives:**

$$E[\text{false positives}] = m \times \alpha = 20{,}000 \times 0.05 = 1{,}000$$

About 1,000 genes would appear "significant" even though nothing is going on.

**A smaller version:**

| Number of tests ($m$) | Expected false positives at $\alpha = 0.05$ | Probability of at least one false positive (independent tests) |
| --- | --- | --- |
| 1 | 0.05 | 0.050 |
| 5 | 0.25 | 0.226 |
| 10 | 0.50 | 0.401 |
| 20 | 1.00 | 0.642 |
| 100 | 5.00 | 0.994 |

The last column uses $1 - (1 - \alpha)^m$, which assumes independent tests; real, correlated tests give smaller values but the inflation remains real.

**Observations to extract:**

- A "significant" result among many tests may simply be the luckiest of many noise results.
- The problem grows with the number of tests, not with the sample size.
- Corrections trade away some power (more false negatives) to limit false positives.

**Principle:** The $p$-value from a single test is calibrated for a single pre-specified hypothesis. When one picks the smallest $p$-values from many, the calibration no longer holds.

---

### The Multiple Testing Problem Formalized

#### Outcome Table

When $m$ hypotheses are tested, each outcome falls into one cell. Only the observed number of rejections $R$ is known in practice. The other quantities are unobservable.

|  | Not rejected | Rejected | Total |
| --- | --- | --- | --- |
| **$H_0$ true** | $U$ (true negatives) | $V$ (false positives) | $m_0$ |
| **$H_0$ false** | $T$ (false negatives) | $S$ (true positives) | $m - m_0$ |
| **Total** | $m - R$ | $R$ | $m$ |

#### Error Rates

| Error rate | Definition | Interpretation |
| --- | --- | --- |
| **Per-comparison error rate (PCER)** | $E[V]/m$ | Average false-positive rate per test. Uncorrected testing at $\alpha$ controls this. |
| **Familywise error rate (FWER)** | $P(V \geq 1)$ | The probability of making **any** false positive in the family. |
| **False discovery rate (FDR)** | $E\!\left[\dfrac{V}{\max(R, 1)}\right]$ | The expected proportion of rejected hypotheses that are false positives. |
| **$k$-FWER** | $P(V \geq k)$ | Allows up to $k - 1$ false positives. |
| **False discovery proportion (FDP)** | $V/\max(R,1)$ | The realized (not expected) proportion; FDP-controlling methods bound its distribution. |
| **Positive FDR (pFDR)** | $E[V/R \mid R > 0]$ | The FDR conditional on at least one rejection (used by Storey). |

**Weak versus strong control:**

- **Weak control** guarantees the error rate only when *all* null hypotheses are true.
- **Strong control** guarantees it for *any* configuration of true and false nulls, which is the standard worth requiring.

**Ordering of error rates:** Controlling FWER at level $\alpha$ implies controlling FDR at level $\alpha$ (since FDR $\leq$ FWER). FDR control is less strict and so allows more discoveries.

```mermaid
flowchart TD
    A["m hypotheses tested"] --> B{"What does a false positive cost?"}
    B -- "Any single false claim is unacceptable (confirmatory, clinical)" --> C["Control FWER: Bonferroni, Holm, Hochberg, closed testing"]
    B -- "Some false positives are tolerable if most discoveries are real (screening, exploration)" --> D["Control FDR: Benjamini-Hochberg, Benjamini-Yekutieli, q-values"]
    B -- "Few tests, specific pre-planned hypotheses" --> E["Pre-specified contrasts or a small FWER correction"]
```

---

### FWER Procedures

#### Bonferroni Correction

Reject $H_{(i)}$ when:

$$p_i \leq \frac{\alpha}{m}$$

Equivalently, the **Bonferroni-adjusted $p$-value** is:

$$p_i^{\text{adj}} = \min(m \cdot p_i,\ 1)$$

**Why it works:** By Boole's inequality (the union bound), the probability that at least one true null is rejected is at most the sum of the individual error probabilities:

$$P(V \geq 1) \leq \sum_{i \in \text{true nulls}} \frac{\alpha}{m} = \frac{m_0}{m}\alpha \leq \alpha$$

**Key properties:**

- It requires **no assumption about dependence** among tests.
- It is simple and valid but **conservative**, particularly when tests are positively correlated or when $m$ is large, because it ignores correlation structure and the fraction of true nulls $m_0/m$.

**Worked Example:** With $m = 10{,}000$ tests and $\alpha = 0.05$, the per-test threshold is $0.05/10{,}000 = 5 \times 10^{-6}$. For genome-wide association studies of common variants, a widely used threshold of $5 \times 10^{-8}$ is approximately a Bonferroni correction for about one million independent common-variant tests.

#### Šidák Correction

For independent tests, the exact per-test threshold that gives FWER $= \alpha$ is:

$$\alpha_{\text{Šidák}} = 1 - (1 - \alpha)^{1/m}$$

For $m = 10$ and $\alpha = 0.05$: $1 - 0.95^{0.1} \approx 0.005116$, compared with Bonferroni's $0.005$. The two are nearly identical for typical $\alpha$. The Šidák guarantee holds under independence (and certain positive-dependence conditions).

#### Holm's Step-Down Procedure

Holm's method is uniformly more powerful than Bonferroni while still controlling FWER under **arbitrary dependence**.

**Procedure:**

1. Sort $p$-values: $p_{(1)} \leq p_{(2)} \leq \dots \leq p_{(m)}$.
2. Find the smallest $i$ such that $p_{(i)} > \dfrac{\alpha}{m - i + 1}$.
3. Reject all hypotheses with index smaller than $i$, and retain the rest. If no such $i$ exists, reject all.

**Adjusted $p$-values:**

$$p^{\text{adj}}_{(i)} = \max_{j \leq i}\ \min\!\big((m - j + 1)\,p_{(j)},\ 1\big)$$

(the running maximum enforces monotonicity).

**Worked Example (illustrative data):** $m = 5$ tests and $\alpha = 0.05$ with sorted $p$-values 0.001, 0.008, 0.020, 0.041, 0.300.

| Rank $i$ | $p_{(i)}$ | Holm threshold $\alpha/(m-i+1)$ | Bonferroni threshold $\alpha/m$ | Holm decision | Bonferroni decision |
| --- | --- | --- | --- | --- | --- |
| 1 | 0.001 | 0.0100 | 0.0100 | Reject | Reject |
| 2 | 0.008 | 0.0125 | 0.0100 | Reject | Reject |
| 3 | 0.020 | 0.0167 | 0.0100 | **Stop** ($0.020 > 0.0167$) | Retain |
| 4 | 0.041 |  | 0.0100 | Retain | Retain |
| 5 | 0.300 |  | 0.0100 | Retain | Retain |

In this example both procedures reject two hypotheses. The Holm and Bonferroni results can differ in other datasets; Holm never rejects fewer than Bonferroni.

**Holm-adjusted $p$-values for the same data:**

| $p_{(i)}$ | Multiplier $(m-i+1)$ | Product | Adjusted (after running maximum) |
| --- | --- | --- | --- |
| 0.001 | 5 | 0.005 | 0.005 |
| 0.008 | 4 | 0.032 | 0.032 |
| 0.020 | 3 | 0.060 | 0.060 |
| 0.041 | 2 | 0.082 | 0.082 |
| 0.300 | 1 | 0.300 | 0.300 |

#### Hochberg's Step-Up Procedure

1. Sort the $p$-values.
2. Find the **largest** $i$ with $p_{(i)} \leq \dfrac{\alpha}{m - i + 1}$.
3. Reject all hypotheses with indices up to and including $i$.

Hochberg's procedure is more powerful than Holm's but **requires an assumption** on the dependence structure (independence or certain forms of positive dependence); it does not guarantee FWER control under fully arbitrary dependence.

#### Hommel and Closed Testing

The **closed testing principle** (Marcus, Peritz, and Gabriel) rejects an individual hypothesis only if every intersection hypothesis that contains it is also rejected by a valid local test. Holm's method is a shortcut of closed testing with Bonferroni local tests. Hommel's procedure uses Simes' local test and is generally more powerful than Hochberg's.

#### Gatekeeping, Hierarchical, and Fixed-Sequence Testing

When hypotheses have a natural order or structure, error control can be spent more efficiently:

| Strategy | Rule | Typical use |
| --- | --- | --- |
| **Fixed-sequence (hierarchical) testing** | Test hypotheses in a pre-specified order, each at full $\alpha$, and stop at the first non-rejection | Primary then secondary endpoints in a clinical trial |
| **Gatekeeping** | A family is tested only if a preceding family is rejected | Ordered endpoint families |
| **Graphical approaches** | A directed graph passes unused $\alpha$ from rejected hypotheses to others | Complex endpoint structures in clinical trials |

#### Comparison of Procedures Applied to the Same Data

For the five $p$-values above ($0.001, 0.008, 0.020, 0.041, 0.300$), at $\alpha = 0.05$:

| Method | Rejections |
| --- | --- |
| Uncorrected | 4 ($0.001, 0.008, 0.020, 0.041$) |
| Bonferroni | 2 |
| Holm | 2 |
| Benjamini–Hochberg (see below) | 4 |

**Key Points**

- FWER methods limit the chance of *any* false positive and are used when a single wrong claim is costly.
- Bonferroni is simple and valid under any dependence but conservative.
- Holm is a free upgrade over Bonferroni with the same assumptions.
- Hochberg and Hommel are more powerful but need dependence assumptions.

**Checkpoint 1:** You run 40 independent tests at $\alpha = 0.05$. What is the Bonferroni per-test threshold and the probability of at least one false positive without correction?

*Answer:* Threshold $= 0.05/40 = 0.00125$. Without correction, $1 - 0.95^{40} \approx 0.871$.

---

### FDR Procedures

#### Why FDR?

In exploratory work with thousands of tests, FWER control demands extremely small $p$-values and can discard most real effects. **FDR control** accepts that a controlled *fraction* of discoveries may be false in exchange for much greater power. Benjamini and Hochberg introduced it in 1995.

**Meaning of "FDR $= 0.05$":** On average across repeated experiments, 5% of the rejected hypotheses are expected to be false positives. It is **not** a guarantee that the specific list of discoveries in one experiment has exactly 5% false positives.

#### Benjamini–Hochberg (BH) Procedure

1. Sort $p$-values: $p_{(1)} \leq \dots \leq p_{(m)}$.
2. Find the largest $k$ such that:

$$p_{(k)} \leq \frac{k}{m}\, q$$

where $q$ is the target FDR level.

3. Reject all hypotheses $H_{(1)}, \dots, H_{(k)}$.

**BH-adjusted $p$-values (also called $q$-values in many software packages, though see the distinction below):**

$$p^{\text{BH}}_{(i)} = \min_{j \geq i}\ \min\!\left(\frac{m}{j}\,p_{(j)},\ 1\right)$$

**Guarantee:** For independent tests (and certain positive dependence, called PRDS, positive regression dependency on a subset), BH controls the FDR at:

$$\text{FDR} \leq \frac{m_0}{m}\, q \leq q$$

The inequality shows that BH is conservative when many hypotheses are truly non-null (small $m_0/m$).

**Worked Example (illustrative data):** $m = 10$ tests and $q = 0.05$ with sorted $p$-values.

| Rank $k$ | $p_{(k)}$ | BH threshold $(k/m)q$ | $p_{(k)} \leq$ threshold? | BH-adjusted $p$ |
| --- | --- | --- | --- | --- |
| 1 | 0.0005 | 0.0050 | Yes | 0.0050 |
| 2 | 0.0020 | 0.0100 | Yes | 0.0100 |
| 3 | 0.0070 | 0.0150 | Yes | 0.0233 |
| 4 | 0.0110 | 0.0200 | Yes | 0.0275 |
| 5 | 0.0210 | 0.0250 | Yes | 0.0420 |
| 6 | 0.0300 | 0.0300 | Yes (equal) | 0.0500 |
| 7 | 0.0420 | 0.0350 | No | 0.0600 |
| 8 | 0.0600 | 0.0400 | No | 0.0750 |
| 9 | 0.2000 | 0.0450 | No | 0.2222 |
| 10 | 0.5000 | 0.0500 | No | 0.5000 |

The largest $k$ meeting the condition is $k = 6$, so the first six hypotheses are rejected.

The adjusted values are computed from the bottom up: $p^{\text{BH}}_{(10)} = 0.5$; $(10/9)(0.2) = 0.2222$; $(10/8)(0.06) = 0.075$; $(10/7)(0.042) = 0.06$; $(10/6)(0.03) = 0.05$; $(10/5)(0.021) = 0.042$; $(10/4)(0.011) = 0.0275$; $(10/3)(0.007) = 0.0233$; $(10/2)(0.002) = 0.01$; $(10/1)(0.0005) = 0.005$. Each is then compared with the running minimum from below.

**Comparison for these 10 tests:**

| Method | Threshold logic | Rejections |
| --- | --- | --- |
| Uncorrected at 0.05 | $p \leq 0.05$ | 7 (up to $p = 0.042$) |
| Bonferroni | $p \leq 0.005$ | 1 (0.0005) |
| Holm | step-down | 1 (0.0005; then $0.002 > 0.05/9 = 0.0056$? No, $0.002 \leq 0.0056$ passes, then $0.007 > 0.05/8 = 0.00625$ stops) so 2 |
| BH at $q = 0.05$ | step-up | 6 |

Note that the Holm row requires checking each step: rank 1: $0.0005 \leq 0.05/10 = 0.005$ (pass); rank 2: $0.002 \leq 0.05/9 \approx 0.00556$ (pass); rank 3: $0.007 \leq 0.05/8 = 0.00625$ (fail), so Holm rejects 2 hypotheses, not 1. The table entry "1" for Bonferroni is correct (only $p \leq 0.005$ qualifies and $0.002$ also qualifies, so Bonferroni rejects **2**: $0.0005$ and $0.002$). Corrected summary: Bonferroni rejects 2, Holm rejects 2, BH rejects 6, uncorrected rejects 7.

#### Benjamini–Yekutieli (BY) Procedure

BH's guarantee requires independence or PRDS dependence. The **BY** procedure controls FDR under **arbitrary dependence** by using a harmonic-sum penalty:

$$p_{(k)} \leq \frac{k}{m\,c(m)}\, q, \qquad c(m) = \sum_{i=1}^{m}\frac{1}{i}$$

For large $m$, $c(m) \approx \ln m + 0.577$. With $m = 10{,}000$, $c(m) \approx 9.79$, so BY is roughly ten times more stringent than BH. BY is used when dependence is complex and an assumption-free guarantee is required; many analysts judge it overly conservative.

#### Storey's $q$-value and the Estimation of $\pi_0$

BH implicitly assumes all hypotheses may be null. **Storey's approach** estimates the proportion of true nulls $\pi_0 = m_0/m$ from the $p$-value distribution and uses it to gain power.

**Idea:** Null $p$-values are uniform on $[0,1]$. $p$-values from true effects pile up near 0. In a region far from zero (for example $p > \lambda$ with $\lambda = 0.5$), almost all $p$-values come from nulls, so:

$$\hat{\pi}_0(\lambda) = \frac{\#\{p_i > \lambda\}}{m\,(1 - \lambda)}$$

**Definition of the $q$-value:** The $q$-value of a test is the **minimum FDR (more precisely, pFDR) at which that test would be called significant.** It is the FDR analog of the adjusted $p$-value:

$$\hat{q}(p_{(i)}) = \min_{j \geq i}\ \frac{\hat{\pi}_0\, m\, p_{(j)}}{j}$$

**Terminology caution:** Many people call any BH-adjusted $p$-value a "$q$-value". Strictly, a $q$-value in Storey's sense includes the $\hat{\pi}_0$ estimate. Check which was used.

**Worked Example (illustrative):** $m = 1000$ tests; 600 have $p > 0.5$. Then:

$$\hat{\pi}_0 = \frac{600}{1000 \times 0.5} = 1.2 \to \text{capped at } 1$$

The estimate exceeds 1, so it is capped at 1 and Storey's $q$-values then match BH. If instead 400 had $p > 0.5$, $\hat{\pi}_0 = 400/500 = 0.8$, and the $q$-values are about 20% smaller than the BH-adjusted values. The estimate of $\pi_0$ is only reliable if the $p$-values are valid and the histogram of $p$-values is well behaved (see diagnostics below).

#### Local FDR and Empirical Bayes Approaches

The **local false discovery rate** (lfdr) is the posterior probability that a specific hypothesis is null given its test statistic:

$$\text{lfdr}(z) = \frac{\pi_0\, f_0(z)}{f(z)}$$

where $f_0$ is the null density, $f$ is the marginal density of all statistics, and $\pi_0$ is the null proportion. Efron's empirical Bayes methods estimate $f$ from the data and allow the null density $f_0$ to be estimated empirically (an **empirical null**) when the theoretical null is miscalibrated, as can happen with unmeasured confounding or inflated variance.

#### Adaptive and Covariate-Informed FDR Methods

When extra information (for example, the average expression level of each gene) predicts which tests are more likely to be non-null and is independent of the $p$-value under the null, methods such as **independent hypothesis weighting (IHW)**, **adaptive $p$-value thresholding (AdaPT)**, and **covariate-modulated FDR (e.g., FDRreg, Boca–Leek)** can increase power while controlling FDR. Their assumptions should be checked before use.

**Key Points**

- BH controls the expected proportion of false discoveries and is widely used for large-scale exploratory analyses.
- BH requires independence or positive dependence; BY handles arbitrary dependence at a steep power cost.
- Storey's $q$-value gains power by estimating the null proportion.
- FDR describes an average over repeated experiments, not a guarantee for one list.

**Checkpoint 2:** With $m = 200$ tests and $q = 0.10$, what is the BH threshold for the test ranked 15th?

*Answer:* $(15/200) \times 0.10 = 0.0075$. The 15th smallest $p$-value is compared with this value (and the largest rank meeting its own threshold determines the cutoff).

**Checkpoint 3:** Why can a BH list at $q = 0.05$ still contain a noticeable number of false positives?

*Answer:* FDR $= 0.05$ means an expected 5% of the rejected set are false. With 500 discoveries, about 25 are expected to be false on average; the realized number in any one experiment varies.

---

### Visualizing the Procedures

The BH rule can be pictured as a line through the origin on a plot of ranked $p$-values. The cutoff is the largest rank at which the $p$-value is on or below that line.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Benjamini-Hochberg and Bonferroni thresholds on ranked p-values (svg_diagram)</title>
<text x="320" y="22" font-size="15" font-family="sans-serif" text-anchor="middle" fill="#888">Benjamini-Hochberg and Bonferroni thresholds on ranked p-values (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="320" stroke="#888" stroke-width="1.5" />
<line x1="70" y1="320" x2="600" y2="320" stroke="#888" stroke-width="1.5" />
<text x="64" y="324" font-size="11" font-family="sans-serif" text-anchor="end" fill="#888">0</text>
<text x="64" y="188" font-size="11" font-family="sans-serif" text-anchor="end" fill="#888">0.025</text>
<text x="64" y="58" font-size="11" font-family="sans-serif" text-anchor="end" fill="#888">0.05</text>
<text x="70" y="338" font-size="11" font-family="sans-serif" text-anchor="middle" fill="#888">0</text>
<text x="335" y="338" font-size="11" font-family="sans-serif" text-anchor="middle" fill="#888">5</text>
<text x="600" y="338" font-size="11" font-family="sans-serif" text-anchor="middle" fill="#888">10</text>
<text x="335" y="360" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#888">Rank k of sorted p-value (m = 10)</text>
<text x="18" y="185" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#888" transform="rotate(-90 18 185)">p-value</text>
<line x1="70" y1="320" x2="600" y2="58" stroke="#c0392b" stroke-width="2" />
<text x="470" y="140" font-size="11" font-family="sans-serif" fill="#c0392b">BH line: p = (k/m) q</text>
<line x1="70" y1="307" x2="600" y2="307" stroke="#2b6cb0" stroke-width="2" stroke-dasharray="6 4" />
<text x="480" y="298" font-size="11" font-family="sans-serif" fill="#2b6cb0">Bonferroni: p = q/m</text>
<circle cx="123" cy="318" r="4" fill="#333" />
<circle cx="176" cy="315" r="4" fill="#333" />
<circle cx="229" cy="308" r="4" fill="#333" />
<circle cx="282" cy="304" r="4" fill="#333" />
<circle cx="335" cy="290" r="4" fill="#333" />
<circle cx="388" cy="263" r="4" fill="#333" />
<circle cx="441" cy="227" r="4" fill="#333" />
<circle cx="494" cy="188" r="4" fill="#333" />
<circle cx="547" cy="100" r="4" fill="#333" />
<circle cx="600" cy="75" r="4" fill="#333" />
<text x="130" y="60" font-size="11" font-family="sans-serif" fill="#888">Points on or below the red line, up to the largest such rank, are rejected</text>
</svg>

The schematic uses a scaled-down plot with the same illustrative $p$-values as the BH example (only the first six lie on or below the BH line), and the drawn positions are approximate and for illustration only.

---

### Permutation and Resampling Methods

When test statistics are correlated in complicated ways (genes in pathways, neighboring voxels in imaging, linked variants), parametric corrections that assume independence or use worst-case bounds can be conservative or invalid. **Permutation methods** estimate the null distribution of the *maximum statistic* or of the FDP directly from the data.

#### Max-T Permutation (Westfall–Young)

1. Compute the observed test statistics $T_1, \dots, T_m$.
2. Permute the group labels (or other exchangeable units) many times, for $B$ permutations.
3. For each permutation $b$, recompute all $m$ statistics and record the **largest absolute statistic**, $M^{(b)} = \max_i |T_i^{(b)}|$.
4. The FWER-adjusted $p$-value for test $i$ is:

$$p_i^{\text{adj}} = \frac{1 + \#\{b : M^{(b)} \geq |T_i|\}}{B + 1}$$

**Advantages:** It preserves the **correlation structure** among tests, which often makes it more powerful than Bonferroni when tests are correlated, and it makes no distributional assumption beyond exchangeability under $H_0$.

**Caveats:** Exchangeability must hold under the null (not true for time series without special permutation schemes or for complex designs with covariates unless residuals or restricted permutations are used). Computation can be demanding, and the smallest achievable $p$-value is $1/(B+1)$, so $B$ must be large enough to resolve very small thresholds.

#### Effective Number of Independent Tests

When tests are correlated, one can estimate an **effective number of tests** $M_{\text{eff}} < m$ (for example, from the eigenvalues of the correlation matrix) and apply a Bonferroni-type threshold $\alpha/M_{\text{eff}}$. This is approximate, and permutation is generally preferred where feasible.

#### Knockoff and Related Frameworks

The **knockoff filter** (Barber and Candès) controls the FDR in variable selection for regression models by constructing synthetic "knockoff" variables that mimic the correlation structure of the real variables but are known to be null. It is a model-based framework that does not rely on $p$-values.

---

### Special Settings in Biology

| Setting | Typical $m$ | Common approach | Notes |
| --- | --- | --- | --- |
| **Genome-wide association studies (GWAS)** | $\sim 10^6$ variants | Genome-wide significance, commonly $5 \times 10^{-8}$ (Bonferroni-like for common variants), or permutation | Thresholds depend on ancestry and variant density; rare-variant and whole-genome sequencing studies often use different thresholds |
| **Differential gene expression (RNA-seq)** | $10^4$ genes | BH-adjusted $p$-values (for example, as reported by the DESeq2, edgeR, or limma packages) | Results are often filtered by mean expression first, which can be done independently of the test statistic to improve power |
| **Proteomics and metabolomics** | $10^3$ to $10^4$ features | BH or $q$-value | Many missing values and correlated features |
| **Gene set and pathway enrichment** | $10^2$ to $10^4$ sets | BH across sets | Gene sets overlap heavily, so tests are strongly dependent and sets are not independent |
| **Neuroimaging (voxel-wise)** | $10^5$ voxels | Random field theory, cluster-based permutation, FDR | Strong spatial correlation; cluster-level inference trades spatial specificity for power |
| **Many pairwise group comparisons (ANOVA follow-up)** | $\binom{k}{2}$ | Tukey HSD, Dunnett, Holm | Procedures designed for means exploit known correlations among comparisons |
| **Clinical trials with multiple endpoints** | few | Hierarchical, gatekeeping, or graphical procedures | Pre-specification in the protocol is typically required by regulators |
| **Phenotype or trait screens** | $10^2$ to $10^4$ | BH within a defined family | Families may be defined per experiment or per hypothesis class |
| **Genetic mapping (QTL scans)** | scan positions | Permutation-based genome-wide thresholds | Positions along a chromosome are correlated |
| **Microbiome differential abundance** | $10^2$ to $10^3$ taxa | BH after methods that handle compositionality | Compositional data violate assumptions of simple tests |

#### Genome-Wide Significance: Reasoning

The threshold $5 \times 10^{-8}$ corresponds to Bonferroni with $\alpha = 0.05$ over about one million independent tests:

$$\frac{0.05}{10^6} = 5 \times 10^{-8}$$

Because variants are correlated through linkage disequilibrium, the effective number of independent common-variant tests in the genome is of the order of one million, and the threshold was proposed on that basis.

---

### Defining the Family and the Role of Study Design

The **family** is the set of tests over which an error rate is controlled. The same dataset can yield different adjusted results depending on how the family is defined, so the choice must be made on scientific and design grounds, preferably **before analysis**.

**Considerations:**

- **Confirmatory versus exploratory work:** Confirmatory analyses of pre-specified hypotheses justify FWER control. Exploratory screens usually accept FDR control, with discoveries then validated in independent data.
- **Inferential intent:** Control error across the set of conclusions you will draw jointly. A paper's main claim and a secondary observation need not belong to the same family.
- **Avoid post hoc family manipulation:** Splitting tests into several small families after seeing the results, or adding and removing tests until something passes, defeats the correction.
- **Pre-registration and analysis plans** define the family in advance and are a defense against the "garden of forking paths", in which many analysis choices (outlier rules, covariates, subgroups, outcome definitions) constitute implicit multiple testing even when only one final test is reported.
- **Independent replication** is a stronger remedy than any statistical adjustment because it tests discoveries on new data.

**Filtering before testing:** Removing tests with little information (for example, genes with near-zero counts) *before* multiple-testing correction reduces $m$ and increases power. The filter must be **independent of the test statistic under the null** (for example, based on overall mean expression, not on the group difference), otherwise it biases the $p$-value distribution.

---

### Diagnosing the $p$-Value Distribution

Plot a histogram of all $p$-values before applying any correction. The shape reveals whether the assumptions behind the corrections hold.

| Histogram shape | Interpretation | Action |
| --- | --- | --- |
| **Flat (uniform) with a spike near 0** | Mixture of true nulls (uniform) and real effects (small $p$-values). This is the expected, healthy pattern. | Proceed with BH or $q$-values. |
| **Entirely uniform** | No detectable effects, or underpowered study. | Few or no discoveries are expected; do not over-interpret the smallest $p$-values. |
| **Spike near 1 or a hump near the middle** | Conservative test, discrete test statistics (such as Fisher's exact test with small counts), or a mis-specified model. | Check the test; consider methods suited to discrete data. |
| **Excess of small $p$-values with no flat region** | Almost everything is non-null, or the model is mis-specified (for example, batch effects, population stratification, or inflated test statistics). | Investigate confounding and model fit; consider an empirical null. |
| **U-shaped (spikes at both 0 and 1)** | Often a sign of a one-sided test applied to two-tailed effects or of a model problem. | Review test direction and assumptions. |

**Genomic inflation factor ($\lambda_{GC}$):** In GWAS, the median observed $\chi^2$ statistic divided by its expected null median (about 0.456 for 1 degree of freedom) summarizes global inflation. Values near 1 suggest well-calibrated tests; materially larger values suggest confounding or polygenicity (and interpretation requires care).

---

### Simulation: Comparing Corrections

The following Python script simulates 5,000 tests in which 10% have a true effect. It implements Bonferroni, Holm, and Benjamini–Hochberg and reports the realized false positives and power. Results depend on the random seed and the simulated settings, so treat the printed numbers as illustrative.

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(1)

m = 5000            # number of tests
frac_true = 0.10    # fraction of truly non-null hypotheses
n = 20              # samples per group
effect = 1.0        # true standardized shift for non-null tests
alpha = 0.05

m1 = int(m * frac_true)
is_alt = np.zeros(m, dtype=bool)
is_alt[:m1] = True

group1 = rng.normal(0.0, 1.0, size=(m, n))
group2 = rng.normal(0.0, 1.0, size=(m, n))
group2[is_alt] += effect

pvals = stats.ttest_ind(group1, group2, axis=1).pvalue

def bonferroni(p, alpha):
    return p <= alpha / len(p)

def holm(p, alpha):
    m = len(p)
    order = np.argsort(p)
    thresholds = alpha / (m - np.arange(m))
    passed = p[order] <= thresholds
    # Step-down: stop at the first failure
    first_fail = np.argmax(~passed) if (~passed).any() else m
    reject = np.zeros(m, dtype=bool)
    reject[order[:first_fail]] = True
    return reject

def benjamini_hochberg(p, q):
    m = len(p)
    order = np.argsort(p)
    thresholds = (np.arange(1, m + 1) / m) * q
    passed = p[order] <= thresholds
    reject = np.zeros(m, dtype=bool)
    if passed.any():
        k = np.max(np.nonzero(passed)[0])   # largest rank meeting the condition
        reject[order[:k + 1]] = True
    return reject

methods = {
    "Uncorrected": pvals <= alpha,
    "Bonferroni": bonferroni(pvals, alpha),
    "Holm": holm(pvals, alpha),
    "BH (FDR 0.05)": benjamini_hochberg(pvals, alpha),
}

print(f"{'Method':<16}{'Rejected':>9}{'FalsePos':>10}{'TruePos':>9}{'Power':>8}{'FDP':>8}")
for name, rej in methods.items():
    R = rej.sum()
    V = (rej & ~is_alt).sum()
    S = (rej & is_alt).sum()
    power = S / m1
    fdp = V / max(R, 1)
    print(f"{name:<16}{R:>9}{V:>10}{S:>9}{power:>8.3f}{fdp:>8.3f}")
```

**Expected pattern (approximate; exact values vary with the seed):**

- **Uncorrected:** many false positives, on the order of $0.05 \times 4500 \approx 225$, giving a false discovery proportion well above 5%.
- **Bonferroni and Holm:** few or no false positives, but low power (only the strongest effects pass the stringent threshold).
- **BH:** more discoveries than Bonferroni and Holm, with a false discovery proportion near or below 0.05 on average.

**R equivalents:**

```r
p <- c(0.0005, 0.002, 0.007, 0.011, 0.021, 0.030, 0.042, 0.060, 0.200, 0.500)

p.adjust(p, method = "bonferroni")
p.adjust(p, method = "holm")
p.adjust(p, method = "hochberg")
p.adjust(p, method = "BH")      # Benjamini-Hochberg (alias "fdr")
p.adjust(p, method = "BY")      # Benjamini-Yekutieli

# Storey q-values (Bioconductor package qvalue)
# library(qvalue); qvalue(p)$qvalues
```

**Python equivalent:**

```python
from statsmodels.stats.multitest import multipletests

reject, p_adj, _, _ = multipletests(pvals, alpha=0.05, method="fdr_bh")
# other methods: "bonferroni", "holm", "sidak", "fdr_by", "holm-sidak"
```

Method names and defaults can vary across package versions, so check the documentation of the version in use.

---

### Choosing a Method

| Situation | Suggested approach | Reason |
| --- | --- | --- |
| Small number of pre-planned tests, any false claim is costly | Holm (or Bonferroni) | Strong FWER control under any dependence |
| Planned comparisons of group means after ANOVA | Tukey (all pairs), Dunnett (vs. control), or Holm | Methods tailored to the correlation structure of mean comparisons |
| Large exploratory screen (genes, proteins, features) | Benjamini–Hochberg | Controls expected false discovery proportion with high power |
| Large screen with expected strong, arbitrary dependence and a need for guarantees | Benjamini–Yekutieli, or permutation-based FDR/FWER | Valid under arbitrary dependence; or directly reflects correlation |
| Strongly correlated tests where FWER is needed (imaging, QTL scans, GWAS) | Max-T permutation, random field theory, or effective-test-number thresholds | Exploits correlation for power |
| Ordered endpoints in a clinical trial | Fixed-sequence, gatekeeping, or graphical procedures | Efficient use of $\alpha$, pre-specified |
| Auxiliary information that predicts non-null status | Covariate-informed FDR (IHW, AdaPT) | Gains power if assumptions hold |
| Variable selection in regression | Knockoff filter or penalized-regression methods with appropriate inference | $p$-value-based corrections may not apply directly |

```mermaid
flowchart TD
    A["Define the family and the question before analysis"] --> B{"Confirmatory with pre-specified hypotheses?"}
    B -- "Yes" --> C{"Hypotheses ordered or structured?"}
    C -- "Yes" --> D["Fixed-sequence, gatekeeping, or graphical procedure"]
    C -- "No" --> E{"Tests strongly correlated and computing feasible?"}
    E -- "Yes" --> F["Max-T permutation for FWER"]
    E -- "No" --> G["Holm or Bonferroni"]
    B -- "No, exploratory" --> H{"Dependence structure"}
    H -- "Independent or positively dependent" --> I["Benjamini-Hochberg or Storey q-value"]
    H -- "Arbitrary or complex" --> J["Benjamini-Yekutieli or permutation-based FDR"]
    I --> K["Validate discoveries in independent data"]
    J --> K
```

This flow is a teaching heuristic, not a formal decision procedure.

---

### Worked Application: Differential Expression Screen

**Scenario (illustrative):** An RNA-seq experiment compares treated and control samples for 15,000 expressed genes. A per-gene test yields raw $p$-values.

**Analysis plan:**

1. **Define the family:** all 15,000 genes tested in this comparison.
2. **Filter independently:** remove genes with very low mean counts across all samples (a filter that does not use the group labels), leaving, say, 11,000 genes.
3. **Inspect the $p$-value histogram:** a spike near 0 with an approximately flat remainder suggests well-behaved tests.
4. **Apply BH at $q = 0.05$** across the 11,000 retained genes.
5. **Report:** the number of genes called, the adjusted $p$-values, effect sizes (such as log fold change), and the chosen FDR level.

**Interpretation (illustrative numbers):** Suppose 1,200 genes pass at FDR 0.05. On average about $0.05 \times 1{,}200 = 60$ of them are expected to be false discoveries, so follow-up should prioritize genes with both small adjusted $p$-values and large, biologically meaningful effects.

**Why not Bonferroni here?** The Bonferroni threshold would be $0.05/11{,}000 \approx 4.5 \times 10^{-6}$, which would retain only genes with very strong evidence. That could be appropriate if each gene would be validated at great expense and no false leads are tolerable, but for hypothesis generation FDR is usually preferred.

**Choose thresholds by consequences:** The right error rate depends on the cost of a false lead versus the cost of a missed finding.

---

### Power, Effect Size, and the Cost of Correction

Corrections reduce the per-test significance threshold and therefore reduce power for a fixed sample size. For a two-sample comparison, the required sample size per group scales with the squared $z$-values:

$$n \approx \frac{2\,(z_{1-\alpha^*/2} + z_{1-\beta})^2}{d^2}$$

where $\alpha^*$ is the corrected per-test level and $d$ is the standardized effect size.

**Worked Example:** For $d = 0.5$ and power $0.80$:

| Per-test $\alpha^*$ | $z_{1-\alpha^*/2}$ | Approximate $n$ per group |
| --- | --- | --- |
| 0.05 | 1.960 | 63 |
| 0.005 (Bonferroni, 10 tests) | 2.807 | 92 |
| 0.0005 (Bonferroni, 100 tests) | 3.481 | 122 |
| $5 \times 10^{-6}$ (Bonferroni, 10,000 tests) | 4.565 | 192 |

(Normal-approximation values; exact $t$-based values are slightly larger.)

Correcting for many tests therefore demands either larger samples or larger effects. Power calculations for multiple-testing designs should use the corrected threshold, not $\alpha = 0.05$. **Winner's curse** is a related issue: among discoveries that pass a stringent threshold, estimated effect sizes tend to be inflated, so replication effects are typically smaller than the original estimates.

---

### Reporting Results

**Good practice:**

- State the **family of tests** and the total number tested (including tests discarded by filtering and the filtering rule).
- State the **error rate controlled** (FWER or FDR), the **method**, and the **level** (for example, "Benjamini–Hochberg FDR 0.05").
- Report **adjusted $p$-values** (or $q$-values) with **effect sizes** and confidence intervals, not only a list of significant items.
- Say whether analyses were **pre-specified or exploratory**.
- Report the **number of analyses attempted**, including those not shown, to make forking paths visible.
- Do not describe an FDR-based list as having "no false positives."

**Template (illustrative):**

> Differential expression was assessed for 11,042 genes using negative binomial models. $p$-values were adjusted by the Benjamini–Hochberg procedure, and genes with adjusted $p < 0.05$ were considered differentially expressed (FDR 5%). A total of 1,208 genes met this criterion; an estimated 60 or fewer of these are expected to be false discoveries on average.

---

### Common Errors and Misconceptions

| Error | Correction |
| --- | --- |
| **Not correcting at all when many tests are run** | Expect roughly $m\alpha$ false positives. Apply an appropriate correction or treat results as exploratory. |
| **Correcting for tests that were never defined as a family, or splitting into small families after seeing the results** | Define the family on scientific and design grounds before analysis. |
| **Confusing FWER and FDR** | FWER is the probability of any false positive; FDR is the expected proportion of false positives among discoveries. Use FDR only if some false positives are tolerable. |
| **Interpreting "FDR 5%" as 5% of this particular list being false** | It is an average over repeated experiments; the realized proportion varies. |
| **Treating a Bonferroni or Holm non-rejection as proof of no effect** | Low power after correction means failure to reject is weak evidence of absence. |
| **Applying BH assuming independence in strongly dependent settings without checking** | BH is valid under positive regression dependence; otherwise consider BY or permutation. Results can be unstable when tests are negatively correlated. |
| **Filtering using the test statistic or group labels before correcting** | Filters must be independent of the test statistic under the null. |
| **Correcting only the "significant" tests** | The family includes every test performed, not only the ones reported. |
| **Ignoring dependence between tests when using a very conservative method** | Permutation or tailored procedures can recover power. |
| **Calling BH-adjusted values "q-values" without clarification** | Storey's $q$-values incorporate an estimate of $\pi_0$; specify which was used. |
| **Applying corrections to invalid $p$-values** | If the underlying model is wrong (confounding, batch effects, wrong test), correction cannot fix it. Check the $p$-value histogram. |
| **Running many analyses, reporting one** | Forking paths constitute hidden multiple testing; pre-register or report all analyses. |
| **Switching correction methods until a favorable result appears** | Choose the method before analysis. |
| **Assuming adjusted $p < 0.05$ means a result is biologically important** | Look at effect sizes and replicate independently. |
| **Using one-sided tests to reduce correction burden** | Direction must be justified in advance and applied consistently. |

---

### Reference Formulas

| Concept | Formula |
| --- | --- |
| Expected false positives (all nulls true) | $m\alpha$ |
| Probability of $\geq 1$ false positive (independent) | $1 - (1-\alpha)^m$ |
| Bonferroni threshold and adjusted $p$ | $\alpha/m$; $\min(mp, 1)$ |
| Šidák threshold | $1 - (1-\alpha)^{1/m}$ |
| Holm (step-down) | Reject while $p_{(i)} \leq \alpha/(m - i + 1)$; stop at first failure |
| Hochberg (step-up) | Reject up to the largest $i$ with $p_{(i)} \leq \alpha/(m - i + 1)$ |
| BH | Largest $k$ with $p_{(k)} \leq (k/m)\,q$; reject ranks $1,\dots,k$ |
| BH-adjusted $p$ | $\min_{j\geq i}\min\big((m/j)\,p_{(j)},\,1\big)$ |
| BY | $p_{(k)} \leq k\,q/(m\,c(m))$ with $c(m) = \sum_{i=1}^{m} 1/i$ |
| Storey's $\hat{\pi}_0$ | $\#\{p_i > \lambda\}/[m(1-\lambda)]$ |
| FDR | $E[V/\max(R,1)]$ |
| FWER | $P(V \geq 1)$ |
| Max-T permutation adjusted $p$ | $(1 + \#\{M^{(b)} \geq |T_i|\})/(B+1)$ |

---

### Practice Exercises

1. A study runs 25 independent tests, all with true null hypotheses. What is the expected number of false positives at $\alpha = 0.05$, and what is the probability of at least one?

   *Answer:* $25 \times 0.05 = 1.25$; $1 - 0.95^{25} \approx 0.723$.
2. Apply Bonferroni, Holm, and BH ($q = 0.05$) to the sorted $p$-values $0.002, 0.009, 0.013, 0.04, 0.20$ ($m = 5$).

   *Answer:* Bonferroni threshold is $0.01$, so it rejects 2 ($0.002, 0.009$). Holm thresholds are $0.01, 0.0125, 0.0167, \dots$: $0.002 \leq 0.01$ (pass), $0.009 \leq 0.0125$ (pass), $0.013 \leq 0.0167$ (pass), $0.04 \leq 0.025$ (fail), so Holm rejects 3. BH thresholds are $0.01, 0.02, 0.03, 0.04, 0.05$: $0.04 \leq 0.04$ (pass at $k=4$) and $0.20 > 0.05$ (fail at $k=5$), so BH rejects 4.
3. Compute the BH-adjusted $p$-values for $0.01, 0.02, 0.03$ with $m = 3$.

   *Answer:* Raw scaled values are $0.03, 0.03, 0.03$ (since $(3/1)(0.01) = 0.03$, $(3/2)(0.02) = 0.03$, $(3/3)(0.03) = 0.03$), so all adjusted $p$-values equal $0.03$.
4. Explain why BH is more powerful than Bonferroni and what it gives up.

   *Answer:* BH controls the expected fraction of false discoveries (FDR) instead of the probability of any false discovery (FWER), so its thresholds scale with the rank of the $p$-value and are much looser. It gives up a guarantee about every individual claim: some of the rejected hypotheses are expected to be false.
5. A researcher tests 1,000 genes and reports only the 12 with raw $p < 0.01$ without correction. What is the expected number of false positives if no gene is truly affected?

   *Answer:* $1{,}000 \times 0.01 = 10$, so about 10 of the 12 could be false positives.
6. A $p$-value histogram is uniform from 0 to 1 with no spike near 0. What does this suggest?

   *Answer:* Either there are no detectable effects or the study is underpowered. A correction will probably yield few or no discoveries, and the smallest raw $p$-values should not be over-interpreted.
7. Why must a pre-test filter on gene expression level be independent of the group comparison?

   *Answer:* A filter that uses the group difference selects tests with small $p$-values and distorts the null $p$-value distribution, which invalidates the correction's error-rate guarantee.

---

### Summary Table

| Topic | Core idea |
| --- | --- |
| Multiple testing problem | Many tests accumulate false positives (about $m\alpha$ if all nulls are true). |
| FWER | Probability of at least one false positive; controlled by Bonferroni, Holm, Hochberg, closed testing. |
| FDR | Expected proportion of false discoveries among rejections; controlled by BH, BY, and estimated by $q$-values. |
| Bonferroni and Holm | Simple, valid under any dependence; Holm is uniformly more powerful. |
| BH | Step-up rule comparing $p_{(k)}$ with $(k/m)q$; valid under independence or positive dependence. |
| BY | BH with a harmonic-sum penalty for arbitrary dependence. |
| Permutation methods | Preserve correlation structure for powerful FWER or FDR control. |
| Defining the family | Decide before analysis; forking paths are hidden multiple testing. |
| Diagnostics | Inspect the $p$-value histogram before correcting. |
| Reporting | State the family, method, level, adjusted $p$-values, and effect sizes. |

**Key Points**

- Every additional test adds opportunities for false positives; corrections restore error control at a cost in power.
- Choose FWER control when any false claim is costly and hypotheses are few or pre-specified; choose FDR control for large exploratory screens.
- Holm dominates Bonferroni; BH is the default for FDR under independence or positive dependence; BY and permutation methods address stronger dependence.
- Define the family and analysis plan before looking at the results; hidden analytic flexibility undermines any correction.
- Check the $p$-value histogram and the model's validity; correction cannot rescue invalid $p$-values.
- Report effect sizes and validate discoveries in independent data.

**Conclusion**

Multiple testing correction answers a simple question: when many hypotheses are tested, how many of the apparent discoveries can be trusted? FWER procedures protect against any false claim and suit confirmatory work with few hypotheses. FDR procedures protect the overall quality of a discovery list and suit exploratory work with thousands of tests. In both cases, the correct use of the methods depends on well-defined families, valid underlying tests, a sensible treatment of dependence, and transparent reporting. Statistical adjustment complements, but does not replace, careful design, pre-specification, and independent replication.

**Next Steps**

- Practice implementing Bonferroni, Holm, and BH by hand on small datasets and verify against software.
- Study the Benjamini–Hochberg proof sketch and the PRDS condition to understand when it applies.
- Learn permutation testing and empirical null estimation for correlated high-dimensional data.
- Examine how differential expression and GWAS pipelines apply and report corrections.

**Related Topics**

- Confidence Intervals and Hypothesis Testing
- T Tests and Analysis of Variance
- Post Hoc Comparisons and Planned Contrasts
- Statistical Power and Sample Size Estimation
- Permutation Tests and Bootstrapping
- Pre-registration, Reproducibility, and Open Science
- Genome-Wide Association Studies
- Differential Expression Analysis
- Empirical Bayes Methods
- Clinical Trial Design and Multiplicity