## Sampling Design and Statistical Extrapolation


### Purpose and Forensic Context

**Sampling** is the selection of a subset of items from a population so that a conclusion about the whole population can be drawn from examination of the subset. **Statistical extrapolation** (also called projection or estimation) is the formal inference from the sample result to the population, accompanied by a quantified measure of uncertainty.

In financial accounting and forensic work, sampling and extrapolation are used for:

1. **Audit evidence.** Test controls (attribute sampling) and substantiate account balances (monetary unit sampling, variables sampling) under ISA 530 and PCAOB AS 2315.
2. **Forensic examination of large transaction populations.** Where a complete review of millions of journal entries, invoices, or claims is impractical, a sample provides an efficient route to a defensible estimate of misstatement, overpayment, or loss.
3. **Damages and overpayment quantification.** Estimate total improper payments (e.g., healthcare billing, government contracts, procurement) and extrapolate to the full universe.
4. **Regulatory and False Claims Act matters.** Statistical sampling is widely used to estimate overpayments, and courts and agencies have accepted properly designed, documented samples, although acceptance varies by forum.
5. **Discovery and e-discovery.** Estimate the prevalence of responsive or privileged documents and validate review quality.
6. **Fraud-risk testing.** Estimate the rate at which transactions violate a control or policy.
7. **Valuation and inventory.** Estimate book-to-physical differences in inventory counts and fixed-asset verification.

**Key Points**

- A sample provides an *estimate with a stated precision and confidence*, not certainty. The credibility of an extrapolation depends on the sampling frame, the randomness of selection, the sample size, and the validity of the estimator.
- **Statistical sampling** requires random selection and probabilistic evaluation. **Nonstatistical (judgmental) sampling** may be appropriate for some purposes, but its results cannot be extrapolated with a quantified confidence level.
- The forensic accountant must design the sample *before* seeing results, document every decision, and preserve the ability to reproduce the selection.

---

### Core Terminology

| Term | Definition |
| --- | --- |
| Population (universe) | The complete set of items about which a conclusion is sought |
| Sampling frame | The list or mechanism from which items are actually drawn; ideally identical to the population |
| Sampling unit | The element selected (invoice, line item, claim, account, or monetary unit) |
| Sample | The subset actually examined |
| Parameter | A true population value (e.g., total misstatement $T$) |
| Estimator / statistic | A sample-based calculation of the parameter |
| Sampling risk | The risk that the sample conclusion differs from the conclusion if the entire population were examined |
| Nonsampling risk | Risk from causes unrelated to sample size (misinterpreting evidence, inappropriate procedures, data errors) |
| Tolerable misstatement ($TM$) | The maximum misstatement acceptable in the population, set from performance materiality |
| Expected misstatement ($EM$) | The anticipated misstatement in the population |
| Confidence level ($1-\alpha$) | Probability that the interval procedure captures the true parameter |
| Precision (margin of error) | The half-width of the confidence interval |
| Stratum | A homogeneous subgroup of the population sampled separately |
| Finite population correction (FPC) | Adjustment for sampling without replacement from a finite population |

---

### Sampling Design Workflow

```mermaid
flowchart TD
    A["Define objective and test"] --> B["Define population and sampling unit"]
    B --> C["Build and validate sampling frame"]
    C --> D["Define deviation/misstatement criteria"]
    D --> E["Choose method: attribute, MUS, variables, other"]
    E --> F["Set confidence, tolerable and expected error"]
    F --> G["Compute sample size"]
    G --> H["Select sample randomly with documented seed"]
    H --> I["Perform procedures on each item"]
    I --> J["Evaluate errors: projected and anticipated"]
    J --> K{"Upper limit within tolerable?"}
    K -- "Yes" --> L["Conclude and document"]
    K -- "No" --> M["Expand sample or investigate, adjust, or propose correction"]
    M --> I
```

#### Step Detail

