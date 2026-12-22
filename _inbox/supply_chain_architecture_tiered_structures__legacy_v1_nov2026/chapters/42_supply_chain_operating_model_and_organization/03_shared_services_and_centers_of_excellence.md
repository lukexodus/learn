## Shared Services and Centers of Excellence


### Scope and Definitions

A **supply chain operating model** is the combination of processes, organization, governance, people, technology, and performance management that delivers a supply chain strategy. Two of its most common structural building blocks are shared services and centers of excellence. Both consolidate capability away from individual business units, plants, or regions, but they do so for different purposes.

- **Shared services**: a dedicated organizational unit that performs standardized, high-volume, rules-based work on behalf of multiple internal customers under a defined service catalog and service-level agreements (SLAs). It is run like an internal service business. The enterprise-wide form is often called **Global Business Services (GBS)**.
- **Center of Excellence (CoE)**: a team of deep specialists that owns methods, standards, tools, and capability building for a domain, and advises or enables the business units that apply them. A CoE concentrates *expertise* and *decision frameworks*, whereas shared services concentrate *transactions* and *execution*.
- **Center of Expertise**, **Center of Competence**, and **Center of Enablement** are used interchangeably with CoE in many organizations. Usage varies, so the definitions here are working conventions.
- **Center-led (federated) model**: an organizational form in which global CoEs set standards and regional hubs execute, supported by shared services for transactions.
- **Business Process Outsourcing (BPO)**: contracting a third party to perform a process. A shared service can be captive (owned), outsourced, or a hybrid.

In a tiered supply chain (an OEM contracting with Tier 1 suppliers, who in turn depend on Tier 2 suppliers, and so on to raw material), shared services handle the high-volume administrative interface with suppliers (onboarding, invoicing, payment, master data), while CoEs own the strategic interface (category strategy, supplier development, multi-tier risk frameworks).

**Key Points**

- Shared services optimize **efficiency, consistency, and control** of repeatable work. CoEs optimize **quality of decisions and depth of capability**.
- A shared service delivers *transactions*; a CoE delivers *expertise and standards*; a regional hub delivers *local execution*. Confusing these roles is a leading cause of redesign failure.
- Benefits depend on execution quality, volume, process maturity, and labor-market context, so figures and tendencies described below are illustrative and vary by organization.

### Shared Services versus Centers of Excellence

| Dimension | Shared Services | Center of Excellence |
| --- | --- | --- |
| Primary purpose | Efficient, consistent execution of standard work | Expertise, standards, methods, and capability building |
| Nature of work | Transactional, rules-based, high-volume, repeatable | Analytical, advisory, design-oriented, lower-volume |
| Customer relationship | Internal customers under SLAs; often chargeback | Internal clients via engagement model; often funded centrally |
| Typical staff | Process specialists, analysts, team leaders | Domain experts, data scientists, methodologists |
| Success measure | Cost per transaction, accuracy, timeliness | Adoption of standards, value delivered, capability maturity |
| Scale driver | Transaction volume | Breadth of demand for expertise |
| Location logic | Labor cost, language, time zones, talent depth | Proximity to leadership and expert talent pools |
| Typical risk | Distance from operations, rigid process | Ivory-tower detachment, low adoption |
| Primary lever | Standardization and automation | Knowledge, tools, and governance |

```mermaid
flowchart TD
    A["Is the work high-volume, rules-based, and repeatable?"] -- "Yes" --> B["Candidate for Shared Services"]
    A -- "No" --> C{"Does it require deep specialist expertise applied across units?"}
    C -- "Yes" --> D["Candidate for Center of Excellence"]
    C -- "No" --> E{"Does it depend on real-time local context?"}
    E -- "Yes" --> F["Keep in regional hub, plant, or business unit"]
    E -- "No" --> G["Evaluate case by case, consider outsourcing"]
```

