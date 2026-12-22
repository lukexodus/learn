## Benford's Law First Digit and Second Digit Testing


### Overview

**Benford's Law** (the Newcomb-Benford Law) describes the expected frequency of significant digits in many naturally occurring numeric data sets. A **significant digit** is a digit counted after dropping the sign, the decimal point, and any leading zeros. For example, 3,450, 34.5, and 0.0345 all have first significant digit 3 and second significant digit 4.

In forensic accounting, **digit testing** compares the observed digit frequencies of a financial population (invoices, payments, journal entries, expense claims) with the Benford expectation. Large, systematic departures are **indicators** that the data may have been fabricated, rounded, estimated, truncated, or clustered below control thresholds. Departures can also come from legitimate causes such as fixed fees, price points, and policy limits, so a departure is a screening result and not proof of wrongdoing.

| Test | Digit examined | Typical forensic purpose |
| --- | --- | --- |
| First-digit test | Leading significant digit ($d_1 = 1$ to $9$) | Broad conformity screen of a population |
| Second-digit test | Second significant digit ($d_2 = 0$ to $9$) | Detect rounding, number preference, and invented figures. Less sensitive to thresholds and caps than the first digit |
| First-two-digits test | Leading pair ($10$ to $99$) | Pinpoint specific spikes, such as amounts just under an approval limit |
| Last-two-digits test | Final two digits ($00$ to $99$, expected uniform) | Detect rounding and estimation |

### Why It Matters

- **Full-population screening:** The tests run on 100% of a field in seconds and point the examiner to subsets worth investigating.
- **Fabrication indicator:** [Inference] Behavioral studies suggest people who invent numbers tend to spread digits more evenly than Benford predicts and favor some digits over others.
- **Threshold-avoidance indicator:** Clusters of amounts just below an approval limit distort the first-two-digits pattern.
- **Rounding and estimation indicator:** Excess zeros and fives in the second digit suggest figures that were rounded or estimated instead of recorded.
- **Prioritization:** The result ranks populations (by user, vendor, account, period) for deeper work such as duplicate testing and document inspection.
- **Limitation to keep in view:** A conforming result does not show absence of fraud, because a perpetrator who knows the law can mimic it. A non-conforming result does not show fraud, because many legitimate processes break the law.

**Reference points (verify the current version in scope):**