1. **Define the objective.** State the assertion or question: "Estimate total overpayment on claims paid in 2022," or "Determine whether the control operated effectively."
2. **Define the population.** Specify period, entity, account, transaction types, inclusions and exclusions. Reconcile the population total to the general ledger or control total.
3. **Test completeness of the frame.** Missing items cannot be selected. Check for gaps, duplicates, and unrecorded transactions.
4. **Define the error or deviation.** Write precise criteria: what counts as a deviation, an overpayment, a misstatement?
5. **Choose the sampling approach** (see below).
6. **Set the parameters** (confidence level, precision or tolerable misstatement, expected error rate).
7. **Compute the sample size.**
8. **Select the sample** using a documented random mechanism.
9. **Perform the testing** consistently, including all selected items; replace only per a pre-specified rule (e.g., voided items).
10. **Evaluate and extrapolate.** Compute point estimate and confidence bound.
11. **Document.** Retain the frame, seed, selection code, workpapers, and calculations.

---

### Probability Sampling Methods

| Method | Description | Best Used When | Limitation |
| --- | --- | --- | --- |
| Simple random sampling (SRS) | Every item has equal selection probability | Homogeneous population | Inefficient if values vary widely |
| Systematic sampling | Select every $k$th item after a random start | Ordered list, large population | Bias if the list has periodic patterns |
| Stratified random sampling | Divide into strata; sample within each | Heterogeneous values or risk levels | Needs reliable stratification variable |
| Probability-proportional-to-size (PPS) | Selection probability proportional to size (e.g., dollar value) | Overstatement testing; skewed values | Understatements and zero/negative items handled poorly |
| Cluster sampling | Select groups, then examine items within | Items naturally clustered (stores, sites) | Higher variance per sampled item |
| Multistage sampling | Select clusters, then sample within clusters | Geographically or organizationally dispersed | More complex variance estimation |
| Two-phase (double) sampling | Cheap measurement on a large sample, costly on a subsample | Auxiliary information is available | Complex estimator |

**Non-probability approaches** (haphazard, block, judgmental, convenience) can be useful for exploration and for targeted testing of high-risk items, but their results should not be extrapolated statistically to the untested population.

**Key Points**

- Haphazard selection is *not* random; human selectors have predictable biases.
- Combine approaches: examine **all** key or high-value items (a 100% stratum), then sample the remainder. The projection applies only to the sampled portion.
- Selection must be reproducible: record the random seed, the random number generator, and the sorting of the frame prior to selection.

---

### Sample Size Determination

#### Attribute Sampling (Test of Controls and Deviation Rates)

The sample is evaluated for the *rate* of deviation. For a large population, the probability of observing exactly $k$ deviations in $n$ items given true deviation rate $p$ is binomial:

$$P(X=k)=\binom{n}{k}p^{k}(1-p)^{n-k}$$

The probability of finding **zero** deviations is $(1-p)^{n}$. To achieve confidence $C$ that the true rate does not exceed the tolerable rate $p_t$ when zero deviations are found:

$$n=\frac{\ln(1-C)}{\ln(1-p_t)}$$

**Example.** For 95% confidence and a tolerable rate of 5%:

$$n=\frac{\ln(0.05)}{\ln(0.95)}=\frac{-2.9957}{-0.05129}\approx 58.4\;\Rightarrow\; n=59$$

For 95% confidence and tolerable rate 3%: $n=\ln(0.05)/\ln(0.97)\approx 98.4\Rightarrow 99$.

If $k>0$ deviations are expected, the sample size increases. The upper confidence limit for observed deviations is obtained from the exact (Clopper-Pearson) binomial limit:

$$p_U = B^{-1}\!\left(1-\alpha;\; k+1,\; n-k\right)$$

where $B^{-1}$ denotes the beta distribution quantile function. For a small population (sample is more than about 5% of the population), use the hypergeometric distribution or apply the finite population correction.

#### Estimating a Proportion

To estimate a proportion $p$ with margin of error $e$ at confidence $1-\alpha$:

$$n_0=\frac{z_{\alpha/2}^2\,p(1-p)}{e^2}, \qquad n=\frac{n_0}{1+\dfrac{n_0-1}{N}}$$

