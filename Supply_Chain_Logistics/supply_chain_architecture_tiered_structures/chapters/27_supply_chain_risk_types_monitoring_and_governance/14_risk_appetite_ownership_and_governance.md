## Risk Appetite, Ownership, and Governance


### Definition and Scope

Risk appetite is the aggregate level and type of supply chain risk an organization is willing to accept in pursuit of its strategic and operational objectives. Ownership defines which role or function is formally accountable for identifying, monitoring, and responding to a given risk category. Governance is the structural and procedural framework — committees, decision rights, escalation paths, and reporting cadences — that operationalizes risk appetite into consistent, auditable decision-making across the organization.

These three concepts form a hierarchy: appetite sets the boundary conditions, ownership assigns accountability within those boundaries, and governance provides the mechanism that enforces both.

### Risk Appetite Framework

**Key Points**

- Risk appetite is typically expressed along multiple dimensions rather than a single scalar value: financial exposure, service-level impact, reputational impact, and regulatory/compliance exposure
- Risk appetite statements should be quantifiable where possible (e.g., "no single supplier may represent more than 25% of category spend without an approved exception") rather than purely qualitative
- Risk tolerance is distinct from risk appetite: appetite is the target state; tolerance is the acceptable variance around that target before triggering action
- Appetite should be reviewed and re-approved periodically (typically annually) and after major disruption events

**Risk Appetite Statement Components**

| Dimension | Example Statement | Measurable Threshold |
| --- | --- | --- |
| Supplier Concentration | Limit single-source dependency for critical components | No supplier > 30% of category spend |
| Geographic Concentration | Limit exposure to single-region disruption | No region > 40% of total sourcing volume for critical SKUs |
| Financial Exposure | Cap potential loss from supplier failure | Maximum acceptable loss per event: defined ceiling as % of category budget |
| Service Continuity | Maintain fulfillment during disruption | Minimum 95% order fill rate during declared disruption events |
| Compliance | Zero tolerance for sanctioned-entity engagement | Zero exceptions; automatic disqualification |

[Inference] Organizations with higher supply chain maturity tend to express risk appetite in quantifiable, auditable thresholds rather than narrative statements, since quantifiable thresholds are what enable automated monitoring systems to trigger governance action without manual interpretation.

### Ownership Models

Supply chain risk ownership is typically distributed using one of three structural models:

**Centralized Ownership**

A single Chief Supply Chain Risk Officer or equivalent function owns all risk categories across the enterprise. This maximizes consistency but can create bottlenecks and reduce category-specific expertise in risk assessment.

**Federated Ownership**

Risk ownership is distributed to category managers, regional leads, or business unit heads, with a central risk function providing standards, tooling, and aggregation. This is the most common model in large, multi-category supply chains.

**Hybrid Ownership**

Strategic and cross-cutting risks (geopolitical, cyber, ESG) are centrally owned, while operational and tactical risks (single-supplier delivery variance, quality nonconformance) are owned at the category or site level.

```mermaid
flowchart TD
    A[Board / Executive Risk Committee] --> B[Chief Supply Chain Risk Officer]
    B --> C[Central Risk Function: Standards, Tooling, Aggregation]
    C --> D[Category Manager: Electronics]
    C --> E[Category Manager: Raw Materials]
    C --> F[Regional Lead: APAC]
    C --> G[Regional Lead: EMEA]
    D --> H[Tier N Supplier Risk Owners]
    E --> H
    F --> H
    G --> H
    H --> I[Operational Risk Register]
    I --> C
```

### Three Lines of Defense Model

The most widely adopted governance structure for supply chain risk borrows from enterprise risk management's three lines model:

1. **First Line — Operational Management**: Category managers, buyers, and site operations teams who own day-to-day risk identification and initial response within their function.
2. **Second Line — Risk and Compliance Oversight**: A dedicated supply chain risk function that sets policy, defines risk appetite thresholds, monitors aggregate exposure, and challenges first-line assessments.
3. **Third Line — Internal Audit**: Independent assurance that the first and second lines are operating as designed, typically reporting directly to the audit committee or board.

This separation prevents the common failure mode where the function generating a risk (e.g., procurement chasing cost savings via single-sourcing) is also the sole function assessing whether that risk is acceptable.

### Governance Structures and Cadence

**Committee Structure**

| Committee | Typical Membership | Cadence | Decision Authority |
| --- | --- | --- | --- |
| Operational Risk Review | Category managers, planners | Weekly | Tier 3 issue resolution |
| Supply Chain Risk Committee | VP Supply Chain, Risk Lead, Procurement Heads | Monthly | Tier 2 escalations, appetite exceptions |
| Enterprise Risk Committee | CFO, COO, Chief Risk Officer | Quarterly | Tier 1 strategic risk, appetite revision |
| Board Risk Committee | Board members, CEO | Semi-annual/Annual | Appetite ratification, material risk disclosure |

**Example: Escalation Against a Risk Appetite Breach**