### Where Each Fits in the Operating Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-labelledby="ssc-title ssc-desc">
<title id="ssc-title">Shared Services and CoE Placement in a Supply Chain Operating Model (svg_diagram)</title>
<desc id="ssc-desc">Three horizontal bands: global centers of excellence on top, shared services in the middle, and regional hubs with local execution at the bottom, with arrows showing standards flowing down and service requests and feedback flowing up.</desc>
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#0f172a">Shared Services and CoE Placement in a Supply Chain Operating Model (svg_diagram)</text>
<rect x="40" y="50" width="760" height="110" rx="10" fill="#e0e7ff" stroke="#334155" />
<text x="60" y="74" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Global Centers of Excellence</text>
<text x="60" y="92" font-family="Arial, sans-serif" font-size="11" fill="#334155">Standards, methods, tools, talent</text>
<rect x="60" y="104" width="160" height="42" rx="6" fill="#bfdbfe" stroke="#334155" />
<text x="140" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Strategic Sourcing</text>
<rect x="235" y="104" width="160" height="42" rx="6" fill="#bfdbfe" stroke="#334155" />
<text x="315" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Planning (S&amp;OP / IBP)</text>
<rect x="410" y="104" width="160" height="42" rx="6" fill="#bfdbfe" stroke="#334155" />
<text x="490" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Network Design</text>
<rect x="585" y="104" width="200" height="42" rx="6" fill="#bfdbfe" stroke="#334155" />
<text x="685" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Risk and Sustainability</text>
<rect x="40" y="195" width="760" height="110" rx="10" fill="#a7f3d0" stroke="#334155" />
<text x="60" y="219" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Shared Services (Global Business Services)</text>
<text x="60" y="237" font-family="Arial, sans-serif" font-size="11" fill="#334155">Transactions, master data, reporting under SLAs</text>
<rect x="60" y="249" width="160" height="42" rx="6" fill="#d1fae5" stroke="#334155" />
<text x="140" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Procure-to-Pay</text>
<rect x="235" y="249" width="160" height="42" rx="6" fill="#d1fae5" stroke="#334155" />
<text x="315" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Order-to-Cash Support</text>
<rect x="410" y="249" width="160" height="42" rx="6" fill="#d1fae5" stroke="#334155" />
<text x="490" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Master Data</text>
<rect x="585" y="249" width="200" height="42" rx="6" fill="#d1fae5" stroke="#334155" />
<text x="685" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Freight Audit and Payment</text>
<rect x="40" y="340" width="760" height="100" rx="10" fill="#fde68a" stroke="#334155" />
<text x="60" y="364" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Regional Hubs, Plants and Business Units</text>
<text x="60" y="382" font-family="Arial, sans-serif" font-size="11" fill="#334155">Local planning, sourcing execution, production, delivery</text>
<rect x="60" y="394" width="220" height="36" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="170" y="417" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Americas</text>
<rect x="305" y="394" width="220" height="36" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="415" y="417" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">EMEA</text>
<rect x="550" y="394" width="235" height="36" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="667" y="417" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">APAC</text>
<line x1="820" y1="165" x2="820" y2="335" stroke="#334155" stroke-width="1.5" marker-end="url(#ssc-arr)" />
<text transform="translate(840 250) rotate(90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#334155">Standards and policy flow down</text>
<line x1="20" y1="335" x2="20" y2="165" stroke="#334155" stroke-width="1.5" marker-end="url(#ssc-arr)" />
<text transform="translate(12 250) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#334155">Service requests and feedback flow up</text>
</svg>

### Shared Services

#### Candidate Processes in Supply Chain

| Domain | Typical shared-service processes |
| --- | --- |
| Procure-to-pay | Purchase requisition processing, purchase order creation and amendment, goods receipt matching, invoice processing, payment runs, supplier inquiry handling |
| Supplier administration | Supplier onboarding administration, document and certificate collection, bank detail verification, supplier master data maintenance |
| Order-to-cash support | Order entry and validation, order status handling, returns and claims processing |
| Logistics administration | Freight audit and payment, shipment documentation, customs documentation preparation, carrier invoice reconciliation |
| Master data | Material, supplier, customer, and bill-of-materials data creation and cleansing |
| Planning support | Statistical forecast generation, planning parameter maintenance, report production, data preparation |
| Compliance and reporting | Sanctions and restricted-party screening, regulatory and ESG data collection, KPI dashboard production |
| Analytics support | Standard reports, control tower monitoring and first-level exception triage |

