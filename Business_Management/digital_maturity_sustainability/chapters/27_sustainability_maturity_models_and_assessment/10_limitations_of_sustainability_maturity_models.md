## Limitations of Sustainability Maturity Models


### Introduction and Scope

A **sustainability maturity model** is a staged framework, usually with four to six ordinal levels, that describes how an organization's sustainability-related capabilities and practices progress from ad hoc and reactive to systematic, integrated, and optimizing. Most descend from the Capability Maturity Model (CMM), which the Software Engineering Institute developed in the early 1990s for software process improvement, and they share its structure: a set of dimensions (such as strategy, governance, operations, data, and supply chain), a set of levels, and descriptors that say what each level looks like for each dimension.

These models are popular because they are simple, communicable to executives, and useful for starting a conversation about gaps. The same simplicity creates risk. Sustainability is multi-dimensional, context-dependent, and measured against external biophysical limits, while a maturity model measures an organization's internal process sophistication on an ordinal scale. This reference catalogs the conceptual, methodological, sustainability-specific, and practical limitations of such models, shows how they distort results with a worked example, and describes how to mitigate them.

**Key Points**

- A maturity level describes **process capability**, not **environmental or social outcomes**. A high-maturity organization can still have large or growing impacts.
- Ordinal levels do not support the arithmetic (averaging, weighting) that most assessment tools apply to them, so aggregate scores can be unstable and can reverse rankings.
- Most models assume a linear, universally desirable progression. Real organizations may skip levels, regress, or rationally stay at a lower level for their context.
- Assessments are subjective, prone to self-assessment bias, and rarely validated empirically.
- Once a maturity score becomes a target (for tenders, ratings, or incentives), it is vulnerable to gaming and "maturity washing".
- Maturity models are best used as **diagnostic and conversation tools** combined with outcome metrics, not as stand-alone measures of sustainability.

---

### Taxonomy of Limitations

| Category | Core problem | Typical symptom |
| --- | --- | --- |
| Conceptual | Models equate process sophistication with sustainability | High score, poor or worsening outcomes |
| Theoretical | Level definitions lack an empirical or causal basis | Arbitrary level boundaries; no evidence that level $n+1$ outperforms level $n$ |
| Methodological | Ordinal data treated as interval data; arbitrary weights; low rater agreement | Rankings change when weights or assessors change |
| Sustainability-specific | Trade-offs, planetary limits, value-chain scope, double materiality, and rebound effects are poorly captured | Strong "governance" score masks weak environmental performance |
| Contextual | One-size-fits-all descriptors ignore sector, size, geography, and regulation | Small firms or high-impact sectors mis-scored |
| Practical | Cost, assessment fatigue, ceremonial use, inconsistent versions | Assessments produced for reporting rather than for improvement |
| Behavioral | Goodhart-type effects and social-desirability bias | Score inflation; "teaching to the model" |

```mermaid
flowchart TD
    L["Limitations of sustainability maturity models"] --> C["Conceptual"]
    L --> M["Methodological"]
    L --> S["Sustainability-specific"]
    L --> P["Practical and behavioral"]
    C --> C1["Process is not outcome"]
    C --> C2["Linear staircase assumption"]
    C --> C3["One-size-fits-all descriptors"]
    M --> M1["Ordinal data treated as interval"]
    M --> M2["Arbitrary weights and aggregation"]
    M --> M3["Low inter-rater reliability"]
    M --> M4["Weak empirical validation"]
    S --> S1["Trade-offs and compensability"]
    S --> S2["Planetary limits and absolute targets"]
    S --> S3["Value-chain and double materiality scope"]
    S --> S4["Digital rebound effects"]
    P --> P1["Cost and assessment fatigue"]
    P --> P2["Gaming and maturity washing"]
    P --> P3["Static snapshots in dynamic regulation"]
```

---

### Conceptual Limitations

#### Process Maturity Is Not Environmental Performance

