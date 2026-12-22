## Supplier Resilience Assessment


### Introduction and Scope

**Supplier resilience assessment** is the structured evaluation of a supplier's ability to anticipate, withstand, respond to, and recover from disruption while continuing to meet the buyer's requirements. It differs from traditional supplier evaluation in its focus. Conventional scorecards measure *normal-state performance* (price, quality, on-time delivery). A resilience assessment measures *stressed-state capability*: what happens to supply when something goes wrong at the supplier, at the supplier's own suppliers, or in the supplier's operating environment.

The assessment is a diagnostic input to several downstream decisions: whether to dual-source, how much strategic inventory or reserved capacity to hold, which suppliers receive development investment, and which contract protections to negotiate.

A tiered supply structure organizes suppliers by contractual distance from the focal firm (OEM or brand owner): Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1, and so on to raw materials. The assessment must account for tiering in two ways:

- **Direct assessment** applies to Tier-1 suppliers, where the focal firm has a contract, audit rights, and data access.
- **Cascaded or inferred assessment** applies to Tier-2 and deeper suppliers, where the focal firm typically has no direct contract. Evidence there comes from Tier-1 attestations, public data, third-party risk data, and directed-buy relationships.

### Foundational Concepts

#### Resilience vs. Related Concepts

| Concept | Definition | Assessment focus |
| --- | --- | --- |
| Risk | Likelihood and impact of adverse events | Exposure to specific hazards |
| Robustness | Ability to resist disruption without changing | Hardening, redundancy, buffers |
| Resilience | Ability to absorb, adapt, and recover | Time-to-recover, flexibility, response capability |
| Financial viability | Capacity to remain solvent | Liquidity, leverage, cash flow |
| Compliance | Conformance to rules and standards | Certifications, audits, legal exposure |
| Maturity | Sophistication of management practices | Process and governance capability |

A comprehensive assessment combines exposure (what could happen), vulnerability (how badly it would hurt), and capability (how well the supplier responds).

#### The Resilience Equation (Conceptual Decomposition)

A useful conceptual decomposition expresses supplier-level risk as:

$$Risk_s = P(\text{event}) \times V_s \times (1 - C_s) \times I_s$$

where $P(\text{event})$ is the probability of a disruptive event, $V_s$ is the supplier's vulnerability given that event, $C_s \in [0,1]$ is the supplier's coping and recovery capability, and $I_s$ is the impact on the buyer if the supplier's output is lost. This multiplicative form is a conceptual aid rather than a validated predictive model, and it highlights that improving capability or reducing impact lowers risk even when event probability is fixed [Inference].

#### Time-Based Framing

The most decision-relevant outputs of an assessment are time quantities:

- **Time-to-Recover (TTR)**: time for the supplier to return to full output after a disruption.
- **Time-to-Survive (TTS)**: time the buyer can maintain operations on buffers and alternates after the supplier fails.

Exposure exists when $TTR_s > TTS_s$. The assessment's goal is to estimate a TTR distribution for each critical supplier-site, not only a single point value.

### Assessment Dimensions

#### Dimension Framework

| Dimension | Core question | Example evidence |
| --- | --- | --- |
| Operational | Can production continue or resume? | Capacity utilization, alternate lines, maintenance maturity, single points of failure inside the plant |
| Financial | Can the supplier fund recovery and survive stress? | Liquidity, leverage, cash conversion, customer concentration, credit signals |
| Geographic and physical | How exposed are the sites to hazards? | Hazard maps, site location, flood and seismic exposure, utilities |
| Supply base (sub-tier) | Does the supplier depend on fragile inputs? | Sub-tier mapping, sole-source inputs, sub-tier geography |
| Business continuity management | Does a tested plan exist? | Continuity plans, recovery time objectives, drill records |
| Cyber and information | Can an attack stop operations or data flow? | Security posture, incident history, segmentation of operational technology |
| Geopolitical and regulatory | Is the supplier exposed to policy shocks? | Country risk, sanctions screening, export-control exposure, trade-policy dependence |
| People and labor | Can the workforce be sustained? | Skills concentration, turnover, labor relations, key-person dependence |
| Logistics | Can goods still move? | Route concentration, carrier dependence, port and border exposure |
| Governance and transparency | Will the supplier tell us early and honestly? | Disclosure history, audit cooperation, incident notification practices |
| Strategic fit and dependence | How dependent is each side on the other? | Share of supplier revenue, switching cost, tooling ownership |
| Environmental and climate | Does environmental exposure threaten continuity? | Water stress, heat, physical climate risk, energy dependence |

