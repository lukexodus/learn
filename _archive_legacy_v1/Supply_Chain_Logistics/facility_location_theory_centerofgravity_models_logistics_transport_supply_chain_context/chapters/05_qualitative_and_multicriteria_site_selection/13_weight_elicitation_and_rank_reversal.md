## Weight Elicitation and Rank Reversal


In multi-criteria site selection, each candidate site is scored on several criteria and the scores are combined using weights. The weights are the point at which a decision maker's values enter the model, and they are also its most fragile input. **Weight elicitation** is the set of procedures used to obtain numerical weights from decision makers or from data. **Rank reversal** is the phenomenon in which the ordering of alternatives changes in a way that seems inconsistent: because the weights shifted, because a new alternative appeared, or because an irrelevant alternative was added or removed. The two topics are linked. How weights are elicited and how scores are normalized determine whether a ranking is stable, defensible, and meaningful.

### Weights in Weighted-Factor Scoring

**Weighted-factor scoring** (refresher): each alternative $j$ receives a score $s_{jm}$ on each criterion $m$, and the overall score is a weighted sum:

$$S_j = \sum_{m=1}^{M} w_m\, s_{jm}, \qquad w_m \ge 0, \quad \sum_{m=1}^{M} w_m = 1$$

**What a weight means.** In an additive value model, a weight is a **scaling constant**, a trade-off rate that depends on the range over which the criterion is scored. The ratio $w_m / w_k$ states how much overall value is gained from moving criterion $m$ across its full scoring range relative to moving criterion $k$ across its full range. A question such as "how important is cost?" is ambiguous unless it states the range: cost matters differently if candidate sites differ by 1% or by 50%. Weights elicited without reference to ranges are a common cause of misleading results.

**Range-consistent form.** If criterion $k$ is scored by a linear value function over a range $R_k$ in raw units, the value of one raw unit is:

$$\lambda_k = \frac{w_k}{R_k}$$

The quantity $\lambda_k$ is a property of the decision maker's preferences. The weight $w_k$ is $\lambda_k$ multiplied by whatever range is used for scoring. This distinction is central to understanding rank reversal later in this reference.

**Hierarchical weights.** When criteria are grouped (for example, "Operations" containing cost and labor), the global weight of a sub-criterion is the product of its local weight and its parent's weight.

### Taxonomy of Elicitation Methods

| Family | Methods | Information required | Strengths | Main weaknesses |
| --- | --- | --- | --- | --- |
| Direct | Direct rating, point allocation (for example, 100 points) | Cardinal importance judgments | Fast, simple | Ignores ranges, prone to anchoring and equalization |
| Ranking-based | Rank sum, rank reciprocal, rank order centroid (ROC), rank exponent | Only the rank order of criteria | Low cognitive burden | Weights are conventions, not measurements, and different formulas disagree |
| Ratio and swing | Swing weighting, SMART, SMARTER | Ranking plus swing magnitudes | Range-aware, theoretically sound | Requires clear range definitions |
| Pairwise | AHP, Best-Worst Method (BWM) | Pairwise ratio judgments | Structured, detects inconsistency | Many judgments, scale choice affects results |
| Trade-off and indifference | Trade-off method, matching | Indifference judgments between hypothetical alternatives | Strong theoretical grounding | Cognitively demanding |
| Objective (data-driven) | Entropy, standard deviation, CRITIC | The decision matrix only | No decision maker needed | Reflect data dispersion, not preferences, and depend on the alternative set |
| Hybrid and group | Combined subjective and objective, Delphi, geometric-mean aggregation | Multiple sources | Captures diverse views | Aggregation choices alter results |

### Direct Rating and Point Allocation

In direct rating, each criterion is assigned a score (for example, 1 to 10), and weights are the normalized scores. In point allocation, a fixed budget of points (commonly 100) is divided among criteria, which automatically normalizes. Both are fast, but they usually ignore scoring ranges and can produce flattened or anchored weights.

### Ranking-Based Weights

With $M$ criteria ranked so that rank 1 is the most important, several formulas convert the ranking into weights:

$$\text{Rank sum: } w_k = \frac{2(M+1-k)}{M(M+1)}$$



$$\text{Rank reciprocal: } w_k = \frac{1/k}{\sum_{i=1}^{M} 1/i}$$



$$\text{Rank order centroid (ROC): } w_k = \frac{1}{M}\sum_{i=k}^{M}\frac{1}{i}$$



$$\text{Rank exponent: } w_k = \frac{(M-k+1)^z}{\sum_{i=1}^{M}(M-i+1)^z}$$

The exponent $z$ controls steepness: $z = 0$ gives equal weights and $z = 1$ gives rank-sum weights. For $M = 4$:

| Rank | Rank sum | Rank reciprocal | ROC |
| --- | --- | --- | --- |
| 1 | 0.400 | 0.480 | 0.521 |
| 2 | 0.300 | 0.240 | 0.271 |
| 3 | 0.200 | 0.160 | 0.146 |
| 4 | 0.100 | 0.120 | 0.062 |

