## Materiality Assessment (Impact, Financial and Double Materiality)


### Definitions and Purpose

**Materiality** is the principle that determines which sustainability matters an organisation must manage, prioritise and report on. A **materiality assessment** is the structured process that identifies sustainability matters, evaluates them against defined criteria and documents which are material.

Three perspectives are in common use:

| Perspective | Question | Direction | Primary audience |
| --- | --- | --- | --- |
| **Impact materiality** | How does the organisation affect people and the environment? | Inside-out | Affected stakeholders, civil society, regulators, and (in some frameworks) investors |
| **Financial materiality** | How do sustainability matters affect the organisation's cash flows, performance, position and access to capital? | Outside-in | Investors, lenders and other creditors |
| **Double materiality** | Is the matter material from either perspective, or both? | Both | All users of sustainability information |

A matter is **double material** in common usage when it meets the criteria of impact materiality *or* financial materiality (or both). The two perspectives are assessed independently, then combined. They are also interdependent: an impact today (for example emissions) can become a financial effect tomorrow (carbon pricing, litigation, stranded assets).

**Dynamic materiality** is the idea that the significance of a topic changes over time as science, regulation, markets and stakeholder expectations change. A well-designed assessment therefore has refresh triggers, not only an annual calendar.

### Frameworks and Their Concepts of Materiality

Verify current text before citing, because several frameworks are being revised.

| Framework | Materiality concept | Key features |
| --- | --- | --- |
| GRI Standards (GRI 3, Material Topics) | Impact-focused: topics representing the organisation's most significant impacts on the economy, environment and people | Steps: understand context, identify actual and potential impacts, assess significance, prioritise. Severity takes precedence over likelihood for human rights impacts |
| ESRS (EU CSRD) | Double materiality: impact materiality and financial materiality, either sufficing | Impacts, risks and opportunities (IROs) assessed over short, medium and long term; process disclosed under the general disclosures standard |
| IFRS S1 and S2 (ISSB) | Financial (enterprise value): information is material if omitting, misstating or obscuring it could reasonably be expected to influence decisions of primary users | Entity-specific judgement, with industry guidance (such as SASB Standards) as a source of topics |
| TCFD-style climate risk assessment | Financial materiality of climate risks and opportunities | Scenario-based, forward-looking |
| ISO 26000, UN Guiding Principles, OECD Guidance | Impact- and severity-based due diligence | Prioritise by severity of harm to people |

**ESRS essentials.** Under the ESRS, impact materiality considers actual or potential, positive or negative impacts of the organisation on people or the environment over the short, medium or long term, including impacts connected to the value chain. The ESRS time horizons are:

- **Short term:** the reporting period (typically one year)
- **Medium term:** beyond the short term, up to five years
- **Long term:** more than five years

For negative impacts, **severity** is assessed on three dimensions: scale (gravity), scope (breadth, how widespread) and irremediable character (difficulty of reversing the harm). For potential impacts, likelihood is also considered. For potential negative human rights impacts, severity takes precedence over likelihood. Financial materiality concerns risks and opportunities that influence, or could reasonably be expected to influence, cash flows, development, performance, position, cost of capital or access to finance, assessed on magnitude and likelihood.

**Status of the EU standards.** The revised, simplified ESRS were reported as adopted by the European Commission in mid-2026, with scope narrowed by the Omnibus I Directive (Directive (EU) 2026/470) and with reliefs for the materiality assessment, such as a top-down approach and relief for undue cost or effort [Unverified: confirm the exact wording and application dates in the adopted delegated act and the Official Journal].

### Process

```mermaid
flowchart TD
    A["1. Understand context: business model, value chain, strategy, geographies"] --> B["2. Identify sustainability matters and IROs: actual and potential impacts, risks, opportunities"]
    B --> C["3. Engage stakeholders and experts"]
    C --> D["4. Assess impact materiality: severity and likelihood"]
    C --> E["5. Assess financial materiality: magnitude and likelihood"]
    D --> F["6. Apply thresholds and decision rules"]
    E --> F
    F --> G["7. Validate, challenge and approve through governance"]
    G --> H["8. Disclose methodology and material matters"]
    H --> I["9. Monitor triggers and refresh"]
    I -.-> B
```