A procurement category manager identifies that a critical component's single-source dependency has grown to 35% of category spend, breaching the appetite threshold of 30% set in the risk appetite statement. Per the governance framework: the category manager (first line) logs the breach in the risk register and raises it to the Supply Chain Risk Committee (second line) at the next monthly cycle. The committee evaluates whether to approve a time-bound exception (e.g., pending qualification of a second supplier) or mandate immediate diversification. If the exception carries financial exposure above the committee's delegated authority, it escalates further to the Enterprise Risk Committee for approval, with the decision and rationale logged for the next Internal Audit review cycle (third line).

### RACI Model for Risk Governance

A RACI (Responsible, Accountable, Consulted, Informed) matrix is the standard tool for clarifying ownership ambiguity across governance tiers:

| Activity | Category Manager | Risk Function | Risk Committee | Board |
| --- | --- | --- | --- | --- |
| Identify operational risk | R | C | I | — |
| Assess against appetite | C | R/A | I | — |
| Approve appetite exception | I | C | R/A | I |
| Revise risk appetite statement | I | C | C | R/A |
| Independent assurance review | I | I | I | A (via audit) |

R = Responsible (does the work), A = Accountable (owns the outcome), C = Consulted (input sought), I = Informed (kept updated).

### Illustration: Risk Governance Escalation Hierarchy (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380">
\<style\>
.box { fill: #f4f6f8; stroke: #34495e; stroke-width: 1.5; }
.boxTier1 { fill: #fdecea; stroke: #c0392b; stroke-width: 1.5; }
.boxTier2 { fill: #fef5e7; stroke: #b9770e; stroke-width: 1.5; }
.boxTier3 { fill: #eafaf1; stroke: #1e8449; stroke-width: 1.5; }
.txt { font-family: Arial, sans-serif; font-size: 13px; fill: #1c2833; text-anchor: middle; }
.lbl { font-family: Arial, sans-serif; font-size: 11px; fill: #566573; text-anchor: middle; }
.arrow { stroke: #34495e; stroke-width: 1.5; marker-end: url(#arrowhead2); fill: none; }
\</style\>
<text x="450" y="24" class="lbl" font-size="14" font-weight="bold">Risk Governance Escalation Hierarchy (svg_diagram)</text>
<rect x="350" y="45" width="200" height="45" class="boxTier1" rx="6" />
<text x="450" y="72" class="txt">Board Risk Committee</text>
<rect x="350" y="115" width="200" height="45" class="boxTier1" rx="6" />
<text x="450" y="142" class="txt">Enterprise Risk Committee</text>
<rect x="350" y="185" width="200" height="45" class="boxTier2" rx="6" />
<text x="450" y="212" class="txt">Supply Chain Risk Committee</text>
<rect x="350" y="255" width="200" height="45" class="boxTier3" rx="6" />
<text x="450" y="282" class="txt">Operational Risk Review</text>
<rect x="120" y="255" width="180" height="45" class="box" rx="6" />
<text x="210" y="282" class="txt">Category Managers</text>
<rect x="600" y="255" width="180" height="45" class="box" rx="6" />
<text x="690" y="282" class="txt">Regional / Site Leads</text>
<rect x="350" y="325" width="200" height="45" class="box" rx="6" />
<text x="450" y="352" class="txt">Internal Audit (3rd Line)</text>
<path d="M450,90 L450,115" class="arrow" />
<path d="M450,160 L450,185" class="arrow" />
<path d="M450,230 L450,255" class="arrow" />
<path d="M210,255 L400,235" class="arrow" />
<path d="M690,255 L500,235" class="arrow" />
<path d="M550,300 L500,325" class="arrow" stroke-dasharray="4,3" />
<path d="M300,155 L350,200" class="arrow" stroke-dasharray="4,3" />
<text x="330" y="185" class="lbl">Assurance</text>
</svg>

### Common Pitfalls

- **Undefined appetite thresholds**: qualitative statements like "we prefer diversified sourcing" cannot be monitored or enforced systematically and lead to inconsistent exception approvals across categories.
- **Ownership gaps at tier boundaries**: sub-tier (Tier 2/3) supplier risk often falls into an accountability gap where no function has explicit ownership, since direct commercial relationships sit only with Tier 1 suppliers.
- **Governance theater**: committees that meet on cadence but lack actual decision authority (all real decisions made informally beforehand) undermine the audit trail and third-line assurance value.
- **Static appetite in dynamic conditions**: failing to revisit risk appetite after a major disruption (e.g., a pandemic-driven supply shock) leaves thresholds calibrated to a risk environment that no longer exists.

[Unverified] The specific committee cadences and RACI assignments shown above reflect common industry practice patterns rather than a universal standard; actual governance structures vary by regulatory environment, company size, and industry (e.g., pharmaceutical and defense supply chains typically impose additional statutory governance layers not reflected in a generic model).

### Next Steps

- Risk Register Design and Maintenance Practices
- Supplier Segmentation and Tiering Methodologies
- Business Continuity Planning and Disruption Response Playbooks
- ESG and Regulatory Risk Integration into Supply Chain Governance
- Key Risk Indicator (KRI) Design for Supply Chain Committees
- Internal Audit Frameworks for Supply Chain Risk Assurance