All three use the same information (a rank order) yet give materially different weights, which shows that rank-based weights are conventions and not measurements.

### Swing Weighting, SMART, and SMARTER

**Swing weighting** asks for the value of moving each criterion from its worst to its best level, so it directly incorporates ranges.

1. Define, for each criterion, a realistic worst level and best level (the **range**).
2. Imagine an alternative at the worst level on every criterion. Ask which criterion's improvement from worst to best would be most valuable, and assign it 100 points.
3. Assign each remaining criterion a number of points (0 to 100) relative to the 100-point swing.
4. Normalize: $w_m = p_m / \sum_k p_k$.

For example, swing points of 100, 70, 40, and 30 give weights $\approx 0.417, 0.292, 0.167, 0.125$. **SMART** is the original rating-based variant of this approach. **SMARTER** replaces the judged swing magnitudes with rank order centroid weights, reducing elicitation effort at the cost of precision.

### Pairwise Methods: AHP and Best-Worst

**Analytic Hierarchy Process (AHP)** (refresher): a method that structures a decision as a hierarchy and derives priorities from pairwise comparisons on a ratio scale.

For $n$ criteria, a reciprocal matrix $A$ is built with $a_{ij}$ expressing how much more important criterion $i$ is than $j$ (Saaty's 1–9 scale, where 1 means equal, 3 moderate, 5 strong, 7 very strong, 9 extreme, and 2, 4, 6, 8 are intermediate values), and $a_{ji} = 1/a_{ij}$. The weight vector is the principal eigenvector:

$$A\,w = \lambda_{\max}\, w, \qquad \sum_i w_i = 1$$

**Consistency** is measured by:

$$CI = \frac{\lambda_{\max} - n}{n-1}, \qquad CR = \frac{CI}{RI}$$

where the random index $RI$ depends on $n$ (for example 0.58 for $n=3$, 0.90 for $n=4$, 1.12 for $n=5$, 1.24 for $n=6$). A $CR$ below 0.10 is the commonly used acceptance guideline, which is a convention and not a theorem.

For group judgments, aggregation is typically done by the geometric mean of individual judgments, which preserves the reciprocal property:

$$a^{G}_{ij} = \Big(\prod_{d=1}^{D} a^{(d)}_{ij}\Big)^{1/D}$$

**Best-Worst Method (BWM)** reduces the number of comparisons: the decision maker identifies the best and worst criteria, then compares each criterion only against these two. Weights are found by minimizing the maximum deviation $\xi$ between the stated ratios and the implied ratios, subject to $|w_B - a_{Bj} w_j| \le \xi$ and $|w_j - a_{jW} w_W| \le \xi$ for all $j$.

### Trade-Off and Indifference Methods

In the **trade-off method**, the decision maker is asked to specify the change in one criterion that compensates for a stated change in another, holding overall value constant. Each answer yields an equation relating two weights. The method is grounded in multi-attribute value theory, but it demands carefully framed hypothetical comparisons.

### Objective (Data-Driven) Weights

Objective methods derive weights from the decision matrix. They reflect data structure and not stakeholder preferences.

**Entropy weights.** With normalized proportions $p_{jm} = x_{jm} / \sum_j x_{jm}$ for $N$ alternatives:

$$e_m = -\frac{1}{\ln N}\sum_{j=1}^{N} p_{jm}\ln p_{jm}, \qquad w_m = \frac{1 - e_m}{\sum_k (1 - e_k)}$$

Criteria on which alternatives differ more (lower entropy) receive higher weights.

**Standard-deviation weights:** $w_m = \sigma_m / \sum_k \sigma_k$.

**CRITIC** combines dispersion and conflict: $C_m = \sigma_m \sum_{k}(1 - r_{mk})$ and $w_m = C_m / \sum_k C_k$, where $r_{mk}$ is the correlation between criteria $m$ and $k$.

Because these weights depend on the set of alternatives under evaluation, adding or removing an alternative changes the weights themselves, which is a built-in source of rank reversal. They should not substitute for decision-maker preferences unless dispersion is a defensible proxy for importance.

### Behavioral Biases and Quality Checks

| Issue | Description | Mitigation |
| --- | --- | --- |
| Range insensitivity | Weights do not change when the scoring range of a criterion changes | Use swing weighting with explicit ranges |
| Attribute-splitting bias | A criterion split into several sub-criteria tends to receive more total weight | Review the hierarchy, and compare hierarchical and flat elicitation |
| Anchoring | Initial values or example weights bias later answers | Randomize order, avoid suggested numbers |
| Importance versus trade-off confusion | Respondents state abstract importance, not trade-off rates | Phrase questions as worst-to-best swings |
| Scale effects | Verbal or numerical scale design shifts pairwise results | State the scale and test alternatives |
| Group dynamics | Dominant participants steer the outcome | Elicit individually before discussion, then aggregate |
| Strategic behavior | Participants adjust weights to favor a preferred site | Elicit weights before alternatives are scored, and keep records |

Quality checks include consistency measures (for example, AHP's $CR$), test–retest agreement, cross-method comparison, and a review by the decision maker of the implied trade-offs ("do you really prefer this site, given what these weights imply?").

### Elicitation Protocol

```mermaid
flowchart TD
    A["Define criteria and verify independence and completeness"] --> B["Fix scoring ranges and value functions for each criterion"]
    B --> C["Choose elicitation method: swing, AHP, ranking-based, or hybrid"]
    C --> D["Elicit weights from each stakeholder separately"]
    D --> E{"Consistency acceptable?"}
    E -->|"No"| F["Revisit judgments with stakeholder"]
    F --> D
    E -->|"Yes"| G["Aggregate group weights and document disagreements"]
    G --> H["Score alternatives using set-independent value functions"]
    H --> I["Run sensitivity analysis on weights"]
    I --> J["Run rank reversal tests: clone, add, and remove alternatives"]
    J --> K{"Ranking stable?"}
    K -->|"Yes"| L["Present ranking with robustness evidence"]
    K -->|"No"| M["Report which assumptions drive the result and refine"]
    M --> C
```

### Worked Scenario: Elicitation Method Changes the Outcome

**Example**

Four candidate sites (S1 to S4) are scored from 0 to 100 on four criteria, where a higher score is better on every criterion (cost and resilience have already been converted so that higher is better). The scoring scales are absolute and fixed in advance.

| Site | Cost | Transport | Labor | Resilience |
| --- | --- | --- | --- | --- |
| S1 | 90 | 60 | 50 | 40 |
| S2 | 70 | 80 | 70 | 60 |
| S3 | 55 | 90 | 85 | 75 |
| S4 | 80 | 50 | 60 | 90 |

The stakeholders agree on the *order* of importance: Cost, then Transport, then Labor, then Resilience. An AHP matrix with the judgments Cost–Transport 2, Cost–Labor 3, Cost–Resilience 4, Transport–Labor 2, Transport–Resilience 3, and Labor–Resilience 2 gives weights of about 0.467, 0.277, 0.160, and 0.095, with $\lambda_{\max} = 4.031$, $CI = 0.0103$, and $CR = 0.0115$, which is well within the 0.10 guideline.

| Method | Weights (Cost, Transport, Labor, Resilience) | Scores S1, S2, S3, S4 | Order |
| --- | --- | --- | --- |
| Equal | 0.25, 0.25, 0.25, 0.25 | 60.00, 70.00, 76.25, 70.00 | S3 > S2 ≈ S4 > S1 |
| Rank sum | 0.40, 0.30, 0.20, 0.10 | 68.00, 72.00, 73.50, 68.00 | S3 > S2 > S1 ≈ S4 |
| Rank reciprocal | 0.48, 0.24, 0.16, 0.12 | 70.40, 71.20, 70.60, 70.80 | S2 > S4 > S3 > S1 |
| ROC | 0.521, 0.271, 0.146, 0.062 | 72.92, 72.08, 70.10, 69.58 | S1 > S2 > S3 > S4 |
| Swing (100, 70, 40, 30) | 0.417, 0.292, 0.167, 0.125 | 68.33, 71.67, 72.71, 69.17 | S3 > S2 > S4 > S1 |
| AHP | 0.467, 0.277, 0.160, 0.095 | 70.51, 71.82, 71.41, 69.44 | S2 > S3 > S1 > S4 |

**Interpretation.** The winning site is S3 under three methods, S2 under two, and S1 under one. All methods except equal weighting use the same stated order of criteria, yet three different sites come first. Several scores lie within about 1 to 3 points of each other, so the elicitation method alone can decide the recommendation. In such a case the right response is to report the sensitivity and not to select one weight set and present the result as definitive.

### Rank Reversal: Definitions and Types

**Rank reversal** is a change in the relative order of two or more alternatives caused by a change that should not, or need not, alter their relative merit. It must be separated from legitimate changes.

| Type | Trigger | Is it a flaw? |
| --- | --- | --- |
| Weight-induced change | Weights change | No. It is the intended behavior of a weighted model, and it is the basis of sensitivity analysis |
| Alternative-added or alternative-removed reversal | An alternative is added to or dropped from the set | Often yes, when the new alternative is irrelevant (for example, dominated), because it violates independence from irrelevant alternatives |
| Clone or copy reversal | A duplicate (or near-duplicate) of an existing alternative is added | Yes, because the duplicate adds no new information |
| Range-induced reversal | The best or worst value on a criterion changes, so min-max or ideal scaling shifts | Depends on whether weights were re-elicited for the new range |
| Aggregation reversal | Group aggregation or voting rules produce cycles or order changes | Method dependent |
| Objective-weight reversal | Entropy or dispersion weights shift when the set changes | Built into the method |

**Key principle.** In an additive value model whose scores come from **fixed, set-independent value functions**, the score of each alternative depends only on its own performance and the weights. Adding or removing alternatives cannot change the relative order of the others. Alternative-set reversal appears when the scale used to score an alternative depends on the other alternatives, as in sum normalization, max normalization, min–max normalization, and pairwise comparison among alternatives.

### Mechanism 1: Sum (Distributive) Normalization and Cloned Alternatives

Suppose three sites A, B, C are scored on three equally weighted criteria (weight 1/3 each) using raw scores:

| Site | Criterion 1 | Criterion 2 | Criterion 3 |
| --- | --- | --- | --- |
| A | 1 | 9 | 8 |
| B | 9 | 1 | 9 |
| C | 8 | 9 | 1 |

This structure is the classic example reported by Belton and Gear (1983) in a critique of the distributive form of AHP. With sum normalization, each score is divided by its column total (18, 19, 18), and the weighted sum gives:

| Case | A | B | C | B′ (clone) | Result |
| --- | --- | --- | --- | --- | --- |
| Original set | 0.3246 | 0.3509 | 0.3246 |  | B first |
| After adding clone B′ | 0.2611 | 0.2389 | 0.2611 | 0.2389 | B and its clone last |

Adding a copy of B, which contains no new information, moves B from first place to last place. The cause is that the column totals change from (18, 19, 18) to (27, 20, 27). After normalization, the effective weight applied to a raw score on criterion $k$ is $w_k / T_k$ with $T_k$ the column total. The relative influence of criterion 2 against criterion 1 rises from $(1/19)/(1/18) \approx 0.95$ to $(1/20)/(1/27) = 1.35$, an increase of about 43%. Criterion 2 is where B scores poorly, so B falls.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-label="Rank reversal from adding a clone (svg_diagram)">
<title>Rank Reversal from Adding a Clone (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Rank Reversal from Adding a Clone (svg_diagram)</text>
<text x="175" y="76" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Sites A, B, C: B ranks first</text>
<text x="494" y="76" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Add clone B′: B ranks last</text>
<line x1="60" y1="300" x2="290" y2="300" stroke="#e5e7eb" />
<line x1="60" y1="240" x2="290" y2="240" stroke="#e5e7eb" />
<line x1="60" y1="180" x2="290" y2="180" stroke="#e5e7eb" />
<line x1="60" y1="120" x2="290" y2="120" stroke="#e5e7eb" />
<line x1="360" y1="300" x2="680" y2="300" stroke="#e5e7eb" />
<line x1="360" y1="240" x2="680" y2="240" stroke="#e5e7eb" />
<line x1="360" y1="180" x2="680" y2="180" stroke="#e5e7eb" />
<line x1="360" y1="120" x2="680" y2="120" stroke="#e5e7eb" />
<line x1="60" y1="360" x2="290" y2="360" stroke="#111827" stroke-width="1.5" />
<line x1="60" y1="110" x2="60" y2="360" stroke="#111827" stroke-width="1.5" />
<line x1="360" y1="360" x2="680" y2="360" stroke="#111827" stroke-width="1.5" />
<line x1="360" y1="110" x2="360" y2="360" stroke="#111827" stroke-width="1.5" />
<text x="54" y="364" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0</text>
<text x="54" y="304" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0.1</text>
<text x="54" y="244" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0.2</text>
<text x="54" y="184" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0.3</text>
<text x="54" y="124" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0.4</text>
<text x="354" y="364" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0</text>
<text x="354" y="304" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0.1</text>
<text x="354" y="244" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0.2</text>
<text x="354" y="184" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0.3</text>
<text x="354" y="124" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0.4</text>
<rect x="80" y="165.2" width="44" height="194.8" fill="#2563eb" />
<rect x="140" y="149.5" width="44" height="210.5" fill="#d97706" />
<rect x="200" y="165.2" width="44" height="194.8" fill="#059669" />
<text x="102" y="159" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">0.325</text>
<text x="162" y="143" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">0.351</text>
<text x="222" y="159" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">0.325</text>
<text x="102" y="378" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">A</text>
<text x="162" y="378" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">B</text>
<text x="222" y="378" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">C</text>
<rect x="380" y="203.3" width="44" height="156.7" fill="#2563eb" />
<rect x="440" y="216.7" width="44" height="143.3" fill="#d97706" />
<rect x="500" y="216.7" width="44" height="143.3" fill="#d97706" fill-opacity="0.55" stroke="#d97706" stroke-dasharray="4,2" />
<rect x="560" y="203.3" width="44" height="156.7" fill="#059669" />
<text x="402" y="197" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">0.261</text>
<text x="462" y="211" font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#111827">0.239</text>
<text x="522" y="211" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">0.239</text>
<text x="582" y="197" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">0.261</text>
<text x="402" y="378" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">A</text>
<text x="462" y="378" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">B</text>
<text x="522" y="378" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">B′</text>
<text x="582" y="378" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">C</text>
<text x="380" y="408" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">Sum-normalized (distributive) scores, equal criterion weights of 1/3</text>
<text x="380" y="426" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">B′ is an exact copy of B and adds no new information</text>
</svg>

### Mechanism 2: Max (Ideal) Normalization and New Extreme Values

If each score is divided by the column maximum instead (the "ideal" form), the clone has no effect, because the column maxima are unchanged. The scores stay at A = 0.667, B = 0.704, C = 0.667 in both cases, and B stays first.

However, ideal normalization is still set-dependent. Add a new site D with raw scores (18, 1, 1). D scores worst overall, yet its criterion 1 value of 18 doubles the column maximum from 9 to 18:

| Case | A | B | C | D | Order |
| --- | --- | --- | --- | --- | --- |
| A, B, C | 0.667 | 0.704 | 0.667 |  | B > A = C |
| A, B, C plus D | 0.648 | 0.537 | 0.519 | 0.407 | A > B > C > D |

D finishes last, but its presence moves A ahead of B. The new maximum compresses everyone's normalized score on criterion 1, which is where B is strong, so criterion 1's effective weight drops.

### Mechanism 3: Range-Induced Reversal and Range-Consistent Weights

**Example**

Two criteria are both "lower is better": annual cost (M USD) and delivery time (days). Min-max normalization maps the best value to 1 and the worst to 0 within the current set.

| Site | Annual cost (M USD) | Delivery time (days) |
| --- | --- | --- |
| X | 10 | 6 |
| Y | 14 | 3 |
| Z | 20 | 1 |

The weights are elicited when only X and Y are under consideration: cost 0.55 and time 0.45. Their ranges at that time are 4 M USD and 3 days.

| Set | X | Y | Z | Order |
| --- | --- | --- | --- | --- |
| {X, Y} | 0.550 | 0.450 |  | X > Y |
| {X, Y, Z}, same weights | 0.550 | 0.600 | 0.450 | Y > X > Z |

Adding Z stretches the cost range to 10 M USD and the time range to 5 days, and Y overtakes X. Z is last and plays no direct role, but the old weights now refer to different ranges, so they no longer express the same trade-offs.

**Fix: keep the trade-off rates, not the weights, constant.** The preference-based quantities are the per-unit rates $\lambda_{cost} = 0.55/4 = 0.1375$ per M USD and $\lambda_{time} = 0.45/3 = 0.15$ per day. When the ranges change to $R'_k$, the weights should be rescaled:

$$w'_k = \frac{w_k\,R'_k/R_k}{\sum_m w_m\,R'_m/R_m}$$

For the extended set this gives weights of about 0.647 (cost) and 0.353 (time), and the scores become X = 0.647, Y = 0.600, Z = 0.353. The order X > Y > Z is now the same as the order under the raw-unit linear model, and it does not depend on which alternatives are present.

### Susceptibility of Common Methods

| Method | Alternative-set reversal possible? | Main cause |
| --- | --- | --- |
| Weighted sum with fixed, absolute value functions | No | Each score depends only on the alternative's own performance |
| Weighted sum with sum normalization | Yes | Column totals depend on the set |
| Weighted sum with max (ideal) normalization | Yes, when the maximum changes | Column maximum depends on the set |
| Weighted sum with min-max normalization | Yes, when the best or worst value changes | Range depends on the set |
| AHP, distributive mode (relative measurement) | Yes, including clone reversals | Priorities of alternatives are normalized to sum to one |
| AHP, ideal mode | Reduced, but possible when the top alternative changes | Normalization by the best alternative |
| AHP, absolute measurement (ratings against fixed standards) | No | Alternatives are scored against fixed intensities |
| TOPSIS | Yes | Normalization and ideal solutions depend on the set |
| PROMETHEE II, ELECTRE family | Yes, in some configurations | Net flows or ranking procedures depend on all alternatives |
| Entropy, CRITIC, standard-deviation weights | Yes | Weights depend on the data |

The treatment of AHP rank reversal has long been debated. Critics regard clone and irrelevant-alternative reversals as defects of the distributive normalization, whereas AHP proponents argue that some reversals are legitimate when alternatives genuinely interact or when the added alternative changes relative importance. Variants proposed to address reversal include ideal-mode synthesis, multiplicative AHP, and absolute measurement.

### Weight Sensitivity: Critical Weights and Stochastic Analysis

**Critical (switching) weight.** For two alternatives $i$ and $j$, the weight of criterion $k$ at which they tie, with the other weights rescaled proportionally, is found as follows. Let $c = 1/(1 - w_k)$ and let $R_j = S_j - w_k s_{jk}$ be the contribution of the other criteria. The tie weight is:

$$w_k^{*} = \frac{c\,(R_j - R_i)}{(s_{ik} - s_{jk}) + c\,(R_j - R_i)}$$

If $w_k^{*}$ lies outside $[0,1]$, the order cannot change by varying that weight alone.

In the worked scenario with AHP weights, S2 leads S3 narrowly (71.82 versus 71.41). They tie when the Cost weight falls from 0.467 to about 0.453, a decrease of only about 3% in relative terms, or when the Transport weight rises from 0.277 to about 0.305, an increase of about 10%. The recommendation between S2 and S3 is therefore fragile.

**Stochastic weight analysis (SMAA-style).** Instead of one weight vector, sample many from a distribution of plausible weights and record how often each alternative reaches each rank. The **rank acceptability index** is the share of sampled weight vectors for which an alternative takes a given rank. Sampling uniformly from the weight simplex (a Dirichlet distribution with all parameters equal to 1) expresses "no weight information." Sorting each sample in descending order imposes only the ordinal information Cost ≥ Transport ≥ Labor ≥ Resilience.

| Weight information | P(S1 first) | P(S2 first) | P(S3 first) | P(S4 first) |
| --- | --- | --- | --- | --- |
| None (uniform over simplex) | 7.1% | 1.5% | 64.8% | 26.7% |
| Ordinal only (Cost ≥ Transport ≥ Labor ≥ Resilience) | 48.5% | 16.0% | 32.7% | 2.7% |

Knowing only the importance order shifts the most likely winner from S3 to S1, and S1 wins in fewer than half of the samples. No site is a clear winner without more precise weights.

### Remedies and Practices for Stable Rankings

1. **Use set-independent value functions.** Define scoring scales from requirements or fixed anchor values (for example, "cost at budget limit = 0, cost at target = 100") before candidates are examined.
2. **Fix and document the ranges when eliciting weights.** Weights are only meaningful relative to a stated range. Swing weighting makes this explicit.
3. **Elicit trade-off rates when ranges may change.** If a new alternative extends a range, rescale weights using the range-consistent formula, or use raw-unit linear value models.
4. **Prefer absolute measurement.** Rating alternatives against fixed intensity scales, in AHP or any other model, avoids alternative-set reversal.
5. **Run a clone test.** Duplicate each alternative in turn and confirm that the order of the original alternatives is unchanged. If it is not, the scoring or normalization method is vulnerable.
6. **Run add and remove tests.** Remove the lowest-ranked alternative and add dominated alternatives to test for irrelevant-alternative effects.
7. **Remove dominated alternatives early** and freeze the candidate set before final scoring.
8. **Triangulate elicitation methods.** Compare results from two or more methods (for example, swing weights and AHP) and reconcile discrepancies with the decision maker.
9. **Report robustness.** Present critical weights, rank acceptability indices, and the range of weights over which the recommendation holds.
10. **Be cautious with objective weights.** If entropy or dispersion weights are used, state that they change whenever the set changes and test the sensitivity of the ranking to that dependency.

### Python Implementation

```python
import numpy as np

# ---------- Rank-based weights (rank 1 = most important) ----------
def rank_sum(m):
    k = np.arange(1, m + 1)
    return 2 * (m + 1 - k) / (m * (m + 1))

def rank_reciprocal(m):
    k = np.arange(1, m + 1)
    return (1 / k) / np.sum(1 / k)

def roc(m):
    return np.array([sum(1 / i for i in range(k, m + 1)) / m for k in range(1, m + 1)])

# ---------- AHP priority vector and consistency ratio ----------
RI = {3: 0.58, 4: 0.90, 5: 1.12, 6: 1.24, 7: 1.32, 8: 1.41, 9: 1.45, 10: 1.49}

def ahp_weights(A):
    A = np.array(A, float)
    n = len(A)
    vals, vecs = np.linalg.eig(A)
    i = np.argmax(vals.real)
    w = np.abs(vecs[:, i].real)
    w /= w.sum()
    ci = (vals[i].real - n) / (n - 1)
    return w, vals[i].real, ci, ci / RI[n]

A = [[1, 2, 3, 4], [1/2, 1, 2, 3], [1/3, 1/2, 1, 2], [1/4, 1/3, 1/2, 1]]
w_ahp, lam, ci, cr = ahp_weights(A)
print(f"AHP weights = {np.round(w_ahp, 4)}  lambda_max = {lam:.4f}  CI = {ci:.4f}  CR = {cr:.4f}")

# ---------- Site scores (0-100, higher is better, fixed absolute scales) ----------
SITES = ["S1", "S2", "S3", "S4"]
CRITERIA = ["Cost", "Transport", "Labor", "Resilience"]
S = np.array([[90, 60, 50, 40],
              [70, 80, 70, 60],
              [55, 90, 85, 75],
              [80, 50, 60, 90]], float)

weights = {
    "Equal": np.full(4, 0.25),
    "Rank sum": rank_sum(4),
    "Rank reciprocal": rank_reciprocal(4),
    "ROC": roc(4),
    "Swing (100,70,40,30)": np.array([100, 70, 40, 30]) / 240,
    "AHP": w_ahp,
}
print("\nWeights and weighted scores by elicitation method:")
for name, w in weights.items():
    sc = S @ w
    order = " > ".join(SITES[i] for i in np.argsort(-sc))
    print(f"  {name:22s} w={np.round(w, 3)}  scores={np.round(sc, 2)}  order: {order}")

# ---------- Alternative-set rank reversal with sum (distributive) and max (ideal) normalization ----------
X = np.array([[1, 9, 8], [9, 1, 9], [8, 9, 1]], float)   # sites A, B, C on 3 equally weighted criteria
distributive = lambda M: (M / M.sum(0)).mean(1)
ideal = lambda M: (M / M.max(0)).mean(1)
X_copy = np.vstack([X, X[1]])               # add a clone of B
X_d = np.vstack([X, [18, 1, 1]])            # add a new site D that scores last
print("\nSum-normalized:  A,B,C            =", np.round(distributive(X), 4))
print("Sum-normalized:  A,B,C + clone B  =", np.round(distributive(X_copy), 4))
print("Max-normalized:  A,B,C            =", np.round(ideal(X), 4))
print("Max-normalized:  A,B,C + clone B  =", np.round(ideal(X_copy), 4))
print("Max-normalized:  A,B,C + site D   =", np.round(ideal(X_d), 4))

# ---------- Range-induced reversal and range-consistent weights ----------
raw = {"X": (10, 6), "Y": (14, 3), "Z": (20, 1)}   # (annual cost M USD, delivery days), lower is better

def minmax_scores(names, w):
    cost = [raw[n][0] for n in names]; days = [raw[n][1] for n in names]
    out = {}
    for n in names:
        c, d = raw[n]
        out[n] = w[0] * (max(cost) - c) / (max(cost) - min(cost)) + w[1] * (max(days) - d) / (max(days) - min(days))
    return {n: round(float(v), 4) for n, v in out.items()}

w0 = (0.55, 0.45)
print("\nMin-max, weights 0.55/0.45, {X,Y}   :", minmax_scores(["X", "Y"], w0))
print("Min-max, weights 0.55/0.45, {X,Y,Z} :", minmax_scores(["X", "Y", "Z"], w0))
lam_c, lam_d = 0.55 / (14 - 10), 0.45 / (6 - 3)          # per-unit trade-off rates from original ranges
adj = np.array([lam_c * (20 - 10), lam_d * (6 - 1)])      # rescale by the new ranges
adj /= adj.sum()
print("Range-consistent weights for {X,Y,Z}:", np.round(adj, 4))
print("Min-max, adjusted weights, {X,Y,Z}  :", minmax_scores(["X", "Y", "Z"], tuple(adj)))

# ---------- Critical (switching) weight ----------
def critical_weight(w, S, i, j, k):
    """Weight of criterion k at which sites i and j tie, other weights rescaled proportionally."""
    c = 1 / (1 - w[k])
    Ri, Rj = S[i] @ w - w[k] * S[i, k], S[j] @ w - w[k] * S[j, k]
    return c * (Rj - Ri) / ((S[i, k] - S[j, k]) + c * (Rj - Ri))

print(f"\nBase AHP weight of Cost = {w_ahp[0]:.4f}; S2 vs S3 tie at Cost weight = "
      f"{critical_weight(w_ahp, S, 1, 2, 0):.4f}")
print(f"Base AHP weight of Transport = {w_ahp[1]:.4f}; S2 vs S3 tie at Transport weight = "
      f"{critical_weight(w_ahp, S, 1, 2, 1):.4f}")

# ---------- Stochastic weight analysis (SMAA-style rank acceptability) ----------
rng = np.random.default_rng(42)
N = 100_000
W_all = rng.dirichlet(np.ones(4), size=N)                     # uniform over the weight simplex
W_ord = -np.sort(-W_all, axis=1)                              # enforce Cost >= Transport >= Labor >= Resilience
for label, Wm in (("No weight information", W_all), ("Ordinal weights only", W_ord)):
    ranks = np.argsort(np.argsort(-(Wm @ S.T), axis=1), axis=1)   # 0 = best
    share = [(ranks[:, j] == 0).mean() for j in range(4)]
    print(f"{label:22s} P(rank 1): " + "  ".join(f"{s}={p:.1%}" for s, p in zip(SITES, share)))
```

**Output**

```text
AHP weights = [0.4673 0.2772 0.1601 0.0954]  lambda_max = 4.0310  CI = 0.0103  CR = 0.0115

Weights and weighted scores by elicitation method:
  Equal                  w=[0.25 0.25 0.25 0.25]  scores=[60.   70.   76.25 70.  ]  order: S3 > S2 > S4 > S1
  Rank sum               w=[0.4 0.3 0.2 0.1]  scores=[68.  72.  73.5 68. ]  order: S3 > S2 > S1 > S4
  Rank reciprocal        w=[0.48 0.24 0.16 0.12]  scores=[70.4 71.2 70.6 70.8]  order: S2 > S4 > S3 > S1
  ROC                    w=[0.521 0.271 0.146 0.062]  scores=[72.92 72.08 70.1  69.58]  order: S1 > S2 > S3 > S4
  Swing (100,70,40,30)   w=[0.417 0.292 0.167 0.125]  scores=[68.33 71.67 72.71 69.17]  order: S3 > S2 > S4 > S1
  AHP                    w=[0.467 0.277 0.16  0.095]  scores=[70.51 71.82 71.41 69.44]  order: S2 > S3 > S1 > S4

Sum-normalized:  A,B,C            = [0.3246 0.3509 0.3246]
Sum-normalized:  A,B,C + clone B  = [0.2611 0.2389 0.2611 0.2389]
Max-normalized:  A,B,C            = [0.6667 0.7037 0.6667]
Max-normalized:  A,B,C + clone B  = [0.6667 0.7037 0.6667 0.7037]
Max-normalized:  A,B,C + site D   = [0.6481 0.537  0.5185 0.4074]

Min-max, weights 0.55/0.45, {X,Y}   : {'X': 0.55, 'Y': 0.45}
Min-max, weights 0.55/0.45, {X,Y,Z} : {'X': 0.55, 'Y': 0.6, 'Z': 0.45}
Range-consistent weights for {X,Y,Z}: [0.6471 0.3529]
Min-max, adjusted weights, {X,Y,Z}  : {'X': 0.6471, 'Y': 0.6, 'Z': 0.3529}

Base AHP weight of Cost = 0.4673; S2 vs S3 tie at Cost weight = 0.4525
Base AHP weight of Transport = 0.2772; S2 vs S3 tie at Transport weight = 0.3053
No weight information  P(rank 1): S1=7.1%  S2=1.5%  S3=64.8%  S4=26.7%
Ordinal weights only   P(rank 1): S1=48.5%  S2=16.0%  S3=32.7%  S4=2.7%
```

Under rank-sum weights, S1 and S4 tie at 68.0, and the printed order reflects index order. The sampled percentages depend on the random seed and on the NumPy version's random stream, so they may differ slightly in other environments.

### Common Pitfalls

1. **Eliciting "importance" without ranges.** The resulting weights have no stable meaning and will not survive a change in the candidate set.
2. **Treating rank-based formulas as measurements.** Rank sum, reciprocal, and ROC give different weights from the same ranking.
3. **Ignoring consistency checks** in pairwise methods, or reading a passing $CR$ as proof that the judgments are correct.
4. **Using set-dependent normalization with a changing set.** Re-scoring after adding or removing candidates can silently change effective weights.
5. **Late addition of alternatives** without re-checking ranges and weights.
6. **Relying on objective weights as substitutes for preferences.**
7. **Presenting a single ranking** without critical weights or rank acceptability evidence.
8. **Attribute-splitting.** Splitting one criterion into many sub-criteria can inflate its total weight.
9. **Strategic weighting.** Choosing weights after seeing the alternative scores risks tailoring the result to a preferred site.
10. **Confusing legitimate sensitivity with rank reversal.** A change of order when weights change is expected, and a change of order when an irrelevant alternative is added is the problem.

### Practical Guidelines

- Fix the criteria, ranges, and value functions before scoring any candidate, and record them.
- Use swing weighting or a range-aware pairwise procedure for the primary weights, and a second method for cross-checking.
- Elicit individual stakeholders' weights separately, then aggregate and report the dispersion of views.
- Examine the implied trade-offs with the decision maker.
- Apply clone, add, and remove tests whenever a normalization or relative-measurement method is used.
- Report the margin of the recommendation: score gaps, critical weights, and rank acceptability indices.
- When the top alternatives are close under plausible weights, treat them as a short list and break the tie with cost, risk, and qualitative factors.

**Key Points**

- A weight is a trade-off rate tied to a scoring range, and it is not an abstract measure of importance.
- Different elicitation methods, including methods that use the same rank order, can produce different weights and different winning sites.
- Swing weighting and range-aware procedures reduce range insensitivity, and consistency checks and cross-method comparison improve quality.
- Rank reversal due to weight changes is expected and informative. Rank reversal due to adding, removing, or cloning alternatives signals a set-dependent scoring or normalization method.
- Sum, max, and min-max normalization, distributive AHP, TOPSIS, and objective weights are all susceptible to alternative-set reversal, whereas scoring with fixed absolute value functions is not.
- Keeping per-unit trade-off rates constant (and rescaling weights when ranges change) removes range-induced reversal.
- Sensitivity tools such as critical weights and stochastic rank acceptability analysis show how robust a recommendation is.

**Conclusion**

Weight elicitation and rank reversal are two views of the same issue: whether the numbers that express preferences are meaningful and stable. Weights that are tied to explicit ranges, scored on fixed scales, cross-checked across methods, and tested with clone, add, and remove checks yield rankings that stakeholders can trust. When results remain sensitive, the right response is to present the sensitivity openly and to use cost, risk, and qualitative judgment to choose among the leading sites.

**Related Topics**

- Analytic Hierarchy Process: pairwise scales, eigenvector method, and consistency ratio
- Best-Worst Method and other low-burden pairwise techniques
- Multi-attribute value theory and value function construction
- Swing weighting and SMARTER procedures
- Group decision aggregation: Delphi, geometric-mean aggregation, and voting rules
- Objective weighting: entropy, CRITIC, and standard-deviation methods
- Normalization techniques and their sensitivity (sum, max, min-max, vector)
- TOPSIS, PROMETHEE, and ELECTRE methods and their ranking behavior
- Stochastic Multicriteria Acceptability Analysis (SMAA) and rank acceptability indices
- One-way and multi-way sensitivity analysis of weighted scoring models
- Dominance screening and knockout criteria
- Behavioral biases in preference elicitation