A maturity model assesses whether an organization has defined, controlled, measured, and optimized its processes. It does not assess whether the resulting emissions, resource use, or social impacts are low or compatible with science-based limits.

(svg_diagram) The following quadrant shows how maturity and outcome performance can diverge.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 540" width="760" height="540" role="img">
<title>Maturity Level versus Outcome Performance (svg_diagram)</title>
<rect x="0" y="0" width="760" height="540" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">Maturity Level versus Outcome Performance (svg_diagram)</text>
<rect x="100" y="60" width="300" height="190" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<rect x="400" y="60" width="300" height="190" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<rect x="100" y="250" width="300" height="190" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<rect x="400" y="250" width="300" height="190" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="250" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Outcome-strong, informal</text>
<text x="250" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Good results from context or luck</text>
<text x="250" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Fragile: depends on individuals</text>
<text x="550" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Mature and performing</text>
<text x="550" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Systematic process and strong outcomes</text>
<text x="550" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Target state</text>
<text x="250" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Immature and lagging</text>
<text x="250" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Ad hoc process, weak outcomes</text>
<text x="250" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Clear need for foundations</text>
<text x="550" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Mature but weak outcomes</text>
<text x="550" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Process-rich, impact-heavy</text>
<text x="550" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Maturity washing risk</text>
<line x1="100" y1="440" x2="700" y2="440" stroke="#374151" stroke-width="2" />
<text x="400" y="470" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Process maturity level (low to high)</text>
<line x1="100" y1="440" x2="100" y2="60" stroke="#374151" stroke-width="2" />
<text x="40" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827" transform="rotate(-90 40 250)">Outcome performance (low to high)</text>
</svg>

**Example** (illustrative, not empirical data)

| Organization | Maturity level (1-5) | Absolute emissions trend | Interpretation |
| --- | --- | --- | --- |
| Firm X (large logistics operator) | 4 | +5% per year driven by volume growth | Excellent processes, but absolute impact is rising |
| Firm Y (small manufacturer) | 2 | -6% per year from a simple fuel switch | Low formal maturity, but a real reduction |

A model that ranks Firm X above Firm Y is measuring management sophistication, not environmental benefit. Using the score as a proxy for sustainability performance is a category error.

#### The Linear Staircase Assumption

Most models imply that every organization should climb level by level and that higher is always better. This is questionable for several reasons:

- Organizations can achieve high performance on one dimension (e.g., energy efficiency through a single process redesign) while remaining low on others, so a single overall level hides a jagged capability profile.
- Levels can be skipped. Organizations that adopt a mature platform (e.g., a managed carbon accounting service) can leapfrog intermediate practices.
- Regression is possible after mergers, leadership change, or crises, and most models do not represent it.
- The highest level may not be economically or strategically rational for every organization. A micro-enterprise may be appropriately served by Level 3 practices.

Pöppelbuß and Röglinger (2011) argue that a useful maturity model should be explicit about its intended use (descriptive, prescriptive, or comparative) and should provide guidance on improvement paths, not only a ranking. Many sustainability models provide descriptive levels without justified improvement paths.

#### One-Size-Fits-All Descriptors

Contingency theory holds that appropriate management practices depend on context. Generic level descriptors seldom adjust for:

| Contextual factor | Why it matters |
| --- | --- |
| Sector | A cement producer and a software firm have very different material issues and abatement options |
| Organization size | Formal documentation expected at higher levels may be disproportionate for small organizations |
| Regulatory environment | Compliance-driven practices may look "mature" simply because regulation forces them |
| Geography and grid mix | The same electricity-saving action has different emissions benefits in different grids |
| Business model | Asset-light versus asset-heavy firms have different Scope 1, 2, and 3 profiles |

#### Normative Bias

Models embed assumptions about what "mature" sustainability looks like (formal policy, reporting, certification, dedicated roles). These assumptions can favor large, well-resourced organizations in particular regulatory cultures and may undervalue informal, community-based, or Indigenous stewardship practices. [Inference] This bias likely varies by model and is rarely tested.