**Step guidance**

1. **Understand context:** map the business model, activities, locations and the upstream and downstream value chain, including business relationships. Impacts frequently occur in the value chain rather than in own operations.
2. **Identify matters and IROs:** start from a long list (for example the ESRS list of sustainability matters, GRI topics, industry standards, regulatory requirements, the enterprise risk register, incident and grievance data, peer analysis, scenario analysis). Then describe concrete impacts, risks and opportunities, not just topic labels.
3. **Engage stakeholders:** affected stakeholders inform impacts; users of sustainability information (investors, lenders, regulators) inform financial relevance. Use experts as proxies for nature and future generations.
4. **Assess impact materiality:** rate severity (scale, scope, irremediability) and likelihood for each impact, separately for negative and positive impacts.
5. **Assess financial materiality:** rate magnitude and likelihood of financial effects over defined time horizons, linking them to cash flow and balance-sheet effects.
6. **Thresholds:** define quantitative or qualitative cut-offs and decision rules in advance. Document any override rules.
7. **Governance:** have results challenged by cross-functional management and approved by the board or audit committee, with evidence retained.
8. **Disclose:** describe the process, inputs, assumptions and the resulting material matters.
9. **Refresh:** reassess annually and on trigger events such as new regulation, an acquisition, a serious incident or a change in strategy.

### Assessment Scales and Scoring

#### Impact Severity

| Score | Scale (gravity) | Scope (breadth) | Irremediability |
| --- | --- | --- | --- |
| 1 | Minor, easily tolerated | Isolated, single site or few individuals | Fully and quickly reversible |
| 2 | Limited | Local | Reversible with modest effort |
| 3 | Moderate | Regional or a defined group | Reversible with significant effort or time |
| 4 | Serious | Wide | Hard to reverse |
| 5 | Severe or catastrophic | Systemic or global | Irreversible |

Severity can be aggregated in several ways. One common choice is the mean:

$$Sev = \frac{Sc + Sp + Ir}{3}$$

where $Sc$ is scale, $Sp$ is scope and $Ir$ is irremediability. Some organisations use the maximum to avoid masking a severe dimension. The method must be documented and applied consistently.

$$Imp = Sev \times L_I$$

$L_I$ is the likelihood (0 to 1) for potential impacts and equals 1 for actual impacts. Positive impacts are assessed on scale, scope and likelihood.

#### Financial Effect

$$Fin = M \times L_F$$

- $M$: magnitude of the financial effect (1 to 5), anchored to monetary bands tied to a relevant measure such as revenue, EBITDA or equity
- $L_F$: likelihood (0 to 1) over the relevant horizon

Example monetary anchors (hypothetical):

| Score | Effect on annual EBITDA |
| --- | --- |
| 1 | Below 0.5% |
| 2 | 0.5% to 1% |
| 3 | 1% to 3% |
| 4 | 3% to 7% |
| 5 | Above 7% |

#### Thresholds and Decision Rules

A matter is material if:

$$Imp \geq \tau_I \quad \text{or} \quad Fin \geq \tau_F$$

where $\tau_I$ and $\tau_F$ are the chosen thresholds. Typical rules include:

- **Severity override:** for potential negative human rights impacts, severity alone can determine materiality regardless of likelihood.
- **Regulatory override:** matters subject to mandatory disclosure may be treated as material by default unless a documented assessment shows otherwise.
- **Threshold sensitivity test:** re-run the assessment with thresholds shifted up and down to see which matters are borderline, and review those with extra scrutiny.

Scores are structured judgement, not measurement. Reasonable assessors can differ, so calibration sessions and documented rationale matter more than numerical precision.

### Worked Example

**Example**

All scores are hypothetical. Thresholds: $\tau_I = \tau_F = 2.5$. Override rule: potential negative impacts on people with severity of at least 3.0 are material irrespective of likelihood.