#### Service Delivery Models

| Model | Description | Trade-offs |
| --- | --- | --- |
| Single captive center | One internally owned center serves all units | Strong scale; time-zone and language limits |
| Regional or multi-hub captive | Several centers each serving a region (for example, one per major time-zone cluster) | Better coverage and continuity; less scale per site |
| Outsourced (BPO) | Third party provides the service under contract | Flexibility, variable cost; reduced control and dependency risk |
| Hybrid | Captive core with outsourced overflow or specific processes | Balances control and flexibility |
| Process-specific hubs | Different centers specialize by process (for example, one for freight audit, one for master data) | Deep specialization; coordination overhead |

#### Service Catalog and SLAs

A **service catalog** lists each service, its owner, inputs, outputs, hours, volume assumptions, and price. An **SLA** defines measurable commitments between the shared service and its internal customers; an **operating level agreement (OLA)** defines commitments between internal teams that support the SLA.

| SLA element | Example |
| --- | --- |
| Service | Supplier invoice processing |
| Scope | Invoices received through the approved channel with a valid purchase order |
| Volume band | 40,000 to 55,000 invoices per month |
| Timeliness | 95% processed within 3 business days of receipt |
| Accuracy | First-pass match rate of at least 92%, error rate below 0.5% |
| Availability | Business hours covering the main time zones |
| Escalation | Defined path from team leader to service owner within a stated time |
| Credits or remedies | Defined consequences when thresholds are missed |
| Review cadence | Monthly service review; annual SLA renegotiation |

The numbers above are illustrative.

#### Funding and Pricing Models

| Model | Description | Behavioral effect |
| --- | --- | --- |
| Corporate allocation (free service) | Cost absorbed centrally | Encourages overuse; weak cost discipline |
| Fixed allocation | Charges based on a fixed key such as revenue or headcount | Simple; weak link to consumption |
| Volume-based chargeback | Price per transaction multiplied by volume | Encourages efficiency and demand management |
| Cost-plus | Actual cost plus a fixed margin | Transparent; risk of pass-through inefficiency |
| Market-based transfer pricing | Priced against external benchmarks | Competitive pressure; may require tax-compliant documentation |
| Hybrid (base plus variable) | Fixed base fee plus per-transaction fees above a threshold | Balances predictability and incentives |

Transfer pricing for services across jurisdictions has tax and legal implications, so these arrangements should be reviewed by qualified tax and legal advisers.

#### Location Selection

Location decisions weigh several factors:

| Factor | Considerations |
| --- | --- |
| Labor cost and availability | Wage levels, talent depth, attrition rates |
| Language and cultural coverage | Languages supported, regional familiarity |
| Time-zone coverage | Overlap with customers and follow-the-sun options |
| Infrastructure and technology | Connectivity, data-center and cloud region access |
| Legal and regulatory environment | Data protection, labor law, tax regime, data localization rules |
| Business continuity and political stability | Disaster exposure, resilience |
| Operating cost and incentives | Real estate, utilities, government incentives |

A weighted scoring model supports the comparison:

$$S_j = \sum_{i=1}^{m} w_i \, s_{ij}, \qquad \sum_{i=1}^{m} w_i = 1$$

where $w_i$ is the weight of criterion $i$ and $s_{ij}$ is the score of location $j$ on that criterion.

**Example**