The conservative choice $p=0.5$ maximizes $n_0$. With $z=1.96$, $e=0.05$, $p=0.5$: $n_0=384.16$, rounded to 385.

#### Estimating a Mean or Total (Variables Sampling)

For mean value estimation with margin of error $e$:

$$n_0=\left(\frac{z_{\alpha/2}\,\sigma}{e}\right)^2, \qquad n=\frac{n_0}{1+n_0/N}$$

where $\sigma$ is the population standard deviation (estimated from a pilot or prior-period data). For a total with margin $E$, set $e=E/N$.

**Example.** A population of $N=10{,}000$ invoices has estimated $\sigma=\$420$. To estimate the mean error to within $\pm\$30$ at 95% confidence:

$$n_0=\left(\frac{1.96\times 420}{30}\right)^2=27.44^2=752.9\approx 753$$



$$n=\frac{753}{1+753/10000}=\frac{753}{1.0753}\approx 700$$

#### Monetary Unit Sampling (MUS / Dollar-Unit Sampling)

Each dollar in the population is a sampling unit; a logical unit (invoice, line) is selected if it contains a selected dollar. This gives larger items proportionally higher selection probability.

A common sample-size formula (Poisson-based, using a reliability factor):

$$n=\frac{BV\times RF}{TM-EM\times EF}$$

where $BV$ is the book value of the population, $RF$ is the reliability factor for the desired confidence level (zero expected errors), $TM$ is tolerable misstatement, $EM$ is expected misstatement, and $EF$ is an expansion factor.

Reliability factors for zero errors (Poisson):

| Confidence | $RF$ |
| --- | --- |
| 90% | 2.31 |
| 95% | 3.00 |
| 97.5% | 3.69 |
| 99% | 4.61 |

**Example.** $BV=\$20{,}000{,}000$, $TM=\$600{,}000$, no expected misstatement, 95% confidence:

$$n=\frac{20{,}000{,}000\times 3.00}{600{,}000}=100$$

The **sampling interval** is $SI=BV/n=\$200{,}000$. Any item at or above the sampling interval is selected with certainty (a "top stratum").

---

### Sample Selection Mechanics

#### Simple Random Selection

Generate $n$ distinct random integers from $1,\dots,N$ using a recorded seed, then map to the frame. Selection **without replacement** is typical.

#### Systematic Selection with Random Start

Sampling interval $k=N/n$. Choose a random start $r\in[1,k]$ and select items $r, r+k, r+2k,\dots$. For MUS, the interval is in dollars and the start is a random dollar between 1 and $SI$.

#### Cumulative Dollar Selection (MUS)

1. Order the items (any order is acceptable if the start is random; sorting by size, date, or account code is common).
2. Compute the cumulative book value.
3. Select the item whose cumulative range contains each selection point $r, r+SI, r+2SI,\dots$.

#### Stratified Allocation

For $L$ strata with sizes $N_h$ and standard deviations $S_h$:

| Allocation | Formula | Use |
| --- | --- | --- |
| Proportional | $n_h=n\dfrac{N_h}{N}$ | Simple, no variance information |
| Neyman (optimal) | $n_h=n\dfrac{N_hS_h}{\sum_{j}N_jS_j}$ | Minimizes variance for fixed $n$ |
| Cost-weighted optimal | $n_h\propto \dfrac{N_hS_h}{\sqrt{c_h}}$ | When testing costs differ by stratum |

---

### Statistical Extrapolation (Estimators)

#### Simple Random Sample: Mean Estimator

For a sample of $n$ items with observed error amounts $e_1,\dots,e_n$ (zero for items without error):

$$\bar{e}=\frac{1}{n}\sum_{i=1}^{n}e_i, \qquad s^2=\frac{1}{n-1}\sum_{i=1}^{n}(e_i-\bar{e})^2$$

The estimated population total error and its standard error are:

$$\hat{E}=N\bar{e}, \qquad \mathrm{SE}(\hat{E})=N\,\frac{s}{\sqrt{n}}\sqrt{1-\frac{n}{N}}$$

A two-sided confidence interval is $\hat{E}\pm t_{n-1,\,1-\alpha/2}\,\mathrm{SE}(\hat{E})$. A **one-sided upper bound**, often used when the question is "how large might the overstatement be?", uses $t_{n-1,\,1-\alpha}$.

#### Ratio Estimator

When book values $x_i$ are known for all population items and audited values $y_i$ are obtained for the sample, the ratio estimator uses the correlation between book and audited values:

$$\hat{R}=\frac{\sum_{i=1}^{n}y_i}{\sum_{i=1}^{n}x_i}, \qquad \hat{Y}_R=\hat{R}\,X$$

where $X$ is the total book value. The standard error is approximately:

$$\mathrm{SE}(\hat{Y}_R)=N\sqrt{\left(1-\frac{n}{N}\right)\frac{\sum_{i=1}^{n}(y_i-\hat{R}x_i)^2}{n(n-1)}}$$

The ratio estimator is efficient when audited values are roughly proportional to book values.

#### Difference Estimator

$$\hat{Y}_D=X-N\bar{d}, \qquad d_i=x_i-y_i$$

with standard error:

$$\mathrm{SE}(\hat{Y}_D)=N\,s_d\sqrt{\frac{1}{n}\left(1-\frac{n}{N}\right)}$$

Efficient when the difference (error) is roughly constant and independent of item size. It performs poorly when errors are scarce or highly skewed.

#### Regression Estimator

$$\hat{Y}_{reg}=N\left[\bar{y}+\hat{b}\left(\bar{X}-\bar{x}\right)\right]$$

where $\hat{b}$ is the least squares slope of $y$ on $x$ in the sample. It generalizes the ratio and difference estimators and uses book-value information more flexibly.

**Key Points**

- Extrapolating from a **mean-per-unit** estimator ignores book-value information and can have very large variance in skewed populations.
- Ratio, difference, and regression estimators require enough sample errors to estimate their parameters reliably; with few errors, they can produce unreliable standard errors. Behavior varies with the data.
- Choose the estimator at the design stage; switching after seeing results (to obtain a more favorable outcome) undermines the design's validity.

#### Stratified Estimator

For $L$ strata:

$$\hat{E}_{st}=\sum_{h=1}^{L}N_h\bar{e}_h$$



$$\mathrm{Var}(\hat{E}_{st})=\sum_{h=1}^{L}N_h^2\left(1-\frac{n_h}{N_h}\right)\frac{s_h^2}{n_h}$$

Stratification reduces variance when strata are internally homogeneous and differ from one another. Strata with fewer than two sampled items cannot yield a variance estimate and should be combined or enlarged.

#### Cluster Sampling Estimator

For single-stage cluster sampling with $m$ of $M$ clusters selected and cluster totals $t_j$:

$$\hat{T}=\frac{M}{m}\sum_{j=1}^{m}t_j, \qquad \mathrm{Var}(\hat{T})=M^2\left(1-\frac{m}{M}\right)\frac{s_t^2}{m}$$

where $s_t^2$ is the sample variance of cluster totals. The **design effect** is $\mathrm{DEFF}=1+(\bar{m}-1)\rho$, where $\bar{m}$ is the average cluster size and $\rho$ the intraclass correlation. A high DEFF means the effective sample size is lower than the nominal one.

#### MUS Evaluation (Taintings)

For each sampled item with book value $B_i$ and audit value $A_i$, the **tainting** is:

$$t_i=\frac{B_i-A_i}{B_i}$$

Using the **stage-wise (Stringer) bound** approach, the upper misstatement limit is:

$$UML=\underbrace{\sum_{\text{top stratum}}(B_i-A_i)}_{\text{certain items}}+SI\times\Big[\;RF_0+\sum_{j}\left(RF_j-RF_{j-1}-1\right)t_{(j)}\Big]$$