```python
from dataclasses import dataclass

THRESHOLD = 2.5
HR_SEVERITY_OVERRIDE = 3.0

@dataclass
class Topic:
    name: str
    scale: int
    scope: int
    irremediability: int
    impact_likelihood: float
    fin_magnitude: int
    fin_likelihood: float
    human_rights: bool = False

    def severity(self):
        return (self.scale + self.scope + self.irremediability) / 3

    def impact_score(self):
        return self.severity() * self.impact_likelihood

    def financial_score(self):
        return self.fin_magnitude * self.fin_likelihood

    def impact_material(self):
        if self.human_rights and self.severity() >= HR_SEVERITY_OVERRIDE:
            return True
        return self.impact_score() >= THRESHOLD

    def financial_material(self):
        return self.financial_score() >= THRESHOLD

    def result(self):
        i, f = self.impact_material(), self.financial_material()
        if i and f:
            return "Double material"
        if i:
            return "Impact only"
        if f:
            return "Financial only"
        return "Not material"

topics = [
    Topic("Climate change mitigation", 4, 5, 4, 1.0, 4, 0.8),
    Topic("Water use", 3, 2, 3, 0.7, 3, 0.5),
    Topic("Own workforce health and safety", 4, 2, 4, 0.4, 3, 0.5, True),
    Topic("Biodiversity", 2, 2, 3, 0.5, 2, 0.3),
    Topic("Business conduct and corruption", 3, 3, 3, 0.2, 4, 0.3),
    Topic("Consumer data privacy", 3, 4, 2, 0.5, 3, 0.4, True),
]

print(f"{'Topic':<34}{'Sev':>5}{'Imp':>6}{'Fin':>6}  Result")
for t in topics:
    print(f"{t.name:<34}{t.severity():>5.2f}{t.impact_score():>6.2f}{t.financial_score():>6.2f}  {t.result()}")
```

**Output**



```
Topic                               Sev   Imp   Fin  Result
Climate change mitigation          4.33  4.33  3.20  Double material
Water use                          2.67  1.87  1.50  Not material
Own workforce health and safety    3.33  1.33  1.50  Impact only
Biodiversity                       2.33  1.17  0.60  Not material
Business conduct and corruption    3.00  0.60  1.20  Not material
Consumer data privacy              3.00  1.50  1.20  Impact only
```

**Interpretation**

- **Climate change mitigation** passes both thresholds, so it is double material.
- **Own workforce health and safety** and **consumer data privacy** score below the impact threshold because their likelihood is low, but the severity override makes them impact material. Without the override, a likelihood-weighted score would have hidden serious potential harm to people.
- **Business conduct and corruption** has a higher financial score than impact score but stays below both thresholds under these assumptions. In a real assessment, a legal or regulatory override might still apply.
- **Water use** and **biodiversity** are not material on these inputs, but the water result is close enough to warrant a threshold sensitivity check. Where the business depends on a water-stressed location, scores should be reassessed at site level.