```python
weights = {
    "Labor cost": 0.25,
    "Talent depth": 0.25,
    "Language and time-zone fit": 0.20,
    "Regulatory and data environment": 0.15,
    "Infrastructure and resilience": 0.15,
}

scores = {  # 1 (poor) to 5 (excellent), hypothetical
    "Location A": [5, 3, 3, 3, 3],
    "Location B": [3, 5, 4, 4, 4],
    "Location C": [4, 4, 5, 3, 4],
}

w = list(weights.values())
assert abs(sum(w) - 1.0) < 1e-9
for name, s in sorted(scores.items(), key=lambda kv: -sum(a * b for a, b in zip(w, kv[1]))):
    print(f"{name:<12} {sum(a * b for a, b in zip(w, s)):.2f}")
```

**Output**

```text
Location C   4.00
Location B   3.95
Location A   3.45
```

Scores and weights are hypothetical. Results are sensitive to weights, so alternative weightings should be tested before deciding.

#### Business Case Economics

A first-pass annual business case compares the current distributed cost with the shared-service cost plus transition effort:

$$NPV = \sum_{t=0}^{T} \frac{B_t - C_t}{(1+r)^t}$$

where $B_t$ is the benefit in year $t$ (labor savings, error reduction, improved discounts captured, avoided overhead), $C_t$ is the cost (setup, technology, transition, operating cost, retained organization), and $r$ is the discount rate.

**Example**

```python
def npv(rate, flows):
    return sum(f / (1 + rate) ** t for t, f in enumerate(flows))

# Hypothetical flows in USD millions: year 0 is investment, later years are net benefits
flows = [-6.0, -1.0, 2.5, 4.0, 4.5, 4.5]
print(f"NPV at 10%: {npv(0.10, flows):.2f} USD million")

# Cost per transaction before and after consolidation (hypothetical)
volume = 600_000
cost_before = 7_200_000
cost_after = 4_500_000
print(f"Cost per invoice before: {cost_before / volume:.2f}")
print(f"Cost per invoice after:  {cost_after / volume:.2f}")
```

**Output**

```text
NPV at 10%: 6.47 USD million
Cost per invoice before: 12.00
Cost per invoice after:  7.50
```

All inputs are hypothetical. Real business cases include sensitivity analysis, risk-adjusted benefits, and retained-organization costs, and they commonly assume benefits phase in over several years.

#### Maturity Journey

| Stage | Characteristics |
| --- | --- |
| 1. Co-location or consolidation | Work moved into one or few sites with minimal redesign ("lift and shift") |
| 2. Standardization | Common processes, data, and tools; service catalog and SLAs |
| 3. Optimization | Continuous improvement, automation, analytics, and self-service |
| 4. Transformation | Expanded scope, advisory role, digital and AI-enabled, business-partner orientation |
| 5. Integration with ecosystem | Seamless interface with suppliers, customers, and 3PLs through platforms |

This staged view is a conceptual framework, not a formal standard.

### Centers of Excellence

#### Typical Supply Chain CoEs

| CoE | Scope | Typical outputs |
| --- | --- | --- |
| Strategic sourcing and category management | Category strategies, sourcing methodology, supplier segmentation, negotiation playbooks | Category plans, global contracts, should-cost models |
| Supplier development and quality | Supplier qualification standards, audits, capability improvement | Supplier scorecards, development roadmaps |
| Planning and S&OP | Forecasting methods, inventory policy frameworks, S&OP/IBP process design | Planning standards, parameter frameworks, forecast accuracy programs |
| Network design and analytics | Footprint modeling, make-or-buy, scenario analysis | Network studies, cost-to-serve models |
| Logistics and transportation | Carrier strategy, mode optimization, trade compliance standards | Global carrier awards, routing guides |
| Supply chain risk and resilience | Risk taxonomy, multi-tier mapping, continuity planning | Risk registers, supplier risk scores, playbooks |
| Sustainability and responsible sourcing | Due diligence methods, emissions accounting, audit programs | Policies, audit protocols, reporting templates |
| Digital and advanced analytics | Platforms, control tower, optimization and machine learning models | Reference architectures, model libraries, data products |
| Continuous improvement | Lean and Six Sigma methodology, training, project coaching | Training curricula, improvement portfolios |