where taintings are ordered from largest to smallest, $t_{(j)}$ is the $j$th largest, and $RF_j$ is the Poisson reliability factor for $j$ errors at the chosen confidence (from standard tables: at 95%, $RF_0=3.00$, $RF_1=4.75$, $RF_2=6.30$, $RF_3=7.76$). The **most likely misstatement** (MLM) is the projected error:

$$MLM=SI\times\sum_{i}t_i$$

**Worked MUS example.** $SI=\$200{,}000$, 95\% confidence, no items above SI. The sample finds two misstatements with taintings $t_{(1)}=0.30$ and $t_{(2)}=0.10$.

$$MLM=200{,}000\times(0.30+0.10)=\$80{,}000$$

Using the Stringer bound at 95%:

$$UML=200{,}000\times\Big[3.00+(4.75-3.00-1)(0.30)+(6.30-4.75-1)(0.10)\Big]$$



$$=200{,}000\times\big[3.00+0.75(0.30)+0.55(0.10)\big]=200{,}000\times 3.28=\$656{,}000$$

If tolerable misstatement is $600,000, the upper limit exceeds it, so the sample does not support a conclusion that the balance is free of material misstatement at the 95% confidence level. Appropriate responses include investigating the errors, requesting an adjustment, or expanding the sample.

**Key Points**

- The upper limit (not the point estimate) is the conservative statistic compared against tolerable misstatement.
- The Stringer bound is generally conservative; other methods (cell, multinomial, or Bayesian bounds) can give tighter limits. [Inference: tighter bounds are not always valid in small samples; method choice should be pre-specified.]

---

### Handling Understatements, Negatives, and Zero Balances in MUS

- Zero and negative balances have no (or negative) selection probability under pure PPS. Test them separately or in a dedicated stratum.
- Understatements are less likely to be found in a PPS sample because small recorded values have little chance of selection. Evaluation can net understatements against overstatements or treat them separately, depending on the design; document the choice.
- For populations with many understatements, consider variables sampling or stratified sampling instead.

---

### Evaluating Results: Decision Framework

| Outcome | Interpretation | Action |
| --- | --- | --- |
| Upper limit $\le$ tolerable | Population acceptable at stated confidence | Conclude, document |
| Upper limit $>$ tolerable, point estimate $<$ tolerable | Insufficient evidence; sampling risk is significant | Expand sample or perform alternative procedures |
| Point estimate $>$ tolerable | Misstatement likely exceeds tolerance | Propose adjustment; investigate cause |
| Pattern in errors (single source, same cause) | Possible systemic issue or fraud indicator | Analyze root cause; stop treating as random |

**Anomalies versus errors.** An error shown to be an isolated, nonrecurring event (an *anomaly*) may be excluded from projection only with high confidence that it is not representative; this is a narrow exception and must be documented.

**Fraud indicators.** Detection of a deliberate misstatement during sampling generally changes the nature of the engagement: the quantitative extrapolation no longer captures intent or the extent of concealed activity. Fraud considerations override routine statistical conclusions.

---

### Extrapolation in Litigation and Overpayment Settings

Extrapolation is often used to estimate aggregate overpayments or damages when item-by-item review is impractical.

**Design requirements for defensibility:**

1. A **clearly defined universe** reconciled to source records.
2. A **documented random selection** (seed, software, frame order) that can be reproduced by an opposing expert.
3. A **sample size** justified by a precision target, not by convenience.
4. **Uniform review criteria** applied to each sample item, preferably by reviewers blind to the extrapolation purpose or with documented quality review.
5. **Appropriate estimator** with a variance formula consistent with the design (stratified, clustered, weighted).
6. **Reporting of both the point estimate and the confidence interval,** with a stated confidence level.
7. **Treatment of the lower bound.** Some regulators and courts use a one-sided lower bound of the confidence interval for recoupment, to resolve uncertainty in favor of the party against whom the estimate is used. [Practice varies by agency and jurisdiction; verify applicable rules.]