The numbers illustrate the mechanics only. They are not benchmarks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" role="img">
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="370" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Double Materiality Matrix (svg_diagram)</text>
<rect x="90" y="50" width="280" height="130" fill="#fcf3cf" stroke="#999999" stroke-width="1" />
<rect x="370" y="50" width="280" height="130" fill="#f5b7b1" stroke="#999999" stroke-width="1" />
<rect x="90" y="180" width="280" height="130" fill="#eaecee" stroke="#999999" stroke-width="1" />
<rect x="370" y="180" width="280" height="130" fill="#d6eaf8" stroke="#999999" stroke-width="1" />
<g font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">
<text x="100" y="68">Impact material only</text>
<text x="640" y="68" text-anchor="end">Double material</text>
<text x="640" y="298" text-anchor="end">Financial material only</text>
<text x="100" y="298">Below thresholds</text>
</g>
<circle cx="448.4" cy="84.8" r="7" fill="#1f618d" stroke="#ffffff" stroke-width="1" />
<circle cx="258" cy="212.8" r="7" fill="#1f618d" stroke="#ffffff" stroke-width="1" />
<circle cx="157.2" cy="249.2" r="7" fill="#1f618d" stroke="#ffffff" stroke-width="1" />
<circle cx="224.4" cy="278.8" r="7" fill="#1f618d" stroke="#ffffff" stroke-width="1" />
<circle cx="258" cy="240.8" r="7" fill="#e67e22" stroke="#ffffff" stroke-width="1" />
<circle cx="224.4" cy="232" r="7" fill="#e67e22" stroke="#ffffff" stroke-width="1" />
<g font-family="Arial, sans-serif" font-size="11" fill="#222222">
<text x="460" y="88">Climate change mitigation</text>
<text x="268" y="216">Water use</text>
<text x="268" y="245">Workforce health and safety</text>
<text x="167" y="266">Biodiversity</text>
<text x="234" y="283">Corruption</text>
<text x="214" y="236" text-anchor="end">Consumer data privacy</text>
</g>
<g font-family="Arial, sans-serif" font-size="10" fill="#555555" text-anchor="middle">
<text x="90" y="324">0</text>
<text x="370" y="324">2.5</text>
<text x="650" y="324">5</text>
<text x="80" y="313" text-anchor="end">0</text>
<text x="80" y="184" text-anchor="end">2.5</text>
<text x="80" y="54" text-anchor="end">5</text>
</g>
<text x="370" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Financial materiality score (magnitude x likelihood)</text>
<text x="38" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555" transform="rotate(-90 38 180)">Impact materiality score (severity x likelihood)</text>
<circle cx="110" cy="364" r="6" fill="#e67e22" />
<text x="122" y="368" font-family="Arial, sans-serif" font-size="11" fill="#555555">Orange: impact material through the severity override despite a score below the line (hypothetical data)</text>
</svg>

### Inputs and Evidence

| Input | Use |
| --- | --- |
| Stakeholder engagement | Evidence of actual impacts, expectations, priorities |
| Value chain mapping | Locates impacts and dependencies beyond own operations |
| Sector standards and peer analysis | Candidate topics and typical risks |
| Enterprise risk register | Financial likelihood and magnitude anchors |
| Incident, audit and grievance data | Evidence of actual impacts |
| Scenario analysis | Forward-looking, climate and nature risks and opportunities |
| Regulatory horizon | Emerging obligations that change magnitude or likelihood |
| Operational data (emissions, water, safety) | Quantifies scale and scope |
| Financial planning and forecasts | Translates effects into cash flow terms |

Evidence quality should be recorded for each score (for example measured, estimated or expert judgement). Scores based on weak evidence should be flagged for follow-up.

### Interaction Between Impact and Financial Materiality

- **Impact to financial:** an impact on climate or communities can create regulatory, litigation, reputational or supply risks.
- **Financial to impact:** a financial decision (for example a plant closure) creates social impacts.
- **Dependencies:** the organisation depends on natural and social resources (water, labour, ecosystem services). Loss of these creates financial risk, so dependencies should be identified alongside impacts.
- **Asymmetry:** a matter can be impact material without being financially material (for example a local community harm with no near-term cost). Under double materiality it is still reportable.
- **Avoid double counting:** record each IRO once, then tag its impact and financial dimensions.

### Governance, Controls and Assurance

- **Roles:** sustainability team (process owner), risk, finance, legal, operations, HR and procurement (scorers and challengers), board or committee (approval).
- **Documented methodology:** criteria, scales, thresholds, overrides, data sources, assumptions, scorer calibration.
- **Internal controls:** version control, review sign-off, evidence retention, reproducibility of the scoring.
- **Assurance:** assurance providers typically test the process (completeness of identification, consistency with the stated method, evidence for judgements) in addition to the outputs.
- **Disclosure content:** the process description, inputs, how stakeholder views were considered, the list of material matters, and changes since the previous assessment.