| Source | Relevance |
| --- | --- |
| Newcomb (1881) and Benford (1938) | Original observations of the logarithmic digit pattern |
| Hill (1995) | Statistical derivation showing that mixtures of distributions tend toward Benford behavior |
| Nigrini (book and papers on Benford's Law in auditing) | Application to audit and fraud work, including the Mean Absolute Deviation (MAD) conformity guidelines |
| ISA 240 and PCAOB AS 2401 (fraud and journal entry testing) | Analytics may support fraud-risk identification. Benford testing is not mandated |
| ACFE Fraud Examiners Manual | Data analysis techniques in fraud examination |

### Mathematical Foundations

#### The First-Digit Law

The probability that the first significant digit equals $d$ is:

$$P(D_1 = d) = \log_{10}\left(1 + \frac{1}{d}\right) = \log_{10}\left(\frac{d+1}{d}\right), \quad d = 1,\dots,9$$

The probabilities sum to 1 because the logarithms telescope: $\sum_{d=1}^{9}\log_{10}\frac{d+1}{d} = \log_{10} 10 = 1$.

#### The Second-Digit Law

The second digit $d_2 \in \{0,\dots,9\}$ is obtained by summing over every possible first digit $k$:

$$P(D_2 = d_2) = \sum_{k=1}^{9} \log_{10}\left(1 + \frac{1}{10k + d_2}\right)$$

For $d_2 = 0$ the nine terms are $0.0414, 0.0212, 0.0142, 0.0107, 0.0086, 0.0072, 0.0062, 0.0054, 0.0048$, which sum to about $0.1197$.

#### The First-Two-Digits Law

For a two-digit leading pair $m = 10d_1 + d_2$ with $m = 10,\dots,99$:

$$P(D_1D_2 = m) = \log_{10}\left(1 + \frac{1}{m}\right)$$

so $P(10) \approx 4.14\%$, $P(49) \approx 0.877\%$, and $P(99) \approx 0.436\%$.

#### Last-Two-Digits Reference

For data with enough magnitude, the last two digits are expected to be close to uniform, so each of the 100 pairs has probability $0.01$.

#### Why the Law Arises

Write a positive number as $x = 10^{k + M}$ with integer $k$ and mantissa $M \in [0,1)$. Benford behavior is equivalent to the mantissa being uniformly distributed:

$$M(x) = \log_{10}x - \lfloor \log_{10}x \rfloor, \qquad D_1 = \lfloor 10^{M} \rfloor, \qquad D_2 = \lfloor 10^{M+1} \rfloor - 10D_1$$

Check with $x = 3450$: $\log_{10}x = 3.5378$, $M = 0.5378$, $10^{M} = 3.45$, so $D_1 = 3$, and $\lfloor 34.5 \rfloor - 30 = 4$, so $D_2 = 4$.

Three properties explain when real data conform:

- **Scale invariance:** A natural money population should keep its digit pattern whether measured in dollars, euros, or pesos. The logarithmic law is the only first-digit law with this property.
- **Multiplicative processes:** Quantities built from many multiplicative factors (growth, markups, taxes) tend toward a log-uniform mantissa.
- **Mixing of distributions:** Pooling data from many sources and scales tends toward Benford behavior.

#### Expected Digit Frequencies

| First digit $d_1$ | Expected share | Second digit $d_2$ | Expected share |
| --- | --- | --- | --- |
| 0 | not applicable | 0 | 11.97% |
| 1 | 30.10% | 1 | 11.39% |
| 2 | 17.61% | 2 | 10.88% |
| 3 | 12.49% | 3 | 10.43% |
| 4 | 9.69% | 4 | 10.03% |
| 5 | 7.92% | 5 | 9.67% |
| 6 | 6.70% | 6 | 9.34% |
| 7 | 5.80% | 7 | 9.04% |
| 8 | 5.12% | 8 | 8.76% |
| 9 | 4.58% | 9 | 8.50% |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" role="img">
<title>Expected Benford Digit Distributions (svg_diagram)</title>
<rect x="0" y="0" width="880" height="330" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Expected Benford Digit Distributions (svg_diagram)</text>
<text x="215" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">First digit (d1 = 1 to 9)</text>
<text x="665" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#14532d">Second digit (d2 = 0 to 9)</text>
<line x1="30" y1="240" x2="400" y2="240" stroke="#374151" stroke-width="2" />
<line x1="480" y1="240" x2="850" y2="240" stroke="#374151" stroke-width="2" />
<line x1="30" y1="192" x2="400" y2="192" stroke="#9ca3af" stroke-width="1" stroke-dasharray="5,4" />
<line x1="480" y1="192" x2="850" y2="192" stroke="#9ca3af" stroke-width="1" stroke-dasharray="5,4" />
<text x="404" y="195" font-family="Arial, sans-serif" font-size="10" fill="#6b7280">10%</text>
<text x="854" y="195" font-family="Arial, sans-serif" font-size="10" fill="#6b7280">10%</text>
<rect x="40" y="95.5" width="28" height="144.5" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="80" y="155.5" width="28" height="84.5" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="120" y="180" width="28" height="60" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="160" y="193.5" width="28" height="46.5" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="200" y="202" width="28" height="38" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="240" y="207.9" width="28" height="32.1" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="280" y="212.2" width="28" height="27.8" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="320" y="215.4" width="28" height="24.6" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="360" y="218" width="28" height="22" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1.5" />
<text x="54" y="91.5" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">30.1</text>
<text x="94" y="151.5" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">17.6</text>
<text x="134" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">12.5</text>
<text x="174" y="189.5" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">9.7</text>
<text x="214" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">7.9</text>
<text x="254" y="203.9" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">6.7</text>
<text x="294" y="208.2" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">5.8</text>
<text x="334" y="211.4" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">5.1</text>
<text x="374" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1f2937">4.6</text>
<text x="54" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">1</text>
<text x="94" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">2</text>
<text x="134" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">3</text>
<text x="174" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">4</text>
<text x="214" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">5</text>
<text x="254" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">6</text>
<text x="294" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">7</text>
<text x="334" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">8</text>
<text x="374" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">9</text>
<rect x="490" y="182.6" width="26" height="57.4" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="526" y="185.3" width="26" height="54.7" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="562" y="187.8" width="26" height="52.2" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="598" y="189.9" width="26" height="50.1" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="634" y="191.9" width="26" height="48.1" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="670" y="193.6" width="26" height="46.4" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="706" y="195.2" width="26" height="44.8" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="742" y="196.6" width="26" height="43.4" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="778" y="198" width="26" height="42" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<rect x="814" y="199.2" width="26" height="40.8" fill="#86efac" stroke="#15803d" stroke-width="1.5" />
<text x="503" y="178.6" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">12.0</text>
<text x="539" y="181.3" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">11.4</text>
<text x="575" y="183.8" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">10.9</text>
<text x="611" y="185.9" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">10.4</text>
<text x="647" y="187.9" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">10.0</text>
<text x="683" y="189.6" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">9.7</text>
<text x="719" y="191.2" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">9.3</text>
<text x="755" y="192.6" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">9.0</text>
<text x="791" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">8.8</text>
<text x="827" y="195.2" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1f2937">8.5</text>
<text x="503" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">0</text>
<text x="539" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">1</text>
<text x="575" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">2</text>
<text x="611" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">3</text>
<text x="647" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">4</text>
<text x="683" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">5</text>
<text x="719" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">6</text>
<text x="755" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">7</text>
<text x="791" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">8</text>
<text x="827" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">9</text>
<text x="440" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Bar labels show the expected share in percent. First-digit shares fall steeply, second-digit shares fall gently toward 10 percent.</text>
<text x="440" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Third and later digits are close to uniform at 10 percent each.</text>
</svg>

### Comparing the Digit Tests

| Property | First digit | Second digit | First two digits | Last two digits |
| --- | --- | --- | --- | --- |
| Categories $k$ | 9 | 10 | 90 | 100 |
| Degrees of freedom ($k-1$) | 8 | 9 | 89 | 99 |
| Smallest expected probability | 4.58% | 8.50% | 0.436% | 1.00% |
| Minimum $N$ so every expected count is at least 5 ($N \ge 5/p_{min}$) | about 110 | about 59 | about 1,146 | 500 |
| Main strength | Overall conformity screen | Rounding and number-preference detection | Targeted spikes (limits, price points) | Rounding and estimation |
| Main weakness | Affected by caps, floors, and policy thresholds | Low power against a single-value spike | Needs large $N$, many cells to explain | Needs wide-ranging data |

The $N \ge 5/p_{min}$ entries are a cell-count heuristic for the chi-square approximation. They are a minimum for validity, not a guarantee of adequate power. [Inference] In practice, examiners prefer several thousand records for the first-two-digits test.

**Why use more than one test:**

- The first-digit test finds broad departures but can miss modest spikes inside one digit group.
- The second-digit test is less influenced by approval limits and minimum or maximum values, which act mostly on leading digits.
- The first-two-digits test localizes the problem to specific values such as 49, 98, or 99.
- A spike located by one test is checked against the others and against the underlying records.

### Data Suitability

Benford testing is valid only when the data should follow the law. Testing an unsuitable field produces false alarms.

| Condition | Why it matters | Test or check |
| --- | --- | --- |
| Spans several orders of magnitude | Digit patterns stabilize only across wide ranges | Compute $R = \log_{10}(x_{max}/x_{min})$. A rule of thumb is $R \ge 3$ [Inference] |
| Large enough population | Small samples are noisy | Use the minimum $N$ values in the table above, or more |
| Numbers describe magnitudes of similar things | Mixed units or unrelated quantities distort results | Test homogeneous populations separately |
| No built-in minimum or maximum | Caps, floors, and fixed fees force digits | Check policy limits and system constraints |
| Not assigned numbers | Invoice numbers, account numbers, and phone numbers are labels | Exclude identifier fields |
| Not heavily rounded by design | Whole-currency reporting makes the second and later digits non-informative | Inspect decimals and rounding conventions |
| Positive values (or sign handled deliberately) | The law applies to magnitude | Use absolute values or test debits and credits separately |
| Zero values excluded | Zero has no significant digit | Filter and record the count removed |

For a field with minimum 12 and maximum 4,800,000:

$$R = \log_{10}\left(\frac{4{,}800{,}000}{12}\right) = \log_{10}(400{,}000) \approx 5.60$$

**Typically suitable:** accounts receivable and payable balances, general ledger line amounts, expense claims, sales transactions, populations that are the product of price times quantity.

**Typically unsuitable:** payroll amounts governed by salary bands, amounts set by fee schedules, fixed recurring charges, quantities with narrow ranges (for example, ages), identifiers, and data dominated by a handful of repeated amounts.

### Test Statistics and Decision Rules

For $k$ categories, $N$ records, observed counts $O_i$, expected proportions $P_i$, and expected counts $E_i = N P_i$:

$$\chi^2 = \sum_{i=1}^{k} \frac{(O_i - E_i)^2}{E_i}, \quad df = k-1$$

For each category, a $z$-statistic with continuity correction tests that digit alone, where $p_o = O_i/N$ and $p_e = P_i$:

$$z_i = \frac{\left|p_o - p_e\right| - \frac{1}{2N}}{\sqrt{\dfrac{p_e(1-p_e)}{N}}}$$

The correction term is applied only when $\left|p_o - p_e\right| > \frac{1}{2N}$. The critical value is $1.96$ at 5% and $2.57$ at 1% (two-sided).

The mean absolute deviation measures the average size of the departure, independent of $N$:

$$MAD = \frac{1}{k}\sum_{i=1}^{k}\left|\frac{O_i}{N} - P_i\right|$$

**Critical values for chi-square (right tail):**

| Test | $df$ | 5% | 1% |
| --- | --- | --- | --- |
| First digit | 8 | 15.51 | 20.09 |
| Second digit | 9 | 16.92 | 21.67 |
| First two digits | 89 | about 112.0 | about 122.9 |

Values for 89 degrees of freedom are approximate. Use statistical software for exact values.

**Commonly cited MAD guideline bands (Nigrini):**

| Conformity | First digit | Second digit | First two digits |
| --- | --- | --- | --- |
| Close conformity | 0 to 0.006 | 0 to 0.008 | 0 to 0.0012 |
| Acceptable conformity | 0.006 to 0.012 | 0.008 to 0.010 | 0.0012 to 0.0018 |
| Marginally acceptable | 0.012 to 0.015 | 0.010 to 0.012 | 0.0018 to 0.0022 |
| Nonconformity | above 0.015 | above 0.012 | above 0.0022 |

These are heuristic guidelines from the literature, not standards or formal hypothesis tests. Verify the current published values and calibrate them to the data.

#### Sample Size Sensitivity

For fixed observed proportions, $\chi^2$ grows in proportion to $N$:

$$\chi^2 = N \sum_{i=1}^{k} \frac{(p_{o,i} - P_i)^2}{P_i}$$

Large populations therefore flag tiny, immaterial departures as statistically significant, while MAD stays unchanged. For large $N$, use MAD for the conformity judgment and use $\chi^2$ and $z$ to locate the digits responsible.

#### Multiple Testing

Running $k$ independent per-digit $z$-tests at level $\alpha$ gives:

$$P(\text{at least one false flag}) = 1 - (1-\alpha)^k$$

For the 9 first digits at $\alpha = 0.05$ this is $1 - 0.95^{9} \approx 0.37$. For the 90 first-two-digit cells it is $1 - 0.95^{90} \approx 0.99$, and about $90 \times 0.05 = 4.5$ cells are expected to flag even for perfectly conforming data. A single flagged cell is therefore not meaningful. Look for large $z$ values, repeated patterns across tests, and spikes that have a plausible business mechanism.

### Testing Procedure

```mermaid
flowchart TD
    A[Define Population and Field] --> B[Reconcile Extract to Source Totals]
    B --> C[Check Data Suitability]
    C --> D{Suitable for Benford Testing}
    D -->|No| E[Choose Other Tests or Subset the Data]
    D -->|Yes| F[Extract Significant Digits]
    F --> G[Run First Digit Test]
    F --> H[Run Second Digit Test]
    F --> I[Run First Two Digits Test]
    G --> J[Compute Chi Square, z, and MAD]
    H --> J
    I --> J
    J --> K{Material Departure}
    K -->|No| L[Document Result and Limits]
    K -->|Yes| M[Identify Digits or Pairs Responsible]
    M --> N[Drill Down by User, Vendor, Account, Period]
    N --> O[Test Benign Explanations]
    O --> P{Explained}
    P -->|Yes| L
    P -->|No| Q[Corroborate with Documents and Other Analytics]
    Q --> L
```

**Steps in detail:**

1. **Define the population and field.** Record the table, period, filters, and the exact amount field (document currency or local currency).
2. **Reconcile the extract.** Tie record counts and totals to independent source figures before testing, so the digit result describes the real population.
3. **Check suitability.** Compute the magnitude range, remove identifiers, document rounding and caps, and separate non-homogeneous populations.
4. **Extract significant digits.** Use a documented rule for sign, zeros, and values below 10.
5. **Run the tests.** Compute $\chi^2$, per-digit $z$, and MAD for each digit test.
6. **Locate the departure.** Identify which digits or pairs drive the statistic.
7. **Drill down.** Re-run on subsets (by user, vendor, account, branch, month) because a localized anomaly can disappear in a large mixed population.
8. **Test benign explanations.** See the table in the interpretation section below.
9. **Corroborate.** Examine source documents and combine with duplicate, gap, and threshold tests before drawing conclusions.
10. **Document.** Record parameters, exclusions, code, versions, and results so the work can be re-performed.

**Digit extraction rule (state it in the workpaper):**

- Use the absolute value, or test debits and credits separately.
- Exclude zero values.
- For the second-digit and first-two-digits tests, many practitioners exclude values below 10 when amounts are stored in whole currency units, because they do not carry two meaningful digits. Decide and document the rule.
- Use the original transaction amount rather than a converted amount where possible, because currency conversion can reshape digits.

### Implementation

#### Python: Extracting Significant Digits

```python
from decimal import Decimal
import pandas as pd

def digits_of(x):
    """Return (d1, d2) from the significant digits of x, or None if not usable."""
    if x is None or pd.isna(x):
        return None
    d = Decimal(str(abs(x))).normalize().as_tuple().digits
    if not d or d == (0,):
        return None
    return d[0], (d[1] if len(d) > 1 else 0)

print([digits_of(v) for v in [1500, 0.0345, 9.99, 100, 12345.67]])
```

**Output**

```plaintext
[(1, 5), (3, 4), (9, 9), (1, 0), (1, 2)]
```

Decimal arithmetic avoids the floating-point errors that can occur with logarithm-based digit extraction near powers of ten. A value such as `100` has no second significant digit stored after normalization, so the second digit is treated as 0.

#### Python: Statistics From Observed Counts

```python
import numpy as np

def expected_first():
    return np.array([np.log10(1 + 1/d) for d in range(1, 10)])

def expected_second():
    return np.array([sum(np.log10(1 + 1/(10*k + d)) for k in range(1, 10))
                     for d in range(10)])

def benford_stats(obs, p):
    obs = np.asarray(obs, dtype=float)
    n = obs.sum()
    exp = n * p
    chi2 = ((obs - exp) ** 2 / exp).sum()
    dev = np.abs(obs / n - p)
    mad = dev.mean()
    z = np.clip(dev - 1 / (2 * n), 0, None) / np.sqrt(p * (1 - p) / n)
    return chi2, mad, z

c1, m1, z1 = benford_stats([295, 170, 128, 98, 82, 70, 60, 52, 45], expected_first())
c2, m2, z2 = benford_stats([190, 105, 100, 98, 95, 110, 85, 82, 70, 65], expected_second())

print(f"first digit : chi2={c1:.2f}  MAD={m1:.4f}  max z={z1.max():.2f}")
print(f"second digit: chi2={c2:.0f}  MAD={m2:.4f}  max z={z2.max():.2f} (digit {z2.argmax()})")
```

**Output**

```plaintext
first digit : chi2=0.75  MAD=0.0029  max z=0.46
second digit: chi2=55  MAD=0.0167  max z=6.80 (digit 0)
```

Both populations in this listing have $N = 1{,}000$. The first conforms closely. The second fails on all three measures, driven by an excess of second digit 0. These numbers are analyzed in the worked examples below.

#### Python: Full Test Table From Raw Amounts

```python
import numpy as np
import pandas as pd

def benford_table(values, test="first"):
    pairs = [p for p in (digits_of(v) for v in values) if p]
    if test == "first":
        keys = [p[0] for p in pairs]
        cats = list(range(1, 10))
        prob = {d: np.log10(1 + 1/d) for d in cats}
    elif test == "second":
        keys = [p[1] for p in pairs]
        cats = list(range(10))
        prob = {d: sum(np.log10(1 + 1/(10*k + d)) for k in range(1, 10)) for d in cats}
    else:  # first two digits
        keys = [10 * p[0] + p[1] for p in pairs]
        cats = list(range(10, 100))
        prob = {d: np.log10(1 + 1/d) for d in cats}

    n = len(keys)
    p = pd.Series(prob)
    obs = pd.Series(keys).value_counts().reindex(cats, fill_value=0)
    exp = n * p
    dev = (obs / n - p).abs()
    z = (dev - 1 / (2 * n)).clip(lower=0) / np.sqrt(p * (1 - p) / n)

    table = pd.DataFrame({"obs": obs, "exp": exp.round(1),
                          "obs_pct": (100 * obs / n).round(2),
                          "exp_pct": (100 * p).round(2),
                          "z": z.round(2)})
    stats = {"n": n, "chi2": float(((obs - exp) ** 2 / exp).sum()), "MAD": float(dev.mean())}
    return table, stats
```

This function is illustrative. Validate it on a known-answer data set (for example, counts constructed to equal the expected values, which should give $\chi^2 \approx 0$) before relying on it. Store the raw amounts as text or decimals, never as values re-keyed in a spreadsheet.

#### SQL: Second-Digit Test (PostgreSQL)

```sql
-- PostgreSQL; amount is NUMERIC. LOG(x) is base 10 for NUMERIC in PostgreSQL.
WITH s AS (
    SELECT LTRIM(REPLACE(ABS(amount)::text, '.', ''), '0') AS sig
    FROM payment
    WHERE amount <> 0
),
d AS (
    SELECT CAST(SUBSTRING(sig FROM 1 FOR 1) AS INT) AS d1,
           CAST(COALESCE(NULLIF(SUBSTRING(sig FROM 2 FOR 1), ''), '0') AS INT) AS d2
    FROM s
    WHERE sig <> ''
),
obs AS (
    SELECT d2 AS digit, COUNT(*) AS n FROM d GROUP BY d2
),
expected AS (
    SELECT dd AS digit, SUM(LOG(1 + 1.0 / (10 * k + dd))) AS p
    FROM generate_series(0, 9) AS dd
    CROSS JOIN generate_series(1, 9) AS k
    GROUP BY dd
)
SELECT e.digit,
       COALESCE(o.n, 0)                                                   AS obs,
       ROUND(COALESCE(o.n, 0)::numeric / SUM(COALESCE(o.n, 0)) OVER (), 4) AS obs_share,
       ROUND(e.p, 4)                                                      AS exp_share
FROM expected e
LEFT JOIN obs o ON o.digit = e.digit
ORDER BY e.digit;
```

For the first digit, group on `d1` and use `LOG(1 + 1.0 / d)`. Casting, `SUBSTRING`, and logarithm functions differ across SQL dialects, so adjust for the target database.

#### SQL: Drill-Down on a Spike (First Two Digits 49 Just Below a $50,000 Limit)

```sql
SELECT entered_by,
       COUNT(*)    AS n,
       SUM(amount) AS total
FROM invoice
WHERE amount >= 49000 AND amount < 50000
GROUP BY entered_by
ORDER BY n DESC;
```

Always add a magnitude filter. A first-two-digits value of 49 also matches 4.9, 49, 490, and 4,900, which have different business meanings.

#### R

```r
obs <- c(190, 105, 100, 98, 95, 110, 85, 82, 70, 65)   # counts of second digit 0 to 9
p2  <- sapply(0:9, function(d) sum(log10(1 + 1 / (10 * (1:9) + d))))
chisq.test(obs, p = p2)
```

The statistic is about 55 on 9 degrees of freedom, with a p-value far below 0.001. The `benford.analysis` package provides `benford()` with a `number.of.digits` argument and plots covering first, second, and first-two-digit analyses, plus MAD and a conformity label. [Inference] Argument names and outputs vary by package version, so confirm against the installed documentation.

#### ACL and IDEA

| Tool | Capability | Note |
| --- | --- | --- |
| ACL | `BENFORD` command analyzes leading digits (for example `BENFORD ON Amount LEADING 1`, and `LEADING 2` for first two digits) | A stand-alone second-digit test may need a computed field extracting the second digit, followed by `CLASSIFY`. Verify syntax in the installed version |
| IDEA | Benford's Law function offers first digit, second digit, first two digits, and related options with expected-versus-actual charts | Verify available digit options and output fields in the installed version |

Commercial product features change between releases. Whichever tool is used, retain the command log or history as workpaper evidence.

### Interpreting Results

#### Common Patterns and What They Suggest

| Pattern | Possible meaning (indicator, not proof) | Follow-up |
| --- | --- | --- |
| Excess first digit 9 and shortage of 1 | Amounts clustering just under a round threshold (for example $9,800 below $10,000) | Run first-two-digits test, examine amounts within 5% of each limit |
| Spike at first-two-digits 49, 98, or 99 | Amounts just below an approval limit | Drill down by user, vendor, and date. Test for split invoices |
| Excess second digit 0 | Rounding to the nearest 10, 100, or 1,000 | Review whether amounts are estimates or negotiated round sums |
| Excess second digits 0 and 5 together | Rounding to multiples of 5 or 50 | Compare with supporting invoices for actual cents and unit prices |
| Too few 1s and too many middle digits | [Inference] Values chosen by a person to look random | Obtain source documents and compare with independent records |
| Excess first digit 5 or other single digit | Fixed price points or repeated recurring amounts | Test unique values separately from repeated values |
| Excess last-two digits 00 or 99 | Rounded amounts or price endings | Review the pricing structure |
| Excellent conformity | Population behaves naturally, or a perpetrator mimicked Benford | No conclusion. Rely on other tests |

#### Benign Explanations to Test First

| Explanation | How to test |
| --- | --- |
| Approval limits or purchasing policy | Compare spikes with documented limits |
| Fixed fees, tariffs, subscriptions, rent | Remove repeated identical amounts and re-test |
| Price points and standard items | Check unit prices and quantities |
| Mixed populations | Re-test by account, vendor type, or transaction type |
| Rounding conventions or whole-unit reporting | Inspect decimals and source formatting |
| Currency conversion | Test original-currency amounts |
| Small sample or narrow range | Check $N$ and $R$ against the suitability criteria |
| Data extraction defect | Reconcile counts and totals to the source |

### Worked Example 1: Conforming First-Digit Result

**Scenario:** A population of 1,000 accounts payable invoice amounts spans $15 to $3.2 million. Leading-digit counts are:

| Digit | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Observed | 295 | 170 | 128 | 98 | 82 | 70 | 60 | 52 | 45 |
| Expected | 301.0 | 176.1 | 124.9 | 96.9 | 79.2 | 67.0 | 58.0 | 51.1 | 45.8 |

**Result:** $\chi^2 = 0.75$ (critical value 15.51 at 5%, 8 df), $MAD = 0.0029$ (within the close conformity band), and the largest $z$ is 0.46 (below 1.96).

**Interpretation:** The population is consistent with Benford behavior at the first digit. This supports treating the field as naturally generated, and the examiner proceeds to the second-digit and first-two-digits tests. It does not rule out manipulation that preserves the first-digit distribution.

### Worked Example 2: Second-Digit Rounding Signal

**Scenario:** A second population of 1,000 expense claim amounts is tested on the second digit.

| Digit | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Observed | 190 | 105 | 100 | 98 | 95 | 110 | 85 | 82 | 70 | 65 |
| Expected | 119.7 | 113.9 | 108.8 | 104.3 | 100.3 | 96.7 | 93.4 | 90.4 | 87.6 | 85.0 |

**Result:** $\chi^2 \approx 55$ (critical value 16.92 at 5%, 9 df), $MAD = 0.0167$ (above the 0.012 nonconformity threshold), and the digit-0 $z$-statistic is about 6.8. Digit 0 appears in 19.0% of claims against an expected 12.0%.

**Interpretation:** The excess of second digit 0 (with smaller excesses at 5) is consistent with amounts rounded to the nearest 10 or 100. Next steps:

1. Drill down by claimant, department, and period to see whether the rounding is concentrated in a few people.
2. Compare a sample of the rounded claims with receipts to see whether actual amounts differ.
3. Test whether a benign cause (a per-diem allowance, flat mileage rate, or fixed reimbursement) explains the pattern.

[Inference] If the rounding is concentrated in a few claimants and receipts do not match, the pattern is consistent with estimated or unsupported claims. This is an inference requiring document-level corroboration.

### Worked Example 3: First-Two-Digits Threshold Spike

**Scenario:** A population of $N = 5{,}000$ invoices is tested against a $50,000 approval limit. The first-two-digits pair 49 has an observed count of 190.

$$E_{49} = 5{,}000 \times \log_{10}\left(1 + \frac{1}{49}\right) = 5{,}000 \times 0.008774 \approx 43.9$$

The observed share is $190/5{,}000 = 3.8\%$ against an expected $0.88\%$, which is about 4.3 times the expected count and an excess of about 146 invoices.

$$z = \frac{|0.038 - 0.008774| - 0.0001}{\sqrt{0.008774 \times 0.991226 / 5{,}000}} \approx 22.1$$

**Interpretation:** This is far beyond any chance variation, even allowing for the many cells tested. The pattern is consistent with amounts being kept just under the $50,000 limit. The next step is the drill-down query shown above, restricted to $49,000 up to $50,000 by user, vendor, and date, combined with split-invoice and duplicate tests. Legitimate causes (a negotiated contract ceiling, a quoted price just under the limit) must be considered before drawing conclusions.

### Worked Example 4: Sample Size Sensitivity

The proportions in Worked Example 1 produce $\chi^2 = 0.75$ at $N = 1{,}000$. If the same proportions came from a population of 100,000 records:

$$\chi^2 = 0.7544 \times 100 \approx 75.4$$

This exceeds the 5% critical value of 15.51 and would be flagged, yet $MAD$ is still 0.0029 (close conformity) because the proportions are unchanged. This is why MAD guides the conformity judgment for large populations and the chi-square statistic is used mainly for locating deviations.

### Limitations and Pitfalls

- **Testing unsuitable fields:** Identifiers, capped amounts, and narrow-range data fail the law without fraud.
- **Relying on chi-square alone:** Large $N$ flags trivial departures, and small $N$ lacks power.
- **Ignoring multiple testing:** Among 90 first-two-digit cells, about 4.5 are expected to flag by chance.
- **Treating a departure as proof:** Digit deviations are indicators requiring corroboration, and admissibility and weight vary by jurisdiction.
- **Treating conformity as clearance:** Sophisticated manipulation can preserve digit frequencies.
- **Testing mixed populations:** A conforming total can hide a nonconforming subset, so test by user, vendor, account, and period.
- **Repeated recurring amounts:** Identical monthly charges create spikes. Test unique values separately.
- **Floating-point digit extraction:** Logarithm-based extraction can misassign digits near powers of ten, so use decimal or string methods.
- **Spreadsheet handling:** Re-keying or reformatting amounts can alter digits and rounding.
- **Inconsistent digit rules:** Different handling of zeros, negatives, and values below 10 changes results, so document the rule.
- **Using an unreconciled extract:** If the extract dropped records, the digit result describes the wrong population.
- **Post-hoc cell picking:** Reporting only the cells that flagged, without recording all tests run, inflates false positives.

### Audit and Forensic Documentation

| Element | Content |
| --- | --- |
| Objective and population | Question addressed, field, period, filters, evidence ID of the extract |
| Reconciliation | Source control totals and the extract reconciliation result |
| Suitability assessment | $N$, magnitude range $R$, exclusions, rounding and caps |
| Digit rules | Treatment of sign, zero, small values, currency |
| Test results | $\chi^2$, per-digit $z$, MAD, critical values, tables and charts |
| Subset analysis | Results by user, vendor, account, period |
| Benign explanation testing | Each explanation tested and its outcome |
| Corroboration | Document examination and other analytics performed |
| Tool and version | Software, library versions, scripts, hashes of input files |
| Conclusion and limitations | Statement framed as indicator, with limits on interpretation |
| Review | Independent reviewer sign-off |

### Key Performance Indicators

| Metric | Purpose |
| --- | --- |
| Percentage of Benford tests with documented suitability assessment | Reduces false alarms |
| MAD by digit test and population | Magnitude of departure independent of $N$ |
| Number of flagged cells later explained by a benign cause | Precision of the screen |
| Percentage of flagged populations corroborated by documents | Strength of conclusions |
| Percentage of tests independently re-performed in a second tool | Reliability of the result |
| Time from extract sign-off to triaged results | Efficiency |

**Key Points**

- Benford's Law gives expected frequencies: $P(D_1 = d) = \log_{10}(1 + 1/d)$ for the first digit and $P(D_2 = d_2) = \sum_{k=1}^{9}\log_{10}(1 + 1/(10k + d_2))$ for the second.
- The second-digit distribution is much flatter (from 11.97% for digit 0 down to 8.50% for digit 9) and is less sensitive to caps and thresholds, so it suits rounding and number-preference detection.
- The first-two-digits test localizes spikes, such as amounts just under an approval limit, but needs thousands of records.
- Confirm suitability first: wide magnitude range, adequate $N$, homogeneous data, no assigned numbers, no policy-driven caps.
- Use $\chi^2$ and per-digit $z$ to locate departures and MAD to judge their size, because $\chi^2$ grows with $N$.
- Expect false flags when many cells are tested.
- A departure is an indicator requiring drill-down, benign-cause testing, and document corroboration. It does not prove fraud, and conformity does not prove absence of fraud.
- Reconcile the extract, document digit rules, and keep scripts and logs so the work can be re-performed.
- MAD guideline bands are heuristics from the literature, so verify current values and tool syntax for the version in use.

**Conclusion**

First-digit and second-digit testing is a fast, population-wide screening technique that directs investigative effort. The first digit gives a broad conformity view, the second digit exposes rounding and number preference, and the first-two-digits test pinpoints clusters near thresholds. Its value depends on testing only suitable data, interpreting statistics with attention to sample size and multiple testing, and testing benign explanations before drawing conclusions. Combined with reconciled data, drill-down by user and vendor, document corroboration, and documented, reproducible code, digit testing helps focus a forensic engagement on the transactions that most need explanation.

**Related Topics**

- Last-Two-Digits and Summation Tests
- Mantissa Arc and Distortion Factor Methods
- Number Duplication and Round-Number Analysis
- Threshold and Split-Transaction Analysis
- Journal Entry Testing and Fraud Analytics
- Data Completeness, Accuracy, and Reconciliation of Extracts
- Statistical Outlier Detection in Financial Data
- Analytics Tools including SQL, Python, R, ACL, and IDEA
- Stratification and Sampling for Forensic Testing
- Reproducible Analysis and Workpaper Documentation