---

### Theoretical and Validation Limitations

| Limitation | Explanation |
| --- | --- |
| Weak theoretical grounding | Many models are practitioner-created, with level descriptors drawn from experience or consultant frameworks rather than tested theory |
| Limited empirical validation | Few models test whether higher levels actually correlate with better outcomes, financial performance, or resilience |
| Opaque development | Development methods (literature review, Delphi, case study) are often undocumented, so scholars cannot reproduce or critique the level boundaries |
| Model proliferation | Many competing models exist with different dimensions and level definitions, so scores are not comparable across models |
| Inherited assumptions | Models derived from software process maturity may not transfer to sustainability, where outcomes are not fully determined by process control |

Becker, Knackstedt, and Pöppelbuß (2009) and Mettler (2011) are commonly cited sources for design-science-based maturity model development procedures, and Wendler (2012) is a commonly cited systematic mapping of maturity model research. Their general finding is that rigor in model development and evaluation is uneven across the field. [Unverified] Readers should confirm bibliographic details and the specific conclusions of each source before citing them.

**Key test for any model:** Is there published evidence that organizations at level $n+1$ achieve better results than those at level $n$, controlling for size and sector? If not, the levels are conventions, not findings.

---

### Methodological Limitations

#### Ordinal Scales Treated as Interval Scales

Maturity levels are **ordinal**: Level 4 is higher than Level 3, but the interval between 1 and 2 is not equal to the interval between 4 and 5. In practice, moving from ad hoc to documented practice may be far cheaper than moving from managed to optimizing. Standard measurement theory (Stevens, 1946) holds that the mean is not a meaningful statistic for purely ordinal data, yet most assessment tools compute weighted averages.

Consequences:

- An overall score of 3.4 has no precise meaning.
- Equal increments in score do not represent equal increments in capability or effort.
- Statistical tests that assume interval data are not strictly valid.

Safer statistics for ordinal maturity data are the median, mode, minimum, and the full dimension profile.

#### Aggregation, Weights, and Compensability

Most models combine dimension scores $s_k$ using weights $w_k$:

$$M = \sum_{k} w_k s_k, \quad \sum_{k} w_k = 1$$

This weighted arithmetic mean is **fully compensatory**: a high score on one dimension can offset a low score on another at a fixed exchange rate. That matches the "weak sustainability" assumption (different forms of capital are substitutable) and conflicts with "strong sustainability" views in which some environmental thresholds cannot be offset by strength elsewhere.

Alternatives include the weighted geometric mean, which penalizes imbalance:

$$M_g = \prod_{k} s_k^{\,w_k}$$

and the weakest-link (non-compensatory) view:

$$M_{min} = \min_k s_k$$

None of these is objectively correct. The choice is a value judgment that should be documented and tested.

Weights are themselves subjective. They are commonly set by expert opinion, the Analytic Hierarchy Process, or equal weighting by default. Different weights can change rankings (see the worked example below).

**Ranking sensitivity.** For two organizations A and B, the difference in weighted score is:

$$\Delta = \sum_{k} w_k \left( s_{A,k} - s_{B,k} \right)$$

The ranking flips wherever $\Delta = 0$. Whenever the two organizations' dimension profiles cross (A is better on some dimensions, B on others), there exists a weight vector that reverses the ranking.

#### Assessor Subjectivity and Reliability

Level descriptors are qualitative (e.g., "systematic", "integrated", "proactive"), so different assessors can interpret the same evidence differently. Inter-rater agreement can be quantified with Cohen's kappa for two raters:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

where $p_o$ is observed agreement and $p_e$ is the agreement expected by chance. For more than two raters or missing data, Fleiss' kappa or Krippendorff's alpha are common alternatives. Interpretation thresholds for kappa are conventions (commonly cited bands treat values around 0.6-0.8 as "substantial"), not universal rules.

Sources of rater variance include ambiguous descriptors, differing evidence access, assessor background (consultant, auditor, internal staff), and anchoring on prior assessments.

