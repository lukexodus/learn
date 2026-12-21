## Quick Wins, Pilots and Proofs of Concept


### Overview

Digital transformation roadmaps carry uncertainty about technology fit, user adoption, cost, and real benefit. **Quick wins, proofs of concept (PoCs), and pilots** are the three main tools for managing that uncertainty. They deliver early value, test feasibility cheaply, and gather evidence before large commitments are made.

- **Quick win:** a small, low-risk, fast-to-deliver improvement that produces visible value with little dependency on other work.
- **Proof of concept (PoC):** a narrow, time-boxed technical experiment that answers the question *"Can this work?"* Its output is knowledge, not a service.
- **Pilot:** a limited, real-world deployment with real users and real data that answers the question *"Does this work here, for us, and is it worth scaling?"*

In the context of **digital maturity and sustainability**, these tools serve several purposes:

- **Maturity building:** early wins build skills, trust, and sponsorship, which are prerequisites for later and larger roadmap items.
- **Risk reduction:** cheap experiments retire technical, adoption, and cost uncertainty before capital is committed.
- **Sustainability evidence:** pilots can measure energy, emissions, and resource effects in the organization's own context, instead of relying on vendor claims.
- **Sustainability of the experiment itself:** pilots that never end, or leave behind unused hardware and licenses, consume resources without return.

| Concept | Core Question | Typical Output | Users | Environment | Typical Duration |
| --- | --- | --- | --- | --- | --- |
| Quick win | Can we deliver visible value fast and safely? | Working improvement in production | Real | Production | Days to a few weeks |
| Spike | What is the answer to this specific technical question? | Short finding | None | Sandbox | Hours to days |
| Proof of concept | Is this technically feasible? | Feasibility evidence, go/no-go | Few or none | Sandbox or isolated | Roughly 2-6 weeks |
| Prototype | Does this design make sense to users? | Mock or interactive model | Few, for feedback | Non-production | Days to weeks |
| Pilot | Does this deliver value in real conditions? | Measured results, scale recommendation | Real, limited group | Production or production-like | Roughly 2-4 months |
| Minimum viable product (MVP) | What is the smallest product that delivers value and teaches us? | Usable product in the market or organization | Real | Production | Varies |
| Scale-up / rollout | How do we deploy to everyone sustainably? | Operational service | All | Production | Varies |

Durations are rules of thumb that vary by organization and domain, and terminology varies across organizations, so define the terms in your own governance documents.

**Key Points**

- A PoC proves *feasibility*, a pilot proves *value in context*, and a quick win delivers *value now*. Using the wrong tool wastes effort.
- Every experiment needs a hypothesis, success criteria set in advance, a time box, and a decision at the end.
- The most common failure is "pilot purgatory", where pilots run indefinitely without a scale-or-stop decision.
- Sustainability metrics (energy, emissions, e-waste, run cost) belong in the success criteria, not in an afterthought.

---

### Role in the Roadmap

Quick wins, PoCs, and pilots form an **evidence ladder**. Each rung requires more investment and produces stronger evidence, and a decision gate separates every rung from the next.

```mermaid
flowchart LR
    A["Idea or Roadmap Initiative"] --> B{"Low risk, low effort, low dependency?"}
    B -->|Yes| C["Quick Win"]
    B -->|No| D{"Technical feasibility uncertain?"}
    D -->|Yes| E["Proof of Concept"]
    D -->|No| F{"Value or adoption uncertain?"}
    E -->|Feasible| F
    E -->|Not feasible| X["Stop or Redesign"]
    F -->|Yes| G["Pilot"]
    F -->|No| H["Full Delivery"]
    G --> I{"Gate decision"}
    I -->|Scale| H
    I -->|Iterate| G
    I -->|Pivot| D
    I -->|Stop| X
    C --> J["Benefits Tracking and Lessons"]
    H --> J
```

**How each fits into sequencing:**

| Tool | Roadmap Position | Purpose in the Plan |
| --- | --- | --- |
| Quick wins | Early waves, interleaved with foundations | Sustain sponsorship, demonstrate value, learn the delivery environment |
| PoCs | Immediately before a commitment to an uncertain technology or architecture | Retire technical risk cheaply |
| Pilots | Between design and full rollout of a user-facing or process-changing initiative | Validate adoption, benefits, and operating model |

Treat them as **options in the financial sense**: a small spend buys the right, but not the obligation, to continue.

