## Limitations, Criticisms and Pitfalls of Maturity Models


### Overview

A **maturity model** describes an ordered set of levels that an organisation is expected to pass through as a capability develops, together with criteria and an assessment instrument for placing the organisation on that scale. Maturity models are popular because they are simple, communicable, and actionable. The same simplicity produces well-documented weaknesses. Critiques in the research literature and in practice fall into five groups:

1. **Conceptual:** assumptions about how organisations develop.
2. **Methodological:** how models are designed, validated, and scored.
3. **Measurement:** how reliable and truthful the resulting numbers are.
4. **Organisational and political:** how scores are used, misused, and gamed.
5. **Domain-specific:** limits that arise in particular fields such as health IT, SME digitalisation, or public-sector benchmarking.

Understanding these limits does not mean abandoning maturity models. It means using them as **structured conversation and diagnostic tools**, not as objective measures of value or quality.

**Key Points**

- Maturity measures **adoption of practices and technology**, not the value, safety, or sustainability those practices deliver.
- Most models assume a **linear, cumulative path** and a single best end state. Real organisations often skip levels, regress, or succeed with different profiles.
- **Weights, thresholds, and aggregation rules are design choices.** Small changes can move an organisation across a band boundary or reorder a ranking.
- **Self-assessment** is cheap but vulnerable to optimism, limited knowledge, and incentives to score well.
- When scores drive funding, rankings, or reputation, they invite **gaming and score-chasing**.
- Mitigation is practical: report profiles, add gating rules and evidence, test sensitivity, combine maturity with outcome measures, and keep assessments tied to decisions and follow-through.

### Where Pitfalls Arise in the Lifecycle

