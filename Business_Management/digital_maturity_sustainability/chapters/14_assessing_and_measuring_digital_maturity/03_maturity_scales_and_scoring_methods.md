## Maturity Scales and Scoring Methods


A **maturity scale** is an ordered set of levels that describes progressively more capable, repeatable, and well-managed practice within a capability area. A **scoring method** is the set of rules that converts evidence into a level or numeric value for each indicator, dimension, and the organization as a whole. In a **digital maturity assessment (DMA)**, these two elements determine whether results are consistent, comparable across units and over time, and defensible to decision-makers. In a sustainability context, they also determine whether the durability, footprint, and continuity of digital capabilities are represented honestly or hidden behind an average.

Scales and scoring are design choices, not natural facts. Two assessments of the same organization can produce different numbers solely because of how levels are defined, how scores are aggregated, and how evidence is treated. For that reason, the scale definition, aggregation rules, and uncertainty treatment should be fixed and documented before fieldwork.

---

### Core Concepts

| Term | Definition |
| --- | --- |
| **Maturity level** | A named stage on the scale describing a degree of capability (for example, Level 3 "Defined"). |
| **Level descriptor** | The narrative statement of what practice looks like at a level. |
| **Behavioral anchor** | An observable characteristic attached to a level descriptor, used to reduce subjective judgment. |
| **Staged model** | A model where an organization (or scope) is rated at one overall level, and higher levels require satisfying all lower-level requirements. |
| **Continuous model** | A model where each capability or dimension is rated independently, producing a profile. |
| **Indicator score** | The score assigned to a single observable indicator. |
| **Dimension score** | The aggregated score for a capability dimension. |
| **Composite (overall) score** | The aggregated score across dimensions. |
| **Weight** | A factor expressing the relative importance of an indicator or dimension in aggregation. |
| **Target level** | The desired level for a dimension, derived from strategy. |
| **Gap** | Target level minus current level. |
| **Ordinal scale** | A scale where order matters but distances between levels are not guaranteed to be equal. |
| **Interval scale** | A scale where equal numeric differences represent equal differences in the measured attribute. |
| **Evidence cap** | A rule that limits the final score to the highest level supported by evidence. |
| **Calibration** | Aligning assessors' interpretation of levels so that equal evidence receives equal scores. |

**Key Points**

- A scale defines *what the levels mean*. A scoring method defines *how evidence becomes a level or number*. Both must be specified.
- Maturity levels are ordinal by nature. Arithmetic on them (averages, weighted sums) is common and useful, but it is a convenience whose limits should be understood.
- Higher maturity is not automatically better. The right level is the one that fits the organization's strategy, risk, and resources.

---

### Properties of a Good Maturity Scale

| Property | Meaning | Test |
| --- | --- | --- |
| **Ordered** | Each level represents more capability than the one below | Can assessors agree that Level 4 is stronger than Level 3? |
| **Distinct** | Levels do not overlap | Does a given piece of evidence clearly belong to one level? |
| **Observable** | Descriptors refer to things that can be seen, counted, or verified | Can an assessor point to evidence for each descriptor? |
| **Cumulative (where intended)** | Higher levels build on lower ones | Does Level 3 assume Level 2 practices are present? |
| **Context-appropriate** | Language and expectations fit the sector and size | Would a small local organization be forced to meet enterprise-scale expectations? |
| **Balanced** | Levels are reasonably evenly spaced in difficulty | Is the jump from Level 1 to 2 similar to the jump from 4 to 5? |
| **Stable** | The definition does not change between cycles | Can results from different cycles be compared? |
| **Understandable** | Descriptors are plain enough for respondents | Do pretest participants interpret levels as intended? |

---

### Common Scale Structures

#### Number of Levels

| Levels | Typical use | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **3** | Rapid screening, small organizations | Simple, easy to score | Coarse, insensitive to change |
| **4** | Forces a decision (no midpoint) | Avoids central tendency | Can feel artificial |
| **5** | Most common in maturity models | Familiar, enough granularity | Level 3 can become a default "safe" choice |
| **6 or more** | Specialized or research use | Fine discrimination | Harder to define distinct anchors, lower inter-rater agreement |

Five levels are widely used, but the number should follow the ability to write distinct, observable anchors, not convention. [Inference: more levels do not guarantee more accuracy, since assessors may not be able to discriminate reliably between adjacent levels.]

#### A Generic Five-Level Scale