#### Inherent vs. Residual Assessment

- **Inherent exposure** is the risk before considering the supplier's controls (for example, a plant in a seismic zone).
- **Residual exposure** is the risk after considering controls (seismic design, backup plant, inventory cover, insurance).

Presenting both is useful because it shows how much of the risk profile depends on controls that must be verified, rather than on structural facts that cannot change.

### Criticality Segmentation: Whom to Assess

Assessing every supplier at full depth is impractical. Segment first, then match assessment depth to criticality.

#### Criticality Factors

| Factor | Description |
| --- | --- |
| Spend and revenue dependence | Share of cost or of end-product revenue dependent on the supplier |
| Substitutability | Availability and qualification time of alternates |
| Sole or concentrated source | Single-source or dominant-source flag |
| Regulatory lock-in | Regulatory approval tied to the specific source |
| Time-to-qualify an alternate | Duration of engineering, regulatory, and customer approval |
| Downstream impact | Revenue, penalties, and customer exposure if supply stops |
| Inventory cover | Existing buffer in days |

#### Tiered Assessment Depth

| Segment | Typical depth | Methods |
| --- | --- | --- |
| Critical (A) | Deep, recurring, onsite | Self-assessment, onsite audit, sub-tier mapping, continuity drill participation, financial monitoring |
| Important (B) | Moderate | Structured questionnaire, document review, third-party data, periodic review |
| Standard (C) | Light | Automated screening, third-party risk feeds, trigger-based review |
| Low-impact (D) | Minimal | Baseline onboarding checks only |

Depth thresholds are a policy choice and vary by organization.

### Assessment Methods

#### Method Comparison

| Method | Strengths | Limitations |
| --- | --- | --- |
| Self-assessment questionnaire | Scalable; low cost | Self-reported; subject to optimism and gaming |
| Document review | Evidence-based | Documents may be outdated or aspirational |
| Onsite audit | Direct observation; reveals actual conditions | Costly; point-in-time |
| Third-party data and ratings | Broad coverage; continuous | Coverage of private and sub-tier firms is uneven; methodology opacity |
| Financial statement analysis | Objective for public or reporting firms | Backward-looking; limited for private firms |
| Geospatial hazard overlay | Objective exposure screening | Does not show controls or recovery capability |
| Scenario or tabletop exercise | Tests response capability | Requires supplier participation and time |
| Live drill (for example, exercise of reserved capacity) | Measures real switching and ramp times | Operationally disruptive; limited scope |
| Network mapping from transaction and trade data | Reveals hidden sub-tier links | Data quality and completeness vary |
| Continuous monitoring | Detects change early | Alert fatigue; requires triage capacity |

Combining methods, with evidence triangulation, is generally more reliable than any single one.

#### Evidence Quality Grading

Each score should carry an evidence grade so reviewers know how much to trust it:

| Grade | Evidence basis |
| --- | --- |
| E1 | Direct observation (onsite audit, live drill) |
| E2 | Verified documents (audited reports, certifications, drill records) |
| E3 | Third-party data (ratings, hazard overlays) |
| E4 | Self-reported only |
| E5 | Inferred or assumed |

Where critical suppliers are scored only at E4 or E5, that gap should itself be flagged as a finding.

### Scoring Model Design

#### Weighted Multi-Criteria Score

A common approach is a weighted additive score over dimensions $d = 1,\dots,m$:

$$S = \sum_{d=1}^{m} w_d\, s_d, \qquad \sum_d w_d = 1,\quad s_d \in [0, 100]$$

where $s_d$ is the dimension score and $w_d$ is its weight. Weights are a policy choice. They should reflect the buyer's own exposure rather than generic defaults, and should be agreed before scoring begins to avoid reverse-engineering weights to a desired outcome.

**Example: Weighted Score**

| Dimension | Weight $w_d$ | Score $s_d$ | Contribution |
| --- | --- | --- | --- |
| Operational | 0.20 | 70 | 14.0 |
| Financial | 0.20 | 55 | 11.0 |
| Geographic and physical | 0.15 | 40 | 6.0 |
| Sub-tier supply base | 0.15 | 35 | 5.25 |
| Business continuity | 0.10 | 80 | 8.0 |
| Cyber | 0.10 | 65 | 6.5 |
| Governance and transparency | 0.10 | 75 | 7.5 |
| **Total** | **1.00** |  | **58.25** |

The weighted score of 58.25 conceals that the sub-tier and geographic scores are weak. This illustrates a known weakness of compensatory scoring.