Pitfalls can enter at every stage, from model design to the actions taken after the assessment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="sans-serif" font-size="12">
<title>Maturity Model Pitfalls Across the Assessment Lifecycle (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Maturity Model Pitfalls Across the Assessment Lifecycle (svg_diagram)</text>
<rect x="10" y="45" width="140" height="50" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="80" y="75" text-anchor="middle" font-weight="bold">1. Design</text>
<rect x="165" y="45" width="140" height="50" rx="8" fill="#e6f6ee" stroke="#2f855a" />
<text x="235" y="75" text-anchor="middle" font-weight="bold">2. Instrument</text>
<rect x="320" y="45" width="140" height="50" rx="8" fill="#fdf3e1" stroke="#c05621" />
<text x="390" y="75" text-anchor="middle" font-weight="bold">3. Scoring</text>
<rect x="475" y="45" width="150" height="50" rx="8" fill="#f3e8fb" stroke="#6b46c1" />
<text x="550" y="75" text-anchor="middle" font-weight="bold">4. Interpretation</text>
<rect x="640" y="45" width="150" height="50" rx="8" fill="#fde8e8" stroke="#c53030" />
<text x="715" y="75" text-anchor="middle" font-weight="bold">5. Action</text>
<line x1="150" y1="70" x2="165" y2="70" stroke="#4a5568" stroke-width="2" marker-end="url(#a)" />
<line x1="305" y1="70" x2="320" y2="70" stroke="#4a5568" stroke-width="2" marker-end="url(#a)" />
<line x1="460" y1="70" x2="475" y2="70" stroke="#4a5568" stroke-width="2" marker-end="url(#a)" />
<line x1="625" y1="70" x2="640" y2="70" stroke="#4a5568" stroke-width="2" marker-end="url(#a)" />
<text x="10" y="125" font-size="11">Weak empirical basis</text>
<text x="10" y="145" font-size="11">Linear-path assumption</text>
<text x="10" y="165" font-size="11">One-size-fits-all scope</text>
<text x="10" y="185" font-size="11">Undocumented development</text>
<text x="165" y="125" font-size="11">Vague level wording</text>
<text x="165" y="145" font-size="11">Self-report bias</text>
<text x="165" y="165" font-size="11">Single respondent</text>
<text x="165" y="185" font-size="11">Respondent burden</text>
<text x="320" y="125" font-size="11">Arbitrary weights</text>
<text x="320" y="145" font-size="11">Compensatory averaging</text>
<text x="320" y="165" font-size="11">Ordinal treated as numeric</text>
<text x="320" y="185" font-size="11">Threshold cliff effects</text>
<text x="475" y="125" font-size="11">Maturity read as value</text>
<text x="475" y="145" font-size="11">False precision</text>
<text x="475" y="165" font-size="11">Ranking misuse</text>
<text x="475" y="185" font-size="11">Benchmark mismatch</text>
<text x="640" y="125" font-size="11">Score-chasing</text>
<text x="640" y="145" font-size="11">Assessment without follow-up</text>
<text x="640" y="165" font-size="11">Vendor-driven roadmaps</text>
<text x="640" y="185" font-size="11">Technology-first bias</text>
<line x1="10" y1="215" x2="790" y2="215" stroke="#a0aec0" stroke-dasharray="4 4" />
<text x="400" y="242" text-anchor="middle" fill="#4a5568">Mitigations: evidence requirements, dimension profiles, gating rules, sensitivity tests,</text>
<text x="400" y="262" text-anchor="middle" fill="#4a5568">outcome indicators, versioning, and a committed follow-up process</text>
<text x="400" y="300" text-anchor="middle" fill="#4a5568" font-size="11">Illustrative grouping, not an exhaustive taxonomy</text>
</svg>

### Conceptual Criticisms

#### The Linear, Deterministic Path Assumption

Many models present maturity as a ladder: every organisation starts at level 1 and climbs to the top. This carries three embedded assumptions.

- **Sequence universality.** Every organisation must pass through the same stages in the same order. In practice, organisations may leapfrog stages (for example, adopting cloud-native services without building an on-premises estate), or pursue capabilities in an order dictated by risk or funding.
- **Higher is better.** The top level is treated as the goal. Yet the cost of reaching or maintaining a higher level may exceed its benefit for a given organisation. A small clinic, a rural municipality, or a micro-enterprise may rationally target a mid-level profile. [Inference]
- **Terminal state.** The highest level is often described as "optimising" or "complete", which can imply that no further change is needed. Technology, regulation, and threats keep moving, so a top score is a point-in-time position and not a permanent status.

#### Maturity Is Not Value or Outcome

A model records whether capabilities and practices are present and used. It does not show that they produce better outcomes, such as safer care, faster citizen services, higher productivity, or lower emissions. Studies that try to link maturity levels to outcomes have produced mixed, context-dependent results. [Unverified: check the specific study and sector before citing a relationship.] A well-scored organisation can still deliver poor outcomes, and a low-scoring one can perform well through skilled people and sound processes.

#### Context Blindness and One-Size-Fits-All Scope

Generic models apply the same criteria to organisations of different sizes, sectors, regulatory settings, and resource levels. A criterion such as "enterprise-wide data catalogue" may be sensible for a national agency and disproportionate for a ten-person firm. Sector-specific models address this but introduce narrower benchmark populations.

#### Static Snapshot in a Dynamic Environment

A maturity assessment captures one moment. It says little about **trajectory**, **resilience**, or **ability to adapt**. Critics of staged process-maturity models have argued that heavy emphasis on defined, repeatable processes can sit awkwardly with iterative, experiment-driven ways of working. [Inference: the strength of this criticism varies by model version and how it is applied.]

#### Technology-First Bias

Many digital maturity models reward possession of technology (cloud, AI, automation) more readily than governance, skills, culture, or fit to need. Organisations can move up a scale by buying tools without changing how work is done. A technology-first reading also favours vendors who sell the tools the model rewards.

### Methodological Criticisms

#### Weak or Undocumented Development

Literature reviews of maturity models have repeatedly observed that many models do not document how levels and criteria were derived, do not report empirical validation, and proliferate without being compared against one another. [Inference: prevalence differs across domains and model families.] Without a documented design process, there is no way to judge whether a level boundary reflects a real qualitative shift or an author's preference.

#### Arbitrary Levels, Weights, and Thresholds

- **Number of levels** (4, 5, 6, or 8) is usually a convention, not a finding.
- **Level boundaries** are placed by judgement. Two organisations with very similar practices can land on opposite sides of a cut-off.
- **Weights** reflect the designers' priorities. They rarely have an empirical basis for the claim that, say, "data management" deserves 15% and "strategy" 20%.

#### Ordinal Scales Treated as Interval Scales

Answer options such as "not started / partial / defined / managed / optimised" are **ordinal**: the ordering is meaningful, but the distance between steps is not guaranteed to be equal. Averaging them, multiplying by weights, or computing percentage gains treats them as if they were interval-scaled. The resulting numbers are convenient but carry less meaning than their decimals suggest.

#### Compensatory Aggregation

**Compensatory aggregation** means a high score in one dimension can offset a low score in another. The weighted arithmetic mean

$$M = \sum_{d} w_d \, S_d, \qquad \sum_{d} w_d = 1$$

is compensatory. A firm with excellent connectivity and almost no cybersecurity capability can score the same overall as a balanced firm, even though the security gap may be the most important risk. Non-compensatory alternatives include the weighted geometric mean, which penalises imbalance:

$$M_{geo} = \prod_{d} S_d^{\,w_d}$$

and the minimum-based rule $M_{min} = \min_d S_d$, often implemented as a **gating rule** (for example, "the overall band may not exceed the weakest dimension's band by more than one step").

#### Relative Scaling in Composite Indices

Some digital indices rescale indicators to the observed range of the countries or organisations in the sample using min-max normalisation:

$$x' = \frac{x - x_{min}}{x_{max} - x_{min}}$$

Scores then depend on the peer group. An entity can rise in rank simply because others fell, or fall because a leader improved, even with no change in its own performance. The same caution applies to percentile-based benchmarks.

#### Unit-of-Analysis Mismatch

A model designed for a facility may be applied to a whole group, or a department's answers may be generalised to the organisation. Mixed units make the score hard to interpret and benchmarks invalid.

### Measurement Criticisms

#### Self-Assessment Bias

Self-assessment is cheap and scalable, but:

- **Optimism and social desirability:** respondents tend to present their organisation favourably, especially when results are visible to funders or leadership.
- **Limited knowledge:** a single respondent, often an owner or IT manager, may not know practices in other functions. Overestimation among less-informed respondents is sometimes linked to the Dunning–Kruger effect. [Inference: the magnitude in this setting is not well established.]
- **Interpretation differences:** terms such as "integrated" or "automated" mean different things to different respondents.

#### Goodhart's Law and Gaming

**Goodhart's law** says that when a measure becomes a target, it stops being a good measure. If funding, procurement eligibility, or reputation depends on a maturity score, organisations may optimise the score (by ticking items, choosing favourable wording, or adopting cosmetic practices) instead of improving capability.

#### False Precision and Measurement Error

Scores reported to one decimal place imply a level of accuracy that questionnaires rarely deliver. If a scale has reliability $r_{xx}$ and score standard deviation $\sigma_x$, the **standard error of measurement** is

$$SEM = \sigma_x \sqrt{1 - r_{xx}}$$

A respondent's true score is plausibly within about $\pm 1.96 \times SEM$ of the observed one at roughly 95% confidence under standard assumptions. When $SEM$ is comparable to the band width, classification into bands is unreliable. [Inference: actual reliability varies by instrument, and many published tools do not report it.]

#### Cliff Effects

Band boundaries create artificial discontinuities. An organisation at 59.9 and one at 60.1 are nearly identical, yet they receive different labels. Reporting confidence intervals or scores alongside labels reduces the problem.

#### Version Drift and Non-Comparability

Questions, weights, and thresholds change across model versions. Comparisons across years, or between organisations assessed under different versions, can produce artificial trends. Benchmark datasets may also lag the current instrument.

### Organisational and Political Pitfalls

| Pitfall | How it appears | Consequence |
| --- | --- | --- |
| Score-chasing | Teams optimise items that raise the score cheaply | Score rises with little real capability gain |
| Assessment without follow-through | A report is delivered, no owner or budget is assigned | Assessment fatigue and cynicism |
| Vendor conflicts of interest | The assessor or model author also sells the recommended products | Roadmaps skewed toward particular tools |
| League-table misuse | Scores used to rank organisations publicly | Defensive behaviour, gaming, demotivation of under-resourced bodies |
| Benchmark mismatch | Comparing with a peer group of different size, sector, or regulation | Misleading conclusions ("we are behind") |
| Assessment burden | Long instruments for small organisations | Low response quality and abandonment |
| Consultant dependency | Only accredited assessors can interpret or apply the model | High cost, reduced internal learning |
| Compliance theatre | Documentation created to satisfy assessors, not to guide work | Paper maturity without practice |

### Domain-Specific Limitations

- **Hospital information system stage models** (for example, a model that scores hospitals on cumulative stages from basic ancillary systems to a paperless record) reward adoption of clinical technology. A high stage does not by itself guarantee quality of care, and its cumulative design means a single missing capability can hold the stage down despite advanced capabilities elsewhere.
- **Government digital indices** (such as composite indices that rank countries on connectivity, skills, business digitalisation, and public services) rely on survey data with publication lags. National averages also hide regional and urban-rural gaps, and relative scaling ties each country's score to the peer group.
- **SME digital maturity questionnaires** depend largely on owner-managers' self-reports. Their short length helps response rates and limits depth. Reported improvement figures also depend on which organisations completed follow-up assessments. [Inference: selection effects are a general risk in programme statistics.]
- **Industry 4.0 readiness models** tend to centre on manufacturing technologies, which can undervalue service-sector and micro-enterprise realities.
- **Process maturity models** for software and IT services assume that documented, repeatable processes are the path to reliability, which critics consider less applicable when work is exploratory.

### Sustainability-Related Limitations

1. **Thin environmental coverage.** Most generic digital maturity models contain few or no indicators for energy use, hardware lifecycle, or e-waste, so an organisation can be "advanced" while its digital footprint grows.
2. **Rebound and scale effects.** Higher maturity often means more digital services, data, and compute. Without footprint indicators, environmental cost can rise even as the maturity score improves.
3. **Short-term focus.** Models reward reaching a level, not keeping it. Practices decay without funded support, training, and governance.
4. **Sustainability of the assessment practice.** Repeated assessment needs stable versions, ownership, and modest effort. Otherwise the exercise lapses after the first round.
5. **Equity.** Resource-poor organisations (small local governments, rural clinics, micro-enterprises) may score low for lack of capital, not lack of intent, and ranking them alongside well-funded peers can reinforce inequality. [Inference]

### Illustrative Example: Four Pitfalls in One Model

The Python example below uses hypothetical organisations and a simple weighted model with four bands. It illustrates compensatory averaging, gating, cliff effects, weight sensitivity, and self-assessment inflation. Scores, thresholds, and weights are illustrative, and real results depend on the model and instrument used.

```python
import random

DIMS = ["strategy", "technology", "data", "security", "skills"]
ORGS = {
    "Org X": [80, 85, 75, 20, 70],
    "Org Y": [60, 60, 60, 60, 60],
    "Org Z": [70, 55, 65, 50, 58],
}
NAMES = ["low", "developing", "established", "leading"]
CUTS = (40, 60, 75)
W_EQUAL = [0.2] * 5
W_TECH = [0.10, 0.40, 0.20, 0.10, 0.20]

def overall(scores, w):
    return round(sum(s * x for s, x in zip(scores, w)), 6)

def band(score, cuts=CUTS):
    return NAMES[sum(score >= c for c in cuts)]

def gated_band(scores, w, cuts=CUTS):
    idx = sum(overall(scores, w) >= c for c in cuts)
    cap = sum(min(scores) >= c for c in cuts) + 1
    return NAMES[min(idx, cap)]

print("1. Compensation and gating (equal weights)")
for org, s in ORGS.items():
    o = overall(s, W_EQUAL)
    print(f"  {org}: overall {o:5.1f} | band {band(o):<11} | weakest {min(s):>2} | gated band {gated_band(s, W_EQUAL)}")

print("\n2. Cliff effect at a threshold")
o = overall(ORGS["Org Y"], W_EQUAL)
print(f"  Org Y overall {o:.1f}: cut at 60 -> {band(o, (40, 60, 75))}, cut at 61 -> {band(o, (40, 61, 75))}")

print("\n3. Ranking under different weights")
for label, w in [("equal", W_EQUAL), ("tech-heavy", W_TECH)]:
    ranked = sorted(ORGS, key=lambda k: overall(ORGS[k], w), reverse=True)
    print(f"  {label:<10}: " + " > ".join(f"{k} ({overall(ORGS[k], w):.1f})" for k in ranked))

rng = random.Random(7)
wins = {k: 0 for k in ORGS}
N = 1000
for _ in range(N):
    raw = [rng.random() for _ in DIMS]
    z = sum(raw)
    w = [r / z for r in raw]
    top = max(ORGS, key=lambda k: overall(ORGS[k], w))
    wins[top] += 1
print(f"  first place across {N} random weight sets: {wins}")

print("\n4. Self-assessment inflation (+8 points per dimension, capped at 100)")
z = ORGS["Org Z"]
inflated = [min(100, x + 8) for x in z]
print(f"  Org Z honest {overall(z, W_EQUAL):.1f} -> {band(overall(z, W_EQUAL))}; inflated {overall(inflated, W_EQUAL):.1f} -> {band(overall(inflated, W_EQUAL))}")
```

**Output**



```
1. Compensation and gating (equal weights)
  Org X: overall  66.0 | band established | weakest 20 | gated band developing
  Org Y: overall  60.0 | band established | weakest 60 | gated band established
  Org Z: overall  59.6 | band developing  | weakest 50 | gated band developing

2. Cliff effect at a threshold
  Org Y overall 60.0: cut at 60 -> established, cut at 61 -> developing

3. Ranking under different weights
  equal     : Org X (66.0) > Org Y (60.0) > Org Z (59.6)
  tech-heavy: Org X (73.0) > Org Y (60.0) > Org Z (58.6)
  first place across 1000 random weight sets: {'Org X': 811, 'Org Y': 176, 'Org Z': 13}

4. Self-assessment inflation (+8 points per dimension, capped at 100)
  Org Z honest 59.6 -> developing; inflated 67.6 -> established
```

**Explanation**

- **Compensation:** Org X scores 66.0 and lands in "established" even though its weakest dimension (security) is 20. A gating rule that caps the overall band relative to the weakest dimension moves it to "developing", which better reflects its risk.
- **Cliff effect:** Org Y sits at exactly 60.0. Moving one cut-off from 60 to 61 changes its band from "established" to "developing" with no change in practice.
- **Weight sensitivity:** The ordering happens to be the same under the two fixed weightings, but across 1000 random weight sets the first place is not stable (Org X 811, Org Y 176, Org Z 13). The headline leader is also the organisation with the critical security gap, so the rank conveys little about risk.
- **Inflation:** A modest 8-point optimism uplift moves Org Z from "developing" to "established", which shows how sensitive band labels are to self-report bias.

### Mitigation Strategies

| Pitfall | Mitigation |
| --- | --- |
| Linear-path assumption | Present profiles and multiple valid pathways; allow target levels per dimension that depend on need |
| Maturity read as value | Pair maturity scores with outcome indicators (safety, service quality, cost, emissions) |
| Weak validation | Choose models with documented development; pilot any adaptation and check reliability |
| Arbitrary weights | Publish weights, test sensitivity, and consider showing results under alternative weightings |
| Compensatory masking | Use gating rules or minimum thresholds for critical dimensions such as security and safety |
| Cliff effects | Report numeric scores and uncertainty ranges alongside band labels |
| Ordinal misuse | Favour medians, distributions, and item-level views over decimal averages |
| Self-report bias | Require evidence for top answer options, use facilitated sessions, and sample several respondents |
| Gaming | Decouple scores from high-stakes funding where possible, or add verification and audit sampling |
| Version drift | Record model version with every result, and keep a change log |
| Benchmark mismatch | Compare only with peers of similar size, sector, and context |
| Assessment without follow-through | Assign owners, budgets, and review dates before the assessment starts |
| Sustainability gaps | Add footprint and lifecycle indicators, and track equity of resources across assessed bodies |

```mermaid
flowchart TD
    A["Need to assess digital maturity"] --> B{"Clear purpose and decision to inform?"}
    B -- "No" --> C["Define purpose first; consider outcome KPIs instead"]
    B -- "Yes" --> D{"Model documented and validated?"}
    D -- "No" --> E["Treat results as conversation aid only, or pilot and validate"]
    D -- "Yes" --> F["Collect evidence-backed answers from several respondents"]
    F --> G["Report dimension profile with uncertainty"]
    G --> H{"Critical dimension below minimum?"}
    H -- "Yes" --> I["Apply gating rule: cap overall band and prioritise fix"]
    H -- "No" --> J["Set target profile and roadmap"]
    I --> J
    J --> K["Assign owners and budget; link to outcome indicators"]
    K --> L["Re-assess on schedule with versioned instrument"]
    L --> G
```

### When a Maturity Model Is the Wrong Tool

A maturity model adds little, or misleads, when:

- The organisation needs to know whether a specific **outcome** is being achieved (for example, reduced waiting time); outcome KPIs or audits fit better.
- The key question is **risk** in a particular area; a risk assessment or control audit is more direct.
- The environment changes so quickly that a fixed ladder becomes outdated before the assessment is analysed; capability profiles and adaptive roadmapping may fit better.
- The results will be used for **high-stakes ranking or funding** without verification; gaming is likely.
- The organisation is very small or resource-constrained and cannot afford the assessment burden; a lightweight checklist with a few priorities may serve better.

Common alternatives and complements include outcome-based KPIs with target trajectories, balanced scorecards, risk and control frameworks, capability profiles without a single level, and roadmapping with regular reviews.

### Responsible Use Checklist

1. State the **purpose** and the decision the results will inform.
2. Check the model's **provenance**, scoring transparency, and validation evidence.
3. Require **evidence** for high self-ratings and use more than one respondent.
4. Report **profiles and uncertainty**, not only a single band.
5. Apply **gating rules** to critical dimensions.
6. Run a **sensitivity test** on weights and thresholds before publishing rankings.
7. Compare only with **appropriate peers**, and record the model version.
8. Combine maturity scores with **outcome and sustainability indicators**.
9. Commit **owners, budget, and dates** for follow-up before the assessment begins.
10. Review the model itself periodically for relevance and drift.

**Conclusion**

Maturity models are useful for structuring conversations, revealing gaps, and giving organisations a shared vocabulary for improvement. They are also simplifications. Their levels are design choices, their scores are sensitive to weights, thresholds, and respondent bias, and their numeric output says little about whether capabilities create value. The most reliable practice treats a maturity score as one input among several. It is presented as a profile with uncertainty, protected by gating rules and evidence requirements, tied to outcome and sustainability indicators, and followed by funded action.

**Related Topics**

- Maturity model design methodology and validation
- Composite index construction: normalisation, weighting, and aggregation
- Non-compensatory aggregation and gating rules
- Reliability, validity, and measurement error in assessment instruments
- Goodhart's law and measurement integrity in performance systems
- Outcome-based KPIs and target-trajectory monitoring
- Capability profiling and adaptive roadmapping
- Risk-based and control-based assessment frameworks
- Environmental footprint indicators for digital services
- Equity and proportionality in assessing resource-constrained organisations