#### CoE Operating Models

| Model | Description | Best used when |
| --- | --- | --- |
| Centralized CoE | All experts sit in one central team that serves the business | Expertise is scarce and standards must be uniform |
| Distributed (embedded) CoE | Experts sit in business units with dotted-line to a central lead | Closeness to the business is critical |
| Hub-and-spoke CoE | A small central core owns methods; regional specialists deliver and adapt | Large multinationals with regional variation |
| Virtual (community) CoE | A network of practitioners with part-time CoE roles and a coordinating lead | Early stage or limited budget; knowledge sharing priority |
| Temporary or program CoE | Time-boxed team created for a transformation program | Major implementations, then dissolved or transitioned |

#### CoE Engagement Models

| Mode | Description |
| --- | --- |
| Consult | CoE advises; the business unit decides and executes |
| Co-deliver | CoE experts join the business team on a project |
| Deliver | CoE executes a defined analysis or project on behalf of the business |
| Govern | CoE sets mandatory standards and approves exceptions |
| Enable | CoE trains, certifies, and provides tools and templates |

The mix should be made explicit per CoE so that clients know when a standard is mandatory and when it is advisory.

#### CoE Mandate and Charter

An effective CoE charter documents:

- **Purpose and scope**: the domain and decisions the CoE influences.
- **Authority**: which standards are mandatory, which are recommended, and the exception process.
- **Services**: the catalog of offerings (assessments, tools, training, project support).
- **Funding**: central budget, chargeback, or a combination.
- **Governance**: sponsor, steering group, and review cadence.
- **Metrics**: adoption, value delivered, and capability maturity indicators.
- **Talent model**: roles, skills, career paths, and rotations between center and edge.

#### Measuring CoE Value

| Metric | Purpose |
| --- | --- |
| Adoption rate of standards or tools | Whether the CoE is actually used |
| Value pipeline and realized value | Savings, working-capital release, or service gains attributed to CoE initiatives |
| Time to deliver a standard engagement | Responsiveness |
| Client satisfaction (for example, internal NPS) | Perceived usefulness |
| Capability maturity of business units | Effectiveness of enablement |
| Reuse rate of templates, models, and playbooks | Efficiency of knowledge management |
| Exception rate against mandatory standards | Fit of the standards |

Attribution of value to a CoE is inherently approximate because outcomes usually depend on joint work with the business, so agreed measurement rules with finance are advisable.

### Interaction with Centralized, Decentralized, and Federated Models

| Control model | Role of shared services | Role of CoEs |
| --- | --- | --- |
| Centralized | Executes standard processes for all units | Owns methods and often makes decisions directly |
| Decentralized | Often limited to cross-cutting indirect services | Typically small, advisory, or virtual |
| Federated | Executes transactional work under SLAs | Sets global standards and frameworks; regional hubs adapt |

Shared services and CoEs are commonly used together in a federated model: CoEs define *how* the work should be done, shared services perform *the repeatable portion*, and regional hubs own *local execution and customer-facing decisions*.

### Decision Rights and Interfaces

**Example: Illustrative RACI for a supplier invoice with a price discrepancy**

| Activity | Shared Service | Sourcing CoE | Regional Hub / Buyer | Finance |
| --- | --- | --- | --- | --- |
| Receive and match invoice | A/R | I | I | I |
| Classify discrepancy | R | C | A | I |
| Negotiate price correction with supplier | I | C | A/R | I |
| Approve exception and release payment | R | I | A | C |
| Update contract terms and tolerance rules | I | A/R | C | C |
| Report root-cause trends | R | A | C | C |

RACI definitions: Responsible (does the work), Accountable (single owner of the outcome, one per row), Consulted (provides input before), Informed (notified after). The allocation is illustrative; real assignments depend on strategy, regulation, and capability.

### Technology and Automation