#### Compensatory vs. Non-Compensatory Rules

A compensatory weighted average lets a strong dimension offset a weak one. For resilience, a single severe weakness (for example, a sole-source sub-tier input with no alternate) can dominate overall exposure regardless of other strengths. Complementary rules address this:

- **Gating or knock-out criteria**: a score below a floor in specified dimensions triggers escalation regardless of the overall score.
- **Minimum-of-dimensions view**: report $\min_d s_d$ alongside $S$.
- **Geometric aggregation**, which penalizes imbalance:

$$S_{geo} = \prod_{d=1}^{m} s_d^{\,w_d}$$

**Example: Geometric vs. Additive Aggregation**

Using the weights and scores from the table above:

$$S_{geo} = 70^{0.20}\cdot 55^{0.20}\cdot 40^{0.15}\cdot 35^{0.15}\cdot 80^{0.10}\cdot 65^{0.10}\cdot 75^{0.10} \approx 56.0$$

The geometric score is lower than the additive score of 58.25, which reflects the penalty on the imbalanced profile. The difference widens as the spread between dimension scores grows.

#### Score-to-Action Mapping

| Rating band | Interpretation | Typical action |
| --- | --- | --- |
| High resilience | Strong capability and low exposure | Maintain; periodic review |
| Moderate | Acceptable with identified gaps | Gap-closure plan with owners and dates |
| Low | Material weaknesses | Mitigation program; add buffers or alternates; increase monitoring |
| Critical | Severe exposure on a critical item | Escalate; executive-level decision on dual sourcing, redesign, or exit |

Band thresholds are organization-specific and should be calibrated against actual disruption experience where data exist.

### Quantifying Supplier-Specific Exposure

#### Estimating the TTR Distribution

Because recovery times are uncertain and right-skewed, a lognormal or similar distribution is a common modeling choice. Key inputs for a supplier-site include:

- Recovery time of the plant after typical failure modes (fire, flood, equipment failure, cyber event)
- Time to re-source critical sub-tier inputs
- Time to re-qualify products or processes after restart (often regulated)
- Time to rebuild inventory pipelines

For a lognormal model with median $m$ and shape parameter $\sigma$, the probability that TTR exceeds the buyer's TTS is:

$$P(TTR > TTS) = 1 - \Phi\!\left(\frac{\ln(TTS) - \ln(m)}{\sigma}\right)$$

where $\Phi$ is the standard normal cumulative distribution function.

**Example: Exposure Probability Given a Disruption**

A supplier-site has a median TTR of 45 days with $\sigma = 0.7$. The buyer's TTS is 30 days.

$$z = \frac{\ln 30 - \ln 45}{0.7} = \frac{-0.4055}{0.7} = -0.579, \qquad P(TTR > 30) = 1 - \Phi(-0.579) \approx 0.719$$

If a disruption occurs, there is roughly a 72% chance that recovery takes longer than the buyer can survive. Raising TTS to 60 days gives $z = (\ln 60 - \ln 45)/0.7 = 0.411$ and $P \approx 0.34$, which quantifies the value of additional buffers or alternates. The distribution parameters are illustrative assumptions [Inference].

#### Expected Loss and Annualized Exposure

For disruption frequency $\lambda$ per year (assuming Poisson arrivals), daily margin at risk $m_d$, and the shortfall duration $\max(0, TTR - TTS)$:

$$E[L_{annual}] = \lambda \cdot m_d \cdot E\big[\max(0,\, TTR - TTS)\big]$$

Because of tail risk, many organizations supplement the expected value with a tail measure such as the 95% Conditional Value at Risk (CVaR) of annual loss.

#### Financial Distress Indicators

Financial stress screening of suppliers commonly uses ratio analysis and, for public firms, composite models. A well-known example is the Altman Z-score for manufacturing firms:

$$Z = 1.2\,X_1 + 1.4\,X_2 + 3.3\,X_3 + 0.6\,X_4 + 1.0\,X_5$$

where $X_1$ is working capital / total assets, $X_2$ is retained earnings / total assets, $X_3$ is EBIT / total assets, $X_4$ is market value of equity / total liabilities, and $X_5$ is sales / total assets. Commonly cited zones are above 2.99 (safe), 1.81 to 2.99 (grey), and below 1.81 (distress). The model was calibrated on a specific historical sample of public US manufacturers, so its applicability to private firms, other industries, and other countries is limited, and variants exist for those cases. It should be treated as a screening signal rather than a verdict.

