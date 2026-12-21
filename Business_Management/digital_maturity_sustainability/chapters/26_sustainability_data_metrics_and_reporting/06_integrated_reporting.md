## Integrated Reporting


### Overview

Integrated reporting (IR) is a corporate reporting approach that explains in one concise communication how an organization's strategy, governance, performance and prospects lead to the **creation, preservation or erosion of value** over the short, medium and long term. It is defined by the **International Integrated Reporting Framework** (the IR Framework). It rests on **integrated thinking**, meaning that management actively considers the relationships between its operating units and the resources and relationships it uses and affects.

Integrated reporting differs from adjacent disclosure regimes in several ways:

- It is **principles-based**. It does not prescribe metrics, thresholds or a fixed table of datapoints.
- Its focus is **connectivity**: how strategy, risks, performance and outlook relate to one another and to the financial statements.
- Its main intended audience is providers of financial capital, although the information is useful to other stakeholders too.
- The resulting report is meant to be **concise**. It is a communication that links to detailed reports rather than replacing them.

In a digital maturity context, integrated reporting is as much a **data and governance challenge** as a writing exercise. Connected narrative requires connected data, with a single source of truth, controlled metrics and traceable lineage between financial and non-financial information.

**Key Points**

- The IR Framework is built on three fundamental concepts: value creation (and preservation and erosion), the capitals, and the value creation process.
- It has seven Guiding Principles and eight Content Elements that structure the report.
- The IR Framework is a **voluntary** framework that is now maintained by the IFRS Foundation, alongside IFRS S1/S2 and the IASB's management commentary guidance.
- Integrated thinking, not report layout, is what makes the output credible.
- Connectivity is a data-architecture requirement: metrics must link coherently to financial results, strategy and risk.
- Details of the institutional and regulatory position are moving, so the status section below reflects the position as of 6 October 2026.

### Core Concepts

#### Value Creation, Preservation and Erosion

Value is not only financial profit. The IR Framework describes value created for the organization and for others, in the form of increases, decreases or transformations of the **capitals** caused by the organization's activities and outputs. Value can be created, preserved or eroded. Reporting only one direction (typically positive outcomes) gives an incomplete picture.

#### The Capitals

The capitals are stocks of value that are inputs to the business model and are affected by its outcomes. The IR Framework provides six categories as a reference, but organizations are not required to adopt these categories or structure the report around them:

| Capital | Meaning | Example metrics |
| --- | --- | --- |
| Financial | Funds available for production or provided by financing | Liquidity, leverage, return on capital |
| Manufactured | Physical objects used in production | Plant utilization, asset condition, capacity |
| Intellectual | Knowledge-based intangibles | R&D intensity, patents, systems and protocols |
| Human | People's competencies, capabilities and motivation | Training hours, retention, safety rate |
| Social and relationship | Institutions and relationships within and between communities and stakeholder groups | Customer satisfaction, supplier relationships, licence to operate |
| Natural | Environmental resources and processes | Emissions, water use, biodiversity impact |

Capitals can be modeled as stocks that change through activities. As a **modeling convention** (not a requirement of the IR Framework), the stock of capital $k$ in period $t+1$ can be expressed as:

$$C_{k,t+1} = C_{k,t} + \sum_j a_{k,j} - \sum_j d_{k,j} + \tau_k$$

where $a_{k,j}$ are additions, $d_{k,j}$ are depletions or erosion, and $\tau_k$ is the net effect of transformations between capitals. For many capitals (for example social and relationship capital) the stock cannot be measured as a single number, so the model serves as a thinking tool and a design aid for KPI selection.

#### The Value Creation Process