| Capability | Role in shared services and CoEs |
| --- | --- |
| ERP and planning platforms | Common transaction and planning backbone, ideally with a single global template |
| Workflow and case management | Routes requests, tracks SLAs, and records audit trails |
| Robotic process automation (RPA) | Automates deterministic, rules-based steps across applications |
| Intelligent document processing | Extracts data from invoices, packing lists, and certificates |
| Master data management (MDM) | Governs creation, validation, and distribution of core data |
| Process mining | Discovers actual process flows and bottlenecks from event logs |
| Control tower | Provides cross-network visibility and exception management |
| Analytics and ML platforms | Supports forecasting, risk scoring, and optimization |
| Self-service portals | Lets suppliers and internal users submit and track requests |

**Example: A rules-based triage for supplier invoice exceptions**

```python
from dataclasses import dataclass

@dataclass
class Invoice:
    invoice_id: str
    po_amount: float
    invoice_amount: float
    received_qty: int
    invoiced_qty: int

PRICE_TOLERANCE = 0.02   # 2% auto-approve tolerance (policy set by the sourcing CoE)
QTY_TOLERANCE = 0        # no quantity tolerance

def triage(inv: Invoice) -> str:
    price_delta = (inv.invoice_amount - inv.po_amount) / inv.po_amount
    qty_delta = inv.invoiced_qty - inv.received_qty

    if abs(qty_delta) > QTY_TOLERANCE:
        return "ROUTE_TO_REGIONAL_HUB"       # goods receipt dispute needs local context
    if abs(price_delta) <= PRICE_TOLERANCE:
        return "AUTO_APPROVE"                # within tolerance: shared service executes
    return "ROUTE_TO_BUYER"                  # price dispute needs commercial judgment

samples = [
    Invoice("INV-001", 10_000.0, 10_100.0, 100, 100),
    Invoice("INV-002", 10_000.0, 10_900.0, 100, 100),
    Invoice("INV-003", 10_000.0, 10_000.0, 100, 110),
]
for s in samples:
    print(s.invoice_id, triage(s))
```

**Output**

```text
INV-001 AUTO_APPROVE
INV-002 ROUTE_TO_BUYER
INV-003 ROUTE_TO_REGIONAL_HUB
```

The example illustrates the division of labor: the CoE defines tolerance policy, the shared service executes the routine path, and judgment-heavy cases route to local owners. Production systems add audit logging, access control, and exception analytics.

**Key Points**

- Automate *after* standardizing; automating an inconsistent process locks in inconsistency.
- Automation changes the shared-service workforce mix, shifting effort from keying to exception handling and analysis.
- Data protection and cross-border data-transfer rules can constrain where shared-service work and data may be processed, so legal review is part of design.

### Performance Management

#### Shared Services KPIs

| KPI | Purpose |
| --- | --- |
| Cost per transaction (for example, per invoice, per purchase order) | Efficiency |
| First-pass yield or touchless rate | Process quality and automation |
| SLA attainment by service | Reliability |
| Cycle time (for example, invoice receipt to payment) | Speed |
| Error and rework rate | Accuracy |
| Backlog and aging | Workload health |
| Customer satisfaction (internal) | Perceived service quality |
| Employee engagement and attrition | Workforce stability |
| Share of invoices paid on time and early-payment discount capture | Financial outcome |

Cost per transaction is:

$$c = \frac{C_{\text{total}}}{V}$$

where $C_{\text{total}}$ is fully loaded service cost (labor, technology, facilities, overhead) and $V$ is the volume of transactions. The **touchless rate** is:

$$T = \frac{N_{\text{no-touch}}}{N_{\text{total}}} \times 100\%$$

#### CoE KPIs

See "Measuring CoE Value" above. A balanced scorecard combining financial, customer, process, and learning perspectives helps both models report coherently.

#### Governance Cadence