---

### Quick Wins

#### Characteristics of a Genuine Quick Win

| Criterion | Test |
| --- | --- |
| Fast | Deliverable within a short, fixed window (for example, 4 weeks or less) |
| Low cost | Fits within existing discretionary budget and authority |
| Low risk | Reversible, no major data or security implications |
| Independent | Does not depend on unfinished foundation work |
| Visible | Stakeholders can see or feel the result |
| Measurable | A baseline exists or can be captured quickly |
| Non-throwaway | Does not create integration debt that must be undone later |
| Owned | A named business owner will keep the improvement alive |

A "quick win" that fails the non-throwaway test, such as a manual workaround that later conflicts with the target architecture, can become a *quick loss*.

#### Where Quick Wins Come From

- **Process friction:** duplicate data entry, manual routing, avoidable approvals.
- **Existing tools under-used:** features of licensed platforms that are not enabled or adopted.
- **Policy and configuration:** device power-management settings, default printing settings, retention rules.
- **Visibility gaps:** metering and dashboards that expose waste.
- **Decommissioning:** shutting down unused servers, licenses, or accounts.
- **Standardization:** consolidating redundant tools or templates.

#### Prioritizing Quick Wins

Score candidates on value, sustainability impact, and visibility, then adjust for confidence and effort:

$$P_i = \frac{\left(w_v V_i + w_s S_i + w_h H_i\right) C_i}{E_i}, \qquad w_v + w_s + w_h = 1$$

| Symbol | Meaning |
| --- | --- |
| $V_i$ | Business or service value (1-10) |
| $S_i$ | Sustainability value (1-10) |
| $H_i$ | Visibility to stakeholders (1-10) |
| $C_i$ | Confidence the benefit will materialize (0-1) |
| $E_i$ | Effort in person-weeks |