**Example (simple overpayment estimate).** A universe of $N=12{,}000$ claims is sampled with $n=400$ randomly selected claims (without replacement). Sixty claims show overpayment; mean overpayment per sampled claim (zeros included) is $\bar{e}=\$38.50$ with $s=\$112.00$.

$$\hat{E}=12{,}000\times 38.50=\$462{,}000$$



$$\mathrm{SE}(\hat{E})=12{,}000\times\frac{112.00}{\sqrt{400}}\sqrt{1-\frac{400}{12000}}=12{,}000\times 5.60\times 0.9832=\$66{,}071$$

The two-sided 95% confidence interval (using $t\approx1.966$ for 399 degrees of freedom):

$$462{,}000\pm 1.966\times 66{,}071=462{,}000\pm 129{,}893\;\Rightarrow\;[\$332{,}107,\;\$591{,}893]$$

The one-sided 90% lower bound (using $t\approx1.284$) is $462{,}000-1.284\times 66{,}071\approx\$377{,}160$. Which bound is appropriate depends on the governing rules and the party's position.

---

### Special Topics

#### Weighting for Unequal Selection Probabilities

When selection probabilities differ (stratified or PPS designs), each item receives a **design weight** $w_i=1/\pi_i$, where $\pi_i$ is its inclusion probability. The **Horvitz-Thompson estimator** for a total is:

$$\hat{Y}_{HT}=\sum_{i\in s}\frac{y_i}{\pi_i}$$

Ignoring weights biases estimates when selection probabilities relate to the measured quantity.

#### Rare-Event and Zero-Error Sampling

When a sample finds no errors, the "rule of three" gives an approximate 95% upper bound on the error rate of $3/n$. For $n=100$ with zero deviations, the upper bound is about 3%. This is the same result as the zero-error attribute formula above.

#### Sequential and Discovery Sampling

**Discovery sampling** aims to find at least one instance of a critical error when the population contains a minimum critical rate. The sample size to have confidence $C$ of seeing at least one error if the rate is $p_c$ is again $n=\ln(1-C)/\ln(1-p_c)$. A single exception is meaningful evidence that the problem exists; absence of exceptions supports (but does not prove) that the rate is below $p_c$.

**Sequential sampling** examines items in stages and stops when evidence is sufficient to accept or reject, reducing expected sample size when the population is clearly good or clearly bad.

#### Bayesian Approaches

A Bayesian evaluation combines prior information (e.g., effective prior-year controls) with sample results. For a deviation rate $p$ with a $\mathrm{Beta}(a,b)$ prior and $k$ deviations in $n$ items, the posterior is:

$$p\mid\text{data}\sim\mathrm{Beta}(a+k,\;b+n-k)$$

The upper credible limit comes from this posterior distribution. The prior should be justified and not manufactured to reduce sample size. [Inference: acceptance of Bayesian bounds varies by regulator and court.]

#### Nonresponse and Missing Items

When selected items cannot be located or tested (missing documents), treating them as non-errors biases the result downward. Common practice is to treat unresolvable items as errors (conservative), to apply an alternative procedure, or to report the assumption and run a sensitivity analysis.

#### Using Sampling to Estimate Prevalence in E-Discovery

Estimate the proportion of responsive documents (**prevalence**) with a random sample, and estimate **recall** and **precision** of a classifier:

$$\mathrm{Recall}=\frac{TP}{TP+FN}, \qquad \mathrm{Precision}=\frac{TP}{TP+FP}$$

Recall is estimated from a sample of the *null set* (documents classified as non-responsive) combined with the known responsive set. Intervals on recall require careful treatment because the denominator is itself estimated.

---

### Worked Example: Python Implementation

The sketch below selects a MUS sample and evaluates a stratified simple-random-sample estimate. Library behavior may vary by version.