| Level | Name | Description | Characteristic evidence |
| --- | --- | --- | --- |
| **1** | Initial | Practice is ad hoc, informal, dependent on individuals | No documentation; outcomes vary by person |
| **2** | Developing | Some practices exist but are inconsistent or local | Partial documents; uneven application |
| **3** | Defined | Standard practices are documented and applied across the scope | Approved procedures; training; consistent records |
| **4** | Managed | Practice is measured, monitored, and controlled with data | Metrics, regular review, corrective action |
| **5** | Optimized | Continuous improvement, innovation, and adaptation are embedded | Improvement cycles, automation, proactive adaptation |

An optional **Level 0 ("Non-existent" or "Absent")** is sometimes added to distinguish a complete absence of a capability from an ad hoc one. This distinction is useful when a capability may legitimately not exist yet.

```mermaid
flowchart LR
    L1["1 Initial<br/>Ad hoc"] --> L2["2 Developing<br/>Inconsistent"]
    L2 --> L3["3 Defined<br/>Standardized"]
    L3 --> L4["4 Managed<br/>Measured"]
    L4 --> L5["5 Optimized<br/>Improving"]
```

#### Sustainability-Aware Scale Anchors

When a dimension concerns the sustainability of digital capability, level descriptors should reflect both footprint and continuity.

| Level | Footprint and resource use | Continuity and resilience |
| --- | --- | --- |
| **1** | Energy and hardware use not tracked | Dependence on individuals and single vendors; no exit or continuity plan |
| **2** | Partial, informal tracking for some assets | Basic backups; plans exist for some systems only |
| **3** | Footprint measured for major systems using a documented method | Documented continuity and exit plans for critical systems |
| **4** | Footprint monitored against targets, with corrective action | Plans tested regularly; funding and skills succession reviewed |
| **5** | Footprint reduction integrated into procurement and design; results published | Continuity and funding durability managed proactively over a multi-year horizon |

---