#### Self-Assessment Bias

Many assessments are completed by the organization's own staff. Known biases include:

| Bias | Effect |
| --- | --- |
| Social desirability | Respondents overstate practices that are viewed as good |
| Knowledge gaps | Respondents cannot rate practices in parts of the organization they do not see |
| Dunning-Kruger-type effects | Less experienced assessors may overestimate capability [Inference: effect size varies by context] |
| Incentive effects | Scores tied to funding, tenders, or bonuses are inflated |
| Single-informant bias | Senior respondents see policy; operational staff see practice |

Mitigations include evidence-based scoring, multi-informant designs, and independent verification.

#### Level Boundary Granularity and Ceiling Effects

- Coarse levels hide meaningful differences within a level and make small improvements invisible (low sensitivity to change).
- Fine levels produce spurious precision and lower rater agreement.
- If descriptors for upper levels are broad, many organizations cluster at middle levels (central tendency), reducing discriminating power.
- Organizations at the top level have no further guidance, which can imply that the journey is finished.

#### Static Snapshot Problem

A maturity assessment captures one moment. It does not capture the rate of change, volatility, or resilience, and it quickly becomes outdated when regulations, standards, or technology shift. A one-time assessment tells little about whether practices will persist.

---

### Sustainability-Specific Limitations

#### Multi-Dimensionality and Trade-Offs

Sustainability spans environmental, social, and governance dimensions, with trade-offs between them (e.g., low-carbon technology with problematic mineral sourcing) and within them (e.g., carbon versus water versus biodiversity). Single-index maturity scores hide these trade-offs. A model that blends them can reward progress on an easily measured dimension while masking deterioration on another.

#### Relative Progress versus Absolute Limits

Maturity levels measure relative progression along an internal scale. Sustainability science frames impacts relative to absolute limits, such as planetary boundaries (Rockström et al., 2009; Steffen et al., 2015) or science-based emissions pathways. An organization can be "Level 5" in process terms and still operate outside a Paris-aligned trajectory. Models rarely connect level definitions to quantitative, science-based thresholds.

#### Boundary and Value-Chain Scope

Many material impacts sit outside the organization's operational boundary. For many sectors, Scope 3 emissions (upstream and downstream value chain) are the largest share of the footprint, but they are the hardest to measure and control. Models that assess only internal operations can give high scores while ignoring the largest impacts. Questions of supplier engagement, product use phase, and end-of-life are often treated superficially.

#### Materiality and Stakeholder Perspective

Sustainability reporting frameworks increasingly distinguish **financial materiality** (how sustainability issues affect the organization) from **impact materiality** (how the organization affects people and the environment). Combined, this is called double materiality, as used in the EU Corporate Sustainability Reporting Directive and its standards. Generic maturity models seldom adapt dimensions to a materiality assessment, so they may score the organization on topics that are not material to it, or omit topics that are.

#### Regulatory and Standards Volatility

Disclosure rules, taxonomies, and expectations change rapidly across jurisdictions. A level descriptor that was advanced practice at publication can become baseline compliance, a phenomenon of "level drift". Models need versioning and scheduled review, which many do not have.

#### Digital Maturity and Rebound Effects

When sustainability maturity is assessed alongside digital maturity, additional problems arise:

| Issue | Description |
| --- | --- |
| Digital maturity measured as adoption | Higher digital maturity scores often reward more technology deployment, which can increase energy use, embodied hardware emissions, and e-waste |
| Rebound effects | Efficiency gains from digitalization can be offset by increased consumption (the rebound effect, related to the Jevons paradox) |
| Omitted footprint | Many digital maturity models do not include the environmental footprint of the digital estate itself (data centers, networks, devices, cloud workloads) |
| Enablement claims | Claims that digital tools "enable" sustainability are often unquantified; net effects depend on system boundaries and behavior |
| Separate model silos | Digital maturity and sustainability maturity are frequently assessed with separate instruments, so synergies and conflicts between them go unseen |