| Forum | Cadence | Participants | Scope |
| --- | --- | --- | --- |
| Executive steering committee | Quarterly | Chief Supply Chain Officer, finance, business unit and regional leaders | Strategy, scope, investment |
| Service review | Monthly | Service owners, internal customer representatives | SLA performance, issues, improvement actions |
| CoE council | Monthly or quarterly | CoE leads, regional hub leads | Standards, roadmap, demand prioritization |
| Design authority | As needed | Process owners, data and IT leads | Process, data, and system standards and exceptions |
| Customer advisory group | Quarterly | Internal customers | Feedback and priorities |
| Risk and compliance review | Quarterly | Risk, compliance, legal | Control effectiveness, regulatory changes |

Cadences are typical patterns and vary by company.

### Organizing Across Tiers

| Aspect | Shared Services role | CoE role | Regional hub / business unit role |
| --- | --- | --- | --- |
| Supplier onboarding | Collect documents, verify banking and tax data, create master records | Define qualification criteria and risk thresholds | Final commercial approval for local suppliers |
| Sub-tier visibility | Collect and normalize supplier-provided data, maintain the registry | Define taxonomy, mapping depth, and risk scoring methodology | Engage suppliers, validate data, run mitigation |
| Compliance and due diligence | Run sanctions screening, track certificate expiry | Define due-diligence standard and audit program | Remediate findings with suppliers |
| Supplier performance | Produce scorecards from standard data | Define metrics and improvement methods | Run supplier business reviews and development |
| Disruption response | First-level monitoring and alert triage | Playbooks and risk analytics | Local mitigation and customer communication |

**Key Points**

- Standardized supplier data handled in shared services makes multi-tier visibility feasible at scale, because a common registry and taxonomy are prerequisites for mapping beyond Tier 1.
- Relationship ownership for strategic suppliers remains with commercial owners, not shared services.

### Design and Implementation Roadmap

```mermaid
flowchart LR
    A["1. Strategy and Scope: objectives, candidate processes"] --> B["2. Baseline: volumes, costs, systems, quality"]
    B --> C["3. Design: service catalog, location, governance, funding"]
    C --> D["4. Business Case and Approval"]
    D --> E["5. Standardize: process, data, controls"]
    E --> F["6. Pilot: one process and region"]
    F --> G["7. Transition Waves: knowledge transfer and cutover"]
    G --> H["8. Stabilize: SLAs, KPIs, hypercare"]
    H --> I["9. Optimize: automation, analytics, scope expansion"]
    I -->|"Periodic review"| C
```

| Phase | Key activities | Common deliverables |
| --- | --- | --- |
| Strategy and scope | Align objectives (cost, quality, control, capability) and select candidate processes | Scope statement, design principles |
| Baseline | Measure volumes, effort, cost, error rates, systems landscape | Baseline fact base, process inventory |
| Design | Define service catalog, delivery model, location, funding, organization | Target operating model, SLA drafts |
| Business case | Quantify benefits, costs, risks, and phasing | Approved case and sponsorship |
| Standardize | Harmonize processes, data, and controls before moving work | Standard process documentation, data standards |
| Pilot | Run one process or region end to end | Lessons learned, refined SLAs |
| Transition waves | Transfer knowledge, run parallel operations, cut over | Cutover plans, runbooks |
| Stabilize | Meet SLAs, manage hypercare, fix defects | Service review pack, issue log |
| Optimize | Automate, expand scope, improve analytics | Continuous improvement backlog |

#### Change Management Considerations

- Communicate a clear value narrative for local units, since they are giving up control in exchange for service quality.
- Treat workforce impacts transparently and in accordance with applicable labor law and consultation requirements, which vary by country.
- Retain a small **retained organization** in each business unit to manage the relationship with the shared service and handle local judgment calls.
- Invest early in knowledge capture and documentation before transfer.
- Establish customer-facing roles (service managers, client relationship managers) in the shared service.

### Common Pitfalls