Complementary indicators include liquidity ratios (current and quick ratios), interest coverage, days sales outstanding, payment-term deterioration, customer concentration, covenant breaches, and negative news or legal filings.

### Sub-Tier and Network Assessment

#### Why Sub-Tier Visibility Is Central

A Tier-1 supplier can be robust in isolation yet fragile because of a sole-source Tier-2 or Tier-3 input. Two independent Tier-1 suppliers can also be coupled by a shared sub-tier supplier. The assessment therefore extends to the structure of the network around the supplier.

#### Sub-Tier Questions for Tier-1 Suppliers

- Which inputs are sole-sourced or single-region, and at which tiers?
- What is the supplier's inventory cover for each critical input?
- Which sub-tier sites share hazards, utilities, or ownership?
- What flow-down requirements does the supplier impose on its own critical suppliers?
- How would the supplier qualify an alternate input and how long would it take?

#### Network-Level Indicators

| Indicator | Definition | Interpretation |
| --- | --- | --- |
| Sub-tier concentration (HHI) | $\sum_i s_i^2$ over sub-tier shares for a critical input | Higher means more concentrated |
| Shared-source overlap | Share of a buyer's Tier-1 suppliers using the same sub-tier supplier | Hidden coupling |
| Mapping depth | Number of tiers mapped for the critical item | Visibility measure |
| Mapping coverage | Share of critical spend with sites mapped to facility level | Data completeness |
| Sub-tier criticality | Share of the supplier's output dependent on one sub-tier site | Cascade potential |

**Example: Shared Sub-Tier Coupling**

A buyer has three Tier-1 suppliers for a module. Supplier A and Supplier B each buy a key sub-component from the same Tier-2 plant, while Supplier C buys from a different plant. A Tier-1-only view shows three independent suppliers. The sub-tier view shows that 70% of the buyer's volume (if A and B supply 40% and 30%) depends on one Tier-2 plant. Assessment must surface this overlap, because it changes the effective number of independent sources from three to two.

