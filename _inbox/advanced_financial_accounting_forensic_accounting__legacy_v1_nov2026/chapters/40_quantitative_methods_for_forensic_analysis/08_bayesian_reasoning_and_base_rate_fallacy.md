## Bayesian Reasoning and Base Rate Fallacy


### Purpose and Forensic Context

**Bayesian reasoning** is a framework for updating the probability of a hypothesis as new evidence is observed. It combines a **prior probability** (what was believed before the evidence) with the **likelihood** of the evidence under competing hypotheses to produce a **posterior probability** (what is believed after the evidence).

The **base rate fallacy** is the tendency to ignore or underweight the prior prevalence of a condition (the base rate) when interpreting a diagnostic signal, focusing instead on the apparent strength of the signal itself. It is one of the most common and consequential errors in the interpretation of forensic and analytical test results.

In financial accounting and forensic work, Bayesian reasoning and base rate awareness are used for:

1. **Interpreting red flags and fraud indicators.** A fraud-risk indicator (Beneish M-Score above a threshold, a Benford's Law deviation, an unusual journal-entry pattern) has a **false positive rate**. Because fraud is rare, most flagged items are not fraudulent even when the indicator is accurate.
2. **Evaluating analytical and data-mining tests.** Predictive models for fraud, money laundering, or improper payments must be assessed with prevalence in mind (precision, positive predictive value).
3. **Audit risk assessment.** Combining inherent risk, control risk, and the results of procedures into a coherent assessment of the risk of material misstatement.
4. **Whistleblower tips and allegations.** Updating the likelihood of wrongdoing as corroborating or contradicting evidence emerges.
5. **Expert testimony and evidence weight.** Expressing the strength of evidence through **likelihood ratios** without improperly asserting the probability of guilt or liability.
6. **Sampling evaluation.** Combining prior information on error rates with sample results (Bayesian audit sampling).
7. **Litigation reasoning errors.** Avoiding the *prosecutor's fallacy* and the *defense attorney's fallacy* when presenting statistical evidence.
8. **Screening-program design.** Setting thresholds for alerts so investigative resources are not overwhelmed by false positives.

**Key Points**

- A highly accurate test applied to a rare condition produces mostly false positives. Accuracy alone does not determine how much a positive result should be believed.
- Evidence strength (the likelihood ratio) and the starting point (the prior) are separate inputs; both are needed for a posterior probability.
- A posterior probability is a statement of belief conditional on stated assumptions, not a determination of fact, intent, or legal liability.

---

### Foundations of Probability

#### Conditional Probability

The probability of event $A$ given that event $B$ has occurred is:

$$P(A\mid B)=\frac{P(A\cap B)}{P(B)}, \qquad P(B)>0$$

Conditional probability is **not symmetric**: in general $P(A\mid B)\neq P(B\mid A)$. Confusing the two is the root of the transposed-conditional fallacy.

#### Law of Total Probability

If $H_1,\dots,H_k$ partition the sample space:

$$P(E)=\sum_{i=1}^{k}P(E\mid H_i)\,P(H_i)$$

#### Bayes' Theorem

$$P(H\mid E)=\frac{P(E\mid H)\,P(H)}{P(E)}=\frac{P(E\mid H)\,P(H)}{P(E\mid H)\,P(H)+P(E\mid \neg H)\,P(\neg H)}$$

| Symbol | Name | Meaning |
| --- | --- | --- |
| $P(H)$ | Prior | Probability of the hypothesis before seeing the evidence (base rate) |
| $P(E\mid H)$ | Likelihood (sensitivity) | Probability of the evidence if the hypothesis is true |
| $P(E\mid\neg H)$ | False positive rate | Probability of the evidence if the hypothesis is false |
| $P(E)$ | Marginal likelihood | Overall probability of the evidence |
| $P(H\mid E)$ | Posterior | Probability of the hypothesis after the evidence |

#### Odds Form of Bayes' Theorem

Odds are $\mathrm{Odds}(H)=\dfrac{P(H)}{1-P(H)}$. Bayes' theorem becomes:

$$\underbrace{\frac{P(H\mid E)}{P(\neg H\mid E)}}_{\text{posterior odds}}=\underbrace{\frac{P(H)}{P(\neg H)}}_{\text{prior odds}}\times\underbrace{\frac{P(E\mid H)}{P(E\mid\neg H)}}_{\text{likelihood ratio (Bayes factor)}}$$

The odds form separates the contribution of the prior from the contribution of the evidence, and makes sequential updating a simple multiplication. Probability is recovered from odds by $P=\dfrac{\mathrm{Odds}}{1+\mathrm{Odds}}$.

#### Likelihood Ratios for Diagnostic Tests

$$LR^{+}=\frac{\text{Sensitivity}}{1-\text{Specificity}}=\frac{TPR}{FPR}, \qquad LR^{-}=\frac{1-\text{Sensitivity}}{\text{Specificity}}=\frac{FNR}{TNR}$$

| $LR$ value | Approximate strength of evidence (conventional rule of thumb) |
| --- | --- |
| 1 | No diagnostic value |
| 2-5 | Small to moderate shift |
| 5-10 | Moderate shift |
| >10 | Large shift |
| <0.1 | Strong evidence against the hypothesis |

These descriptive bands are conventions and are not universally standardized.

---

### The Base Rate Fallacy

#### Definition and Mechanism

The base rate fallacy occurs when a reasoner substitutes $P(E\mid H)$ (how often the signal appears when the condition is present) for $P(H\mid E)$ (how likely the condition is when the signal appears), neglecting $P(H)$. Intuition anchors on the **reliability of the test**; correct reasoning requires the **prevalence** as well.

#### Classification Table (Confusion Matrix) View

|  | Condition present ($H$) | Condition absent ($\neg H$) |
| --- | --- | --- |
| **Signal positive** | True positive (TP) | False positive (FP) |
| **Signal negative** | False negative (FN) | True negative (TN) |

$$\text{PPV}=P(H\mid E^{+})=\frac{TP}{TP+FP}, \qquad \text{NPV}=P(\neg H\mid E^{-})=\frac{TN}{TN+FN}$$

Using prevalence $\pi=P(H)$, sensitivity $Se$, and specificity $Sp$:

$$\text{PPV}=\frac{Se\cdot\pi}{Se\cdot\pi+(1-Sp)(1-\pi)}$$



$$\text{NPV}=\frac{Sp\,(1-\pi)}{Sp\,(1-\pi)+(1-Se)\,\pi}$$

PPV and NPV **depend on prevalence**; sensitivity and specificity (properties of the test) do not, in the idealized case. In practice, a test's sensitivity and specificity can themselves change with the population or the type of fraud, so behavior may vary.

#### Natural Frequencies

Research on human reasoning suggests that expressing problems in **natural frequencies** (counts out of a concrete population) rather than conditional probabilities improves accuracy. The method is: pick a round population size, compute expected counts in each cell, and compare the relevant cells.

---

### Worked Example: Fraud Indicator Screening

**Scenario.** A forensic analytics team applies a fraud-risk indicator to 10,000 vendors. Prior experience suggests that 1% of vendors engage in billing fraud. The indicator flags 90% of fraudulent vendors (sensitivity $=0.90$) and correctly clears 95% of non-fraudulent vendors (specificity $=0.95$, so false positive rate $=0.05$). A vendor is flagged. What is the probability the vendor is fraudulent?

**Natural-frequency calculation.**

| Group | Count | Flagged | Not flagged |
| --- | --- | --- | --- |
| Fraudulent (1%) | 100 | $100\times0.90=90$ | 10 |
| Non-fraudulent (99%) | 9,900 | $9{,}900\times0.05=495$ | 9,405 |
| **Total** | 10,000 | **585** | 9,415 |

$$\text{PPV}=\frac{90}{90+495}=\frac{90}{585}\approx 0.154$$

**Bayes' theorem calculation.**

$$P(H\mid E)=\frac{0.90\times0.01}{0.90\times0.01+0.05\times0.99}=\frac{0.009}{0.009+0.0495}=\frac{0.009}{0.0585}\approx 0.154$$

**Odds calculation.**

$$\text{Prior odds}=\frac{0.01}{0.99}\approx 0.0101,\qquad LR^{+}=\frac{0.90}{0.05}=18$$



$$\text{Posterior odds}=0.0101\times18\approx 0.1818\;\Rightarrow\;P=\frac{0.1818}{1.1818}\approx 0.154$$

**Output**

| Quantity | Value |
| --- | --- |
| Prior probability of fraud | 1.0% |
| Likelihood ratio of a flag ($LR^{+}$) | 18 |
| Posterior probability after a flag | about 15.4% |
| Probability a flagged vendor is *not* fraudulent | about 84.6% |
| NPV (probability an unflagged vendor is clean) | $9{,}405/9{,}415\approx 99.9\%$ |

**Interpretation.**

- Although the indicator seems "90% accurate," roughly five of every six flagged vendors are false alarms because the base rate of fraud is low.
- The flag is still highly informative: it raised the probability from 1% to about 15%, a fifteen-fold increase. It justifies follow-up, not an accusation.
- The investigative workload is 585 reviews to find 90 true cases, a **number needed to investigate** of about $585/90=6.5$ per true positive.

---

### Sensitivity of the Posterior to the Base Rate

Holding $Se=0.90$ and $Sp=0.95$ fixed, PPV varies strongly with prevalence:

| Prevalence $\pi$ | PPV |
| --- | --- |
| 0.1% | $\dfrac{0.0009}{0.0009+0.04995}\approx 1.8\%$ |
| 1% | about 15.4% |
| 5% | $\dfrac{0.045}{0.045+0.0475}\approx 48.6\%$ |
| 10% | $\dfrac{0.09}{0.09+0.045}\approx 66.7\%$ |
| 30% | $\dfrac{0.27}{0.27+0.035}\approx 88.5\%$ |

**Key Points**

- The same test is far more convincing in a high-risk population (e.g., a pre-screened set of related-party vendors) than in the general population.
- **Pre-filtering** by independent risk factors raises the effective base rate and the PPV of the subsequent test, provided the filters are independent of the test.
- Applying a test to a population with unknown or shifting prevalence makes the PPV uncertain; report a range.

---

### Sequential Updating with Multiple Pieces of Evidence

Posterior from one piece of evidence becomes the prior for the next. If pieces of evidence $E_1,\dots,E_m$ are **conditionally independent** given the hypothesis:

$$\mathrm{Odds}(H\mid E_1,\dots,E_m)=\mathrm{Odds}(H)\times\prod_{j=1}^{m}LR_j$$

On the log scale this is additive ("weight of evidence"):

$$\ln\mathrm{Odds}(H\mid E_{1:m})=\ln\mathrm{Odds}(H)+\sum_{j=1}^{m}\ln LR_j$$

**Example.** Continue the vendor case with prior odds $0.0101$ and three red flags with likelihood ratios 18 (analytics flag), 4 (unusual PO-approval pattern), and 3 (vendor address matches an employee):

$$\text{Posterior odds}=0.0101\times18\times4\times3=0.0101\times216\approx 2.18$$



$$P=\frac{2.18}{1+2.18}\approx 0.686$$

**Caution on independence.** Red flags in fraud are frequently correlated (e.g., a vendor with a P.O. box address and a recent registration date often share a common cause). Multiplying likelihood ratios for dependent evidence **double counts** and overstates the posterior. If flags are positively correlated, the true joint likelihood ratio is smaller than the product. [Inference: the 68.6% figure above is an upper-end estimate if the three signals are positively dependent.]

---

### Common Reasoning Errors Related to Base Rates and Conditional Probability

| Error | Description | Forensic Illustration |
| --- | --- | --- |
| **Base rate fallacy** | Ignoring prevalence when interpreting a signal | Treating every Benford deviation as evidence of manipulation |
| **Prosecutor's fallacy (transposed conditional)** | Equating $P(E\mid\neg H)$ with $P(\neg H\mid E)$ | "There is only a 1-in-1,000 chance this pattern arises innocently, so there is a 99.9% chance of fraud" |
| **Defense attorney's fallacy** | Arguing that because many innocent sources could match, the evidence is irrelevant | "In a city of 1 million, 1,000 people would match, so the match means nothing" (it still shifts the odds) |
| **Confusion of sensitivity with PPV** | Reading a 95% detection rate as 95% reliability of alerts | "The model catches 95% of fraud, so 95% of alerts are fraud" |
| **Neglect of the false positive rate** | Focusing only on how often fraud triggers the signal | Ignoring that innocent entities trigger it too |
| **Representativeness heuristic** | Judging probability by resemblance to a stereotype | "This looks just like a typical fraud profile" |
| **Conjunction fallacy** | Believing a specific scenario is more probable than a more general one | Rating "embezzler who also falsified inventory" above "embezzler" |
| **Confirmation bias** | Seeking and overweighting evidence that supports a hypothesis | Investigators interpreting ambiguous documents as incriminating after forming an initial view |
| **Hindsight bias** | After the outcome is known, past red flags appear more diagnostic than they were | Post-collapse reviews claiming "the signs were obvious" |
| **Multiple comparisons / data dredging** | Testing many hypotheses and reporting the significant ones | Scanning hundreds of accounts and highlighting the few with small p-values |
| **p-value misinterpretation** | Treating a p-value as $P(H_0\mid\text{data})$ | "$p=0.01$ means a 1% chance the data are innocent" |
| **Double counting evidence** | Multiplying dependent likelihood ratios | Treating three symptoms of the same underlying condition as independent |
| **Small-sample neglect** | Ignoring sampling variability in estimated rates | Extrapolating a base rate from a handful of cases |
| **Reference class problem** | Choosing the wrong comparison group for the prior | Using the base rate for all firms rather than for firms in a similar industry and size |

#### The Prosecutor's Fallacy in Detail

Suppose the probability of observing a certain transaction pattern, if the accounts were honest, is $P(E\mid\neg H)=0.001$.

- **Incorrect inference:** "The probability the accounts are honest is 0.001."
- **Correct inference:** the posterior depends on the prior and the likelihood under the fraud hypothesis:

$$P(\neg H\mid E)=\frac{P(E\mid\neg H)\,P(\neg H)}{P(E\mid\neg H)\,P(\neg H)+P(E\mid H)\,P(H)}$$

If $P(H)=0.001$ (one in a thousand firms in the reference class), $P(E\mid H)=0.5$, then:

$$P(H\mid E)=\frac{0.5\times0.001}{0.5\times0.001+0.001\times0.999}=\frac{0.0005}{0.0005+0.000999}\approx 0.334$$

The "1-in-1,000" pattern yields roughly a one-in-three posterior probability, not 99.9%.

#### Expressing Evidence Strength Without Asserting Guilt

A forensic expert is generally better positioned to report the **likelihood ratio**,

$$LR=\frac{P(E\mid H_p)}{P(E\mid H_d)}$$

comparing the probability of the evidence under the proponent's hypothesis $H_p$ and the opponent's hypothesis $H_d$, and to leave the prior (and thus the posterior) to the trier of fact. This avoids usurping the fact-finder's role, though practice and acceptance vary by jurisdiction.

---

### Bayesian Inference for Parameters

#### Beta-Binomial Model for Error or Deviation Rates

For an unknown deviation rate $p$ with prior $\mathrm{Beta}(a,b)$ and $k$ deviations observed in $n$ items:

$$p\mid\text{data}\sim\mathrm{Beta}(a+k,\;b+n-k), \qquad E[p\mid\text{data}]=\frac{a+k}{a+b+n}$$

The prior mean is $a/(a+b)$ and the "prior sample size" is $a+b$.

**Example.** A control is believed to fail rarely, with prior $\mathrm{Beta}(1,19)$ (mean 5%, equivalent to 20 prior observations). A test of 60 items finds 2 deviations.

$$p\mid\text{data}\sim\mathrm{Beta}(3,\,77), \qquad E[p\mid\text{data}]=\frac{3}{80}=3.75\%$$

The 95% upper credible limit is the 0.95 quantile of $\mathrm{Beta}(3,77)$, approximately 8.1% (computed numerically; see code below). A flat prior $\mathrm{Beta}(1,1)$ would give $\mathrm{Beta}(3,59)$ with a posterior mean of $3/62\approx4.8\%$.

**Key Points**

- A prior based on documented evidence (prior-year testing, effective control environment) is legitimate; an arbitrary prior chosen to shrink sample sizes is not.
- Report sensitivity to the prior (e.g., flat, skeptical, and informative priors).
- With large samples, the posterior is dominated by the data and the influence of the prior fades.

#### Credible Intervals vs. Confidence Intervals

| Feature | Bayesian credible interval | Frequentist confidence interval |
| --- | --- | --- |
| Interpretation | Probability the parameter lies in the interval, given the data and prior | Long-run coverage of the procedure across repeated samples |
| Requires prior | Yes | No |
| Typical statement | "There is a 95% probability that $p<8\%$" | "The procedure covers the true value 95% of the time" |

#### Normal-Normal Update (Known Variance)

For a mean $\mu$ with prior $\mathcal{N}(\mu_0,\tau_0^2)$ and sample mean $\bar{x}$ from $n$ observations with known variance $\sigma^2$:

$$\mu\mid\bar{x}\sim\mathcal{N}(\mu_n,\tau_n^2),\qquad \tau_n^{-2}=\tau_0^{-2}+\frac{n}{\sigma^2},\qquad \mu_n=\tau_n^2\left(\frac{\mu_0}{\tau_0^2}+\frac{n\bar{x}}{\sigma^2}\right)$$

The posterior mean is a precision-weighted average of the prior mean and the sample mean.

#### Bayes Factors for Model Comparison

To compare two hypotheses $H_1$ and $H_0$ given data $D$:

$$BF_{10}=\frac{P(D\mid H_1)}{P(D\mid H_0)}, \qquad \text{Posterior odds}=BF_{10}\times\text{Prior odds}$$

Where marginal likelihoods integrate over parameter priors, $BF$ depends on those priors. Conventional descriptive scales (e.g., 3-10 "moderate," 10-30 "strong") exist but are rules of thumb.

---

### Bayesian Networks for Forensic Reasoning

A **Bayesian network** is a directed acyclic graph in which nodes are variables and edges represent conditional dependence. It factorizes the joint probability:

$$P(X_1,\dots,X_n)=\prod_{i=1}^{n}P\big(X_i\mid \mathrm{Parents}(X_i)\big)$$

Bayesian networks model dependencies among red flags explicitly, avoiding the double counting problem of naive multiplication. A simple fraud-reasoning structure:

```mermaid
flowchart TD
    P["Pressure / incentive"] --> F["Fraud occurs"]
    O["Opportunity (weak controls)"] --> F
    R["Rationalization / culture"] --> F
    F --> J["Unusual journal entries"]
    F --> V["Vendor anomalies"]
    F --> L["Lifestyle changes"]
    O --> V
    F --> W["Whistleblower tip"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Base Rate Effect on Positive Predictive Value (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Base Rate Effect on Positive Predictive Value (svg_diagram)</text>
<text x="360" y="42" text-anchor="middle" font-size="11" fill="#555555">Sensitivity 90%, specificity 95%</text>
<line x1="70" y1="60" x2="70" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="70" y1="260" x2="680" y2="260" stroke="#444444" stroke-width="1.5" />
<text x="26" y="160" text-anchor="middle" font-size="12" fill="#333333" transform="rotate(-90 26 160)">PPV (%)</text>
<text x="375" y="305" text-anchor="middle" font-size="12" fill="#333333">Prevalence of fraud (%)</text>
<line x1="66" y1="260" x2="70" y2="260" stroke="#444444" />
<text x="60" y="264" text-anchor="end" font-size="10" fill="#333333">0</text>
<line x1="66" y1="210" x2="70" y2="210" stroke="#444444" />
<text x="60" y="214" text-anchor="end" font-size="10" fill="#333333">25</text>
<line x1="66" y1="160" x2="70" y2="160" stroke="#444444" />
<text x="60" y="164" text-anchor="end" font-size="10" fill="#333333">50</text>
<line x1="66" y1="110" x2="70" y2="110" stroke="#444444" />
<text x="60" y="114" text-anchor="end" font-size="10" fill="#333333">75</text>
<line x1="66" y1="60" x2="70" y2="60" stroke="#444444" />
<text x="60" y="64" text-anchor="end" font-size="10" fill="#333333">100</text>
<rect x="100" y="256" width="70" height="4" fill="#9bb7d4" stroke="#2f5f98" stroke-width="1" />
<text x="135" y="248" text-anchor="middle" font-size="11" fill="#222222">1.8%</text>
<text x="135" y="278" text-anchor="middle" font-size="11" fill="#333333">0.1%</text>
<rect x="195" y="229" width="70" height="31" fill="#9bb7d4" stroke="#2f5f98" stroke-width="1" />
<text x="230" y="221" text-anchor="middle" font-size="11" fill="#222222">15.4%</text>
<text x="230" y="278" text-anchor="middle" font-size="11" fill="#333333">1%</text>
<rect x="290" y="139" width="70" height="121" fill="#9bb7d4" stroke="#2f5f98" stroke-width="1" />
<text x="325" y="131" text-anchor="middle" font-size="11" fill="#222222">48.6%</text>
<text x="325" y="278" text-anchor="middle" font-size="11" fill="#333333">5%</text>
<rect x="385" y="93" width="70" height="167" fill="#9bb7d4" stroke="#2f5f98" stroke-width="1" />
<text x="420" y="85" text-anchor="middle" font-size="11" fill="#222222">66.7%</text>
<text x="420" y="278" text-anchor="middle" font-size="11" fill="#333333">10%</text>
<rect x="480" y="39" width="70" height="221" fill="#9bb7d4" stroke="#2f5f98" stroke-width="1" />
<text x="515" y="35" text-anchor="middle" font-size="11" fill="#222222">88.5%</text>
<text x="515" y="278" text-anchor="middle" font-size="11" fill="#333333">30%</text>
</svg>

**Notes**

- Conditional probability tables must be elicited from data or documented expert judgment; they are the main source of subjectivity.
- Software can compute posteriors by exact inference (variable elimination, junction tree) or approximate methods (sampling).
- Evidence nodes that share a parent (here, "Fraud occurs") are conditionally independent *given that parent*, which is the proper justification for multiplying their likelihood ratios; the additional link from "Opportunity" to "Vendor anomalies" shows a dependency that naive multiplication would miss.

---

### Applying Bayesian Reasoning in Forensic Accounting

#### Interpreting Benford's Law Deviations

A statistically significant departure from the Benford first-digit distribution is a signal with a false positive rate. Large datasets almost always reject the null, so $P(E\mid\neg H)$ is not small for naturally occurring but non-Benford data (e.g., assigned numbers, prices with psychological thresholds, capped amounts). Compute posterior probabilities only after assessing how often *innocent* datasets of the same type deviate.

#### Fraud Risk Scoring Models

For a model with score $s$, report PPV, recall, and lift at operating thresholds, using the **expected base rate** for the deployment population:

$$\text{Lift}=\frac{\text{PPV}}{\pi}$$

In the vendor example, lift $=0.154/0.01\approx 15.4$. Precision-recall analysis is more informative than ROC-AUC alone for rare events because ROC curves do not change with prevalence while precision does.

#### Audit Risk Model

The traditional audit risk model is multiplicative:

$$AR=IR\times CR\times DR$$

where $AR$ is audit risk, $IR$ inherent risk, $CR$ control risk, and $DR$ detection risk. A Bayesian perspective treats the prior risk of misstatement as the combination of $IR$ and $CR$ and updates it with the results of substantive procedures. Detection risk is set to bring the posterior risk of undetected material misstatement to an acceptable level.

#### Allegation and Tip Evaluation

An anonymous tip has a likelihood ratio that depends on the historical proportion of true tips relative to false or mistaken tips, and on specificity (checkable details). A tip with verifiable, non-public details has a larger likelihood ratio than a generic accusation. Corroboration steps are chosen for their *diagnostic value*: those with high $LR$ under the competing hypotheses.

#### Choosing the Next Investigative Step

Select the test with the greatest expected information gain, i.e., the largest expected shift in the posterior (or reduction in entropy), considering cost:

$$IG=H(H)-\sum_{e}P(e)\,H(H\mid e)$$

where $H(\cdot)$ is Shannon entropy. This formalizes the prioritization of procedures that can best discriminate between hypotheses.

#### Competing Hypotheses Analysis

Instead of testing a single hypothesis, enumerate competing explanations (fraud, error, legitimate business change, accounting policy change) with their priors and compute likelihoods of the observed evidence under each:

$$P(H_i\mid E)=\frac{P(E\mid H_i)P(H_i)}{\sum_jP(E\mid H_j)P(H_j)}$$

This guards against fixating on the first hypothesis and against omitting benign explanations.

---

### Worked Example: Python Implementation

The code below computes PPV across prevalence values, performs sequential likelihood-ratio updating, and evaluates a beta-binomial posterior. API behavior may vary by library version.

```python
import numpy as np
from scipy import stats

# ---------- 1. PPV / NPV from sensitivity, specificity, prevalence ----------
def ppv_npv(se, sp, prev):
    tp = se * prev
    fp = (1 - sp) * (1 - prev)
    tn = sp * (1 - prev)
    fn = (1 - se) * prev
    return tp / (tp + fp), tn / (tn + fn)

for prev in [0.001, 0.01, 0.05, 0.10, 0.30]:
    ppv, npv = ppv_npv(0.90, 0.95, prev)
    print(f"prevalence={prev:6.3f}  PPV={ppv:6.3f}  NPV={npv:6.4f}")

# ---------- 2. Sequential updating with likelihood ratios ----------
def update_odds(prior_prob, lrs):
    odds = prior_prob / (1 - prior_prob)
    for lr in lrs:
        odds *= lr
    return odds / (1 + odds)

post = update_odds(0.01, [18, 4, 3])
print(f"Posterior (assuming conditional independence): {post:.3f}")

# Sensitivity: shrink the joint LR to reflect positive dependence among flags
for shrink in [1.0, 0.75, 0.5, 0.25]:
    joint_lr = 18 * 4 * 3
    odds = (0.01 / 0.99) * (joint_lr ** shrink)
    print(f"joint LR exponent {shrink:4.2f} -> posterior {odds/(1+odds):.3f}")

# ---------- 3. Beta-binomial posterior for a deviation rate ----------
def beta_posterior(a, b, k, n, level=0.95):
    a_post, b_post = a + k, b + n - k
    mean = a_post / (a_post + b_post)
    upper = stats.beta.ppf(level, a_post, b_post)
    return mean, upper

for label, (a, b) in {"flat Beta(1,1)": (1, 1),
                      "skeptical Beta(1,19)": (1, 19)}.items():
    mean, upper = beta_posterior(a, b, k=2, n=60)
    print(f"{label:22s} posterior mean={mean:.4f}  95% upper={upper:.4f}")

# ---------- 4. Competing hypotheses ----------
priors = np.array([0.02, 0.28, 0.70])           # fraud, error, legitimate change
liks   = np.array([0.60, 0.15, 0.05])           # P(evidence | hypothesis)
post   = priors * liks / np.sum(priors * liks)
for name, p in zip(["fraud", "error", "legitimate"], post):
    print(f"P({name} | evidence) = {p:.3f}")

# ---------- 5. Monte Carlo check of the prosecutor's-fallacy example ----------
rng = np.random.default_rng(11)
n_sim = 2_000_000
is_fraud = rng.random(n_sim) < 0.001
signal = np.where(is_fraud, rng.random(n_sim) < 0.5, rng.random(n_sim) < 0.001)
print(f"Simulated P(fraud | signal) = {is_fraud[signal].mean():.3f}")
```

**Notes**

- Section 1 reproduces the PPV table above: PPV rises sharply with prevalence while NPV stays near 1 for low prevalence.
- Section 2 shows how quickly the posterior can be overstated if dependent flags are treated as independent; the exponent shrinkage is an ad hoc sensitivity device, not a statistically derived correction. [Inference: a Bayesian network or empirical joint modeling is the principled alternative.]
- Section 3 yields a posterior mean of about 3.75% under the skeptical prior and about 4.8% under the flat prior, with correspondingly different upper limits.
- Section 5 is a simulation sanity check that the posterior is approximately one in three, not 99.9%.

---

### Communication and Presentation of Probabilistic Evidence

- **Use natural frequencies** ("Of 1,000 similar vendors, about 10 are fraudulent; the test would flag about 9 of them plus about 50 innocent ones") instead of conditional probabilities when speaking to non-specialists.
- **Present the prior explicitly**, with its source (industry study, historical caseload, internal data), and show the posterior under a range of priors.
- **Report likelihood ratios** and the hypotheses they compare, with the data basis for each probability in the ratio.
- **Distinguish** the probability of the evidence given a hypothesis from the probability of the hypothesis given the evidence.
- **Avoid verbal terms** ("highly probable," "strong") without defining what they mean numerically.
- **Visualize** with frequency trees, icon arrays, or sensitivity plots over the prior.
- **Acknowledge uncertainty** in the inputs (confidence or credible intervals around sensitivity, specificity, and prevalence).

---

### Reference Class and Prior Selection

The **reference class problem** arises because an entity belongs to many classes (all firms, firms in its industry, firms of its size, firms with its auditor), each with a different base rate. Guidelines:

1. Prefer the **narrowest class for which reliable data exist** and that is relevant to the mechanism under investigation.
2. Avoid classes defined using the evidence under evaluation (that would double count).
3. Run the analysis with **several plausible reference classes** and report the spread.
4. Use hierarchical (partial pooling) models when data for the narrowest class are sparse.
5. Document the source and vintage of base-rate data. Published fraud-prevalence estimates (e.g., from occupational fraud studies, enforcement statistics, or survey research) can be biased by detection and reporting effects: detected fraud understates true fraud, and enforcement samples overrepresent large, detected cases. [Inference: true prevalence is likely higher than detected prevalence, though by an unknown amount.]

**Priors in legal contexts.** Courts and professional standards generally do not permit an expert to adopt an arbitrary prior regarding a party's guilt or liability. Presenting the likelihood ratio, or posterior values across a range of stated priors, is a commonly used approach. Acceptance varies by jurisdiction.

---

### Limitations and Pitfalls

- **Subjective inputs.** Likelihoods and priors often rest on judgment; unvalidated inputs give a false impression of precision.
- **Unstable test characteristics.** Sensitivity and specificity vary with fraud type, data quality, and adversarial adaptation (fraudsters change behavior once indicators are known, degrading sensitivity).
- **Dependence among evidence.** Failure to model dependence inflates posteriors.
- **Base rate uncertainty.** Using a point estimate of prevalence hides the effect of uncertainty; propagate it (for example, via Monte Carlo).
- **Selection effects.** Evidence arriving through an investigation is already filtered by suspicion; the sample of "known frauds" used to estimate sensitivity may not represent undetected frauds.
- **Overconfidence in the model.** The posterior is conditional on the model being right; model uncertainty is not captured by the posterior itself.
- **Misuse of thresholds.** A fixed cutoff for the posterior ("investigate if above 50%") ignores unequal costs of errors; decision-theoretic approaches weigh costs of false positives and false negatives.
- **Ethical and legal risks.** A flagged individual should not be treated as guilty; low PPV means most flagged are innocent. Process safeguards (second review, corroboration) are essential.
- **Zero or near-zero prior.** A prior of exactly 0 or 1 cannot be updated by any evidence; use small nonzero values to reflect residual uncertainty.

#### Decision-Theoretic Threshold

Investigate when the expected benefit exceeds the cost. With posterior $q$, cost of investigation $c$, loss avoided if fraud is found $L$:

$$q\cdot L>c\;\;\Longleftrightarrow\;\;q>\frac{c}{L}$$

This explains why a low-probability flag may still warrant investigation when potential losses are large and review is cheap.

---

### Documentation and Evidentiary Considerations

- Record each probability input, its source, date, and the population it describes.
- State the hypotheses compared and the conditioning information explicitly.
- Provide sensitivity analyses over prior, sensitivity, specificity, and assumptions of independence.
- Retain code, seeds (for simulation), and software versions so that results can be reproduced.
- Separate **facts** (observed evidence), **statistical findings** (likelihood ratios, posteriors under stated assumptions), and **inferences** (conclusions about intent or liability).
- Avoid stating that a posterior probability is "the probability the defendant is guilty" or equivalent; keep the language to the stated hypotheses and assumptions.
- Acknowledge that evidentiary standards such as *Daubert* and Federal Rule of Evidence 702 generally weigh testability, known error rates, peer scrutiny, and general acceptance; application of probabilistic evidence varies by court and jurisdiction.

---

### Method Selection Guide

| Situation | Suggested Approach |
| --- | --- |
| Interpreting a single positive flag | Bayes' theorem with explicit prior and $LR^{+}$; natural frequencies |
| Combining several independent indicators | Product of likelihood ratios (verify conditional independence) |
| Correlated red flags | Bayesian network or empirical joint modeling |
| Estimating error or deviation rate with prior information | Beta-binomial updating; report prior sensitivity |
| Comparing explanations (fraud vs. error vs. legitimate) | Competing hypotheses with posterior over all hypotheses |
| Evaluating a deployed fraud model | PPV, recall, lift, and precision-recall at the deployment prevalence |
| Presenting evidence strength in testimony | Likelihood ratio between stated hypotheses |
| Uncertain prevalence | Range of priors or a prior distribution propagated by simulation |
| Prioritizing investigative steps | Expected information gain or decision-theoretic threshold $q>c/L$ |
| Model comparison with parameter priors | Bayes factors with prior sensitivity analysis |

---

**Key Points**

- Bayes' theorem links the prior, the evidence's likelihood under competing hypotheses, and the posterior; the odds form with likelihood ratios makes the update transparent.
- The base rate fallacy causes systematic overestimation of the probability of wrongdoing after a positive signal when the condition is rare; PPV depends on prevalence, not just test accuracy.
- Transposing conditional probabilities (prosecutor's fallacy) and ignoring the false positive rate are the most common errors in presenting statistical evidence.
- Dependence among red flags must be modeled; otherwise, multiplying likelihood ratios double counts evidence.
- Priors and likelihoods should be documented, sourced, and stress-tested, and results communicated with natural frequencies and ranges rather than single numbers.

**Conclusion**

Bayesian reasoning gives forensic accountants a disciplined way to move from raw indicators to calibrated beliefs. By stating the prior explicitly, quantifying how diagnostic each piece of evidence is, accounting for dependence, and communicating results in natural frequencies and likelihood ratios, analysts avoid the base rate fallacy and the transposed-conditional errors that distort fraud screening and expert testimony. The resulting probabilities describe the strength of evidence under stated assumptions; they guide where to investigate next and do not, by themselves, establish fact, intent, or legal liability.

**Related Topics**

- Likelihood Ratios and the Evaluation of Forensic Evidence
- Bayesian Networks for Fraud Risk Assessment
- Beta-Binomial and Bayesian Audit Sampling
- Precision-Recall Analysis and Fraud Model Evaluation
- Red Flag Analysis and Fraud Risk Scoring
- Prosecutor's Fallacy and Statistical Misinterpretation in Litigation
- Analysis of Competing Hypotheses
- Reference Class Selection and Fraud Prevalence Estimation
- Decision Theory and Cost-Sensitive Investigation Thresholds
- Expert Testimony Standards and Admissibility of Statistical Evidence