[Inference] Joint ("twin transition") assessment frameworks are an emerging area with limited validation, so scores from them should be treated as exploratory.

---

### Practical and Behavioral Limitations

#### Goodhart's Law and Maturity Washing

Goodhart's law (commonly paraphrased: when a measure becomes a target, it ceases to be a good measure) applies directly to maturity scores. When scores are used for procurement qualification, ratings, funding, or executive incentives, organizations are motivated to improve the *score* rather than the underlying performance. Typical patterns:

- Creating documents and committees that satisfy descriptors without changing operations.
- Selecting favorable boundaries or sample sites.
- Choosing an assessor or model that gives a higher result.
- Reporting level attainment without evidence of outcomes.

This is analogous to greenwashing and can be called **maturity washing**.

#### Cost, Effort, and Assessment Fatigue

| Cost driver | Effect |
| --- | --- |
| Data collection and evidence gathering | Substantial for multi-site organizations |
| Repeated assessments with different models | Staff fatigue and inconsistent results |
| Consultant dependence | High cost; results depend on consultant interpretation |
| Opportunity cost | Time spent on assessment rather than on improvement actions |

#### Comparability and Benchmarking

Comparisons between organizations require identical model versions, scoring procedures, evidence standards, and assessor calibration. In practice, results are rarely comparable across models, assessors, years, or sectors, yet league tables and benchmarks are common. Benchmark populations are often self-selected, which biases comparisons.

#### Ceremonial Use

Maturity assessments can become periodic reporting exercises detached from decision-making. Symptoms include scores not appearing in management review, no linked action plan, and no resourcing decisions based on identified gaps.

#### Data Availability and Quality

Higher-level descriptors typically presuppose accurate, timely, auditable data. Where data governance is weak, the assessment itself is based on unreliable evidence, and organizations may be penalized for lacking data they could not feasibly collect (for example, supplier-level emissions).

---

### Worked Example: Ranking Instability

Two organizations are scored on four dimensions using a 1-5 scale.

| Dimension | Org A | Org B | Difference (A - B) |
| --- | --- | --- | --- |
| Strategy | 4 | 3 | +1 |
| Operations | 4 | 3 | +1 |
| Data | 2 | 3 | -1 |
| Supply Chain | 2 | 3 | -1 |

Three weighting schemes are tested:

| Scheme | $w_{Strategy}$ | $w_{Operations}$ | $w_{Data}$ | $w_{Supply}$ |
| --- | --- | --- | --- | --- |
| Equal | 0.25 | 0.25 | 0.25 | 0.25 |
| Strategy/operations-heavy | 0.40 | 0.30 | 0.20 | 0.10 |
| Data/supply-chain-heavy | 0.10 | 0.20 | 0.30 | 0.40 |

Because the weights sum to 1 and the differences are $+1, +1, -1, -1$, the score difference simplifies to:

$$\Delta = (w_1 + w_2) - (w_3 + w_4) = 2(w_1 + w_2) - 1$$

Org A leads under the arithmetic mean only when $w_1 + w_2 > 0.5$. The ranking is therefore decided entirely by the weighting choice, not by the organizations' capabilities.

**Example**