The IR Framework describes a process in which the capitals are inputs, the **business model** transforms them through activities into outputs, and outcomes then affect the capitals again. The process operates within an external environment and is shaped by governance, risks and opportunities, strategy and resource allocation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img">
<text x="380" y="20" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Value Creation Process (svg_diagram)</text>
<rect x="10" y="32" width="740" height="334" rx="10" fill="none" stroke="#6b7280" stroke-dasharray="6 4" />
<text x="380" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">External environment, risks and opportunities</text>
<rect x="30" y="60" width="700" height="30" rx="5" fill="#e5e7eb" stroke="#374151" />
<text x="380" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Governance: oversight of strategy, resource allocation and the business model</text>
<rect x="30" y="108" width="150" height="132" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="105" y="128" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Capitals (inputs)</text>
<text x="105" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Financial</text>
<text x="105" y="164" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Manufactured</text>
<text x="105" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Intellectual</text>
<text x="105" y="196" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Human</text>
<text x="105" y="212" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Social and relationship</text>
<text x="105" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Natural</text>
<rect x="210" y="108" width="190" height="132" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="305" y="128" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Business model</text>
<text x="305" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Mission and vision</text>
<text x="305" y="172" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Activities and interactions</text>
<text x="305" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Dependencies on capitals</text>
<text x="305" y="212" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Trade-offs between capitals</text>
<rect x="430" y="108" width="130" height="132" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="495" y="128" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Outputs</text>
<text x="495" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Products, services,</text>
<text x="495" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">by-products</text>
<text x="495" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">and waste</text>
<rect x="590" y="108" width="140" height="132" rx="6" fill="#fbcfe8" stroke="#9d174d" />
<text x="660" y="128" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Outcomes</text>
<text x="660" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Internal and external</text>
<text x="660" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">effects on the capitals,</text>
<text x="660" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">positive and negative</text>
<line x1="180" y1="174" x2="208" y2="174" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="400" y1="174" x2="428" y2="174" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="560" y1="174" x2="588" y2="174" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<path d="M660 240 L660 268 L105 268 L105 242" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<text x="380" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Feedback: capitals are increased, decreased or transformed</text>
<rect x="30" y="300" width="700" height="52" rx="5" fill="#f3f4f6" stroke="#374151" />
<text x="380" y="321" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Strategy and resource allocation, performance, outlook</text>
<text x="380" y="340" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Considered over the short, medium and long term</text>
</svg>

#### The Seven Guiding Principles

| Principle | Practical meaning |
| --- | --- |
| Strategic focus and future orientation | Show how strategy relates to value creation and to the use of the capitals |
| Connectivity of information | Show the combination, interrelatedness and dependencies between factors affecting value creation |
| Stakeholder relationships | Show the nature and quality of relationships with key stakeholders and how their needs are addressed |
| Materiality | Disclose matters that substantively affect the ability to create value in the short, medium and long term |
| Conciseness | Include enough context without unnecessary detail, linking to other sources where needed |
| Reliability and completeness | Include all material matters, positive and negative, in a balanced way and free from material error |
| Consistency and comparability | Present information consistently over time and in a way that enables comparison with other organizations |

#### The Eight Content Elements

The Content Elements are interrelated and are not intended to be a fixed report outline or a set of siloed sections:

1. **Organizational overview and external environment**: what the organization does and under what circumstances it operates.
2. **Governance**: how the governance structure supports the ability to create value.
3. **Business model**: the system of inputs, activities, outputs and outcomes.
4. **Risks and opportunities**: specific risks and opportunities affecting value creation, and how they are managed.
5. **Strategy and resource allocation**: where the organization wants to go and how it intends to get there.
6. **Performance**: achievement of strategic objectives and outcomes for the capitals.
7. **Outlook**: expected challenges and uncertainties, and potential implications for the business model and performance.
8. **Basis of preparation and presentation**: how the matters included were determined, quantified and evaluated, including the reporting boundary.

The 2021 revision of the IR Framework also asks for a **statement from those charged with governance** acknowledging their responsibility for the integrity of the report. The statement should say whether, in their opinion, the report is presented in accordance with the IR Framework, or explain which steps are being taken to reach that position.

#### Reporting Boundary and Time Horizons

The reporting boundary of an integrated report extends beyond the financial reporting entity. It includes risks, opportunities and outcomes attributable to or associated with other entities and stakeholders that materially affect the organization's ability to create value. Time horizons (short, medium, long) are defined by the organization and should be explained.

### Institutional Landscape and Status (as of 6 October 2026)