Apply an eligibility filter before scoring (for example, effort at or below 4 person-weeks), so large initiatives cannot slip in through high value scores.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img" aria-label="Value versus effort matrix for quick win selection">
<title>Value vs. Effort Matrix for Quick Win Selection (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Value vs. Effort Matrix for Quick Win Selection (svg_diagram)</text>
<rect x="80" y="40" width="240" height="143" fill="#dcfce7" stroke="#15803d" />
<rect x="320" y="40" width="360" height="143" fill="#dbeafe" stroke="#1d4ed8" />
<rect x="80" y="183" width="240" height="117" fill="#fef9c3" stroke="#a16207" />
<rect x="320" y="183" width="360" height="117" fill="#fee2e2" stroke="#b91c1c" />

<text x="90" y="58" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#14532d`">Quick wins</text>

<text x="330" y="58" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#1e3a8a`">Major projects (roadmap items)</text>

<text x="90" y="290" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#713f12`">Fill-ins</text>

<text x="330" y="290" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#7f1d1d`">Reconsider</text>

<line x1="80" y1="300" x2="690" y2="300" stroke="#374151" stroke-width="2" />
<line x1="80" y1="300" x2="80" y2="35" stroke="#374151" stroke-width="2" />
<text x="385" y="330" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Effort (person-weeks): threshold at 4</text>
<text x="22" y="170" font-family="sans-serif" font-size="13" fill="#111827" transform="rotate(-90 22 170)">Composite value (threshold 4.5)</text>
<text x="80" y="316" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">0</text>
<text x="320" y="316" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">4</text>
<text x="680" y="316" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">10</text>
<circle cx="140" cy="178" r="6" fill="#15803d" />
<text x="104" y="198" font-family="sans-serif" font-size="11" fill="#111827">Q3 Power policy</text>
<circle cx="200" cy="162" r="6" fill="#15803d" />
<text x="188" y="148" font-family="sans-serif" font-size="11" fill="#111827">Q1 QR routing slips</text>
<circle cx="200" cy="160" r="0" fill="#15803d" />
<circle cx="215" cy="172" r="6" fill="#15803d" />
<text x="226" y="178" font-family="sans-serif" font-size="11" fill="#111827">Q2 Energy metering</text>
<circle cx="260" cy="136" r="6" fill="#15803d" />
<text x="196" y="120" font-family="sans-serif" font-size="11" fill="#111827">Q4 E-signature</text>
<circle cx="680" cy="113" r="6" fill="#1d4ed8" />
<text x="560" y="107" font-family="sans-serif" font-size="11" fill="#111827">Q5 Full ERP replacement</text>
</svg>

The marker positions in the matrix are illustrative. Q2 is nudged slightly so its label does not overlap Q1.

#### Worked Example: Scoring and Filtering

```python
WEIGHTS = {"value": 0.5, "sustainability": 0.3, "visibility": 0.2}
MAX_EFFORT_WEEKS = 4

candidates = [
    {"id": "Q1", "name": "QR tracking for paper routing slips", "value": 6, "sustainability": 3, "visibility": 7, "confidence": 0.8, "effort": 2},
    {"id": "Q2", "name": "Server-room energy metering",         "value": 4, "sustainability": 8, "visibility": 5, "confidence": 0.9, "effort": 2},
    {"id": "Q3", "name": "Desktop power-management policy",    "value": 4, "sustainability": 7, "visibility": 3, "confidence": 0.9, "effort": 1},
    {"id": "Q4", "name": "E-signature for internal memos",      "value": 7, "sustainability": 4, "visibility": 8, "confidence": 0.7, "effort": 3},
    {"id": "Q5", "name": "Full ERP replacement",                "value": 9, "sustainability": 5, "visibility": 6, "confidence": 0.4, "effort": 10},
]

def priority(c):
    weighted = sum(WEIGHTS[k] * c[k] for k in WEIGHTS)
    return weighted * c["confidence"] / c["effort"]

eligible = [c for c in candidates if c["effort"] <= MAX_EFFORT_WEEKS]
excluded = [c for c in candidates if c["effort"] > MAX_EFFORT_WEEKS]

for c in sorted(eligible, key=priority, reverse=True):
    print(f'{c["id"]} {c["name"]} score={priority(c):.2f} effort={c["effort"]}w')
print("Excluded (effort > 4w):", ", ".join(f'{c["id"]} {c["name"]}' for c in excluded))
```

**Output**

```text
Q3 Desktop power-management policy score=4.23 effort=1w
Q2 Server-room energy metering score=2.43 effort=2w
Q1 QR tracking for paper routing slips score=2.12 effort=2w
Q4 E-signature for internal memos score=1.47 effort=3w
Excluded (effort > 4w): Q5 Full ERP replacement
```

Q5 has the highest raw value but belongs on the roadmap as a major initiative, and likely deserves a PoC and pilot, not quick-win treatment. Q2 also doubles as an enabler: energy metering creates the baseline that later sustainability initiatives need.

#### Quick Win Pitfalls

| Pitfall | Consequence | Countermeasure |
| --- | --- | --- |
| Calling large work "quick" | Missed deadlines and lost credibility | Enforce an effort ceiling and eligibility filter |
| Only picking visible, cosmetic wins | Value does not last | Require a measurable KPI |
| Quick fixes that conflict with target architecture | Rework and technical debt | Architecture review for each quick win |
| No owner after delivery | Gains decay | Name a business owner before starting |
| Claiming savings without a baseline | Unprovable benefit | Capture baseline in week one |
| Using quick wins to avoid hard foundation work | Foundations postponed indefinitely | Keep a fixed ratio of quick wins to foundation items in each wave |

---

### Proofs of Concept

#### Purpose and Scope

A PoC isolates the **riskiest technical assumption** and tests it as cheaply as possible. It is deliberately incomplete: it may use sample data, skip security hardening, and ignore user experience, because those are not the questions it was designed to answer.

Good PoC questions are specific and falsifiable:

- Can the platform ingest our document formats at the required throughput?
- Can the system integrate with the existing identity provider without custom code?
- Does the optical character recognition engine reach at least a required accuracy on our scanned records?
- Can the workload run within a defined energy and cost envelope on the proposed infrastructure?

Poor PoC goals are vague ("see if the product is good") or confuse the PoC with a pilot ("let users try it").

#### PoC Design

| Element | Guidance |
| --- | --- |
| Hypothesis | A single statement that can be shown true or false |
| Success criteria | Quantitative thresholds agreed before starting |
| Scope | The minimum needed to test the hypothesis |
| Time box | Fixed, short, and enforced (rough guide of 2-6 weeks) |
| Data | Representative but safe: anonymized, synthetic, or non-sensitive |
| Environment | Isolated sandbox, with no production credentials |
| Team | A small, cross-functional group including a decision-maker |
| Exit decision | Go, no-go, or redirect, recorded in writing |
| Disposal | Environment and data are destroyed after the decision |

#### PoC Charter Template

```yaml
poc:
  id: POC-014
  title: OCR accuracy on legacy scanned records
  hypothesis: >
    The candidate OCR service can extract the key fields from our scanned
    forms at or above the required accuracy and within the processing budget.
  riskiest_assumption: Handwritten and degraded scans can be read reliably
  time_box_weeks: 4
  start: 2027-02-01
  decision_date: 2027-03-01
  success_criteria:
    - metric: field_level_accuracy
      threshold: ">= 0.95"
      sample: 500 documents drawn across document types and scan quality
    - metric: processing_seconds_per_page
      threshold: "<= 5"
    - metric: energy_kwh_per_1000_pages
      threshold: "to be recorded; compare against alternatives"
  out_of_scope: [user interface, workflow integration, production security]
  data_handling: anonymized sample, deleted after decision
  decision_makers: [sponsor, architecture-lead]
  exit_outcomes: [go, no-go, redirect]
  disposal_plan: "Sandbox destroyed and data erased within 10 working days of decision"
```

#### Comparing Options in a PoC

When several candidates are tested, use the same dataset and the same scoring method for each:

$$S_o = \sum_{k} w_k\, s_{ok}, \qquad \sum_k w_k = 1$$

| Criterion | Weight | Option A | Option B | Option C |
| --- | --- | --- | --- | --- |
| Accuracy on test set | 0.35 | 4 | 5 | 3 |
| Integration effort | 0.20 | 3 | 2 | 5 |
| Energy and cost per unit | 0.20 | 4 | 3 | 4 |
| Openness and exit options | 0.15 | 3 | 2 | 5 |
| Security and compliance fit | 0.10 | 4 | 4 | 3 |

Compute the weighted totals and check whether the ranking survives changes to the weights. Fix the criteria and weights **before** running the tests to reduce bias toward a favored vendor.

#### PoC Pitfalls

- **Scope creep into a pilot:** adding users and features until the PoC becomes an unplanned, unfunded deployment.
- **Vendor-controlled PoC:** a vendor-prepared dataset and environment can hide weaknesses that appear with your own data.
- **Happy-path testing:** include difficult cases, edge cases, and failure modes.
- **No predefined criteria:** results are then interpreted to fit a conclusion already reached.
- **Production by accident:** a PoC environment that quietly becomes production, without hardening or support.

---

### Pilots

#### Purpose

A pilot tests a **complete, small-scale version of the change** (technology, process, training, support, and governance) under real conditions. It answers three linked questions:

1. **Value:** does it deliver the expected benefit?
2. **Adoption:** will people actually use it, and how?
3. **Operability:** can we run and support it, and what will scale-up really cost?

#### Pilot Design Choices

| Design | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Parallel group | Pilot group and comparable control group run at the same time | Strong causal evidence | Needs enough comparable units |
| Phased or stepped rollout | Groups switch to the new approach at staggered times | Everyone eventually gets it, and timing provides comparison | More complex analysis |
| Before-and-after | Same group measured before and during | Simple | Confounded by seasonality, policy changes, and learning |
| Shadow mode | New system runs alongside the old one without affecting outcomes | Safe test of accuracy and load | Does not test adoption or behavior change |
| Site-based | One department or office pilots first | Practical, easy to support | Site may be unrepresentative |

Choose the **strongest design the organization can practically support**. In small organizations a rigorous control group is often impossible, so before-and-after with careful baseline capture and awareness of confounders may be the realistic option.

#### Selecting Pilot Participants

- Include a mix of enthusiasts and skeptics. A pilot with only volunteers overstates adoption and benefit.
- Choose units with typical workloads, not the easiest or the most atypical.
- Cover at least one full business cycle (for example, month-end processing or a seasonal peak) if the benefit depends on it.
- Make sure the pilot group is large enough to detect the effect (see below).

#### Defining Hypotheses and Metrics

A pilot hypothesis connects an intervention to a measurable result:

> *If* the pilot group uses digital routing instead of paper, *then* median document processing time will fall by at least 0.5 days, *without* increasing the error rate, and *with* no increase in energy per transaction above 10%.

Organize metrics into four groups:

| Group | Purpose | Example Metrics |
| --- | --- | --- |
| Primary outcome | The effect the pilot exists to prove | Median processing time, cost per transaction |
| Adoption | Whether the change is actually used | Share of eligible transactions processed digitally, active users |
| Guardrails | Detect harm | Error rate, rework, service complaints, security incidents |
| Sustainability | Environmental and run-cost effects | Energy per transaction, paper use, device energy, hardware added |

#### Sample Size for a Difference in Means

For a two-group comparison with a continuous outcome, the approximate sample size per group is:

$$n = \frac{2\,\left(z_{1-\alpha/2} + z_{1-\beta}\right)^2 \sigma^2}{\Delta^2}$$

| Symbol | Meaning |
| --- | --- |
| $\alpha$ | Significance level (commonly 0.05) |
| $1-\beta$ | Statistical power (commonly 0.8) |
| $\sigma$ | Standard deviation of the outcome |
| $\Delta$ | Smallest difference worth detecting |

This normal approximation slightly underestimates the requirement for small samples, where a $t$-based calculation applies. [Inference] For pilots with very few units (for example, a handful of offices), formal significance testing may be impractical, and effect sizes with confidence intervals plus qualitative evidence become the main decision inputs.

```python
from math import ceil
from statistics import NormalDist

def n_per_group(sigma, delta, alpha=0.05, power=0.80):
    z = NormalDist().inv_cdf
    return ceil(2 * (z(1 - alpha / 2) + z(power)) ** 2 * sigma ** 2 / delta ** 2)

SIGMA = 1.5  # days, standard deviation of processing time from baseline data
for delta in (0.5, 0.75, 1.0):
    print(f"detect {delta} days -> n per group = {n_per_group(SIGMA, delta)}")
```

**Output**

```text
detect 0.5 days -> n per group = 142
detect 0.75 days -> n per group = 63
detect 1.0 days -> n per group = 36
```

Halving the detectable difference roughly quadruples the required sample. This is why the minimum difference worth acting on should be set by business value, not convenience.

#### Biases and Threats to Validity

| Threat | Description | Mitigation |
| --- | --- | --- |
| Hawthorne effect | People perform differently because they are observed | Run long enough for novelty to fade, compare with control |
| Novelty effect | Early enthusiasm inflates usage and results | Examine trends over time, not only averages |
| Selection bias | Volunteers differ from the typical user | Mix volunteers and assigned participants |
| Confounding | Other changes coincide with the pilot | Record concurrent changes, use controls |
| Regression to the mean | Units chosen for poor performance improve anyway | Avoid picking only the worst performers |
| Pilot-only support | Pilot gets extra support that scale-up will not | Measure support effort and include it in costs |
| Measurement change | Different data collection before and during | Fix definitions and data sources in advance |
| Survivor bias | Dropouts excluded from results | Report attrition and reasons |

#### Pilot Charter Template

```yaml
pilot:
  id: PIL-007
  title: Digital document routing, records division
  hypothesis: >
    Digital routing reduces median processing time by at least 0.5 days
    without increasing errors or energy per transaction by more than 10%.
  design: phased
  groups:
    pilot: [records-division]
    comparison: [permits-division]
  duration_weeks: 12
  includes_business_cycle: month-end
  sponsor: administrator
  owner: records-division-head
  success_criteria:
    primary:
      - metric: median_processing_days
        baseline_required: true
        minimum_worthwhile_reduction: 0.25
        decision_rule: "lower bound of 95% CI for reduction >= 0.25"
    adoption:
      - metric: share_processed_digitally
        threshold: ">= 0.70"
    guardrails:
      - metric: error_rate_increase_pp
        threshold: "<= 1.0"
      - metric: energy_per_transaction_increase_pct
        threshold: "<= 10"
  sustainability_measures:
    - energy_kwh_per_transaction
    - paper_reams_per_month
    - hardware_added_units
  support_model_recorded: true
  decision_gate_date: 2027-06-15
  allowed_outcomes: [scale, iterate, pivot, stop]
  sunset_rule: "If no decision is taken by the gate date, the pilot ends and access is removed"
  decommission_plan: "Pilot-only hardware reused or recycled within 30 days of a stop decision"
```

---

### Decision Gates and the Scale Decision

#### Gate Outcomes

| Outcome | Meaning | Typical Trigger |
| --- | --- | --- |
| **Scale** | Proceed to full delivery | Success criteria met, guardrails held, operating model credible |
| **Iterate** | Adjust and re-run | Value is shown but adoption or usability is weak |
| **Extend** | Continue to gather evidence | Effect is promising but inconclusive |
| **Pivot** | Change approach, scope, or technology | Core assumption failed, but the problem remains valid |
| **Stop** | End the initiative | No worthwhile effect, or guardrails breached |

Stopping is a legitimate and valuable outcome. A pilot that stops a poor investment early has done its job.

```mermaid
stateDiagram-v2
    [*] --> Defined
    Defined --> Running : "charter approved"
    Running --> Evaluating : "time box ends"
    Evaluating --> Scale : "criteria met"
    Evaluating --> Iterate : "value shown, adoption weak"
    Evaluating --> Extend : "inconclusive"
    Evaluating --> Pivot : "assumption failed"
    Evaluating --> Stop : "no value or guardrail breach"
    Iterate --> Running
    Extend --> Running
    Pivot --> Defined
    Scale --> [*]
    Stop --> [*]
```

#### Encoding the Decision Rule

Writing the rule as code or a checklist before the pilot starts reduces after-the-fact rationalization.

```python
def decide(m):
    # Guardrail breach overrides everything else
    if m["error_delta_pp"] > 1.0 or m["energy_delta_pct"] > 10:
        return "REDESIGN_OR_STOP"
    threshold = 0.25  # minimum worthwhile reduction, days
    effect_ok = m["ci_low"] >= threshold
    adoption_ok = m["adoption"] >= 0.70
    if effect_ok and adoption_ok:
        return "SCALE"
    if effect_ok and not adoption_ok:
        return "ITERATE"
    if m["mean_effect"] >= threshold:
        return "EXTEND"
    return "STOP"

cases = {
    "A": dict(mean_effect=0.62, ci_low=0.31,  adoption=0.78, error_delta_pp=0.4, energy_delta_pct=4),
    "B": dict(mean_effect=0.55, ci_low=0.30,  adoption=0.55, error_delta_pp=0.2, energy_delta_pct=2),
    "C": dict(mean_effect=0.40, ci_low=-0.05, adoption=0.80, error_delta_pp=0.3, energy_delta_pct=3),
    "D": dict(mean_effect=0.70, ci_low=0.40,  adoption=0.85, error_delta_pp=1.8, energy_delta_pct=3),
    "E": dict(mean_effect=0.05, ci_low=-0.20, adoption=0.60, error_delta_pp=0.1, energy_delta_pct=1),
}
for name, m in cases.items():
    print(f"{name}: {decide(m)}")
```

**Output**

```text
A: SCALE
B: ITERATE
C: EXTEND
D: REDESIGN_OR_STOP
E: STOP
```

The thresholds are examples. Real rules should be set with the sponsor, finance, and the sustainability lead.

---

### Economics of Experimentation

#### When Is a Pilot Worth Its Cost?

A pilot buys information. It is worth running when the expected loss it avoids exceeds what it costs:

$$c_p + CoD \cdot T_p \;<\; p_f \cdot s \cdot L$$

| Symbol | Meaning |
| --- | --- |
| $c_p$ | Direct cost of the pilot |
| $CoD \cdot T_p$ | Cost of delay per period multiplied by pilot duration |
| $p_f$ | Probability that the full initiative would fail or underdeliver |
| $s$ | Probability the pilot detects that failure (its sensitivity) |
| $L$ | Avoidable loss if the full initiative is committed and then fails |

**Example:** with $p_f = 0.3$, $s = 0.7$, and $L = 800$ (thousand currency units), the expected avoided loss is $0.3 \times 0.7 \times 800 = 168$. A pilot whose total cost, including delay, is well below 168 is justified. A pilot costing 400 is not, unless the other benefits (learning, stakeholder buy-in) are valued separately.

Pilots are least valuable when failure is cheap and reversible (just do it), and most valuable when failure is expensive, hard to reverse, or the uncertainty is high.

#### Extrapolating Pilot Results

Scale-up benefit is not simply pilot benefit multiplied by size. Apply a **realization factor**:

$$B_{\text{scale}} = b_{\text{unit}} \times N_{\text{scale}} \times \rho, \qquad 0 < \rho \le 1$$

$b_{\text{unit}}$ is the measured benefit per unit in the pilot, $N_{\text{scale}}$ is the number of units at full rollout, and $\rho$ reflects the shortfall from weaker adoption, less support, and less enthusiastic users.

**Example:** a pilot of 40 staff saves 6 hours per person per month. Rolling out to 600 staff with $\rho = 0.6$ gives $6 \times 600 \times 0.6 = 2160$ hours per month. [Inference] The choice of $\rho$ is a judgment call. Base it on pilot adoption data, and show the business case at several values.

Costs also change non-linearly at scale. Model them as fixed plus marginal components:

$$C(n) = C_{\text{fixed}} + c_{\text{marginal}} \cdot n$$

Training, support, licensing tiers, and integration work often step upward in ways a pilot does not reveal, so record the real support effort during the pilot.

---

### From Pilot to Scale

#### Scale-Readiness Checklist

| Area | Question |
| --- | --- |
| Value | Were primary criteria met with adequate confidence? |
| Adoption | Does adoption among typical users meet the threshold, and why do non-adopters hold back? |
| Operations | Is there a support model, runbook, and named service owner? |
| Technology | Does the solution meet security, privacy, performance, and integration requirements at full load? |
| Data | Is data migration, quality, and governance resolved? |
| People | Is training scalable, and are change leaders in place? |
| Finance | Is run cost funded, and does the business case still hold with realistic $\rho$ and scaling costs? |
| Sustainability | Is energy and carbon at projected scale acceptable, and is legacy decommissioning planned? |
| Procurement | Do contracts and licensing allow scaling without lock-in surprises? |
| Governance | Are benefits owners assigned and the benefits register updated? |

#### Avoiding Pilot Purgatory

Pilot purgatory is the state in which pilots multiply, continue indefinitely, and never reach a decision. Its symptoms are many pilots, few rollouts, and growing costs with unclear results.

| Cause | Countermeasure |
| --- | --- |
| No decision criteria | Set success criteria and decision rules before starting |
| No sunset date | Include an end date with automatic shutdown if no decision is made |
| No funding path to scale | Confirm a funding route and sponsor before the pilot begins |
| Pilot owned by a technology team only | Assign a business owner accountable for benefits |
| Too many concurrent pilots | Limit work in progress and cap the portfolio |
| Fear of a negative result | Treat stop decisions as successful learning |
| Pilot-specific "special" setup | Use the standard environment and support model from day one |

---

### Sustainability Considerations

1. **Measure the pilot's own footprint.** Record energy use, hardware added, and cloud consumption, so the experiment's cost is visible and the scaled footprint can be projected.
2. **Reuse before buying.** Run PoCs and pilots on existing or shared infrastructure where possible. Buying dedicated hardware for a short experiment creates embodied emissions and e-waste.
3. **Test efficiency, not just function.** Compare candidate solutions on energy per transaction or per unit of work, alongside accuracy and cost. The Software Carbon Intensity formula provides one standard approach:

$$SCI = \frac{(E \times I) + M}{R}$$

$E$ is energy consumed, $I$ is grid carbon intensity, $M$ is embodied emissions, and $R$ is the functional unit (for example, per transaction).

4. **Project scale effects.** Model energy as fixed plus marginal components, since the footprint of a pilot rarely scales linearly. Include rebound effects, such as increased usage when a service becomes easier.
5. **Plan decommissioning up front.** Every PoC and pilot needs a disposal plan covering data erasure, license termination, hardware reuse or recycling, and account removal.
6. **Prefer open standards and exit paths.** Pilots that lock the organization into a proprietary platform create long-term sustainability and cost risks, so test interoperability and data export during the PoC.
7. **Avoid greenwashing.** Report measurement methods, boundaries, emission-factor sources, and uncertainty. A short pilot gives limited evidence, so state what the results do and do not show.
8. **Quick wins as sustainability enablers.** Metering, baseline measurement, power policies, and decommissioning of idle assets are low-effort actions that also create the data later initiatives depend on.

---

### Governance, Roles, and Artifacts

#### Roles

| Role | Responsibility |
| --- | --- |
| Sponsor | Approves the charter, owns the gate decision, secures scale funding |
| Benefits owner | Accountable for the outcome and for keeping gains after delivery |
| Experiment lead | Runs the experiment, keeps scope and time box |
| Technical lead | Ensures the experiment is architecturally sound and secure |
| Data / measurement lead | Captures baselines, ensures valid metrics |
| Finance partner | Validates cost and benefit assumptions |
| Sustainability lead | Validates environmental measurement and boundaries |
| Change and training lead | Handles adoption support and feedback collection |
| Privacy and security officer | Reviews data handling and risk |

#### Artifacts

| Artifact | Contents |
| --- | --- |
| Experiment charter | Hypothesis, scope, criteria, time box, decision date, roles |
| Baseline report | Pre-change measurements with dates and data sources |
| Test or pilot log | Decisions, incidents, changes, concurrent events |
| Results report | Measured outcomes, confidence intervals, qualitative findings |
| Gate decision record | Decision, rationale, conditions, next steps |
| Lessons-learned record | What worked, what did not, what to reuse |
| Updated business case and benefits register | Revised forecasts using pilot evidence |
| Decommission confirmation | Evidence that experimental resources were retired |

#### Public-Sector Considerations

- Procurement rules may limit how vendors are engaged for PoCs and pilots, so check whether trials or evaluation periods are permitted and whether a pilot vendor gains an unfair advantage in a later tender.
- Data protection obligations apply to pilots using real personal data, so use anonymized or synthetic data in PoCs wherever possible.
- Record how pilot participants and affected citizens are informed, since pilots that touch public services create accountability and transparency expectations.
- Fixed annual budgets can create pressure to scale or stop within a fiscal year, so align gate dates with budget cycles.

---

### Common Failure Modes

| Failure Mode | Symptom | Mitigation |
| --- | --- | --- |
| Hypothesis-free experiment | "Let's see what happens" | Require a falsifiable hypothesis and criteria |
| Criteria set after results | Success redefined to match outcome | Fix criteria and decision rules in the charter |
| PoC mistaken for a pilot | Technical success taken as proof of value | Separate feasibility and value questions explicitly |
| Pilot mistaken for rollout | Pilot becomes production without hardening | Define production readiness criteria and a sunset rule |
| Unrepresentative pilot group | Results do not generalize | Mix participant types, include typical units |
| Hidden pilot support | Scale costs underestimated | Record all support effort and include it in costs |
| No baseline | Cannot show improvement | Make baseline capture a start condition |
| Extrapolating linearly | Overstated scale benefit | Apply a realization factor and model fixed vs. marginal costs |
| Throwaway quick wins | Rework and technical debt | Architecture review and non-throwaway test |
| Pilot purgatory | Many pilots, few decisions | Sunset dates, work-in-progress limits, scale funding path |
| Ignoring sustainability | Footprint unknown until scale | Include energy and e-waste metrics and a decommission plan |
| Punishing negative results | Teams hide failures | Treat stop decisions as valuable learning |

---

**Key Points**

- Match the tool to the uncertainty: quick wins for fast, low-risk value, PoCs for technical feasibility, and pilots for real-world value and adoption.
- Define the hypothesis, success criteria, guardrails, time box, and decision rule before starting, and record the decision at the end.
- Use a strong design (control group, phased rollout) where possible, size the sample for the smallest worthwhile effect, and watch for biases such as novelty and selection effects.
- Judge a pilot's worth by the expected loss it avoids against its cost, and extrapolate to scale with a realization factor and non-linear cost model.
- Include sustainability metrics, disposal plans, and run-cost funding so experiments do not leave behind waste, lock-in, or unfunded services.
- Prevent pilot purgatory with sunset dates, funding paths, business ownership, and a willingness to stop.

**Conclusion**

Quick wins, proofs of concept, and pilots turn a transformation roadmap from a set of assumptions into a sequence of evidence-based decisions. Quick wins build momentum and a measurement baseline, PoCs retire technical risk at low cost, and pilots show whether value, adoption, and operability hold under real conditions. When each experiment has a clear hypothesis, pre-agreed criteria, honest measurement (including energy and carbon), and a firm decision gate, organizations can scale what works, redesign what almost works, and stop what does not. This protects investment and supports both digital maturity and long-term sustainability.

**Related Topics**

- Roadmap sequencing, dependency analysis, and wave planning
- Business case development and benefits realization
- Minimum viable product and iterative delivery approaches
- Experiment design, A/B testing, and statistical power
- Change management and adoption measurement
- Technology evaluation and vendor selection methods
- Software Carbon Intensity and GHG Protocol accounting
- Stage-gate governance and funding models
- Technical debt and legacy decommissioning strategy
- Risk management and value-of-information analysis