### Staged vs Continuous Representations

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" role="img" aria-label="Staged vs Continuous Representation (svg_diagram)">
<title>Staged vs Continuous Representation (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#1f2937">Staged vs Continuous Representation (svg_diagram)</text>

<text x="195" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#1d4ed8`">Staged: one overall level</text>

<rect x="95" y="260" width="200" height="40" fill="`#dbeafe`" stroke="`#1d4ed8`" />

<text x="195" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1f2937`">Level 1</text>

<rect x="115" y="215" width="160" height="40" fill="`#bfdbfe`" stroke="`#1d4ed8`" />

<text x="195" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1f2937`">Level 2</text>

<rect x="135" y="170" width="120" height="40" fill="`#93c5fd`" stroke="`#1d4ed8`" />

<text x="195" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1f2937`">Level 3</text>

<rect x="155" y="125" width="80" height="40" fill="`#60a5fa`" stroke="`#1d4ed8`" />

<text x="195" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1f2937`">Level 4</text>

<rect x="175" y="80" width="40" height="40" fill="`#3b82f6`" stroke="`#1d4ed8`" />

<text x="195" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#ffffff`">L5</text>

<text x="195" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">Higher stage requires all lower stages</text>

<text x="585" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#15803d`">Continuous: profile per dimension</text>

<line x1="450" y1="300" x2="730" y2="300" stroke="`#374151`" stroke-width="1.5" />

<rect x="470" y="180" width="36" height="120" fill="`#86efac`" stroke="`#15803d`" />

<rect x="520" y="120" width="36" height="180" fill="`#4ade80`" stroke="`#15803d`" />

<rect x="570" y="230" width="36" height="70" fill="`#bbf7d0`" stroke="`#15803d`" />

<rect x="620" y="150" width="36" height="150" fill="`#86efac`" stroke="`#15803d`" />

<rect x="670" y="260" width="36" height="40" fill="`#dcfce7`" stroke="`#15803d`" />

<text x="488" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#374151`">Strat</text>

<text x="538" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#374151`">Svc</text>

<text x="588" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#374151`">Data</text>

<text x="638" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#374151`">Tech</text>

<text x="688" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#374151`">Sust</text>

<text x="585" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">Each dimension scored independently</text>

</svg>

| Aspect | Staged | Continuous |
| --- | --- | --- |
| **Output** | Single overall level | Profile of levels per dimension |
| **Logic** | All requirements of a level must be met before advancing | Each dimension advances independently |
| **Strength** | Simple communication; clear progression path | Reveals uneven strengths and weaknesses; supports targeted investment |
| **Weakness** | Hides variation; one weak area can hold back the overall rating | More results to interpret; no single headline number |
| **Best for** | Certification-like or compliance contexts | Digital strategy, prioritization, and roadmap planning |

Digital maturity assessments for strategy and investment decisions usually favor **continuous** representations, since organizations are typically uneven across dimensions. A headline composite may still be reported alongside the profile for communication, provided the profile is not suppressed.

---

### Levels of Scoring: Indicator, Dimension, Composite

Scoring is performed at three levels, each with its own rules.

```mermaid
flowchart TD
    A[Evidence items] --> B[Indicator scores]
    B --> C[Sub-dimension scores]
    C --> D[Dimension scores]
    D --> E[Composite organizational score]
    D --> F[Maturity profile]
    E --> G[Reporting]
    F --> G
```

| Level | Input | Typical rule | Notes |
| --- | --- | --- | --- |
| **Indicator** | Evidence from surveys, interviews, workshops, and documents | Rubric match plus evidence rule | Most important step; errors propagate upward |
| **Sub-dimension** | Indicator scores | Mean, median, minimum, or weighted mean | Rule should be explicit |
| **Dimension** | Sub-dimension scores | Weighted mean or rule-based | Weights fixed in advance |
| **Composite** | Dimension scores | Weighted mean, or profile only | Composite hides variation; always show profile |

---

### Scoring Methods at the Indicator Level

#### 1. Rubric-Based Level Assignment

An assessor reads the rubric descriptors and assigns the level whose descriptor best matches the evidence.

| Strengths | Weaknesses |
| --- | --- |
| Transparent and anchored in behavior | Requires well-written rubrics |
| Works with qualitative evidence | Assessor judgment varies without calibration |

**Best-fit vs. full-satisfaction rule**

| Rule | Description | Effect |
| --- | --- | --- |
| **Best fit** | Choose the level whose descriptor most closely matches overall evidence | More flexible; more subjective |
| **Full satisfaction** | Level is awarded only if all criteria for that level (and below) are met | Conservative; harder to score high |
| **Threshold satisfaction** | Level awarded when a stated proportion (for example, most) of criteria are met | Balanced; requires a defined threshold |

#### 2. Checklist and Criteria Counting

Each level has a list of criteria. The score is derived from how many are satisfied.

$$\text{Criteria satisfaction}_{L} = \frac{\text{criteria met at level } L}{\text{criteria defined at level } L}$$

A level is *achieved* if this ratio meets or exceeds a threshold $\tau$ (for example, $\tau = 0.8$) and all lower levels are achieved. The threshold is a design choice and should be documented.

```python
def achieved_level(criteria_by_level, tau=0.8):
    """
    criteria_by_level: dict {level: list of booleans (criterion met?)}
    Returns the highest level where this and all lower levels meet tau.
    """
    achieved = 0
    for level in sorted(criteria_by_level):
        met = criteria_by_level[level]
        ratio = sum(met) / len(met)
        if ratio >= tau:
            achieved = level
        else:
            break  # cumulative rule: stop at first unmet level
    return achieved

records_lifecycle = {
    1: [True, True],
    2: [True, True, True, False],        # 0.75 -> below tau
    3: [True, False, False, False],
}
print(achieved_level(records_lifecycle, tau=0.75))   # 2 (0.75 meets tau)
print(achieved_level(records_lifecycle, tau=0.80))   # 1 (0.75 below tau)
```

**Output**

```text
2
1
```

The same evidence yields different levels under different thresholds, which shows why thresholds must be fixed before scoring.

#### 3. Numeric Rating from Survey Items

Survey items rated on an ordinal scale are combined into an indicator or dimension score.

$$S = \frac{1}{k}\sum_{i=1}^{k} x_i$$

where $x_i$ is the response to item $i$ and $k$ is the number of items. The mean is convenient, but with ordinal data, reporting the **distribution** (percentage at each level) alongside the mean is more informative, particularly with small samples.

#### 4. Evidence-Capped Scoring

A claimed score is limited by the strength of evidence:

$$S_i^{\text{final}} = \min\left(S_i^{\text{claimed}},\; L_i^{\text{evidenced}}\right)$$

where $L_i^{\text{evidenced}}$ is the highest level for which the evidence rules are satisfied. This counters the optimism common in self-assessment.

#### 5. Binary and Ternary Existence Scoring

For simple presence checks (for example, "Does a documented exit plan exist?"), use a **Yes / Partial / No** scale with defined meanings.

| Response | Typical numeric mapping | Definition (example) |
| --- | --- | --- |
| **Yes** | 1.0 | Exists, current, approved, and applied |
| **Partial** | 0.5 | Exists but outdated, incomplete, or not applied everywhere |
| **No** | 0.0 | Does not exist |

The numeric mapping is a convention and should be stated; 0.5 does not mean "half as mature" in a literal sense.

#### 6. Mapping Percentages to Levels

Where an indicator is a measured percentage (for example, share of record series with retention schedules), thresholds map the measurement to a level.

| Measured value | Level |
| --- | --- |
| Below 10% | 1 |
| 10% to under 40% | 2 |
| 40% to under 70% | 3 |
| 70% to under 90% | 4 |
| 90% and above | 5 |

These cut-points are illustrative. The appropriate thresholds depend on the indicator, the sector, and the risk profile, and should be agreed during design and not adjusted after seeing results.

```python
def percent_to_level(pct, cuts=(10, 40, 70, 90)):
    """Map a percentage to a 1-5 level using ascending cut-points."""
    level = 1
    for c in cuts:
        if pct >= c:
            level += 1
    return level

for p in (5, 25, 55, 80, 95):
    print(p, "->", percent_to_level(p))
```

**Output**

```text
5 -> 1
25 -> 2
55 -> 3
80 -> 4
95 -> 5
```

---

### Aggregation Methods

Aggregation is where much of the information loss and bias enters. The choice of method should reflect how the dimension is expected to behave.

| Method | Formula | Behavior | When appropriate |
| --- | --- | --- | --- |
| **Arithmetic mean** | $\bar{s} = \frac{1}{n}\sum s_i$ | Strong areas compensate for weak ones | Indicators are substitutable |
| **Weighted mean** | $M = \sum w_i s_i$, $\sum w_i = 1$ | Reflects relative importance | Importance differs and can be justified |
| **Median** | Middle value | Resists outliers | Small samples, skewed data |
| **Minimum (weakest link)** | $\min(s_i)$ | Overall level limited by the weakest indicator | Safety, security, resilience, where one failure undermines the whole |
| **Geometric mean** | $\left(\prod s_i\right)^{1/n}$ | Penalizes imbalance more than arithmetic mean | Indicators are complementary |
| **Rule-based** | e.g., "Level 3 requires all critical indicators at 3 or above" | Transparent and conservative | Compliance-style or staged models |

#### Weighted Mean

$$M = \sum_{d} w_d \, s_d, \qquad \sum_d w_d = 1,\quad w_d \ge 0$$

Weights must be set before scores are known and recorded with their rationale. Changing weights after scoring can reverse rankings and invites accusations of manipulation.

#### Compensatory vs. Non-Compensatory Aggregation

- **Compensatory** methods (arithmetic and weighted mean) allow high scores in one area to offset low scores in another.
- **Non-compensatory** methods (minimum, rule-based gates) do not.

For sustainability and resilience topics, non-compensatory logic is often more appropriate. For example, a strong energy-monitoring score should not compensate for the complete absence of a continuity plan for critical records. [Inference: the right choice is a policy judgment and depends on organizational risk tolerance.]

#### Worked Comparison of Aggregation Methods

```python
import numpy as np

scores  = np.array([4.0, 4.0, 3.0, 1.0])     # one very weak indicator
weights = np.array([0.25, 0.25, 0.25, 0.25]) # equal weights for illustration

arith   = scores.mean()
wmean   = float(np.dot(weights, scores))
median  = float(np.median(scores))
minimum = scores.min()
geo     = float(np.prod(scores) ** (1 / len(scores)))

print(f"Arithmetic mean : {arith:.2f}")
print(f"Weighted mean   : {wmean:.2f}")
print(f"Median          : {median:.2f}")
print(f"Minimum         : {minimum:.2f}")
print(f"Geometric mean  : {geo:.2f}")
```

**Output**

```text
Arithmetic mean : 3.00
Weighted mean   : 3.00
Median          : 3.50
Minimum         : 1.00
Geometric mean  : 2.63
```

The same four indicator scores yield an overall value anywhere from 1.00 to 3.50 depending on the method. The method therefore changes the message, which is why it must be chosen deliberately and disclosed.

**Key Points**

- Document the aggregation rule for every level of the hierarchy.
- Use non-compensatory rules where failure in one area would defeat the purpose of the whole (for example, backup and recovery of critical records).
- Always report the dimension profile alongside any composite.

---

### Weighting Methods

| Method | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Equal weighting** | All dimensions weighted the same | Simple, transparent | May ignore real differences in importance |
| **Expert or stakeholder judgment** | Sponsor and experts allocate weights directly | Reflects strategy | Subjective; may be influenced by politics |
| **Point allocation** | Participants distribute 100 points among dimensions | Easy to run in workshops | Participants may not discriminate carefully |
| **Pairwise comparison (AHP)** | Dimensions are compared two at a time to derive weights | Structured, checks consistency | More effort; requires training |
| **Statistical derivation** | Weights from data analysis | Data-driven | Needs large data; may not reflect strategic importance |

#### Analytic Hierarchy Process (AHP) Weights

In AHP, a pairwise comparison matrix $A$ is built where entry $a_{ij}$ expresses how much more important dimension $i$ is than $j$ (commonly on a 1 to 9 scale), with $a_{ji} = 1/a_{ij}$. The weight vector $w$ is the normalized principal eigenvector of $A$:

$$A w = \lambda_{\max} w, \qquad \sum_i w_i = 1$$

A **consistency ratio (CR)** checks whether the judgments are internally coherent:

$$CI = \frac{\lambda_{\max} - n}{n - 1}, \qquad CR = \frac{CI}{RI}$$

where $n$ is the number of dimensions and $RI$ is a published random-index value for that $n$. A common convention treats $CR < 0.10$ as acceptable, though this is a rule of thumb and not a universal requirement.

```python
import numpy as np

# Pairwise comparison matrix for 4 dimensions (illustrative judgments)
# Order: Services, Data, Technology, Sustainability
A = np.array([
    [1,   2,   3,   4],
    [1/2, 1,   2,   3],
    [1/3, 1/2, 1,   2],
    [1/4, 1/3, 1/2, 1],
], dtype=float)

eigvals, eigvecs = np.linalg.eig(A)
idx = np.argmax(eigvals.real)
lam_max = eigvals[idx].real
w = np.abs(eigvecs[:, idx].real)
w = w / w.sum()

n = A.shape[0]
CI = (lam_max - n) / (n - 1)
RI = {3: 0.58, 4: 0.90, 5: 1.12, 6: 1.24}[n]   # commonly published Saaty values
CR = CI / RI

print("Weights:", np.round(w, 3))
print(f"lambda_max={lam_max:.3f}  CI={CI:.3f}  CR={CR:.3f}")
```

Exact output values depend on floating-point behavior and library version, but the weights should rank Services highest in this illustration and CR should fall below 0.10 for these coherent judgments.

#### Weight Sensitivity

Because weights are often contested, test how stable the ranking of priorities is when weights vary.

```python
import numpy as np

rng = np.random.default_rng(7)
names  = ["Services", "Data", "Technology", "Sustainability"]
gaps   = np.array([1.5, 2.0, 1.0, 2.0])
base_w = np.array([0.35, 0.30, 0.20, 0.15])

def rank_for(w):
    return tuple(np.argsort(-(w * gaps)))   # priority index P = w * gap

base_rank = rank_for(base_w)
same = 0
trials = 2000
for _ in range(trials):
    noise = rng.normal(0, 0.03, size=4)
    w = np.clip(base_w + noise, 0.01, None)
    w = w / w.sum()
    same += (rank_for(w) == base_rank)

print("Top-priority order:", [names[i] for i in base_rank])
print(f"Order unchanged in {same/trials:.0%} of perturbed weightings")
```

A high percentage suggests the priority ranking is robust to modest disagreement about weights. A low percentage signals that the weighting decision is itself decision-critical and deserves sponsor attention. The simulated percentage depends on the random seed and the chosen noise level.

---

### Gap Analysis and Target Setting

Let $s_d$ be the current score, $T_d$ the target, and $w_d$ the weight for dimension $d$.

$$\text{Gap}_d = T_d - s_d \qquad P_d = w_d \cdot \text{Gap}_d$$

$P_d$ is a **priority index** that combines the size of the gap and the importance of the dimension. It is a decision aid and not a precise measurement.

| Principle | Explanation |
| --- | --- |
| **Targets follow strategy** | A target is a statement of need, not an ambition for its own sake |
| **Not every dimension needs Level 5** | Cost and benefit often favor Level 3 or 4 for supporting capabilities |
| **Account for dependencies** | A data dimension may need to advance before analytics-dependent services can |
| **Consider sustainability of the target** | A target that depends on skills or funding that cannot be maintained is not sustainable |
| **Phase targets** | Define intermediate targets by time horizon |

```python
dims = [
    # name, weight, current, target
    ("Strategy & Governance", 0.20, 2.0, 3.5),
    ("Citizen Services",      0.25, 2.5, 4.0),
    ("Data & Records",        0.20, 1.5, 3.5),
    ("Technology",            0.15, 2.0, 3.0),
    ("People & Culture",      0.10, 2.5, 3.5),
    ("Sustainability",        0.10, 1.0, 3.0),
]
assert abs(sum(d[1] for d in dims) - 1.0) < 1e-9

rows = [(n, w, c, t, t - c, w * (t - c)) for n, w, c, t in dims]
rows.sort(key=lambda r: r[5], reverse=True)

for n, w, c, t, g, p in rows:
    print(f"{n:<24} gap={g:.1f}  P={p:.3f}")
```

**Output**

```text
Data & Records           gap=2.0  P=0.400
Citizen Services         gap=1.5  P=0.375
Strategy & Governance    gap=1.5  P=0.300
Sustainability           gap=2.0  P=0.200
Technology               gap=1.0  P=0.150
People & Culture         gap=1.0  P=0.100
```

Sustainability has the joint-largest raw gap but ranks fourth because of its lower weight. This demonstrates that the weighting decision, not just the scoring, drives the priority order, and it is a point sponsors should confirm deliberately.

---

### Statistical Properties and Limits of Ordinal Scales

| Issue | Explanation | Practical handling |
| --- | --- | --- |
| **Ordinal nature** | The distance from Level 1 to 2 may not equal the distance from 4 to 5 | Report distributions and medians alongside means; avoid over-precise decimals |
| **False precision** | Reporting "2.847" implies accuracy the method cannot support | Round to one decimal at most, or report whole levels with ranges |
| **Central tendency** | Assessors and respondents often prefer the middle level | Use anchors, evidence rules, and calibration |
| **Level inflation** | Self-assessment tends to produce high scores | Evidence caps, independent validation |
| **Small samples** | Few respondents in a unit produce unstable averages | Suppress or flag small groups; use medians or ranges |
| **Aggregation artifacts** | Composite scores depend on the aggregation rule | Disclose the rule; show profile |
| **Non-linearity of effort** | Moving from 4 to 5 often costs far more than 1 to 2 | Consider cost per level when setting targets |

#### Expressing Uncertainty

Rather than a single point, a score can be reported with an uncertainty range, derived from the spread of independent assessor judgments or evidence strength.

$$\text{Range}_i = \left[\min_r s_{i,r},\; \max_r s_{i,r}\right]$$

where $s_{i,r}$ is the score for indicator $i$ from assessor $r$. A wide range indicates the rubric or evidence is ambiguous.

For bootstrap confidence intervals on a survey-based mean, a resampling approach can be used:

```python
import numpy as np

rng = np.random.default_rng(1)
responses = np.array([3, 4, 2, 3, 3, 4, 5, 2, 3, 4, 3, 3])  # illustrative item scores

boot_means = [rng.choice(responses, size=len(responses), replace=True).mean()
              for _ in range(5000)]
lo, hi = np.percentile(boot_means, [2.5, 97.5])
print(f"Mean={responses.mean():.2f}  95% bootstrap interval=({lo:.2f}, {hi:.2f})")
```

The interval reflects only sampling variability and assumes responses are a random sample. It does not capture bias from non-response, self-report optimism, or rubric ambiguity.

---

### Reliability and Calibration of Scoring

#### Inter-Rater Agreement

When two assessors independently score the same evidence, **Cohen's kappa** corrects raw agreement for chance:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

where $p_o$ is observed agreement and $p_e$ is expected chance agreement. For ordinal levels, **weighted kappa** gives partial credit for near-agreement. Interpretation bands vary between sources and should be treated as conventions.

```python
import numpy as np

def cohens_kappa(r1, r2, categories):
    r1, r2 = np.array(r1), np.array(r2)
    n = len(r1)
    po = np.mean(r1 == r2)
    pe = sum((np.mean(r1 == c) * np.mean(r2 == c)) for c in categories)
    return (po - pe) / (1 - pe)

assessor_a = [3, 2, 4, 3, 1, 2, 3, 4, 2, 3]
assessor_b = [3, 3, 4, 3, 1, 2, 2, 4, 2, 3]
print(f"kappa = {cohens_kappa(assessor_a, assessor_b, [1,2,3,4,5]):.2f}")
```

#### Calibration Process

| Step | Action |
| --- | --- |
| 1 | Select sample evidence cases covering a range of levels |
| 2 | Each assessor scores independently |
| 3 | Compare scores and discuss differences |
| 4 | Refine rubric wording or add examples to resolve ambiguity |
| 5 | Repeat until agreement is acceptable |
| 6 | Record the resolutions as scoring guidance |

Where scores diverge, the cause is usually an ambiguous descriptor or inconsistent evidence rules, not assessor error. Treat disagreement as information about the instrument.

---

### Comparing Across Units and Over Time

| Concern | Guidance |
| --- | --- |
| **Cross-unit comparison** | Use identical rubric, scale, evidence rules, and aggregation; calibrate assessors across units |
| **Over-time comparison** | Freeze the model and rules between cycles; document any change and re-score the prior cycle where feasible |
| **Benchmarking externally** | Only valid if the same model and scoring rules were used by the comparison dataset; otherwise present as indicative |
| **Scale revisions** | If the scale must change, run old and new in parallel for one cycle to establish a conversion basis |
| **Context differences** | Units with different mandates may legitimately have different target levels |

**Measuring change between cycles**

$$\Delta_d = s_d^{(t_2)} - s_d^{(t_1)}$$

A change of one level or less may fall within scoring noise. Before treating $\Delta_d$ as real progress, check whether it exceeds the observed inter-rater range or uncertainty interval. [Inference: no universal threshold defines a meaningful change, so an organization should set one based on its own measured scoring variability.]

---

### Visualizing Scores

| Visualization | Shows | Cautions |
| --- | --- | --- |
| **Radar (spider) chart** | Profile across dimensions | Area and shape depend on axis order; avoid for more than about 8 axes |
| **Bar chart by dimension** | Current vs target | Clear and readable |
| **Heat map** | Dimension by unit matrix | Needs a defined color scale; consider accessibility |
| **Gap chart** | Distance from target | Good for prioritization |
| **Distribution plot** | Spread of responses | Reveals disagreement hidden by means |

```python
import numpy as np
import matplotlib.pyplot as plt

labels  = ["Strategy", "Services", "Data", "Technology", "People", "Sustainability"]
current = [2.0, 2.5, 1.5, 2.0, 2.5, 1.0]
target  = [3.5, 4.0, 3.5, 3.0, 3.5, 3.0]

angles = np.linspace(0, 2 * np.pi, len(labels), endpoint=False).tolist()
angles += angles[:1]
cur = current + current[:1]
tar = target + target[:1]

fig, ax = plt.subplots(subplot_kw={"polar": True}, figsize=(6, 6))
ax.plot(angles, cur, label="Current"); ax.fill(angles, cur, alpha=0.2)
ax.plot(angles, tar, label="Target", linestyle="--")
ax.set_xticks(angles[:-1]); ax.set_xticklabels(labels)
ax.set_ylim(0, 5)
ax.legend(loc="upper right", bbox_to_anchor=(1.25, 1.1))
plt.savefig("maturity_radar.png", dpi=150, bbox_inches="tight")
```

Radar charts are popular for maturity profiles, but the apparent size of the polygon changes with the axis ordering, so pair them with a table of the underlying values.

---

### Worked Example: Scoring a Dimension End to End

**Dimension:** Data and Records, one unit, four indicators.

| Indicator | Method evidence | Claimed (survey/workshop) | Evidence-supported level | Final (cap rule) |
| --- | --- | --- | --- | --- |
| DR-01 Retention schedules | Document sighted; 2 of 7 sampled series scheduled (about 29%) | 4 | 2 | 2 |
| DR-02 Records classification | Policy approved; training records partial | 3 | 3 | 3 |
| DR-03 Backup and restore test | Logs show last test 14 months ago | 3 | 2 | 2 |
| DR-04 Metadata standard | Standard exists; applied to part of the collection | 3 | 2 | 2 |

**Step 1: indicator scores after cap rule:** 2, 3, 2, 2.

**Step 2: aggregation.** The design specifies that backup and restore is a *critical* indicator and uses a **gated mean**: the dimension score is the arithmetic mean, but cannot exceed one level above the lowest critical indicator.

$$S_{\text{dim}} = \min\left(\bar{s},\; s_{\text{critical,min}} + 1\right)$$

```python
indicator_scores = {"DR-01": 2, "DR-02": 3, "DR-03": 2, "DR-04": 2}
critical = ["DR-03"]

mean_score = sum(indicator_scores.values()) / len(indicator_scores)
crit_min   = min(indicator_scores[c] for c in critical)
dim_score  = min(mean_score, crit_min + 1)

print(f"Mean of indicators: {mean_score:.2f}")
print(f"Critical minimum  : {crit_min}")
print(f"Dimension score   : {dim_score:.2f}")
```

**Output**

```text
Mean of indicators: 2.25
Critical minimum  : 2
Dimension score   : 2.25
```

**Step 3: reporting.** Report the dimension as approximately **2.3 (Developing)**, include the indicator profile, note that two indicators were capped by evidence, and flag restore testing as the critical weakness. Because the gate was not binding here (2.25 is below 3), the gated mean equals the arithmetic mean. The gate would have become binding if a high mean had coexisted with a failed restore test.

All values are illustrative and do not represent a real assessment.

---

### Common Pitfalls and Mitigations

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Vague level descriptors | Assessors disagree widely | Behavioral anchors, calibration sessions |
| Overly many levels | Low inter-rater agreement | Reduce levels to what can be reliably distinguished |
| Level 3 default | Most scores cluster at the midpoint | Evidence rules, anchors, even-numbered scale where appropriate |
| Averaging hides critical failures | High composite despite a critical gap | Non-compensatory gates for critical indicators |
| Weights changed after scoring | Rankings appear manipulated | Fix weights and rationale in the charter |
| False precision | Scores reported to several decimals | Round, show ranges, show distributions |
| Self-assessment inflation | Scores far above evidence | Evidence caps, independent validation |
| Scale redefined between cycles | Trend results not comparable | Freeze scale; parallel-run if change is unavoidable |
| Composite only, no profile | Strengths and weaknesses concealed | Always present the dimension profile |
| Mechanical targeting of Level 5 | Resource waste on low-value capabilities | Set targets by strategic need and cost |
| Ignoring sustainability of the target | Targets depend on unaffordable skills or funding | Assess feasibility and continuity of the target state |
| Treating ordinal means as exact | Small differences over-interpreted | Check against scoring uncertainty before claiming change |

---

### Design Checklist for Scales and Scoring

- [ ] Scale type chosen (staged or continuous) with rationale
- [ ] Number of levels justified by the ability to write distinct anchors
- [ ] Level descriptors written with observable behavioral anchors
- [ ] Sustainability-specific anchors included where relevant
- [ ] Indicator-level scoring method defined (rubric, criteria count, threshold, survey mean)
- [ ] Best-fit, full-satisfaction, or threshold rule selected
- [ ] Evidence caps defined per score range
- [ ] Aggregation rule documented at each hierarchy level
- [ ] Compensatory vs. non-compensatory logic chosen deliberately
- [ ] Critical indicators and gates identified
- [ ] Weights and rationale fixed before fieldwork
- [ ] Weight sensitivity tested
- [ ] Target levels linked to strategy and feasibility
- [ ] Uncertainty ranges or intervals planned
- [ ] Calibration sessions and reliability checks scheduled
- [ ] Rules for comparison across units and cycles documented
- [ ] Reporting format shows profile, not composite alone
- [ ] Scale and scoring rules frozen and version-controlled

---

### Conclusion

Maturity scales give an assessment its vocabulary, and scoring methods give it its arithmetic. Well-designed scales have ordered, distinct, observable levels. Sound scoring pairs rubric-based judgment with evidence rules, transparent aggregation, pre-agreed weights, and honest treatment of uncertainty. Because maturity levels are ordinal, the numbers should be treated as structured judgments and not precise measurements. Non-compensatory gates protect against averaging away critical weaknesses, such as the absence of continuity planning, and weight sensitivity testing shows whether priorities are robust or contested. Calibration and frozen rules keep results comparable across units and over time. Together, these choices decide whether a maturity assessment produces a trustworthy basis for investment and sustainability decisions or merely a number that reflects the method.

**Related Topics**

- Maturity model selection and rubric customization
- Evidence rules and evidence register management
- Inter-rater reliability and calibration techniques
- Multi-criteria decision analysis (AHP, weighted scoring, sensitivity analysis)
- Gap analysis and roadmap prioritization
- Benchmarking and external comparability
- Survey psychometrics and scale validation
- Visualization and reporting of maturity results
- Target-state definition and phased maturity roadmaps
- Measuring sustainability performance of digital operations