(svg_diagram) Illustration of hidden sub-tier coupling:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img" font-family="sans-serif" font-size="12">
<title>Hidden Sub-Tier Coupling (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Hidden Sub-Tier Coupling (svg_diagram)</text>
<text x="70" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Tier-2</text>
<text x="330" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Tier-1</text>
<text x="620" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Focal firm</text>
<rect x="20" y="80" width="130" height="50" rx="6" fill="#d9534f" fill-opacity="0.25" stroke="currentColor" />
<text x="85" y="102" text-anchor="middle" fill="currentColor">Tier-2 Plant X</text>
<text x="85" y="118" text-anchor="middle" fill="currentColor">(shared)</text>
<rect x="20" y="220" width="130" height="50" rx="6" fill="#5cb85c" fill-opacity="0.25" stroke="currentColor" />
<text x="85" y="250" text-anchor="middle" fill="currentColor">Tier-2 Plant Y</text>
<rect x="260" y="70" width="140" height="44" rx="6" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="330" y="97" text-anchor="middle" fill="currentColor">Supplier A (40%)</text>
<rect x="260" y="140" width="140" height="44" rx="6" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="330" y="167" text-anchor="middle" fill="currentColor">Supplier B (30%)</text>
<rect x="260" y="225" width="140" height="44" rx="6" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="330" y="252" text-anchor="middle" fill="currentColor">Supplier C (30%)</text>
<rect x="550" y="140" width="140" height="50" rx="6" fill="#f0ad4e" fill-opacity="0.25" stroke="currentColor" />
<text x="620" y="170" text-anchor="middle" fill="currentColor">OEM assembly</text>
<line x1="150" y1="98" x2="258" y2="92" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<line x1="150" y1="115" x2="258" y2="158" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<line x1="150" y1="245" x2="258" y2="247" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<line x1="400" y1="92" x2="548" y2="152" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<line x1="400" y1="162" x2="548" y2="165" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<line x1="400" y1="247" x2="548" y2="180" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<text x="360" y="305" text-anchor="middle" fill="currentColor">Plant X feeds Suppliers A and B: 70% of volume depends on one Tier-2 site</text>
</svg>

#### Mapping Approaches

| Approach | Description | Limitation |
| --- | --- | --- |
| Supplier-reported mapping | Tier-1 discloses its own suppliers | Contractual and competitive sensitivity; incompleteness |
| BOM-driven mapping | Trace parts through the bill of materials | Requires reliable BOM and sourcing data |
| Trade and shipment data analysis | Infer links from customs and logistics records | Coverage varies by country and mode |
| Third-party network data providers | Commercial multi-tier graphs | Coverage and accuracy uneven; may be partly inferred |
| Directed buy or consignment | Focal firm contracts the sub-tier directly | Responsibility and liability complexity |

### Assessment Process

#### End-to-End Workflow

```mermaid
flowchart TD
    A["Define scope and critical items"] --> B["Segment suppliers by criticality"]
    B --> C["Select assessment depth per segment"]
    C --> D["Collect evidence: questionnaires, documents, data feeds, audits"]
    D --> E["Grade evidence quality"]
    E --> F["Score dimensions and apply gating rules"]
    F --> G["Estimate TTR distribution and exposure"]
    G --> H{"Residual risk acceptable?"}
    H -- "Yes" --> I["Approve; set review cadence and monitoring"]
    H -- "No" --> J["Define mitigation plan: buffers, alternates, contract terms, supplier development"]
    J --> K["Assign owners, dates, and verification evidence"]
    K --> L["Verify closure through audit or drill"]
    L --> H
    I --> M["Continuous monitoring and event-triggered reassessment"]
    M --> D
```

#### Phases and Outputs

| Phase | Activity | Output |
| --- | --- | --- |
| Scoping | Identify critical items and suppliers | Critical supplier list and assessment plan |
| Data collection | Questionnaires, documents, audits, third-party feeds | Evidence repository with grades |
| Analysis | Scoring, TTR estimation, exposure modeling | Resilience profiles and ranked exposures |
| Decision | Risk acceptance or mitigation selection | Approved mitigation plans |
| Remediation | Execute gap closure | Updated controls and contracts |
| Verification | Audit, drill, retest | Verified closure records |
| Monitoring | Continuous signals and periodic review | Alerts and refreshed scores |

#### Triggers for Reassessment

- Material change in supplier ownership, financial condition, or leadership
- Disruption event at or near a supplier site
- Change in criticality of the supplied item
- New site, process, or sub-tier source change at the supplier
- Significant geopolitical or regulatory change affecting the supplier's location
- Quality or delivery deterioration beyond defined thresholds
- Completion of a remediation program (to confirm closure)

### Assessment Questionnaire Design

#### Question Domains and Example Questions

| Domain | Example questions |
| --- | --- |
| Continuity planning | Is there a documented, approved continuity plan per site? When was it last tested? What recovery time objectives apply to critical processes? |
| Sites and capacity | How many sites make the item? Can any other site make it, and after what qualification time? What is current and demonstrated spare capacity? |
| Inventory | How many days of finished goods, work-in-process, and critical raw materials are held, and where? |
| Sub-tier supply | Which inputs are sole-sourced? What is the region of each critical input? Are alternates qualified? |
| Utilities and infrastructure | Is there backup power? How long can the site run on it? What is the water and energy dependence? |
| Cyber and operational technology | Are production systems segmented from corporate networks? Is there an incident response plan, and when was it exercised? |
| Financial | What is the liquidity runway? What share of revenue comes from the largest customer? Are there covenant risks? |
| People | Which roles or skills are critical and single-person dependent? What is the cross-training status? |
| Communication | What is the commitment to notify the buyer after an incident? Who are the escalation contacts? |
| Insurance | What property, business interruption, and contingent business interruption coverage exists, with what waiting periods and limits? |
| Recovery history | What disruptions occurred in the last five years and how long was recovery? |

#### Design Principles for Reliable Questionnaires

1. **Ask for evidence, not assertions.** Request documents, test records, and measurable values (days, percentages) instead of yes/no answers.
2. **Ask for quantities.** Time-to-recover estimates, inventory cover in days, and qualification times are more useful than qualitative ratings.
3. **Use consistent scales** across suppliers so scores are comparable.
4. **Limit length** to improve response rates and quality, and use conditional questions for relevance.
5. **Validate a sample** through audit to calibrate self-report bias.
6. **Protect sensitive data** with confidentiality terms, since responses may contain competitively sensitive information.

### Example: Automated Scoring and Exposure Script

The script below computes a weighted score, a geometric score, minimum-dimension flag, gating checks, evidence-quality warnings, and the probability that a supplier's time-to-recover exceeds the buyer's time-to-survive. All values are illustrative.

**Example**

```python
import math
from statistics import NormalDist

# ---- Illustrative inputs; replace with real assessment data ----
WEIGHTS = {
    "operational": 0.20, "financial": 0.20, "geographic": 0.15,
    "subtier": 0.15, "continuity": 0.10, "cyber": 0.10, "governance": 0.10,
}
GATES = {"subtier": 30, "financial": 30, "geographic": 30}  # knock-out floors

SUPPLIERS = {
    "Supplier-A": {
        "scores": {"operational": 70, "financial": 55, "geographic": 40,
                   "subtier": 35, "continuity": 80, "cyber": 65, "governance": 75},
        "evidence": {"operational": "E1", "financial": "E2", "geographic": "E3",
                     "subtier": "E4", "continuity": "E2", "cyber": "E4",
                     "governance": "E3"},
        "median_ttr_days": 45.0, "ttr_sigma": 0.7, "buyer_tts_days": 30.0,
        "critical": True,
    },
    "Supplier-B": {
        "scores": {"operational": 60, "financial": 25, "geographic": 70,
                   "subtier": 60, "continuity": 50, "cyber": 55, "governance": 60},
        "evidence": {"operational": "E2", "financial": "E2", "geographic": "E3",
                     "subtier": "E3", "continuity": "E4", "cyber": "E4",
                     "governance": "E4"},
        "median_ttr_days": 20.0, "ttr_sigma": 0.5, "buyer_tts_days": 30.0,
        "critical": False,
    },
}


def weighted_score(scores):
    return sum(WEIGHTS[d] * scores[d] for d in WEIGHTS)


def geometric_score(scores):
    return math.exp(sum(WEIGHTS[d] * math.log(max(scores[d], 1e-6)) for d in WEIGHTS))


def gate_failures(scores):
    return [d for d, floor in GATES.items() if scores[d] < floor]


def weak_evidence(evidence):
    return [d for d, g in evidence.items() if g in ("E4", "E5")]


def p_ttr_exceeds_tts(median, sigma, tts):
    z = (math.log(tts) - math.log(median)) / sigma
    return 1.0 - NormalDist().cdf(z)


if __name__ == "__main__":
    for name, s in SUPPLIERS.items():
        ws = weighted_score(s["scores"])
        gs = geometric_score(s["scores"])
        mn_dim = min(s["scores"], key=s["scores"].get)
        gates = gate_failures(s["scores"])
        weak = weak_evidence(s["evidence"])
        p = p_ttr_exceeds_tts(s["median_ttr_days"], s["ttr_sigma"], s["buyer_tts_days"])
        print(f"{name}")
        print(f"  weighted={ws:.1f}  geometric={gs:.1f}  "
              f"weakest={mn_dim}({s['scores'][mn_dim]})")
        print(f"  gate failures: {gates or 'none'}")
        if s["critical"] and weak:
            print(f"  WARNING: critical supplier with weak evidence in: {weak}")
        print(f"  P(TTR > TTS | disruption) = {p:.2f}\n")
```

**Output**

For each supplier, the script prints the weighted score, the geometric score, the weakest dimension, any gate failures, a warning where a critical supplier relies on self-reported or inferred evidence (grades E4 or E5), and the conditional probability that recovery exceeds the buyer's survival time. With these illustrative inputs, Supplier-A shows an additive score near 58 and a lower geometric score, with a weak-evidence warning on the sub-tier and cyber dimensions, and about a 72% conditional probability of TTR exceeding TTS. Supplier-B fails the financial gate (score 25 against a floor of 30) despite an acceptable overall average. Numeric results depend on the inputs, and the model treats dimension scores as independent and the TTR distribution as lognormal, so real behavior may vary.

### Continuous Monitoring

#### Signal Sources

| Signal type | Examples | Typical latency |
| --- | --- | --- |
| Event feeds | Fires, floods, strikes, port closures, regional unrest | Near real time |
| Financial signals | Credit rating changes, payment delays, filings, covenant news | Days to quarters |
| News and legal | Litigation, regulatory actions, ownership changes | Hours to days |
| Operational signals | Delivery delay trends, quality escapes, lead-time creep, order-acknowledgment delays | Days to weeks |
| Geospatial signals | Hazard alerts at site coordinates | Near real time |
| Cyber signals | Public breach reports, security rating changes | Days |
| Supplier self-reporting | Incident notifications, capacity changes | Depends on contract |

#### Leading vs. Lagging Indicators

| Type | Examples | Value |
| --- | --- | --- |
| Leading | Lead-time creep, rising defect rates, delayed payments to sub-tier suppliers, turnover in key roles, falling utilization of maintenance | Early warning |
| Lagging | Missed shipments, force majeure declarations, insolvency filings | Confirms, but too late for cheap action |

Operational leading indicators are often more actionable than third-party ratings, because they reflect the supplier's actual behavior toward the buyer.

#### Alert Management

- Define thresholds and severity levels with explicit response owners.
- Triage alerts by criticality of the affected supplier-site, not only by event severity.
- Track false-positive and missed-event rates to tune sensitivity.
- Link alerts to playbooks so response steps are predefined.

### Mitigation and Supplier Development

#### Mitigation Options by Finding

| Finding | Typical mitigation |
| --- | --- |
| Single site for critical item | Qualify second site or second supplier; reserve capacity; strategic inventory |
| Sole-source sub-tier input | Flow-down requirement; directed buy; sub-tier buffer; design change |
| Weak continuity plan | Joint plan development; require drill; contractual continuity clause |
| Financial fragility | Payment term adjustment, financing support, dual sourcing, step-in rights |
| High hazard exposure | Site hardening, backup site, increased cover, insurance |
| Poor transparency | Contractual notification obligations; audit rights; incentive for disclosure |
| Cyber weakness | Minimum security standards; remediation timeline; segmentation requirements |
| Key-person or skills concentration | Cross-training; documented processes; knowledge-transfer agreements |
| Capacity tightness | Capacity reservation; flexibility bands; expansion co-investment |

#### Contract Mechanisms That Support Resilience

- Incident notification obligations with defined time windows
- Audit and site-visit rights, including sub-tier access where feasible
- Continuity plan requirements with periodic testing and evidence
- Sub-tier flow-down clauses for critical inputs
- Minimum inventory or reserved-capacity commitments
- Step-in, tooling-release, and transition-assistance rights
- Allocation priority during shortages
- Financial reporting and early-warning covenants

This is a design checklist and not legal advice. Enforceability and standard terms vary by jurisdiction, and information-sharing arrangements should be reviewed for confidentiality and competition-law implications.

#### Collaborative Development vs. Punitive Approach

Assessments that are used mainly to punish low scores tend to reduce transparency, since suppliers have an incentive to hide weaknesses. Programs that pair assessment with joint improvement, shared investment, and clear paths to improved status generally elicit more candid disclosure. The effect size varies by relationship and industry [Inference].

### Verification and Validation

#### Validating the Assessment Itself

| Check | Purpose |
| --- | --- |
| Audit sampling | Compare self-reported scores against verified findings to estimate bias |
| Back-testing | Compare past scores with actual disruption outcomes and recovery times |
| Inter-rater reliability | Check that different assessors score the same evidence similarly |
| Sensitivity analysis | Test how rankings change as weights and thresholds vary |
| Coverage review | Confirm that critical sub-tier sites and single points of failure are included |
| Drill-based measurement | Measure actual ramp and switching times against stated values |

**Example: Sensitivity Analysis Concept**

For each weight vector sampled from a plausible range around the baseline (for example, ±30% relative on each weight, renormalized), recompute scores and record each supplier's rank. Suppliers whose rank changes materially across samples have unstable rankings, which signals that the decision should not rest on the point estimate alone and that more evidence is needed for the dimensions driving the instability.

#### Common Biases

| Bias | Description | Mitigation |
| --- | --- | --- |
| Optimism bias in self-reporting | Suppliers overstate preparedness | Evidence requests; audit sampling |
| Halo effect | Good normal-state performance inflates resilience scores | Score dimensions independently |
| Recency bias | Recent disruptions dominate perceived risk | Use long-horizon data and structured scenarios |
| Availability bias | Familiar hazards are overweighted over unfamiliar ones | Systematic hazard screening |
| Anchoring | Prior-year scores unduly influence the current score | Blind or independent re-scoring |
| Checkbox culture | Plans exist on paper but are untested | Require drill evidence |

### Governance, Metrics, and Risks

#### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Critical supplier assessment coverage | Share of critical suppliers assessed within the review period |
| Evidence quality mix | Share of critical-supplier scores at grades E1 and E2 |
| Mapping depth and coverage | Tiers mapped and share of critical spend mapped to site level |
| Gate failure count | Suppliers failing knock-out criteria |
| Mean exposure probability | Average $P(TTR > TTS)$ across critical items |
| Remediation closure rate | Findings closed on time with verified evidence |
| Remediation age | Mean days findings remain open |
| Demonstrated recovery vs. stated | Ratio of measured to self-reported recovery time in drills |
| Time-to-detect | Days from external event to internal awareness |
| Prediction accuracy | Back-tested alignment between scores and outcomes |

#### Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Assessment fatigue | Too many long questionnaires | Segment by criticality; reuse evidence; shorter forms |
| False comfort from composite scores | Compensatory averaging hides severe weaknesses | Gating rules; minimum-dimension view |
| Stale assessments | Infrequent updates | Trigger-based reassessment; continuous monitoring |
| Tier-1 only view | Sub-tier risks invisible | Sub-tier mapping; flow-down; directed buy |
| Unverified self-reports | No audit or drill follow-up | Evidence grading; audit sampling |
| Data quality issues | Incomplete or incorrect master data | Data stewardship; periodic validation |
| Action gap | Findings logged but not mitigated | Named owners; due dates; escalation path |
| Over-reliance on third-party ratings | Opaque methodology; weak private-firm coverage | Treat as one input; corroborate with direct evidence |
| Confidentiality conflict | Suppliers reluctant to share sub-tier data | Non-disclosure agreements; aggregated or masked disclosure |
| Supplier burden and relationship strain | Excessive demands | Proportionality; shared-benefit programs |
| Legal and competition risk | Information sharing among competitors | Legal review of data sharing and joint exercises |

#### Governance Practices

- Assign a cross-functional owner group spanning procurement, supply planning, quality, finance, risk, and engineering.
- Define scoring methodology, weights, and gates under change control, with documented rationale.
- Establish a clear escalation path for critical findings, with executive risk-acceptance sign-off for unmitigated exposures.
- Include supplier resilience metrics in supplier business reviews.
- Reassess methodology after every material disruption and on a fixed cadence.

### Implementation Roadmap

1. **Define resilience objectives.** Set target TTR and TTS thresholds for critical items and agree on risk appetite.
2. **Segment suppliers.** Rank by criticality, substitutability, and downstream impact.
3. **Design the framework.** Choose dimensions, evidence grades, weights, gates, and rating bands.
4. **Build data foundations.** Establish supplier-site master data with geocodes, capacity, and item mappings.
5. **Pilot.** Assess a small set of critical suppliers and calibrate questionnaires and scoring.
6. **Scale by tier of criticality.** Extend to important and standard segments with proportionate depth.
7. **Extend to sub-tiers.** Map critical items to Tier-2 and deeper, using flow-down, trade data, and directed buy where needed.
8. **Integrate monitoring.** Connect event, financial, and operational signals to supplier-sites and playbooks.
9. **Link to mitigation.** Route findings into buffers, capacity reservations, alternates, and contract changes.
10. **Validate and improve.** Back-test, audit-sample, drill, and refine the model on a fixed cadence.

**Key Points**

- Supplier resilience assessment measures *stressed-state capability*, not just normal-state performance, and its key outputs are time-based: TTR distributions compared with the buyer's TTS.
- Segment suppliers by criticality and match assessment depth to it, since uniform deep assessment is impractical.
- Combine multiple methods and grade evidence quality, since self-reported answers alone are weak evidence.
- Use non-compensatory elements (gates, minimum-dimension reporting, geometric aggregation) alongside weighted averages so that a severe weakness is not averaged away.
- Extend the assessment to sub-tiers, because hidden shared or sole-source inputs are a leading source of false diversification.
- Quantify exposure with probabilistic measures, including tail risk, instead of relying on ordinal ratings alone.
- Verify with audits and drills, and pair assessment with collaborative remediation so that suppliers are motivated to disclose weaknesses.

**Conclusion**

Supplier resilience assessment turns qualitative concern about supplier fragility into a managed, evidence-based, and repeatable discipline. Effective programs segment suppliers by criticality, evaluate stressed-state capability across operational, financial, geographic, sub-tier, continuity, cyber, and governance dimensions, and translate findings into quantified exposure measures such as the probability that recovery exceeds survival time. They avoid the common pitfalls of composite scores that hide severe weaknesses, Tier-1-only visibility, unverified self-reports, and stale snapshots by using gating rules, sub-tier mapping, evidence grading, continuous monitoring, and drills. Most importantly, the assessment is connected to action: findings drive buffers, reserved capacity, alternates, contract terms, and supplier development, with verified closure and periodic re-validation against real disruption outcomes.

**Related Topics**

- Multi-tier supply chain visibility and mapping
- Supplier concentration and dual-sourcing strategy
- Strategic inventory and capacity reservation
- Geographic diversification and regionalization
- Resilient topology design and reconfigurability
- Supplier financial risk monitoring
- Supplier business continuity plan evaluation
- Contract design for supplier flexibility and force majeure
- Supply chain risk quantification and stress testing
- Supplier development and collaborative improvement programs