### Digital Maturity Dimension

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Workshop outputs in slides and spreadsheets, no audit trail |
| 2. Defined | Template scoring sheet, documented method |
| 3. Managed | Central IRO register, versioned scoring, evidence links |
| 4. Integrated | Register linked to the risk system, stakeholder data and reporting; automated heat maps and sensitivity tests |
| 5. Predictive | Continuous signals (regulatory, news, incident data) trigger re-scoring; scenario-driven materiality |

**Example: IRO register record**

```yaml
iro_id: IRO-E1-007
topic: Climate change mitigation
type: negative_impact          # negative_impact | positive_impact | risk | opportunity
nature: actual                 # actual | potential
description: "Scope 1 and 2 emissions from energy-intensive production"
value_chain_stage: own_operations
time_horizon: [short, medium, long]
impact_assessment:
  scale: 4
  scope: 5
  irremediability: 4
  likelihood: 1.0
  severity_method: mean
financial_assessment:
  magnitude: 4
  likelihood: 0.8
  link: "Carbon cost exposure and customer decarbonisation requirements"
evidence:
  - { type: measured, ref: "emissions-inventory-2025" }
  - { type: expert_judgement, ref: "workshop-2026-03" }
decision:
  material: true
  basis: [impact_threshold, financial_threshold]
  approved_by: "Sustainability Committee"
  approved_on: "2026-09-10"
version: 3
```

**Digital practice:** keep scoring logic separate from inputs, log every change with author and date, store evidence references, and automate sensitivity runs so threshold choices are tested, not asserted.

### Common Pitfalls and Good Practices

**Key Points**

- **Topics instead of IROs:** assessing broad labels ("climate") rather than specific impacts, risks and opportunities hides what is material and why.
- **Own operations only:** omitting upstream and downstream impacts understates materiality, particularly for human rights and supply chain matters.
- **Likelihood masking severity:** multiplying low likelihood by high severity can hide serious potential harm to people; use a severity-first rule for human rights impacts.
- **Financial blind spots:** treating financial materiality as "does it appear in the risk register?" misses dependencies and slow-building effects; test over short, medium and long horizons.
- **Unanchored scales:** vague scores differ between assessors; anchor magnitude to financial measures and severity to defined descriptions.
- **Threshold tuning:** thresholds set after seeing results look like reverse engineering; set rules first and test sensitivity.
- **Biased stakeholder input:** weighting only easily reached groups biases outcomes; include affected stakeholders and proxies for silent ones.
- **One-off exercise:** a static assessment ages quickly; define refresh triggers.
- **Over-reporting or under-reporting:** disclosing everything defeats prioritisation; excluding matters without a documented rationale creates assurance and legal risk.
- **Inconsistent narrative:** the material matters, strategy, targets and risk disclosures should align and reconcile.
- **Black-box AI scoring:** automated scoring or text analysis can accelerate evidence gathering, but outputs need human review, documented limits and bias checks.

### Conclusion

Materiality assessment converts a large universe of sustainability topics into a defensible, evidence-based priority list. Impact materiality looks outward at effects on people and the environment, financial materiality looks inward at effects on enterprise value, and double materiality combines both. A strong assessment works at the level of specific impacts, risks and opportunities, uses anchored scales and pre-set decision rules (including a severity-first rule for human rights), tests threshold sensitivity, and is governed, evidenced and refreshed as conditions change. Standards continue to evolve, so organisations should confirm the current text of the frameworks they report under.

**Sources**

- [KPMG Belgium: Revised ESRS now final](https://kpmg.com/be/en/insights/sustainability/revised-esrs-now-final.html)
- [Cooley: European Commission adopts revised EU CSRD reporting standards](https://www.cooley.com/news/insight/2026/2026-07-21-european-commission-adopts-revised-eu-csrd-reporting-standards)

**Related Topics**

- Stakeholder identification and engagement
- Value chain mapping and due diligence scoping
- Human rights impact assessment and severity analysis
- Climate scenario analysis and financial quantification
- Nature and biodiversity dependency and impact assessment
- Sustainability business case and value creation
- Enterprise risk management integration with sustainability risks
- Disclosure of materiality process and assurance readiness
- Target setting and transition planning for material matters
- Internal controls for sustainability data