- **Lift and shift without standardization**: moving inconsistent processes into one location preserves their complexity and wastes the savings opportunity.
- **Cost-only motivation**: ignoring quality, control, and capability benefits makes the service vulnerable to cost-cutting that degrades outcomes.
- **Blurred mandate between CoE and shared services**: experts get pulled into transactions, and transactional teams are asked to make judgment calls.
- **CoE as an ivory tower**: standards that ignore local realities are bypassed, creating shadow functions.
- **Missing retained organization**: nobody locally owns the relationship, so issues are escalated chaotically.
- **No chargeback or demand management**: unlimited free demand inflates volumes and costs.
- **Weak SLAs or no data to measure them**: disputes cannot be resolved objectively.
- **Automating before fixing the process**: automates defects.
- **Ignoring data protection and localization rules** when selecting locations and architectures.
- **Underestimating transition effort** and attrition risk during knowledge transfer.
- **Single-location concentration** without continuity planning for disruption, labor market shocks, or infrastructure failure.

### Illustrative Case

**Example: Hypothetical manufacturer with four business units**

| Dimension | Before | After |
| --- | --- | --- |
| Procure-to-pay | Four local teams, three ERP instances, separate supplier masters | One shared service on a common template and a single supplier master |
| Sourcing expertise | Buyers in each unit, limited sharing of methods | Sourcing CoE with category playbooks; units retain local buying for unique categories |
| Planning | Local planners using spreadsheets and different parameters | Planning CoE defines policies and tooling; regional hubs own consensus plans |
| Master data | Duplicate and inconsistent records | Master data team in the shared service under global data standards |
| Supplier risk | Ad hoc, by unit | Risk CoE defines framework; shared service maintains the supplier registry; hubs execute mitigation |
| Metrics | Unit-level cost and service | Shared KPIs for service, cost-to-serve, and cash-to-cash, plus SLA and adoption metrics |
| Primary risks | Duplication, weak leverage | Boundary disputes, local disengagement, transition attrition |

The outcome depends on execution quality, and value is typically realized in phases over multiple years.

### Key Performance Indicators Summary

| Category | Example indicators |
| --- | --- |
| Efficiency | Cost per transaction, touchless rate, headcount per volume |
| Quality | Error rate, first-pass yield, rework rate |
| Service | SLA attainment, cycle time, backlog aging |
| Control | Audit findings, policy exception rate, duplicate payment rate |
| Value | Early-payment discount capture, savings from CoE initiatives, working-capital release |
| Capability | Standards adoption, training completion, maturity scores |
| People | Engagement, attrition, critical-role vacancy rate |
| Visibility | Share of spend with mapped sub-tier data, master data quality score |

**Conclusion**

Shared services and centers of excellence are complementary building blocks of a supply chain operating model. Shared services deliver consistent, efficient, and controlled execution of high-volume, rules-based work under SLAs and transparent funding. Centers of excellence concentrate scarce expertise to set standards, methods, and tools, and to build capability across business units. Used together within a federated model, CoEs define how work should be done, shared services execute the repeatable portion, and regional hubs and business units retain local judgment and customer-facing decisions. Effective designs standardize before they consolidate, define clear mandates and decision rights, fund and measure services transparently, protect local ownership of strategic supplier relationships, and use a common data foundation to extend visibility across supplier tiers. Because outcomes depend on context, execution quality, and legal and labor-market conditions, designs should be validated with pilots and measurable KPIs and revisited as strategy and technology evolve.

**Related Topics**

- Global business services (GBS) design and governance
- Centralized, decentralized, and federated control models
- Service catalog, SLA, and OLA design
- Internal chargeback and transfer pricing for shared services
- Robotic process automation and intelligent document processing in procure-to-pay
- Master data governance and canonical data models
- Strategic sourcing and category management organization
- Control tower design and multi-tier visibility operating models
- Offshoring, nearshoring, and BPO sourcing strategies
- Decision rights frameworks (RACI, RAPID, DACI)
- Continuous improvement and Lean Six Sigma programs
- Change management and workforce transition for supply chain transformation