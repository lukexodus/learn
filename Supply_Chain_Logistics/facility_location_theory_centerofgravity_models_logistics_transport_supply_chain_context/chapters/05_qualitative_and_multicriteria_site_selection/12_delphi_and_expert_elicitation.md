## Delphi and Expert Elicitation


### Overview

Site selection depends on information that databases rarely provide: how a new highway interchange will change accessibility in five years, whether a municipality will grant a zoning variance, how severe a port's congestion will be under a new tariff regime, or how much weight a logistics network should place on flood resilience. When data are sparse, the facility is new, the future is uncertain, or the criteria are qualitative, the best available evidence is the **structured judgment of experts**.

Two related bodies of practice address this need:

- **The Delphi method** is an iterative, anonymous, multi-round survey process in which a panel of experts gives judgments, receives controlled feedback on the group's responses, and revises its judgments. Its aim is typically to reach consensus or to expose the structure of disagreement.
- **Expert elicitation** (also called structured expert judgment) is the broader discipline of extracting *quantitative* judgments, such as probabilities, quantiles, and probability distributions, from experts in a way that limits cognitive bias and allows the results to be combined, validated, and used in models.

Both were developed because unstructured expert opinion (a committee discussion, a single consultant's report) is vulnerable to dominance by loud participants, anchoring, overconfidence, and groupthink.

**Key Points**

- Delphi gives *structure* (anonymity, iteration, controlled feedback, statistical summary of the group). Expert elicitation gives *quantification* (calibrated probability statements and distributions that can feed Monte Carlo or decision models). They are often combined.
- Expert judgment is evidence, not truth. Convergence in a Delphi can reflect genuine learning or conformity; the method does not distinguish between them without extra safeguards.
- In site selection, typical uses are: generating and screening criteria, eliciting criterion weights, scoring qualitative criteria for candidate sites, assigning probabilities to scenarios, and supplying distributions for uncertain model inputs.
- The quality of the outcome depends heavily on expert selection, question design, feedback design, and documentation, more than on any single statistic.

---

### Foundations

#### Types of Judgments Elicited

| Type | Example in site selection | Typical elicitation format |
| --- | --- | --- |
| **Qualitative / categorical** | "Which criteria matter for a cross-dock site?" | Open-ended question, list ranking |
| **Ordinal or interval ratings** | Importance of "labor availability" on a 1–9 scale | Likert-type scales |
| **Point estimates** | Expected permitting time in months | Single number with rationale |
| **Probabilities of events** | Probability that a planned rail spur opens by 2030 | Probability statement, probability wheel |
| **Uncertain quantities (distributions)** | Annual land-cost escalation rate | Quantiles, three-point estimates, histograms |
| **Structural judgments** | Which factors drive port congestion, and how do they interact? | Influence diagrams, causal maps |
| **Dependence** | Do high fuel prices tend to coincide with low demand? | Conditional or rank-correlation judgments |

#### Uncertainty Types

**Aleatory uncertainty** is natural variability that cannot be reduced by learning (daily truck arrivals). **Epistemic uncertainty** is lack of knowledge that could in principle be reduced (the true average dwell time of a port). Expert elicitation mostly addresses epistemic uncertainty and expresses it as a distribution over the unknown quantity.

#### Who Counts as an Expert

An expert is someone with relevant knowledge or experience for the specific question, which is not the same as seniority. For site selection, relevant expertise can include:

- Logistics operations (warehouse managers, carriers, 3PL planners)
- Real estate and land development (brokers, industrial developers)
- Public sector (regional planners, port and customs authorities, economic development agencies)
- Labor market and workforce (HR and recruitment specialists)
- Engineering and risk (civil, hydrology, structural, insurance)
- Local community knowledge (for acceptance and social criteria)

Heterogeneous panels cover more of the problem; homogeneous panels give more comparable judgments. The choice should be made deliberately and documented.

#### Behavioral versus Mathematical Aggregation

| Approach | How the group judgment is formed | Examples |
| --- | --- | --- |
| **Behavioral** | Experts interact (in a controlled way) and converge on a shared judgment | Delphi, Sheffield protocol (consensus distribution), IDEA discussion step |
| **Mathematical** | Individual judgments are combined by a formula | Equal-weight average, linear opinion pool, logarithmic pool, performance-weighted pool |

Many modern protocols combine both: experts discuss and may revise, but their final *individual* judgments are combined mathematically.

---

### The Delphi Method

#### Principles

The Delphi method was developed at the RAND Corporation in the 1950s and 1960s for technological forecasting. Four features define a classical Delphi:

1. **Anonymity.** Experts respond individually and are not told who said what, which reduces dominance and status effects.
2. **Iteration.** The questionnaire is repeated over two or more rounds so that experts can reconsider.
3. **Controlled feedback.** After each round the facilitator reports group statistics and (anonymized) reasons.
4. **Statistical group response.** The group answer is a statistical summary, such as the median and interquartile range, so that minority views remain visible.

#### Process

```mermaid
flowchart TD
    A[Define problem and objectives] --> B[Select and brief expert panel]
    B --> C[Round 1 questionnaire<br/>open-ended or pre-structured]
    C --> D[Analyze responses<br/>statistics and qualitative themes]
    D --> E[Controlled feedback<br/>group statistics and anonymized rationales]
    E --> F[Next round<br/>experts revise or justify judgments]
    F --> G{Stopping rule met?<br/>consensus or stability}
    G -->|No and rounds remain| D
    G -->|Yes| H[Final analysis and documentation]
    H --> I[Use results in site selection model]
```

#### Design Decisions

| Decision | Options and guidance |
| --- | --- |
| **Panel size** | Commonly cited ranges are about 10 to 30 experts; very small panels are fragile, and large panels add cost without proportional benefit. Conventions vary by field. |
| **Number of rounds** | Typically 2 to 4. Many studies find most movement occurs in the first revisions; fatigue and attrition rise with each round. |
| **Round 1 format** | Open-ended (to generate criteria or issues) or pre-structured from literature (to save a round). |
| **Scale** | Odd-numbered scales (5, 7, or 9 points) with anchored labels; avoid ambiguous wording. |
| **Feedback content** | Median, quartiles, the expert's own previous answer, and a summary of anonymized arguments, especially from outliers. |
| **Response handling** | Pre-specify how to treat non-response and whether dropouts remain in the denominator. |
| **Timing** | Allow one to two weeks per round; shorter for real-time variants. |

#### Consensus and Stability Metrics

No single definition of consensus is universal, so the criterion should be **fixed before the study begins**. Common measures:

| Metric | Definition | Common convention |
| --- | --- | --- |
| **Interquartile range (IQR)** | $Q_3-Q_1$ of ratings | $\text{IQR}\le1$ on 5- to 9-point scales is frequently used |
| **Percent agreement** | Share of experts within a set distance (e.g., $\pm1$ point) of the median, or in the top-box categories | 70–80% is frequently used |
| **Standard deviation / coefficient of variation** | Dispersion around the mean | Falling across rounds indicates convergence |
| **Kendall's coefficient of concordance $W$** | Agreement among experts on the *rank order* of items | See below |
| **Stability** | Change in the group median or mean between consecutive rounds | Small change suggests further rounds add little |

**Kendall's $W$.** For $m$ experts ranking $n$ items, let $R_j$ be the sum of the ranks given to item $j$, and $S=\sum_j\big(R_j-\bar R\big)^2$. With ties in expert $i$'s ratings, define $T_i=\sum_g(t_g^3-t_g)$ over groups of $t_g$ tied ratings. Then

$$W=\frac{12\,S}{m^2\,(n^3-n)-m\sum_{i=1}^{m}T_i}\in[0,1]$$

$W=0$ means no agreement and $W=1$ perfect agreement. A commonly cited interpretive guide (Schmidt, 1997) treats about 0.1 as very weak, 0.3 weak, 0.5 moderate, 0.7 strong, and 0.9 unusually strong agreement; these are conventions, not statistical laws.

**Interpretation caution.** Statistical convergence is not accuracy. If experts converge because they share a bias or yield to perceived majority opinion, consensus statistics will look excellent while the judgment is wrong.

#### Delphi Variants

| Variant | Distinguishing feature | Typical use |
| --- | --- | --- |
| **Classical Delphi** | Anonymous, multi-round, statistical feedback | Forecasting, criteria prioritization |
| **Modified Delphi** | Round 1 replaced by a literature-based list | Saves time when the domain is well documented |
| **Real-time Delphi** | Online platform; experts see live group statistics and revise within a session | Faster turnaround |
| **Policy Delphi** | Purpose is to surface opposing views and arguments, not to force consensus | Contested decisions, such as siting with community opposition |
| **Argument Delphi** | Focus on collecting and refining reasons and arguments | Building a rationale base |
| **Mini-Delphi / Estimate-Talk-Estimate** | One or more rounds with a facilitated discussion between estimates | Workshops with limited time |
| **Fuzzy Delphi** | Judgments are fuzzy numbers aggregated mathematically | Screening criteria under vague judgments |

For quality and transparency, published guidance on conducting and reporting Delphi studies (for example, the CREDES recommendations) lists items to report: panel selection and size, rounds, consensus definition, feedback provided, attrition, and handling of dropouts.

---

### Delphi in Site Selection Workflows

A typical staged use in a logistics facility location study:

| Stage | Delphi question | Output |
| --- | --- | --- |
| **1. Criteria generation** | "What factors should drive the choice of a regional distribution center location?" | Long list of criteria with definitions |
| **2. Criteria screening** | Rate each criterion's importance (1–9) | Short list of criteria meeting a consensus-and-importance threshold |
| **3. Weight elicitation** | Rate or compare criteria (inputs to weighting methods) | Criterion weights or pairwise comparison matrices |
| **4. Candidate scoring** | Rate each candidate site on qualitative criteria | Scores for a decision matrix |
| **5. Scenario assessment** | Probabilities of key future scenarios (tariffs, demand growth, infrastructure delivery) | Scenario probability distribution |

The screened criteria and elicited weights then feed multi-criteria methods. For example, the Analytic Hierarchy Process (AHP) derives weights from pairwise comparisons, and the Best–Worst Method (BWM) derives them from comparisons of the best and worst criteria against the rest. Quantities elicited as distributions can feed simulation: for a center-of-gravity model (which places a facility at the demand-weighted mean of market coordinates), uncertain demand weights and cost rates can be sampled from elicited distributions to obtain a *distribution* of recommended locations, not a single point.

---

### Fuzzy Delphi

When judgments are vague, experts can express them as **triangular fuzzy numbers (TFNs)** $(l,m,u)$, where $m$ is the most likely value and $l$, $u$ are the lower and upper plausible bounds. A widely used aggregation for $K$ experts is:

$$l=\min_k l_k,\qquad m=\Big(\prod_{k=1}^{K}m_k\Big)^{1/K},\qquad u=\max_k u_k$$

The aggregated TFN $(l,m,u)$ is defuzzified, for instance by the centroid $(l+m+u)/3$, and compared with an analyst-chosen **threshold**: criteria scoring above it are retained, others dropped. The width $u-l$ also indicates the spread of opinion.

**Example.** Five experts rate the importance of one criterion with the TFNs $(0.5,0.7,0.9)$, $(0.7,0.9,1.0)$, $(0.5,0.7,0.9)$, $(0.3,0.5,0.7)$, and $(0.7,0.9,1.0)$. Then $l=0.3$, $u=1.0$, and $m=(0.7\cdot0.9\cdot0.7\cdot0.5\cdot0.9)^{1/5}\approx0.724$. The defuzzified value is $(0.3+0.724+1.0)/3\approx0.675$.

With a threshold of 0.6 the criterion is retained, and with a threshold of 0.7 it is dropped. The retention decision is therefore sensitive to a threshold the analyst chooses, which should be stated and justified in advance.

---

### Structured Expert Elicitation Protocols

Quantitative elicitation relies on protocols that specify roles, training, question formats, and aggregation. Widely used frameworks:

| Protocol | Core idea | Aggregation |
| --- | --- | --- |
| **Stanford/SRI protocol** (Spetzler and Staël von Holstein) | Five phases: motivating, structuring, conditioning (bias awareness), encoding, verifying | Typically one expert at a time; facilitator-led |
| **Sheffield protocol (SHELF)** | Facilitated workshop; experts give individual judgments, then discuss and agree on a consensus distribution representing a "rational impartial observer" | Behavioral |
| **Cooke's classical model** | Experts also answer *seed questions* with known answers; their calibration and informativeness are scored and used to weight them | Mathematical (performance-weighted linear pool) |
| **IDEA protocol** | Investigate, Discuss, Estimate, Aggregate: experts give four-point estimates (lowest, highest, best estimate, confidence), discuss, revise individually, and the results are combined mathematically | Mixed |

```mermaid
flowchart LR
    A[Preparation<br/>question definition and evidence dossier] --> B[Expert selection and training<br/>bias and calibration practice]
    B --> C[Individual elicitation<br/>private estimates]
    C --> D[Group discussion<br/>sharing evidence and reasons]
    D --> E[Revised individual estimates]
    E --> F[Aggregation<br/>behavioral or mathematical]
    F --> G[Documentation and use in models]
```

#### Elicitation Techniques for Uncertain Quantities

| Technique | Procedure | Notes |
| --- | --- | --- |
| **Three-point estimate** | Expert gives minimum $a$, most likely $m$, maximum $b$ | Fast; extremes are often too narrow, so ask for a stated confidence (e.g., 90% interval) |
| **Quantile (variable interval)** | Expert states values at fixed probabilities, e.g., 5th, 50th, 95th percentiles | Standard for Cooke's model; smaller bias toward anchoring than fixed-interval formats |
| **Fixed interval** | Expert states the probability that the value lies in given ranges | Can anchor on the supplied ranges |
| **Bisection** | Find the median, then the median of each half, to get quartiles | Natural and intuitive |
| **Roulette / chips-and-bins** | Expert distributes chips across bins of a histogram | Visual; useful for non-technical experts |
| **Probability wheel / comparison to a lottery** | Compare an event with a physical chance device | Helps calibrate probability statements |

**Three-point estimates and Beta-PERT.** With minimum $a$, mode $m$, and maximum $b$, the traditional PERT mean and standard deviation are

$$\mu=\frac{a+4m+b}{6},\qquad \sigma\approx\frac{b-a}{6}$$

The associated Beta-PERT distribution uses shape parameters $\alpha=1+4\frac{m-a}{b-a}$ and $\beta=1+4\frac{b-m}{b-a}$, and its exact variance is $\sigma^2=\frac{(\mu-a)(b-\mu)}{7}$. The $\frac{b-a}{6}$ rule is a convenient approximation, and the two can differ. The triangular distribution, by comparison, has mean $(a+m+b)/3$.

**Example.** Annual operating cost for a candidate site (in $ millions): $a=8$, $m=10$, $b=16$. The PERT mean is $(8+40+16)/6\approx10.67$, the rule-of-thumb $\sigma$ is $8/6\approx1.33$, the exact Beta-PERT $\sigma$ is $\sqrt{(2.667\times5.333)/7}\approx1.43$, and the triangular mean is $(8+10+16)/3\approx11.33$. The long right tail (the maximum is far from the mode) pulls the triangular mean higher than the PERT mean, so the choice of shape affects the expected cost and should be reported.

---

### Cognitive Biases and Mitigation

| Bias | Description | Mitigation |
| --- | --- | --- |
| **Anchoring** | Estimates stay close to an initial number or suggestion | Elicit extremes first; avoid showing reference values; use quantile formats |
| **Overconfidence** | Intervals are too narrow; stated 90% intervals contain the truth much less often than 90% | Calibration training; ask for extremes first; use seed questions |
| **Availability** | Recent or vivid events are over-weighted | Provide evidence dossiers; ask for base rates |
| **Representativeness** | Judging by similarity while ignoring base rates | Ask for reference classes and frequencies |
| **Motivational bias** | Judgments shaped by interests (e.g., an agency promoting its own region) | Disclose conflicts of interest; mix stakeholder groups; anonymity |
| **Dominance and groupthink** | Strong personalities or perceived majority drive the outcome | Anonymous individual judgments before discussion; facilitation |
| **Halo / framing effects** | Wording or one favorable feature colors all ratings | Neutral wording; randomize question order |
| **Conformity in iteration** | Experts move toward the group median without new reasons | Require written justification for moving or staying; share arguments, not only statistics |

---

### Aggregating Judgments

Let expert $e=1,\dots,E$ give a density $f_e$ (or probability) for a quantity, and let $w_e\ge0$ with $\sum_ew_e=1$.

**Linear opinion pool.**

$$f_{\text{DM}}(x)=\sum_{e=1}^{E}w_e\,f_e(x)$$

**Logarithmic opinion pool.**

$$f_{\text{DM}}(x)\propto\prod_{e=1}^{E}f_e(x)^{w_e}$$

The linear pool is the most widely used; it typically yields wider, more conservative distributions and retains the full range of opinion. The logarithmic pool tends to produce sharper distributions and is "externally Bayesian," but it can be dominated by a single confident expert. Equal weights ($w_e=1/E$) are simple and are often hard to beat when no reliable performance information exists; performance-based weights are justified only when the weighting data are themselves sound.

#### Cooke's Classical Model

Experts provide the 5th, 50th, and 95th percentiles for $N$ **seed questions** whose true values are known to the analyst but not to the experts, and for the real questions of interest. Each realization falls into one of four inter-quantile bins with theoretical probabilities $p=(0.05,\,0.45,\,0.45,\,0.05)$.

**Calibration score.** If $s_n$ is the fraction of realizations in bin $n$,

$$C(e)=1-F_{\chi^2_3}\!\Big(2N\sum_{n=1}^{4}s_n\ln\frac{s_n}{p_n}\Big)$$

where $F_{\chi^2_3}$ is the chi-square cumulative distribution function with 3 degrees of freedom. $C(e)$ is the p-value for the hypothesis that the expert is statistically calibrated; low values indicate that the expert's stated uncertainty is inconsistent with the realized outcomes.

**Information score.** With $r_{in}$ the mass of a uniform background measure (over an intrinsic range for question $i$) falling in bin $n$,

$$I(e)=\frac1N\sum_{i=1}^{N}\sum_{n=1}^{4}p_n\ln\frac{p_n}{r_{in}}$$

Narrower intervals give a higher information score. The intrinsic range is typically set from the lowest and highest quantiles and realization, extended by a small overshoot (commonly 10%); physical bounds, such as a lower limit of zero, can be applied.

**Performance weight.**

$$w_e\;\propto\;C(e)\,I(e)\,\mathbb{1}\{C(e)\ge\alpha\}$$

Experts with calibration below a cutoff $\alpha$ receive zero weight. In the full model $\alpha$ is chosen to maximize the combined performance of the pooled decision maker; a fixed value is used below for simplicity. The result is a performance-weighted linear pool.

The key idea is that **an expert is rewarded for being both statistically accurate (calibrated) and informative (narrow)**; a confident but wrong expert is penalized, and a vague but honest one contributes little.

---

### Worked Example 1: A Three-Round Delphi on Criteria Importance

Eight experts rate five candidate criteria for a regional distribution center on a 1–9 importance scale over three rounds. All data are **fictional and illustrative**.

| Criterion | Round 1 ratings | Round 2 ratings | Round 3 ratings |
| --- | --- | --- | --- |
| C1 Land cost | 6, 7, 5, 8, 4, 7, 6, 9 | 6, 7, 6, 8, 5, 7, 6, 8 | 6, 7, 6, 7, 6, 7, 6, 7 |
| C2 Highway access | 9, 8, 9, 7, 9, 8, 6, 9 | 9, 8, 9, 8, 9, 8, 7, 9 | 9, 8, 9, 8, 9, 8, 8, 9 |
| C3 Labor availability | 5, 6, 8, 4, 7, 5, 6, 3 | 5, 6, 7, 5, 6, 5, 6, 4 | 5, 6, 6, 5, 6, 5, 6, 5 |
| C4 Flood risk | 3, 8, 5, 9, 2, 7, 4, 8 | 5, 7, 6, 8, 4, 7, 5, 7 | 6, 7, 6, 7, 5, 7, 6, 7 |
| C5 Regulatory incentives | 4, 3, 7, 2, 5, 6, 3, 8 | 4, 4, 6, 3, 5, 5, 4, 6 | 4, 4, 5, 4, 5, 5, 4, 5 |

The pre-specified (illustrative) consensus rule is: **IQR $\le$ 1.0 and at least 75% of ratings within $\pm1$ of the median**. IQR is computed by linear-interpolation percentiles.

#### Results by Round

| Criterion | R1 median | R1 IQR | R1 within ±1 | R2 median | R2 IQR | R2 within ±1 | R3 median | R3 IQR | R3 within ±1 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| C1 Land cost | 6.5 | 1.50 | 50% | 6.5 | 1.25 | 62% | 6.5 | 1.00 | 100% |
| C2 Highway access | 8.5 | 1.25 | 75% | 8.5 | 1.00 | 88% | 8.5 | 1.00 | 100% |
| C3 Labor availability | 5.5 | 1.50 | 50% | 5.5 | 1.00 | 75% | 5.5 | 1.00 | 100% |
| C4 Flood risk | 6.0 | 4.25 | 25% | 6.5 | 2.00 | 50% | 6.5 | 1.00 | 88% |
| C5 Regulatory incentives | 4.5 | 3.25 | 25% | 4.5 | 1.25 | 62% | 4.5 | 1.00 | 100% |
| **Kendall's $W$ (all criteria)** |  | **0.398** |  |  | **0.679** |  |  | **0.885** |  |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 410" width="640" height="410" role="img" aria-labelledby="t3">
<title id="t3">Delphi convergence of flood risk ratings across three rounds (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" font-family="sans-serif">Delphi Convergence: Flood Risk Ratings by Round (svg_diagram)</text>
<rect x="125" y="92" width="70" height="144.5" fill="#4a90d9" fill-opacity="0.15" stroke="#4a90d9" stroke-width="1" />
<rect x="305" y="126" width="70" height="68" fill="#4a90d9" fill-opacity="0.15" stroke="#4a90d9" stroke-width="1" />
<rect x="485" y="126" width="70" height="34" fill="#4a90d9" fill-opacity="0.15" stroke="#4a90d9" stroke-width="1" />
<line x1="70" y1="330" x2="600" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="330" x2="70" y2="44" stroke="currentColor" stroke-width="1.5" />
<g font-size="11" fill="currentColor" font-family="sans-serif" text-anchor="end">
<text x="62" y="334">1</text>
<text x="62" y="300">2</text>
<text x="62" y="266">3</text>
<text x="62" y="232">4</text>
<text x="62" y="198">5</text>
<text x="62" y="164">6</text>
<text x="62" y="130">7</text>
<text x="62" y="96">8</text>
<text x="62" y="62">9</text>
</g>
<text x="18" y="190" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif" transform="rotate(-90 18 190)">Importance rating (1 to 9)</text>
<line x1="120" y1="160" x2="200" y2="160" stroke="#d9534f" stroke-width="2.5" />
<line x1="300" y1="143" x2="380" y2="143" stroke="#d9534f" stroke-width="2.5" />
<line x1="480" y1="143" x2="560" y2="143" stroke="#d9534f" stroke-width="2.5" />
<g fill="#2e5fa3">
<circle cx="160" cy="262" r="5" />
<circle cx="153" cy="92" r="5" />
<circle cx="160" cy="194" r="5" />
<circle cx="160" cy="58" r="5" />
<circle cx="160" cy="296" r="5" />
<circle cx="160" cy="126" r="5" />
<circle cx="160" cy="228" r="5" />
<circle cx="167" cy="92" r="5" />
<circle cx="333" cy="194" r="5" />
<circle cx="347" cy="194" r="5" />
<circle cx="326" cy="126" r="5" />
<circle cx="340" cy="126" r="5" />
<circle cx="354" cy="126" r="5" />
<circle cx="340" cy="160" r="5" />
<circle cx="340" cy="92" r="5" />
<circle cx="340" cy="228" r="5" />
<circle cx="506" cy="160" r="5" />
<circle cx="520" cy="160" r="5" />
<circle cx="534" cy="160" r="5" />
<circle cx="499" cy="126" r="5" />
<circle cx="513" cy="126" r="5" />
<circle cx="527" cy="126" r="5" />
<circle cx="541" cy="126" r="5" />
<circle cx="520" cy="194" r="5" />
</g>
<g font-size="12" font-weight="bold" fill="currentColor" font-family="sans-serif" text-anchor="middle">
<text x="160" y="350">Round 1</text>
<text x="340" y="350">Round 2</text>
<text x="520" y="350">Round 3</text>
</g>
<g font-size="11" fill="currentColor" font-family="sans-serif" text-anchor="middle">
<text x="160" y="366">IQR 4.25, median 6.0</text>
<text x="340" y="366">IQR 2.00, median 6.5</text>
<text x="520" y="366">IQR 1.00, median 6.5</text>
</g>
<text x="330" y="394" text-anchor="middle" font-size="11" fill="currentColor" font-family="sans-serif">Blue dots: 8 experts. Shaded band: interquartile range. Red bar: median.</text>
</svg>

#### Interpretation

- **Round 1:** no criterion meets the rule. Flood risk (C4) and regulatory incentives (C5) show the widest disagreement (IQR 4.25 and 3.25), which signals that experts hold different mental models, such as different assumptions about which flood-return period or which incentive scheme applies. This is the point at which anonymized rationales are most valuable.
- **Round 2:** highway access (C2) and labor availability (C3) now meet the rule; flood risk remains the least settled.
- **Round 3:** all five criteria meet the rule, and $W$ rises from 0.398 to 0.885, indicating strong agreement on the rank order. The final median order is C2 (8.5), then C1 and C4 tied at 6.5, then C3 (5.5), then C5 (4.5). The mean breaks the C1–C4 tie slightly in favor of land cost (6.50 versus 6.38), and a tie of this kind should be reported as a tie rather than resolved by an arbitrary decimal.
- **Caution:** the mean of flood risk rose from 5.75 to 6.38 as the extreme ratings (2 and 9) moved toward the center. Whether that reflects experts learning from each other's arguments or conforming to the group is not answerable from the ratings alone; collecting written justifications for large changes helps distinguish the two.

#### Python Implementation

```python
import numpy as np
from scipy.stats import rankdata

def kendall_w(M):
    """M: experts x items matrix of ratings; tie-corrected Kendall's W."""
    M = np.asarray(M, float)
    m, n = M.shape
    ranks = np.array([rankdata(row) for row in M])
    Rj = ranks.sum(axis=0)
    S = ((Rj - Rj.mean()) ** 2).sum()
    T = 0
    for row in M:
        _, counts = np.unique(row, return_counts=True)
        T += (counts ** 3 - counts).sum()
    return 12 * S / (m ** 2 * (n ** 3 - n) - m * T)

def item_stats(ratings):
    v = np.asarray(ratings, float)
    med = np.median(v)
    q1, q3 = np.percentile(v, [25, 75])
    within = (np.abs(v - med) <= 1).mean() * 100
    return dict(mean=v.mean(), median=med, sd=v.std(ddof=1),
                iqr=q3 - q1, within1=within)

round3 = {
    "C1 Land cost":            [6, 7, 6, 7, 6, 7, 6, 7],
    "C2 Highway access":       [9, 8, 9, 8, 9, 8, 8, 9],
    "C3 Labor availability":   [5, 6, 6, 5, 6, 5, 6, 5],
    "C4 Flood risk":           [6, 7, 6, 7, 5, 7, 6, 7],
    "C5 Regulatory incentives": [4, 4, 5, 4, 5, 5, 4, 5],
}
for name, v in round3.items():
    s = item_stats(v)
    print(f"{name:26s} median {s['median']:.1f}  IQR {s['iqr']:.2f}  within+-1 {s['within1']:.0f}%")
print("Kendall W:", round(kendall_w(np.array(list(round3.values())).T), 3))
```

**Output** (values from running the computation on all three rounds; the Round 3 call prints the Round 3 row of the results table, ending with `Kendall W: 0.885`):



```
C1 Land cost               median 6.5  IQR 1.00  within+-1 100%
C2 Highway access          median 8.5  IQR 1.00  within+-1 100%
C3 Labor availability      median 5.5  IQR 1.00  within+-1 100%
C4 Flood risk              median 6.5  IQR 1.00  within+-1 88%
C5 Regulatory incentives   median 4.5  IQR 1.00  within+-1 100%
Kendall W: 0.885
```

---

### Worked Example 2: Performance-Weighted Elicitation With Cooke's Model

Three experts (A, B, C) answer eight fictional seed questions about quantities with known values (for example, historical dwell times, costs, and rates; units omitted for brevity) by giving 5th, 50th, and 95th percentiles. They then give percentiles for a real question: the average inbound container dwell time (days) at a candidate port.

| Seed | True value | Expert A (5/50/95) | Expert B (5/50/95) | Expert C (5/50/95) |
| --- | --- | --- | --- | --- |
| Q1 | 120 | 80 / 130 / 160 | 100 / 105 / 115 | 30 / 150 / 300 |
| Q2 | 45 | 30 / 50 / 70 | 50 / 55 / 60 | 10 / 40 / 120 |
| Q3 | 8.5 | 5 / 7 / 12 | 6 / 6.5 / 7.5 | 2 / 12 / 20 |
| Q4 | 300 | 200 / 280 / 420 | 230 / 250 / 290 | 100 / 280 / 700 |
| Q5 | 0.12 | 0.05 / 0.14 / 0.20 | 0.06 / 0.08 / 0.10 | 0.02 / 0.20 / 0.40 |
| Q6 | 60 | 40 / 55 / 85 | 35 / 40 / 50 | 15 / 70 / 200 |
| Q7 | 15 | 8 / 16 / 22 | 9 / 11 / 13 | 4 / 12 / 40 |
| Q8 | 700 | 450 / 650 / 950 | 500 / 550 / 650 | 200 / 900 / 1800 |

Counting where each true value fell (bin 1: below the 5th percentile; bin 2: between the 5th and 50th; bin 3: between the 50th and 95th; bin 4: above the 95th):

| Expert | Bin counts | $\chi^2$ statistic | Calibration $C$ | Information $I$ | Interpretation |
| --- | --- | --- | --- | --- | --- |
| A | 0, 4, 4, 0 | 1.69 | 0.640 | 0.880 | Well calibrated, moderately informative |
| B | 1, 0, 0, 7 | 41.90 | below 0.001 | 2.071 | Very informative but badly overconfident and biased low |
| C | 0, 5, 3, 0 | 2.19 | 0.534 | 0.072 | Calibrated but very wide intervals, so almost uninformative |

With a calibration cutoff of $\alpha=0.05$, expert B is excluded, and the normalized weights are $w_A=0.936$, $w_B=0$, $w_C=0.064$.

#### Pooled Result for the Target Question

Dwell-time percentiles (days) from each expert for the target: A: 2.5 / 4.0 / 7.0; B: 3.0 / 3.5 / 4.5; C: 1.0 / 4.5 / 12.0. Each expert's distribution is modeled as piecewise uniform between the stated percentiles over the range 0 to 13.1 days (a lower bound of zero and a 10% overshoot above C's 95th percentile). The pooled distributions have the following percentiles:

| Weighting | 5th percentile | Median | 95th percentile |
| --- | --- | --- | --- |
| Equal weights (1/3 each) | 1.38 | 3.82 | 10.86 |
| Performance weights (A 0.936, B 0, C 0.064) | 2.04 | 4.03 | 8.67 |

**Interpretation.**

- Equal weighting gives the overconfident expert B one third of the vote and lets the uninformative expert C inflate the upper tail.
- Performance weighting removes B entirely because the seed questions show that B's stated 90% intervals systematically miss, which is the central insight of the model: *confidence is not evidence of accuracy*.
- The performance-weighted 95th percentile is about 2.2 days lower than the equal-weight one, which matters if dwell time drives a cost or service-level calculation.
- **Limitations of this illustration:** three experts and eight seed questions give little statistical power; real applications typically use more of both, choose $\alpha$ by optimization, and require that seed questions are relevant to the target domain. Performance on seed questions does not guarantee performance on the real question, since expertise can be domain-specific [Inference].

#### Python Implementation

```python
import numpy as np
from scipy.stats import chi2

p = np.array([0.05, 0.45, 0.45, 0.05])
truth = np.array([120, 45, 8.5, 300, 0.12, 60, 15, 700], float)
experts = {
    "A": [(80,130,160),(30,50,70),(5,7,12),(200,280,420),(0.05,0.14,0.20),(40,55,85),(8,16,22),(450,650,950)],
    "B": [(100,105,115),(50,55,60),(6,6.5,7.5),(230,250,290),(0.06,0.08,0.10),(35,40,50),(9,11,13),(500,550,650)],
    "C": [(30,150,300),(10,40,120),(2,12,20),(100,280,700),(0.02,0.20,0.40),(15,70,200),(4,12,40),(200,900,1800)],
}
N = len(truth)

def bin_of(q, x):
    q5, q50, q95 = q
    return 0 if x <= q5 else 1 if x <= q50 else 2 if x <= q95 else 3

# intrinsic ranges: 10% overshoot, lower bound clipped at zero
bounds = []
for i in range(N):
    vals = [experts[e][i][0] for e in experts] + [experts[e][i][2] for e in experts] + [truth[i]]
    lo, hi = min(vals), max(vals)
    bounds.append((max(0, lo - 0.1 * (hi - lo)), hi + 0.1 * (hi - lo)))

scores = {}
for e in experts:
    counts = np.zeros(4)
    for i in range(N):
        counts[bin_of(experts[e][i], truth[i])] += 1
    s = counts / N
    nz = s > 0
    stat = 2 * N * np.sum(s[nz] * np.log(s[nz] / p[nz]))
    cal = 1 - chi2.cdf(stat, 3)
    info = 0.0
    for i in range(N):
        L, U = bounds[i]
        r = np.diff([L, *experts[e][i], U]) / (U - L)
        info += np.sum(p * np.log(p / r))
    scores[e] = (cal, info / N)

alpha = 0.05
raw = {e: (c * i if c >= alpha else 0.0) for e, (c, i) in scores.items()}
weights = {e: v / sum(raw.values()) for e, v in raw.items()}
print({e: (round(c, 3), round(i, 3)) for e, (c, i) in scores.items()})
print({e: round(w, 3) for e, w in weights.items()})

# pooled percentiles for a target question (piecewise-uniform linear pool)
target = {"A": (2.5, 4.0, 7.0), "B": (3.0, 3.5, 4.5), "C": (1.0, 4.5, 12.0)}
L, U = 0.0, 13.1
grid = np.linspace(L, U, 200001)

def cdf(q):
    edges, masses = [L, *q, U], [0.05, 0.45, 0.45, 0.05]
    return sum(np.clip((grid - edges[k]) / (edges[k+1] - edges[k]), 0, 1) * masses[k]
               for k in range(4))

def pooled(w):
    F = sum(w[e] * cdf(target[e]) for e in target)
    return np.round([np.interp(pr, F, grid) for pr in (0.05, 0.5, 0.95)], 2)

print("equal      :", pooled({e: 1/3 for e in target}))
print("performance:", pooled(weights))
```

**Output** (values from running the computation; small numerical differences are possible across platforms):



```
{'A': (0.64, 0.88), 'B': (0.0, 2.071), 'C': (0.534, 0.072)}
{'A': 0.936, 'B': 0.0, 'C': 0.064}
equal      : [ 1.38  3.82 10.86]
performance: [2.04  4.03  8.67]
```

---

### Quality Assurance and Documentation

- **Evidence dossier.** Provide experts with the same background material (maps, traffic counts, market reports) so that disagreement reflects judgment and not unequal information.
- **Question clarity.** Define each quantity precisely: units, time frame, location, and what counts. Ambiguous questions are a leading cause of spurious disagreement. Pilot-test the questionnaire on a few people outside the panel.
- **Facilitator neutrality.** The facilitator should not steer toward an outcome; use scripted prompts.
- **Conflicts of interest.** Record each expert's affiliation and potential interest in the siting outcome. Balance panels so no single interest dominates.
- **Attrition management.** Track dropouts per round and test whether the remaining panel differs systematically from the original.
- **Rationale capture.** Require brief written reasons, especially for extreme answers and for changes between rounds.
- **Ethics and confidentiality.** Obtain consent, state who sees individual responses, and keep anonymity in feedback.
- **Traceability.** Store raw judgments, the feedback sent in each round, and the aggregation procedure so that the study can be audited and repeated.

---

### Pitfalls and Limitations

- **Consensus is not correctness.** Convergence can come from conformity, fatigue, or a shared bias; track the reasons behind changes.
- **Panel selection drives results.** A panel drawn from one organization or one viewpoint will reproduce that viewpoint with high apparent consensus.
- **Scale and wording effects.** The way a question is framed or the endpoints of a scale are labeled can shift answers.
- **Over-reliance on statistics.** Reporting a median and IQR without the underlying arguments hides the information that is often most useful, such as why a minority disagrees.
- **Too many rounds.** Fatigue lowers response quality and encourages agreement for its own sake.
- **Seed-question limits.** Performance on seed questions may not transfer to the real questions, and seed questions that are too easy or too obscure can mislead weighting.
- **Calibration data are limited by sample size.** With few seed questions, calibration scores are noisy, so weights can swing from small changes in the data.
- **Aggregation hides dependence.** Combining experts' marginal distributions does not capture how uncertain quantities move together; dependence needs to be elicited or modeled separately.
- **Threshold arbitrariness.** Consensus cutoffs (IQR, agreement percentage, fuzzy thresholds) are conventions, and different reasonable choices can retain or drop different criteria.
- **Methods and findings vary by field and context.** Conventions on panel size, round count, and consensus definitions differ across disciplines, so choices should be justified in the study protocol rather than copied.

---

### Implementation Checklist

1. State the decision to be informed and the exact quantities or criteria to be elicited.
2. Decide between a Delphi (qualitative and ordinal judgments, consensus building) and a structured quantitative elicitation (distributions, calibration), or combine them.
3. Define expertise requirements; recruit a balanced panel; document conflicts of interest.
4. Prepare an evidence dossier and write precise, pilot-tested questions.
5. Pre-specify the consensus or stopping rule, the number of rounds, and the aggregation method.
6. Provide bias and calibration training before quantitative elicitation.
7. Run rounds with anonymous responses, controlled feedback, and written rationales.
8. Compute round-by-round statistics (median, IQR, agreement, Kendall's $W$) and stability.
9. Aggregate judgments (equal weights as a baseline; performance weights when seed data are adequate) and test sensitivity to the choice.
10. Feed results into the site selection model (criteria, weights, scenario probabilities, input distributions) and propagate uncertainty rather than collapsing to point values.
11. Document the full process for auditability.

**Conclusion**

Delphi and expert elicitation give site selection analysts a disciplined way to convert specialized knowledge into inputs that models can use: ranked and screened criteria, weights, scenario probabilities, and uncertainty distributions. Delphi supplies structure and a visible record of how opinion evolves; quantitative elicitation protocols such as Cooke's classical model add calibration checks and distributions. The worked examples show both sides: a three-round Delphi in which agreement on rank order rose from $W=0.398$ to $W=0.885$ while the most contested criterion (flood risk) was the last to stabilize, and a performance-weighted pool in which an overconfident expert was excluded and the upper tail of the pooled distribution shrank noticeably. The common lesson is that the value of expert judgment depends on how it is gathered, tested, and documented, and not only on who gives it.

**Related Topics**

- Nominal Group Technique and facilitated expert workshops
- Calibration training and scoring rules (Brier score, log score)
- Eliciting dependence: copulas and rank-correlation judgments
- Bayesian updating of expert priors with observed data
- AHP and Best–Worst Method weight elicitation from Delphi panels
- Fuzzy Delphi and fuzzy multi-criteria decision making
- Monte Carlo propagation of elicited distributions through location models
- Scenario planning and cross-impact analysis for network design
- Group decision-making consensus models and expert weighting
- Reporting standards for Delphi studies