- The IR Framework was first published in 2013, and the IASB and the ISSB assumed responsibility for it when the Value Reporting Foundation merged with the IFRS Foundation in August 2022. [ifrs](https://ifrs.org/issued-standards/ir-framework)
- The Chairs of the IASB and ISSB have committed long term to developing a corporate reporting framework that incorporates principles and concepts from the current IR Framework, and encourage companies to keep adopting it during the transition. At the time of consolidation, the IR Framework was positioned initially as a voluntary resource for preparers. [ifrs](https://ifrs.org/issued-standards/ir-framework)[ifrs](https://integratedreporting.ifrs.org/?p=31687)
- In 2024 the ISSB decided not to start a specific project on integration in reporting at that time, but said it would monitor developments and might include it in a future agenda consultation. [ifrs](https://integratedreporting.ifrs.org/?p=32220)
- The Integrated Reporting and Connectivity Council (IRCC) held its final session on 16 April 2026, because its mandate is being integrated into the IFRS Advisory Council, whose terms of reference have been amended to include integrated thinking and reporting. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/april/ircc/meeting-summary.pdf)
- The standalone Integrated Reporting Training Partner Programme is due to transition into the ISSB Training Partner Programme at the end of 2026, with IR modules delivered within ISSB disclosure training. [ifrs](https://www.ifrs.org/content/ifrs/home/issued-standards/integrated-reporting/training.html)[ifrs](https://www.ifrs.org/issued-standards/integrated-reporting/training/)
- The ISSB Vice-Chair has described an integrated report as a good, though not the only, home for ISSB disclosures, with integrated thinking as a strong basis for applying the Standards. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/april/ircc/meeting-summary.pdf)
- Adoption indicators reported to the IRCC include 1,225 self-declared integrated reporters in Japan as of 2025, roughly 20% growth in IR Framework reporters since 2022, and 41 jurisdictions that are adopting or have decided on ISSB Standards. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/april/ircc/meeting-summary.pdf)
- The IASB has completed its Management Commentary Practice Statement, and IFRS 18 has a required effective date of 1 January 2027. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/april/ircc/meeting-summary.pdf)
- Members of the IRCC disagreed on the future of the framework: some wanted further development (for example on capitals, connectivity and outlook), while others saw it as a distinct document standing alongside IFRS Standards. Whether and when the IR Framework text will be updated to reflect IFRS S1 and S2 is [Unverified], because no published timetable was found. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/april/ircc/meeting-summary.pdf)

```mermaid
timeline
    title Institutional History of the IR Framework
    2010 : IIRC formed
    2013 : International IR Framework first published
    2021 : IR Framework revised, IIRC and SASB combine as the Value Reporting Foundation
    2022 : Value Reporting Foundation consolidated into the IFRS Foundation
    2024 : ISSB decides against a dedicated integration project and keeps monitoring
    2026 : IRCC mandate moves to the IFRS Advisory Council, training programme moves to the ISSB programme at year end
```

### Relationship to Other Frameworks and Standards

| Framework or standard | Primary audience | Materiality lens | Status | Relationship to integrated reporting |
| --- | --- | --- | --- | --- |
| IR Framework | Providers of financial capital, useful to all stakeholders | Matters that substantively affect the ability to create value over time | Voluntary framework | Provides the integrating narrative and integrated thinking |
| IFRS S1 and S2 (ISSB) | Investors and other capital providers | Enterprise value, information that could reasonably influence investor decisions | Applied where jurisdictions adopt them | Can be reported within an integrated report |
| ESRS under the CSRD (EU) | Wide stakeholder group | Double materiality (impact and financial) | Mandatory for in-scope companies, with scope and content revised in 2026 | Sustainability statement must remain a clearly identifiable section of the management report |
| GRI Standards | Multiple stakeholders | Impact materiality | Voluntary | Source of impact metrics that can feed the report |
| IASB Management Commentary Practice Statement | Users of financial statements | Information that could influence decisions of those users | Applied where jurisdictions require or encourage it | Closely related complement that explains financial performance |
| SASB Standards | Investors | Industry-specific financial materiality | Now maintained by the ISSB as implementation guidance | Source of industry metrics |

Practical points when combining these:

- **EU companies**: the sustainability statement under the CSRD must be identifiable within the management report. An integrated report can reference or contain it, but its structure should not obscure that required section.
- **ISSB jurisdictions**: integrated reporting can organize the narrative while IFRS S1 and S2 supply the required disclosures. The report should avoid obscuring material information in a long document.
- **Multiple regimes**: use one metric register and one set of calculations, then render the results for each regime. This is more reliable than preparing separate documents by hand.

### Preparing an Integrated Report

```mermaid
flowchart TD
    A[Define scope, reporting boundary and time horizons] --> B[Assess materiality for value creation]
    B --> C[Map the value creation model<br/>capitals, business model, outputs, outcomes]
    C --> D[Select and define metrics<br/>per capital and per strategic objective]
    D --> E[Collect data through controlled processes]
    E --> F[Check connectivity<br/>financial results, KPIs, risks, strategy]
    F --> G[Draft report against the eight Content Elements]
    G --> H[Review by finance, sustainability, risk and legal]
    H --> I[Assurance and governance sign-off<br/>statement of responsibility]
    I --> J[Publish in human and machine-readable formats]
    J --> K[Collect feedback and refine the model]
    F -- gaps --> D
    H -- corrections --> G
    K --> B
```

#### Step Details

1. **Scope and boundary**: decide which entities, value chain relationships and time horizons the report covers, and document the reasoning.
2. **Materiality for value creation**: identify matters that substantively affect the organization's ability to create value. Record who was consulted, how matters were prioritized, and the review cycle.
3. **Value creation model**: map which capitals the organization depends on, how activities transform them, and where trade-offs occur.
4. **Metrics**: choose a small number of metrics that evidence strategy and outcomes for each material capital. Prefer established definitions from recognized standards where available.
5. **Data and controls**: apply the same level of data governance used for financial reporting to non-financial metrics (ownership, definitions, controls and evidence).
6. **Connectivity review**: test that figures, narratives and risks tell one consistent story and reconcile to the financial statements where relevant.
7. **Drafting and review**: write concisely, link to supporting detail, and avoid copying content from other reports.
8. **Governance and assurance**: obtain the statement from those charged with governance, and decide the scope of any external assurance.
9. **Publication**: publish accessible and machine-readable versions, and keep versions traceable.

### Report Structure Template

Integrated reports vary widely in layout. The table below maps the Content Elements to typical disclosures and data sources:

| Content Element | Typical disclosures | Typical data sources |
| --- | --- | --- |
| Organizational overview and external environment | Activities, markets, operating context, key external trends | Strategy documents, market research |
| Governance | Board oversight, remuneration links to strategy, ethics | Governance records, remuneration reports |
| Business model | Inputs, activities, outputs, outcomes | Finance, operations, sustainability teams |
| Risks and opportunities | Principal risks, opportunities, mitigations | Enterprise risk register |
| Strategy and resource allocation | Strategic objectives, capital allocation, targets | Strategy, planning, budgeting |
| Performance | KPIs by capital, financial results, progress against targets | Finance systems, sustainability data platform |
| Outlook | Expected challenges and uncertainties, implications | Scenario analysis, planning |
| Basis of preparation and presentation | Materiality process, boundary, frameworks used | Reporting policy, methodology notes |

### Data Architecture for Connectivity

Connectivity means that a reader (or a machine) can trace relationships between strategy, risk, performance indicators and financial results. In practice this requires:

- A **metric register** where every KPI has a definition, unit, period type, boundary, owner, source system, linked capital, linked strategic objective, controls and assurance status.
- **Linked financial references** so that non-financial metrics can be related to financial line items (for example revenue, energy cost, capital expenditure).
- **Consistent boundaries and periods** across financial and non-financial data.
- **Versioned definitions** so that restatements and methodology changes are visible.
- **A shared calendar** so that finance and sustainability closes are coordinated.

**Example**

A metric register entry (the field names are an illustrative design, not a standard schema):