```python
from math import prod

dimensions = ["Strategy", "Operations", "Data", "Supply Chain"]
scores = {"Org A": [4, 4, 2, 2], "Org B": [3, 3, 3, 3]}
schemes = {
    "Equal weights": [0.25, 0.25, 0.25, 0.25],
    "Strategy/operations-heavy": [0.40, 0.30, 0.20, 0.10],
    "Data/supply-chain-heavy": [0.10, 0.20, 0.30, 0.40],
}


def weighted_mean(s, w):
    return sum(si * wi for si, wi in zip(s, w))


def geometric_mean(s, w):
    return prod(si ** wi for si, wi in zip(s, w))


def leader(a, b, tol=1e-9):
    if abs(a - b) < tol:
        return "Tie"
    return "Org A" if a > b else "Org B"


print("Arithmetic mean (fully compensatory)")
for name, w in schemes.items():
    a = weighted_mean(scores["Org A"], w)
    b = weighted_mean(scores["Org B"], w)
    print(f"  {name}: A={a:.2f}, B={b:.2f} -> {leader(a, b)}")

print("Geometric mean (penalizes imbalance)")
for name, w in schemes.items():
    a = geometric_mean(scores["Org A"], w)
    b = geometric_mean(scores["Org B"], w)
    print(f"  {name}: A={a:.2f}, B={b:.2f} -> {leader(a, b)}")

print("Minimum (weakest link)")
a, b = min(scores["Org A"]), min(scores["Org B"])
print(f"  A={a}, B={b} -> {leader(a, b)}")

print("Org A leads under the arithmetic mean only if w_strategy + w_operations > 0.50")

# Inter-rater reliability: two assessors agree on 14 of 20 organizations
p_o = 14 / 20
p_e = 0.30  # assumed chance agreement
kappa = (p_o - p_e) / (1 - p_e)
print(f"Cohen's kappa = {kappa:.2f}")
```

**Output**

```text
Arithmetic mean (fully compensatory)
  Equal weights: A=3.00, B=3.00 -> Tie
  Strategy/operations-heavy: A=3.40, B=3.00 -> Org A
  Data/supply-chain-heavy: A=2.60, B=3.00 -> Org B
Geometric mean (penalizes imbalance)
  Equal weights: A=2.83, B=3.00 -> Org B
  Strategy/operations-heavy: A=3.25, B=3.00 -> Org A
  Data/supply-chain-heavy: A=2.46, B=3.00 -> Org B
Minimum (weakest link)
  A=2, B=3 -> Org B
Org A leads under the arithmetic mean only if w_strategy + w_operations > 0.50
Cohen's kappa = 0.57
```

**Interpretation:** The same underlying evidence produces a tie, a win for A, or a win for B depending on weights and aggregation rule. The geometric mean reduces the advantage of an unbalanced profile but does not eliminate the sensitivity. The weakest-link view favors the balanced organization. A kappa of 0.57 would indicate only moderate agreement between assessors, which means assessor choice adds another source of variation. Reporting the dimension profile and the sensitivity analysis is more honest than reporting a single score. The weights and agreement values here are illustrative, and real results vary with model design and data.

---

### Mitigation Strategies

| Limitation | Mitigation |
| --- | --- |
| Process mistaken for outcome | Pair every maturity assessment with outcome KPIs (absolute emissions, intensity, resource use, incident rates) and report both side by side |
| Linear staircase assumption | Present capability **profiles** (radar or heatmap) rather than a single level; allow target levels to differ by dimension and context |
| One-size-fits-all descriptors | Tailor dimensions to the materiality assessment and sector; provide size-adjusted descriptors |
| Ordinal arithmetic | Report medians, minima, and profiles; avoid over-interpreting decimals |
| Arbitrary weights | Document weight derivation (e.g., AHP, Delphi); run sensitivity analysis across plausible weight ranges |
| Compensability | Use minimum thresholds ("gates") for critical dimensions, or non-compensatory aggregation |
| Subjectivity | Use evidence-anchored rubrics, multiple assessors, calibration sessions, and report inter-rater agreement |
| Self-assessment bias | Require documentary evidence; add independent or external verification for high-stakes uses |
| Static snapshot | Reassess at defined intervals; track trend and rate of change; version the model |
| Absolute limits | Link upper levels to science-based targets and absolute reduction pathways |
| Value-chain blind spots | Include value-chain dimensions with explicit scoring for data coverage and supplier engagement |
| Rebound effects | Include the footprint of digital assets and net-effect evidence in digital-sustainability dimensions |
| Gaming | Do not tie incentives solely to scores; rotate assessors; audit samples of evidence |
| Cost and fatigue | Use a lightweight screening version first and deeper assessment only where gaps are material |
| Validation gap | Test the model against outcomes over time; publish development method and revisions |