```python
import numpy as np
import pandas as pd
from scipy import stats

rng = np.random.default_rng(seed=20250115)   # record the seed in workpapers

# ---------- 1. Monetary Unit Sampling selection ----------
# frame: DataFrame with columns ['item_id', 'book_value'] (positive values only)
def mus_select(frame, tm, rf=3.00, em=0.0, ef=1.0, rng=rng):
    bv = frame["book_value"].sum()
    n = int(np.ceil(bv * rf / (tm - em * ef)))
    si = bv / n
    # certain (top-stratum) items
    top = frame[frame["book_value"] >= si].copy()
    rest = frame[frame["book_value"] < si].copy()
    rest["cum_end"] = rest["book_value"].cumsum()
    rest["cum_start"] = rest["cum_end"] - rest["book_value"]
    rest_bv = rest["book_value"].sum()
    n_rest = int(np.ceil(rest_bv / si))
    start = rng.uniform(0, si)
    points = start + si * np.arange(n_rest)
    points = points[points < rest_bv]
    idx = np.searchsorted(rest["cum_end"].values, points, side="right")
    selected = rest.iloc[np.unique(idx)]
    return top, selected, si

# ---------- 2. Simple random sample: mean-per-unit projection ----------
def srs_projection(errors, N, conf=0.95, one_sided=False):
    e = np.asarray(errors, float)
    n = len(e)
    mean, s = e.mean(), e.std(ddof=1)
    se_total = N * s / np.sqrt(n) * np.sqrt(1 - n / N)
    alpha = 1 - conf
    tcrit = stats.t.ppf(1 - alpha if one_sided else 1 - alpha / 2, df=n - 1)
    total = N * mean
    return total, total - tcrit * se_total, total + tcrit * se_total

# ---------- 3. Exact (Clopper-Pearson) upper bound for a deviation rate ----------
def cp_upper(k, n, conf=0.95):
    if k >= n:
        return 1.0
    return stats.beta.ppf(conf, k + 1, n - k)

# ---------- 4. Attribute sample size for zero expected deviations ----------
def attribute_n(tolerable_rate, conf=0.95):
    return int(np.ceil(np.log(1 - conf) / np.log(1 - tolerable_rate)))

print("Attribute n (5% tol, 95% conf):", attribute_n(0.05))
print("Upper bound with 0 deviations in 59:", round(cp_upper(0, 59), 4))
print("Upper bound with 2 deviations in 100:", round(cp_upper(2, 100), 4))

# Example overpayment projection (simulated data for illustration)
N = 12_000
sample_errors = rng.choice([0.0, 25.0, 200.0], size=400, p=[0.85, 0.10, 0.05])
total, lo, hi = srs_projection(sample_errors, N)
print(f"Projected total error: {total:,.0f}  95% CI [{lo:,.0f}, {hi:,.0f}]")
```

**Notes**

- The code uses a fixed seed and a deterministic mapping from selection points to items, so the selection is reproducible from the documentation.
- `attribute_n(0.05)` returns 59, matching the manual calculation; the Clopper-Pearson upper bound with zero deviations in 59 items is approximately 0.0495, consistent with the design.
- Always inspect the realized sample (count, total value coverage, duplicate items) before testing begins.

---

### Quality Control, Bias, and Common Pitfalls

- **Frame incompleteness.** An incomplete frame leaves unrecorded items outside the projection; complete reconciliation to control totals is essential.
- **Non-random selection.** Haphazard or judgmental picking produces biased results; the confidence statement does not hold.
- **Changing the design after seeing data.** Switching estimators, strata, or error definitions post hoc invalidates the stated error rates.
- **Inadequate sample size.** Too few items produces wide intervals; the result may be inconclusive.
- **Ignoring the finite population correction.** Overstates the standard error when the sample is a large share of the population.
- **Misusing the normal approximation.** Skewed error distributions with few non-zero errors make normal-theory intervals unreliable; use exact, MUS, or bootstrap methods.
- **Projecting only the sample's errors to the sample's stratum.** Each stratum's results apply only to its own stratum unless the design supports pooling.
- **Netting offsetting errors improperly.** Offsetting errors may hide gross misstatement; evaluate gross and net amounts.
- **Treating nonresponse as zero error.** Biases the result downward.
- **Dependence among units.** Clustered items (e.g., multiple lines on the same invoice) understate variance if treated as independent.
- **Confusing precision with accuracy.** A narrow interval from a flawed process is still wrong; nonsampling error (misapplied criteria) is not captured by the confidence interval.
- **Cherry-picking confidence levels or bounds after the fact.** Pre-specify the confidence level and the bound used.
- **Multiple extrapolations from the same sample** (to different subpopulations) can have inadequate subgroup sample sizes.