```yaml
- id: NAT-001
  name: Gross Scope 1 and 2 greenhouse gas emissions
  capital: natural
  unit: tCO2e
  period_type: duration
  boundary: operational control
  owner: Head of Sustainability
  source_system: energy-management-platform
  linked_strategy_objective: decarbonise operations
  linked_financial_items: [revenue, energy_cost]
  value_creation_link: >
    Exposure to carbon pricing and efficiency of operations
  controls: [CTRL-ENV-04]
  assurance: limited
```

A small calculation shows a connectivity link between natural and financial capital, using hypothetical figures of 21,100 tCO₂e, revenue of €450 million and an internal carbon price of €80 per tonne:

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Metric:
    metric_id: str
    capital: str
    value: float
    unit: str


def intensity_per_million(numerator: float, revenue_eur: float) -> float:
    """Express a non-financial metric per EUR million of revenue."""
    return numerator / (revenue_eur / 1_000_000)


def carbon_cost_exposure(emissions_t: float, price_eur_per_t: float) -> float:
    """Indicative cost exposure at an internal carbon price."""
    return emissions_t * price_eur_per_t


scope12 = Metric("NAT-001", "natural", 21_100, "tCO2e")
revenue = 450_000_000.0
price = 80.0

intensity = intensity_per_million(scope12.value, revenue)
exposure = carbon_cost_exposure(scope12.value, price)

print(f"Intensity: {intensity:.1f} tCO2e per EUR million revenue")
print(f"Exposure at EUR {price:.0f}/t: EUR {exposure:,.0f} "
      f"({exposure / revenue:.3%} of revenue)")