#### Design Principles for Useful Models

Following Pöppelbuß and Röglinger (2011) in spirit [Inference: paraphrased, not verbatim], a useful model should:

1. State its **purpose of use**: descriptive (diagnosis), prescriptive (improvement roadmap), or comparative (benchmarking).
2. Define dimensions, levels, and assessment procedures transparently and reproducibly.
3. Provide guidance for applying results, including improvement measures per gap.
4. Specify applicability conditions (sector, size, context).
5. Be maintained and versioned.

#### Critical Appraisal Checklist

Before adopting a maturity model, ask:

- What is the stated purpose, and does my use case match it?
- How was it developed, and is the method documented?
- Is there evidence that higher levels correspond to better outcomes?
- Are dimensions aligned with my material issues, including value chain?
- How are scores aggregated, and has sensitivity to weights been tested?
- What evidence is required to justify a level?
- How is rater agreement assessed?
- Is there a link to absolute, science-based targets?
- Does it account for the footprint of digital technology?
- How is it updated as regulations and practices change?

---

### When to Use and When Not to Use Maturity Models

| Appropriate uses | Inappropriate or risky uses |
| --- | --- |
| Starting an internal gap conversation | Sole basis for claims of environmental performance |
| Structuring a capability-building roadmap | Ranking organizations or suppliers on a single score |
| Tracking progress of a program over time with a consistent method | Linking executive pay or tender eligibility to unverified self-scores |
| Prompting teams to consider overlooked dimensions | Substituting for emissions inventories, audits, or impact assessment |
| Communicating a simplified picture to non-specialists, with caveats | Cross-sector benchmarking with unvalidated descriptors |

```mermaid
flowchart TD
    A["Need to assess sustainability capability"] --> B{"Purpose?"}
    B -->|"Diagnose gaps and start dialogue"| C["Use maturity model as a conversation tool"]
    B -->|"Prove environmental performance"| D["Use outcome metrics, inventories, audits"]
    B -->|"Rank or benchmark organizations"| E["Require validated model, calibrated assessors, verified evidence"]
    C --> F["Report profile, not just a single score"]
    F --> G["Run weight and aggregation sensitivity analysis"]
    G --> H["Pair with outcome KPIs and science-based targets"]
    E --> H
    D --> H
    H --> I["Define actions and reassess on a schedule"]
```

---

### Conclusion

Sustainability maturity models are useful structured diagnostics, but their limitations are substantial and well documented. They measure process sophistication rather than environmental or social outcomes, assume a linear and universal progression, rely on ordinal levels that are routinely averaged as if they were interval data, depend on subjective and often self-reported judgments, and are only weakly validated. In sustainability contexts, they additionally struggle with trade-offs, planetary limits, value-chain scope, double materiality, regulatory change, and the rebound effects of digitalization. When scores become targets, they invite gaming. The responsible approach is to treat a maturity assessment as one input among several: report capability profiles instead of single numbers, document weighting and aggregation choices with sensitivity analysis, require evidence and calibrate assessors, and always pair maturity results with outcome indicators tied to absolute, science-based targets.

---

### Related Topics

- Design science methods for building maturity models (Delphi studies, case validation)
- Capability profiles, radar charts, and gap analysis visualization
- Multi-criteria decision analysis (AHP, TOPSIS) and non-compensatory aggregation
- Measurement theory: ordinal, interval, and ratio scales
- Inter-rater reliability statistics (Cohen's kappa, Fleiss' kappa, Krippendorff's alpha)
- Planetary boundaries and science-based targets
- Double materiality assessment and sustainability reporting standards
- Scope 3 emissions measurement and supplier engagement
- Greenwashing detection and assurance of sustainability information
- Rebound effects and net-impact assessment of digital technologies
- Twin transition (digital and green) assessment frameworks
- Environmental performance indicators and outcome-based KPIs
- Environmental management systems and continual improvement cycles
- Benchmarking methodology and comparability of sustainability scores