---

### Documentation and Evidentiary Considerations

- Record the population definition, source systems, extract dates, record counts, and reconciliations to control totals.
- State the sampling objective, method, confidence level, tolerable or precision targets, and expected error assumptions.
- Retain the selection program, random seed, software and version, and the list of selected items.
- Record each tested item with evidence, conclusion, and reviewer; document any replacements and the rule applied.
- Present the estimator, standard error formula, point estimate, interval, and a sensitivity analysis (different estimators, strata combined, treatment of unresolvable items).
- Distinguish **facts** (errors observed in sampled items), **statistical findings** (projected estimate and bound), and **inferences** (cause, intent, legal consequence).
- Acknowledge that evidentiary standards such as *Daubert* and Federal Rule of Evidence 702 generally weigh testability, known error rates, peer scrutiny, and general acceptance; application varies by court and by regulator.
- Professional standards (e.g., ISA 530, AICPA AU-C 530, PCAOB AS 2315) provide frameworks for audit sampling; applicability depends on the engagement type.

---

### Method Selection Guide

| Situation | Suggested Approach |
| --- | --- |
| Test whether a control operates | Attribute sampling; Clopper-Pearson upper bound on deviation rate |
| Test for overstatement of an account balance | MUS with Stringer or alternative bound |
| Many understatements or negative balances | Stratified or variables sampling (ratio/difference/regression) |
| Skewed values with known book values | Stratified sampling with a top (100%) stratum; ratio estimator |
| Large dispersed organization (stores, branches) | Cluster or multistage sampling; consider DEFF |
| Estimate total overpayment for recoupment or damages | Stratified or SRS design with documented selection; report interval and bound |
| Rare critical error suspected | Discovery sampling; rule of three |
| Prior information on error rates is strong | Bayesian beta-binomial evaluation, pre-specified prior |
| E-discovery prevalence and recall | Random sampling of the full set and the null set; exact or Wilson intervals |
| Cheap proxy plus costly measure | Two-phase sampling |

---

**Key Points**

- Valid extrapolation requires a complete frame, random selection, a pre-specified design, and an estimator matched to that design.
- Sample size is driven by confidence, tolerable (or precision) targets, expected error, and population variability; the sample is rarely proportional to population size.
- The upper confidence limit, not the point estimate, is the benchmark against tolerable misstatement.
- Stratification, PPS, and ratio-type estimators improve efficiency for skewed financial populations, but they must be chosen before the results are known.
- Reproducibility and documentation determine whether a sampling-based extrapolation survives challenge.

**Conclusion**

Sampling design and statistical extrapolation give the forensic accountant a disciplined route from limited examination to quantified conclusions about a larger population. Sound design (a reconciled frame, randomized selection, appropriate stratification, and sample sizes tied to precision and risk) combined with an estimator that matches the design and a transparent treatment of uncertainty produces estimates that can be audited, replicated, and defended. The estimate describes the population under stated assumptions and confidence; it does not by itself establish cause, intent, or legal liability.

**Related Topics**

- Monetary Unit Sampling and Upper Misstatement Limits
- Attribute Sampling and Tests of Controls
- Stratified and Cluster Sampling Variance Estimation
- Ratio, Difference, and Regression Estimation in Audit
- Bootstrap Confidence Intervals for Skewed Error Distributions
- Bayesian Audit Sampling
- Statistical Sampling in Overpayment and False Claims Act Matters
- E-Discovery Sampling, Recall, and Precision Estimation
- Discovery Sampling and Fraud Detection
- Expert Testimony Standards and Admissibility of Statistical Evidence