```

**Output**

```text
Intensity: 46.9 tCO2e per EUR million revenue
Exposure at EUR 80/t: EUR 1,688,000 (0.375% of revenue)
```

The intensity ratio is:

$$I = \frac{E}{R / 10^{6}}$$

where $E$ is emissions in tCO₂e and $R$ is revenue in euros. Such ratios are only meaningful when numerator and denominator share the same boundary and period, which is why the register records both.

### Illustrative Capital-Based Scorecard

The figures below are **hypothetical** and only demonstrate the format. Showing negative movements and trade-offs is part of a balanced report:

| Capital | Strategic objective | Indicator | Prior year | Current year | Movement and trade-off note |
| --- | --- | --- | --- | --- | --- |
| Financial | Sustain returns | Operating margin | 11.2% | 11.9% | Margin gain partly from deferred maintenance spend |
| Manufactured | Improve reliability | Unplanned downtime (hours) | 410 | 320 | Reduced after sensor investment |
| Intellectual | Build low-carbon product range | R&D spend (% of revenue) | 2.1% | 2.6% | Higher spend lowered short-term margin |
| Human | Safe, skilled workforce | Lost-time injury frequency rate | 1.4 | 1.1 | Training programme extended |
| Social and relationship | Strengthen supply chain | Share of spend with audited suppliers | 58% | 67% | Some suppliers exited |
| Natural | Cut operational emissions | Scope 1 and 2 (tCO₂e) | 23,400 | 21,100 | Decline partly due to lower production volume |

### Assurance and Governance

- **Statement of responsibility**: the IR Framework expects those charged with governance to acknowledge responsibility for the integrity of the report.
- **Assurance scope**: assurance can be applied to selected indicators, to the whole integrated report, or to the underlying processes. The scope should be stated clearly to avoid implying more comfort than was obtained.
- **Standards**: assurance engagements on sustainability information commonly use ISAE 3000 (Revised) or the newer ISSA 5000 issued by the IAASB, which is understood to apply to periods beginning on or after 15 December 2026. Jurisdictions adopt assurance standards individually, so applicability should be confirmed locally.
- **Controls**: a documented control environment for non-financial data (definitions, reconciliations, approvals and evidence) is a prerequisite for credible assurance.

### Digital Delivery

- **Accessible web and PDF formats** should be derived from one source so that figures cannot diverge between versions.
- **Machine-readable formats**: where an integrated report forms part of an annual financial report for an EU issuer, the ESEF (European Single Electronic Format) applies. ESEF requires XHTML reports with Inline XBRL tagging of consolidated IFRS financial statements. Tagging of sustainability statements in this format is still being developed and its start date is not settled, so a metric register aligned to the relevant taxonomy concepts is a practical way to stay ready.
- **Data reuse**: structured metric data supports internal analytics, investor requests and consistent reporting to several regimes.
- **Analysis tools**: AI-assisted analysis is increasingly used to review and compare reports. It does not replace controls over the underlying data. The IRCC discussions noted AI as both an opportunity and a challenge for the field.

### Digital Maturity Model for Integrated Reporting

| Level | Description | Typical characteristics |
| --- | --- | --- |
| 1. Compiled | A report assembled from separate documents | Separate financial and sustainability teams, late reconciliation |
| 2. Coordinated | Shared timetable and common materiality | Spreadsheets, manual consolidation, inconsistent definitions |
| 3. Integrated data | Central metric register and data platform | Defined owners, linked financial references, documented controls |
| 4. Connected and controlled | Connectivity checks, assurance-ready evidence | Automated reconciliations, versioned definitions, review workflows |
| 5. Decision-integrated | Same data used for strategy, risk, performance management and reporting | Scenario analysis, near-real-time dashboards, reuse across regimes |

### Common Pitfalls

1. **Report as a compilation**: placing sustainability, financial and governance sections side by side without showing how they relate.
2. **Length over clarity**: an integrated report is meant to be concise, and the volume of disclosures often grows when several regimes are combined.
3. **Capitals as decoration**: presenting six capitals mechanically when only some are material, or forcing the entity's activities into the categories.
4. **One-sided reporting**: describing positive outcomes only, rather than erosion and trade-offs.
5. **Boundary mismatch**: mixing consolidated financial data with data from a different operational boundary.
6. **No integrated thinking**: producing the report as a communications exercise detached from management decisions. Reporters in some jurisdictions refer to integrated thinking only implicitly, which makes its effect harder to see.
7. **Unclear status claims**: stating compliance with the IR Framework without a basis of preparation or governance statement.
8. **Uncontrolled metrics**: definitions that change between years without disclosure.

### Implementation Checklist

1. Confirm which regimes apply (for example IFRS S1/S2 jurisdiction rules, ESRS under the CSRD, local listing rules) and which are voluntary.
2. Decide the reporting boundary, time horizons and report location (standalone or within the annual report).
3. Run a materiality process focused on value creation and record the outcome.
4. Build the value creation model and identify the relevant capitals and trade-offs.
5. Create the metric register with owners, definitions, controls and links to financial data.
6. Align finance and sustainability calendars and reconciliations.
7. Draft against the Content Elements, keeping the report concise and cross-referring to detail.
8. Obtain the statement from those charged with governance and agree the assurance scope.
9. Publish in accessible and machine-readable formats from a single source.
10. Review feedback annually and update the model, metrics and boundary as the strategy changes.

**Conclusion**

Integrated reporting links strategy, governance, performance and outlook into one account of how an organization creates, preserves or erodes value. The IR Framework now sits within the IFRS Foundation alongside the ISSB and IASB, which have pledged to use its principles, and it remains voluntary. Its usefulness does not depend on a particular regulatory trigger. It depends on integrated thinking, a controlled metric register and strong connectivity between financial and non-financial data. Institutional arrangements, training programmes and the relationship to IFRS S1/S2 and the EU regime are still evolving, so the current position should be rechecked against official publications before relying on it.

**Next Steps**

- Draft a value creation model and a metric register for a pilot business unit.
- Map existing disclosures (financial, ISSB-based, ESRS-based, voluntary) onto the eight Content Elements to find duplication and gaps.
- Design reconciliations between selected non-financial KPIs and financial reporting data.
- Monitor IFRS Foundation announcements on the IR Framework, the IFRS Advisory Council's work, and the ISSB and IASB agenda consultations.

**Related Topics**

- Integrated thinking principles and governance
- IFRS S1 and S2 and the ISSB Standards
- IASB Management Commentary Practice Statement
- ESRS, double materiality and the CSRD sustainability statement
- Materiality assessment methods for value creation
- Metric governance, data lineage and internal controls for non-financial data
- Assurance of sustainability information (ISAE 3000 and ISSA 5000)
- Digital reporting taxonomies (XBRL and ESEF)