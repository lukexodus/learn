## Control Tower Design Workshop


### Workshop Overview

This capstone workshop guides a cross-functional team through designing a **supply chain control tower** for a tiered, multi-echelon network. The output is a decision-driven design package: scope, data and event model, architecture, exception playbooks, KPIs, operating model, business case, and roadmap.

A **supply chain control tower** is a combination of people, processes, data, and technology that gives end-to-end visibility across a supply network, detects and prioritizes exceptions, supports decisions with analytics, and coordinates action across functions and partners. A dashboard alone is not a control tower. The defining feature is a closed loop from sensing to decision to action to learning.

A **tiered supply chain structure** classifies suppliers by contractual distance from the buying company. Tier 1 suppliers sell directly to the buyer, Tier 2 suppliers sell to Tier 1, and so on upstream. Visibility, data quality, and leverage typically fall with depth, while disruption exposure often grows, which is why multi-tier visibility is a central design problem.

**Key Points**

- Design the control tower from the **decisions** it must improve, not from the data that happens to be available.
- Control towers are **exception-driven**: they surface the small share of events that need action, rather than displaying everything.
- Multi-tier visibility is built from a mix of direct connections, supplier-reported data, inferred data, and external risk intelligence. Each has different quality and trust properties.
- Value comes from reduced time-to-detect and time-to-resolve, not from the number of screens delivered.
- Behavior of tools, vendor features, and data sources varies by implementation. Treat every figure and threshold in this workshop as a starting point for local calibration.

### Learning Objectives

By the end of the workshop, participants can:

- Frame control tower outcomes in terms of decisions, owners, latency, and measurable value.
- Map the network by tier and select an appropriate visibility pattern for each tier.
- Define a canonical entity and event model, with identifiers, time semantics, and data quality rules.
- Specify a layered reference architecture and integration approach, and evaluate build-versus-buy options.
- Design exception detection, severity classification, playbooks, and alert governance.
- Apply quantitative methods (days of supply, lead-time propagation, safety stock, ETA accuracy) to size and validate design choices.
- Define a governance and operating model, a business case, and a phased roadmap.

### Control Tower Types and Maturity

#### Common Control Tower Scopes

| Scope | Primary focus | Typical decisions |
| --- | --- | --- |
| Transportation and logistics | Shipment tracking, carrier performance, ETA | Re-route, expedite, re-book |
| Inventory and fulfillment | Stock positions, order promising, allocation | Reallocate, transfer, change promise date |
| Supplier and multi-tier | Supplier performance, upstream risk, capacity | Qualify alternates, expedite parts, escalate |
| Planning (S&OP and demand-supply balancing) | Plan versus actual, constraint management | Rebalance supply, adjust production |
| Risk and resilience | External events, concentration, scenario response | Activate continuity plans, shift sourcing |
| End-to-end | Combination of the above | Cross-functional trade-offs |

#### Maturity Model

| Level | Capability | Characteristic | Example output |
| --- | --- | --- | --- |
| 1. Descriptive | Visibility | What happened and where things are | Shipment status board |
| 2. Diagnostic | Understanding | Why it happened | Root-cause tagging of delays |
| 3. Predictive | Anticipation | What will happen | Predicted ETA, projected stockout |
| 4. Prescriptive | Recommendation | What to do | Ranked response options with cost and service impact |
| 5. Autonomous | Execution | Systems act within guardrails | Auto-rebooking within pre-approved limits |

[Inference] Most organizations deliver value at levels 2 to 4. Level 5 is generally feasible only for low-value, reversible actions with clear guardrails and human oversight.

### Scenario Brief

**Company:** Helios Consumer Electronics (fictional), which sells connected home devices through retailers and direct e-commerce in two regions.

**Network structure:**

- **Tier 3:** semiconductor and sensor fabrication
- **Tier 2:** module and sub-assembly suppliers
- **Tier 1:** contract manufacturers assembling finished devices
- **Logistics:** ocean and air carriers, customs brokers, and third-party logistics (3PL) providers
- **Distribution:** regional distribution centers (DCs)
- **Customers:** retailer DCs and consumers

**Problems to solve:**

- Delays at Tier 2 and Tier 3 are discovered only when Tier 1 misses a ship date.
- Expedited freight spend is high and mostly reactive.
- Customer service learns of delays from customers.
- Planners reconcile spreadsheets from six systems each morning.

**Assignment:** Produce the ten workshop artifacts listed in the table below.

| ID | Artifact | Module |
| --- | --- | --- |
| W1 | Outcome and value hypothesis sheet | 1 |
| W2 | Decision inventory | 2 |
| W3 | Tiered visibility map | 3 |
| W4 | Canonical entity and event model | 4 |
| W5 | Reference architecture and integration plan | 5 |
| W6 | Exception catalog and playbooks | 6 |
| W7 | KPI tree and measurement plan | 6 |
| W8 | Operating model and governance charter | 7 |
| W9 | Business case | 8 |
| W10 | Roadmap and pilot charter | 8 |

### Workshop Format and Logistics

#### Participants

| Role | Why they attend |
| --- | --- |
| Executive sponsor | Sets outcomes, resolves trade-offs, funds the work |
| Supply chain planning lead | Owns supply and demand balancing decisions |
| Procurement and supplier management | Owns supplier relationships and upstream data access |
| Logistics and transportation | Owns shipment execution and carrier relationships |
| Manufacturing or contract manufacturing liaison | Owns production constraints |
| Customer service or order management | Owns customer promises and communication |
| IT, integration, and data engineering | Owns systems, interfaces, and data quality |
| Finance | Validates benefits and cost assumptions |
| Security and legal | Reviews data sharing, access, and contract implications |
| Key partner representatives (optional) | Validates what suppliers and carriers can realistically provide |

#### Agenda (Two Days)

| Day | Module | Duration | Focus |
| --- | --- | --- | --- |
| 1 | 1. Frame outcomes and scope | 90 min | Pain points, value hypotheses, maturity target |
| 1 | 2. Decision inventory | 120 min | Decisions, owners, latency, actions |
| 1 | 3. Tiered visibility map | 120 min | Network, tiers, visibility patterns |
| 1 | 4. Data and event model | 120 min | Entities, events, identifiers, quality |
| 2 | 5. Architecture and integration | 120 min | Layers, interfaces, build versus buy |
| 2 | 6. Exceptions, analytics, KPIs | 120 min | Detection rules, playbooks, metrics |
| 2 | 7. Operating model and governance | 90 min | Roles, cadence, partner data sharing |
| 2 | 8. Business case and roadmap | 90 min | Benefits, costs, phases, pilot |
| 2 | Playback and decisions | 60 min | Review, risks, next steps |

#### Pre-Work Checklist

- Collect a list of the top 20 supply disruptions from the last 12 months, with cost and cause.
- Inventory systems and interfaces (ERP, WMS, TMS, MES, supplier portals, EDI connections, carrier feeds).
- Extract a sample of purchase orders, shipments, and on-time delivery history.
- Gather current KPI definitions and reports.
- Identify the 10 most critical parts or finished goods by revenue or service impact.

### Module 1: Frame Outcomes and Scope

**Activity:** Pain-point clustering, then outcome statements with value hypotheses.

1. Participants write recent disruption stories on cards and cluster them (late inbound, quality hold, capacity shortfall, customs delay, demand surge).
2. For each cluster, estimate frequency, cost per event, and detection delay.
3. Write outcome statements in the form: "Reduce [metric] for [scope] from [baseline] to [target] by [date]."

**Example outcome statements**

- Reduce expedited freight spend on Tier 1 inbound by 20% within 12 months.
- Detect Tier 2 supply delays at least 10 days earlier than today for the top 50 components.
- Raise on-time-in-full to retail customers by 3 percentage points for the top 100 SKUs.

**Output:** Artifact W1, with a prioritized outcome list, baselines, and owners.

### Module 2: Decision Inventory

A decision-first approach inverts the common data-first approach. The question for each decision is: what must be known, how fast, and by whom?

#### Decision Catalog Template

| Field | Description |
| --- | --- |
| Decision | The choice to be made |
| Owner | Role accountable |
| Trigger | Condition that prompts the decision |
| Latency | How quickly the decision must be made |
| Data needed | Signals and context |
| Options | Available actions |
| Constraint | Cost, capacity, or contractual limits |
| Value | Impact of better or faster decision |

**Example: Helios decision inventory**

| # | Decision | Owner | Trigger | Latency | Options |
| --- | --- | --- | --- | --- | --- |
| 1 | Expedite or re-route an inbound shipment | Logistics planner | ETA slips beyond buffer | Hours | Air upgrade, split shipment, alternate port |
| 2 | Reallocate scarce supply | Demand planner | Projected stockout | Daily | Allocation rules, transfers |
| 3 | Release an alternate source | Procurement | Tier 2 or Tier 3 disruption | Days | Qualified second source, spot buy |
| 4 | Re-sequence production | Manufacturing planner | Component shortfall | Daily | Build different model, adjust schedule |
| 5 | Update customer promise | Customer service | Confirmed delay | Hours | Notify, offer substitute |
| 6 | Activate continuity plan for a region | Risk lead | Regional event | Hours | Re-route, pre-position stock |

**Key Points**

- If no one can name the decision a piece of data supports, defer integrating it.
- Latency requirements determine architecture. A decision needed in hours cannot depend on a daily batch.
- Record the decision's reversibility. Reversible, low-value decisions are candidates for automation. Irreversible or high-value decisions need human approval.

**Output:** Artifact W2.

### Module 3: Tiered Visibility Map

#### Step 1: Map Nodes and Flows by Tier

Create a network map with tiers on one axis and material or product families on the other. For each node, record criticality (revenue at risk if it fails), substitutability, and the current data feed (if any).

#### Step 2: Choose a Visibility Pattern per Tier

| Pattern | Description | Strengths | Limits | Typical tier |
| --- | --- | --- | --- | --- |
| Direct integration | Supplier connects by API, EDI, or portal to the control tower | Timely, accurate, structured | Onboarding effort, supplier capacity | Tier 1, strategic Tier 2 |
| Cascaded disclosure | Tier 1 reports on its own suppliers, or shares sub-tier data | Scales without buyer contracts at depth | Depends on Tier 1 data quality and willingness | Tier 2 to 3 |
| Inferred or estimated | Trade data, location signals, public filings, and models estimate status | No supplier effort | Lower accuracy, [Inference] latency can be days to weeks | Tier 3 and deeper |
| External risk intelligence | Event and geospatial feeds (weather, port conditions, geopolitical, financial) mapped to node locations | Early warning | False positives, mapping effort | All tiers |
| Physical tracking | IoT, telematics, RFID, GPS | Real-time, objective | Hardware cost, coverage gaps | In-transit, warehouses |

#### Step 3: Define Visibility Coverage

Coverage at tier $k$, weighted by spend or volume $v_n$ of node $n$, is:

$$VC_k = \frac{\sum_{n \in N_k^{vis}} v_n}{\sum_{n \in N_k} v_n}$$

where $N_k$ is the set of nodes in tier $k$ and $N_k^{vis}$ is the subset with a verified data feed at the required latency. Track $VC_k$ per tier and set tier-specific targets (for example 95% for Tier 1, 70% for Tier 2, and risk-based coverage for deeper tiers).

#### Step 4: Minimum Viable Data per Tier

| Tier | Minimum data set |
| --- | --- |
| Tier 1 | PO acknowledgement, production status, ship-ready date, advance ship notice, quality holds |
| Tier 2 | Committed ship date to Tier 1, capacity status, constraint flags |
| Tier 3 | Disruption flags, allocation status, lead-time changes for critical materials |

**Output:** Artifact W3, a tiered map with patterns, coverage targets, and data requirements.

### Module 4: Data and Event Model

#### Entity Model

| Entity | Key attributes | Identifier standards |
| --- | --- | --- |
| Item or part | Description, hierarchy, revision | GTIN for trade items, internal part numbers, supplier part cross-reference |
| Location or node | Type, address, geocoordinates, tier | GLN, DUNS, LEI where available |
| Order and line | Quantity, requested date, promised date, status | PO number and line, sales order |
| Shipment | Mode, carrier, container or trailer, route | SSCC, bill of lading, ISO 6346 container number |
| Inventory position | On-hand, allocated, in-transit, quality status | Item-location-lot |
| Supplier | Legal entity, sites, capabilities, risk profile | DUNS, LEI, internal ID |

**Entity resolution** is the process of matching different representations of the same real-world entity (for example "Acme Elec. Co." and "ACME Electronics Company Ltd."). Use stable identifiers first, then normalized address and fuzzy name matching, with a confidence threshold and human review for ambiguous matches.

#### Canonical Event Model

Define a small, stable set of event types with consistent semantics. Example families:

- Order events: placed, confirmed, changed, cancelled.
- Supply events: material available, production started, production completed, quality hold, released.
- Transport events: booked, picked up, departed, arrived at port, customs hold, customs released, delivered.
- Warehouse events: received, put away, picked, shipped.
- Risk events: weather alert, port congestion, supplier financial warning, geopolitical event.

Open standards help here. GS1 EPCIS (Electronic Product Code Information Services) with the Core Business Vocabulary provides a structure for what, where, when, and why events. The Digital Container Shipping Association (DCSA) publishes interface standards for ocean carrier track-and-trace data. In EDI environments, common message types include purchase order (X12 850), advance ship notice (X12 856), and carrier shipment status (X12 214).

**Example: Canonical event (JSON)**

```json
{
  "event_id": "evt-7f3a91",
  "event_type": "transport.departed_port",
  "event_time": "2026-11-03T08:15:00Z",
  "ingest_time": "2026-11-03T08:21:42Z",
  "source": {"system": "carrier_api", "reliability": "carrier_reported"},
  "entity": {"type": "shipment", "id": "SHP-88421"},
  "context": {
    "po": "PO-100234",
    "line": 10,
    "item": "MOD-5500-R2",
    "qty": 9600,
    "origin_tier": 1
  },
  "location": {"unlocode": "VNSGN", "lat": 10.77, "lon": 106.70},
  "confidence": 0.95
}
```

#### Time Semantics

- Record both **event time** (when it happened) and **ingest time** (when the control tower learned of it). Their difference measures data latency.
- Store timestamps in UTC (ISO 8601) and convert for display only.
- Support **late and out-of-order events**: reprocess state when an older event arrives after a newer one.

#### Data Quality Rules

| Dimension | Example rule |
| --- | --- |
| Completeness | Every shipment event carries a shipment ID and a PO reference |
| Timeliness | Carrier milestone ingest latency under 1 hour for 95% of events |
| Accuracy | Event location lies within a plausible distance from the previous event |
| Consistency | PO quantity at shipment does not exceed PO quantity ordered |
| Uniqueness | Duplicate events are detected by source ID and collapsed |

**Output:** Artifact W4.

### Module 5: Architecture and Integration

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img">
<title>Control Tower Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Control Tower Reference Architecture (svg_diagram)</text>
<rect x="40" y="50" width="600" height="46" rx="6" fill="#d6e4f0" stroke="#2f5d8a" />
<text x="52" y="68" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">7. Experience</text>
<text x="52" y="87" font-family="Arial, sans-serif" font-size="11.5" fill="#111111">Dashboards · alerts · collaboration rooms · mobile · partner portals</text>
<rect x="40" y="104" width="600" height="46" rx="6" fill="#dcebd6" stroke="#4a7a3a" />
<text x="52" y="122" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">6. Orchestration and workflow</text>
<text x="52" y="141" font-family="Arial, sans-serif" font-size="11.5" fill="#111111">Exception cases · playbooks · approvals · action execution · audit trail</text>
<rect x="40" y="158" width="600" height="46" rx="6" fill="#f1ead0" stroke="#8a7a2f" />
<text x="52" y="176" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">5. Analytics and AI</text>
<text x="52" y="195" font-family="Arial, sans-serif" font-size="11.5" fill="#111111">ETA prediction · risk scoring · what-if simulation · recommendations</text>
<rect x="40" y="212" width="600" height="46" rx="6" fill="#f3dcc8" stroke="#a0602a" />
<text x="52" y="230" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">4. Event store and network state</text>
<text x="52" y="249" font-family="Arial, sans-serif" font-size="11.5" fill="#111111">Immutable events · current state (digital twin) · history · lineage</text>
<rect x="40" y="266" width="600" height="46" rx="6" fill="#e6d6ee" stroke="#6a3a8a" />
<text x="52" y="284" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">3. Canonical model and master data</text>
<text x="52" y="303" font-family="Arial, sans-serif" font-size="11.5" fill="#111111">Entity resolution · item, location, supplier master · standard events · quality rules</text>
<rect x="40" y="320" width="600" height="46" rx="6" fill="#d0ecec" stroke="#2a7a7a" />
<text x="52" y="338" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">2. Ingestion and integration</text>
<text x="52" y="357" font-family="Arial, sans-serif" font-size="11.5" fill="#111111">API · EDI · file · streaming · IoT gateways · partner portals</text>
<rect x="40" y="374" width="600" height="46" rx="6" fill="#e8c4c4" stroke="#8a2a2a" />
<text x="52" y="392" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">1. Sources</text>
<text x="52" y="411" font-family="Arial, sans-serif" font-size="11.5" fill="#111111">ERP · WMS · TMS · MES · carriers · ports · Tier 2-N suppliers · external risk feeds</text>
<rect x="655" y="50" width="65" height="370" rx="6" fill="#eeeeee" stroke="#555555" />
<text x="688" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111" transform="rotate(-90 688 235)">Security · Governance · Data quality · Observability</text>
<text x="380" y="446" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Data flows upward; decisions and feedback flow downward</text>
</svg>

#### Layer Responsibilities

| Layer | Responsibility | Design considerations |
| --- | --- | --- |
| Sources | Systems of record and external feeds | Inventory every interface, owner, and latency |
| Ingestion | Receive data in multiple formats | Support API, EDI, file, and streaming. Use retries, dead-letter queues, and schema validation |
| Canonical model and master data | Normalize and resolve entities | Maintain mapping tables. Assign a data steward |
| Event store and state | Keep immutable events and the current network state | Event sourcing supports replay and audit. Handle late and out-of-order data |
| Analytics and AI | Predict, score, simulate, recommend | Version models, track accuracy, and provide explanations |
| Orchestration and workflow | Convert alerts to managed cases and actions | Integrate with ticketing, messaging, and ERP transactions |
| Experience | Present role-based views | Prioritize exception queues over broad dashboards |

#### Integration Patterns

- **Event-driven (publish and subscribe)** for timely milestones. Decouples producers and consumers.
- **API request-response** for on-demand lookups and writing actions back to systems.
- **Batch file** for legacy partners. Wrap with validation and reconciliation.
- **Change data capture** for ERP and WMS tables where interfaces are limited.

#### Latency Classes

| Class | Latency target | Use |
| --- | --- | --- |
| A | Seconds to minutes | Cold chain excursions, security alerts |
| B | Under 1 hour | Carrier milestones, port events |
| C | Daily | ERP plan and order data, supplier status updates |

Match the class to the decision latency in the decision inventory. Do not over-engineer class A where class C meets the decision needs.

#### Build, Buy, or Hybrid

| Criterion | Weight | Notes |
| --- | --- | --- |
| Integration breadth (sources, partner network) | 20 | Pre-built connectors, partner onboarding tools |
| Multi-tier data model support | 15 | Ability to represent tiers, BOM links, and sub-tier suppliers |
| Analytics quality (ETA, risk) | 15 | Evidence on accuracy, transparency of methods |
| Workflow and collaboration | 15 | Case management, playbooks, partner collaboration |
| Configurability and extensibility | 10 | Rules, data model, APIs |
| Security and compliance | 10 | Access control, audit, data residency |
| Total cost of ownership | 10 | Licenses, integration, run costs |
| Vendor viability and support | 5 | Roadmap, references |
| **Total** | **100** |  |

Score each option 1 to 5 per criterion and compute the weighted sum. A hybrid approach is common: buy network connectivity and baseline visibility, build differentiating analytics and workflows on the company's own data platform.

#### Security and Data Sharing

- Apply role-based and attribute-based access control. Show suppliers only their own data.
- Mask commercial terms (price, margin) across tiers.
- Use encryption in transit and at rest, and keep audit logs of data access and actions.
- Use data-sharing agreements that define purpose, retention, and confidentiality. Where multiple competitors share upstream suppliers, involve legal counsel on competition-law implications.
- Include third-party cybersecurity assessment in supplier onboarding.

**Output:** Artifact W5.

### Module 6: Exceptions, Analytics, and KPIs

#### Exception Lifecycle

```mermaid
flowchart LR
    A[Detect] --> B[Triage and Prioritize]
    B --> C[Diagnose Root Cause]
    C --> D[Evaluate Options]
    D --> E[Decide and Approve]
    E --> F[Execute Action]
    F --> G[Verify Outcome]
    G --> H[Learn and Tune Rules]
    H -.-> A
    B -->|auto-resolvable| F
```

#### Exception Catalog Template

| Field | Description |
| --- | --- |
| Exception name | For example "Inbound ETA slip beyond buffer" |
| Detection logic | Rule or model, inputs, thresholds |
| Severity logic | Impact and urgency calculation |
| Owner | Responsible role |
| Playbook | Standard diagnosis steps and response options |
| Automation level | Notify only, recommend, or auto-act within limits |
| Metrics | Precision, time-to-detect, time-to-resolve |

#### Severity Matrix (Example)

| Severity | Criteria (example) | Response target | Escalation |
| --- | --- | --- | --- |
| P1 | Projected stockout of a critical item within 72 hours, or safety or compliance incident | 1 hour | Control tower lead and executive on-call |
| P2 | Projected stockout within 7 days, or major customer commitment at risk | 4 hours | Function head |
| P3 | Delay within buffer but trending adverse | 1 business day | Planner |
| P4 | Informational | Batch review | None |

Tune the criteria and targets to local risk appetite and capacity.

#### Alert Design Principles

- **Actionable:** each alert must map to a decision and an owner.
- **Prioritized:** rank by impact times urgency.
- **Deduplicated:** group related events into one case.
- **Contextual:** include the affected orders, customers, inventory cover, and recommended options.
- **Measured:** track precision (share of alerts that required action) and suppress rules with low precision. Alert fatigue is a primary cause of control tower failure.

$$\text{Precision} = \frac{TP}{TP + FP}$$



$$\text{Recall} = \frac{TP}{TP + FN}$$

#### Projected Stockout Detection

The core calculation in many exception rules is days of supply and projected inventory.

$$DoS = \frac{I_{on\text{-}hand} + I_{usable\ in\text{-}transit}}{\bar{d}}$$

For Helios, 12,000 units on hand at 800 units per day gives $DoS = 12{,}000 / 800 = 15$ days.

**Example: Projecting inventory under ETA scenarios**

```python
def project_inventory(on_hand, daily_demand, receipts, horizon):
    """receipts: {day_index: qty}, posted at the start of that day."""
    inv = on_hand
    short_days, shortfall = [], 0
    for day in range(1, horizon + 1):
        inv += receipts.get(day, 0)
        served = min(inv, daily_demand)
        if served < daily_demand:
            short_days.append(day)
            shortfall += daily_demand - served
        inv -= served
    return inv, short_days, shortfall

scenarios = {
    "baseline_eta_day12": {12: 9600},
    "delayed_eta_day18":  {18: 9600},
    "split_air16_sea18":  {16: 1600, 18: 8000},
}

for label, receipts in scenarios.items():
    inv, short_days, shortfall = project_inventory(12000, 800, receipts, 20)
    print(f"{label:<20} end_inv={inv:>6,} short_days={short_days} shortfall={shortfall:,}")
```

**Output**



```
baseline_eta_day12   end_inv= 5,600 short_days=[] shortfall=0
delayed_eta_day18    end_inv= 7,200 short_days=[16, 17] shortfall=1,600
split_air16_sea18    end_inv= 5,600 short_days=[] shortfall=0
```

The delayed scenario shows a higher ending inventory only because demand went unserved on days 16 and 17. Ending inventory alone is therefore a misleading indicator, and shortfall must be tracked as a separate measure.

**Decision rule for the expedite option (illustrative numbers):**

- Air premium: 1,600 units × EUR 4.00 = EUR 6,400.
- Avoided loss: 1,600 units × EUR 15.00 contribution margin = EUR 24,000.
- The benefit-to-cost ratio is $24{,}000 / 6{,}400 = 3.75$, so the expedite is justified under a simple threshold rule (expedite if the avoided loss exceeds the expedite cost). Real decisions should add service penalties, customer priority, and the probability that the ETA estimate is correct.

#### Multi-Tier Lead Time Propagation

If stage lead times are independent, the end-to-end mean and variance add across stages:

$$\mu_{total} = \sum_{k} \mu_k \qquad \sigma_{total}^2 = \sum_{k} \sigma_k^2$$

If stage delays are correlated with coefficients $\rho_{jk}$, the variance becomes:

$$\sigma_{total}^2 = \sum_{k} \sigma_k^2 + 2\sum_{j<k} \rho_{jk}\,\sigma_j\,\sigma_k$$

[Inference] Positive correlation (for example a regional event affecting several stages) raises total variance beyond the independent case, so the independent calculation is a lower bound in that situation.

The safety stock formula for variable demand and variable lead time, with service-level factor $z$, demand mean $\bar{d}$ and standard deviation $\sigma_d$ per day, and lead-time mean $\bar{L}$ and standard deviation $\sigma_L$ in days, is:

$$SS = z\sqrt{\bar{L}\,\sigma_d^2 + \bar{d}^2\,\sigma_L^2}$$

**Example: Lead-time propagation and safety stock impact**

```python
import math

stages = [("Tier 3 -> Tier 2", 30, 6),
          ("Tier 2 -> Tier 1", 21, 4),
          ("Tier 1 -> DC",      14, 3)]

mean_total = sum(m for _, m, _ in stages)
sd_total = math.sqrt(sum(s ** 2 for _, _, s in stages))
print(f"Total lead time: mean={mean_total} d, sd={sd_total:.2f} d")

def safety_stock(z, d_mean, d_sd, l_mean, l_sd):
    return z * math.sqrt(l_mean * d_sd ** 2 + d_mean ** 2 * l_sd ** 2)

for l_sd in (3, 2):
    ss = safety_stock(1.65, 800, 150, 14, l_sd)
    print(f"sigma_L={l_sd} days -> SS={ss:.0f} units")
```

**Output**



```
Total lead time: mean=65 d, sd=7.81 d
sigma_L=3 days -> SS=4067 units
sigma_L=2 days -> SS=2798 units
```

Reading the result: the Tier 1 to DC lead-time variability term contributes $800^2 \times 9 = 5{,}760{,}000$ to the radicand, versus $14 \times 150^2 = 315{,}000$ for demand variability. Lead-time uncertainty dominates (about 95% of the variance). If control tower visibility reduces lead-time standard deviation from 3 to 2 days, safety stock falls by about 1,269 units, or roughly 31%, on these illustrative inputs. This is the quantitative rationale for investing in upstream visibility. The assumed reduction must be validated in a pilot, because visibility reduces uncertainty only when it enables earlier or better responses.

**Key Points**

- ETA prediction models should be benchmarked against a simple baseline (for example carrier-published ETA or historical average transit) before adopting complex methods.
- Track ETA accuracy with mean absolute error: $MAE = \frac{1}{n}\sum_{i=1}^{n} |ETA^{pred}_i - ATA_i|$ where $ATA$ is actual time of arrival.
- Retrain and monitor models for drift, because seasonality, port conditions, and carrier behavior change.

#### Analytics Approaches by Maturity

| Capability | Methods | Notes |
| --- | --- | --- |
| Rule-based detection | Thresholds, comparison to plan | Transparent and quick to implement |
| Predictive ETA | Statistical models, gradient-boosted trees, sequence models on milestone data | Requires historical events with consistent timestamps |
| Risk scoring | Weighted indicators, supplier financial and operational signals, geospatial exposure | Calibrate against historical disruptions |
| Network simulation (digital twin) | Discrete-event or flow simulation of the network state | Enables what-if analysis for disruptions |
| Prescriptive optimization | Constrained optimization of allocation and expediting | Needs reliable cost and constraint data |
| AI-assisted triage | Language models summarizing cases and proposing playbook steps | Emerging practice. Use human approval and audit logs. [Speculation] Benefits vary widely by data quality and guardrails |

#### KPI Tree

| Level | KPI | Definition |
| --- | --- | --- |
| Outcome | On-time-in-full (OTIF) | $\frac{\text{lines delivered on time and in full}}{\text{lines due}}$ |
| Outcome | Expedite cost as share of freight spend | Premium freight cost divided by total freight cost |
| Outcome | Inventory days of supply | Average inventory value divided by daily cost of goods |
| Process | Time to detect (TTD) | $t_{detect} - t_{event}$ |
| Process | Time to resolve (TTR) | $t_{resolved} - t_{detect}$ |
| Process | Alert precision | Share of alerts requiring action |
| Data | Tier visibility coverage | $VC_k$ as defined in Module 3 |
| Data | Event ingest latency | $t_{ingest} - t_{event}$ |
| Adoption | Active users and actions taken in tool | Share of exceptions handled in the case system |

**Output:** Artifacts W6 and W7.

### Module 7: Operating Model and Governance

#### Control Tower Layers of Control

| Level | Horizon | Cadence | Participants | Focus |
| --- | --- | --- | --- | --- |
| Operational | Hours to days | Continuous, with daily huddle | Analysts, planners, logistics | Exception handling |
| Tactical | Weeks | Weekly review | Function leads | Recurring issues, supplier actions |
| Strategic | Months to quarters | Monthly or quarterly | Executive sponsor, supply chain leadership | Risk posture, investments, network changes |

#### Core Roles

| Role | Responsibility |
| --- | --- |
| Control tower lead | Runs operations, owns KPIs, escalates |
| Control tower analysts | Triage, diagnose, coordinate response |
| Product owner | Prioritizes capabilities and rule changes |
| Data steward | Owns master data and data quality rules |
| Integration engineer | Builds and monitors interfaces |
| Supplier onboarding lead | Connects Tier 1 to N partners, manages data-sharing agreements |
| Security and compliance lead | Reviews access, partner risk, and audit requirements |

#### Partner Engagement

Supplier participation determines multi-tier visibility. Design incentives deliberately:

- Offer faster payment, volume stability, or preferred status for suppliers that provide timely data.
- Provide simple onboarding paths (a web portal for low-capability suppliers, API or EDI for advanced ones).
- Share value back: forecasts, demand signals, and early notice of changes help suppliers plan.
- Define data service levels (what, how often, how accurate) in supplier agreements.

**Output:** Artifact W8.

### Module 8: Business Case and Roadmap

#### Benefit Categories

| Category | Mechanism | Measurement |
| --- | --- | --- |
| Reduced expediting | Earlier detection allows lower-cost modes | Premium freight spend |
| Lower inventory | Lower lead-time uncertainty reduces buffers | Safety stock, days of supply |
| Service improvement | Fewer stockouts and better promise dates | OTIF, order cancellations |
| Productivity | Less manual data reconciliation | Planner hours |
| Risk loss avoidance | Faster response to disruptions | Avoided cost, recovery time |

#### Simple Payback

$$\text{Payback (years)} = \frac{I}{B - C}$$

where $I$ is the one-time investment, $B$ the annual gross benefit, and $C$ the annual run cost. With illustrative values $I = $ EUR 2.4 million, $B = $ EUR 1.8 million, $C = $ EUR 0.6 million, payback is $2.4 / (1.8 - 0.6) = 2.0$ years. Use net present value and a sensitivity analysis in a real case, and count only benefits that can be attributed and measured.

#### Phased Roadmap (Indicative)

| Phase | Indicative duration | Scope | Exit criteria |
| --- | --- | --- | --- |
| 0. Discovery and data readiness | 4 to 6 weeks | Baselines, interface inventory, data quality assessment | Approved scope and baselines |
| 1. Minimum viable control tower | 3 to 4 months | Inbound visibility for priority lanes, exception queue for top suppliers | Coverage, TTD, and adoption targets met |
| 2. Multi-tier and predictive | 4 to 5 months | Tier 2 connections, predictive ETA, inventory-linked alerts | Measured reduction in expedite spend and TTD |
| 3. Prescriptive and automation | 6 to 9 months | What-if simulation, recommendation ranking, low-risk automation | Verified benefit realization, guardrails audited |

Durations vary with network complexity and organizational readiness. Use stage gates tied to KPI outcomes and not to delivery dates alone.

#### Pilot Charter Elements

- Scope: one product family, two or three lanes, a defined set of suppliers.
- Hypotheses: for example "Tier 2 status data reduces detection time by 10 days for the pilot components."
- Control group or baseline period for comparison.
- Success thresholds and a decision date to scale, adjust, or stop.

**Output:** Artifacts W9 and W10.

### Common Pitfalls

- **Dashboard without decisions.** Visibility that no one acts on creates no value. Tie every view to a decision and owner.
- **Alert overload.** Too many low-value alerts lead users to ignore the system. Measure precision and prune rules.
- **Master data neglect.** Poor item, location, and supplier data undermines every downstream function. Fund stewardship.
- **Depth over breadth.** Attempting full visibility to the deepest tier at once stalls delivery. Prioritize by criticality and risk.
- **Vendor-first selection.** Choosing a platform before defining decisions and data requirements leads to misfit.
- **Ignoring supplier incentives.** Mandates without value exchange yield poor data quality.
- **Carrier ETA taken at face value.** Carrier-published ETAs are often optimistic. Compare to actuals and adjust.
- **Timestamp confusion.** Mixing event time, ingest time, and local time zones corrupts latency and ETA analysis.
- **No feedback loop.** Without post-action review, rules and models do not improve.
- **Unowned governance.** Without a named lead and cadence, the control tower decays into a reporting tool.

### Assessment Rubric

| Criterion | Weight | Excellent performance |
| --- | --- | --- |
| Decision-first framing | 15 | Clear decisions with owners, latency, and value, linked to outcomes |
| Tiered visibility design | 15 | Pattern chosen per tier, coverage targets, realistic partner assumptions |
| Data and event model | 15 | Canonical entities and events, identifiers, time semantics, quality rules |
| Architecture and integration | 15 | Layered design matched to latency needs, justified build-versus-buy |
| Exception and analytics design | 15 | Rules, severity logic, playbooks, validated quantitative methods |
| Operating model and governance | 10 | Roles, cadence, partner incentives, security considerations |
| Business case and roadmap | 15 | Measurable benefits, assumptions stated, staged pilot with exit criteria |

**Conclusion**

An effective control tower is designed backward from decisions: which choices must be made faster or better, who makes them, and what evidence and options they need. Tiered visibility is assembled from several patterns of differing reliability, so the design must state coverage, latency, and confidence explicitly. The quantitative relationships in this workshop (days of supply, lead-time propagation, and safety stock) show why reducing uncertainty upstream has measurable inventory and service value, while the exception lifecycle and governance model turn data into action. Treat all thresholds and benefit estimates as hypotheses to be validated through a pilot, because results depend on data quality, partner participation, and local operating conditions.

**Related Topics**

- Multi-tier supplier mapping and visibility patterns
- Event-driven architecture and event sourcing for supply chains
- GS1 EPCIS and Core Business Vocabulary
- Predictive ETA modeling and evaluation
- Digital twins and network simulation for supply chain resilience
- Exception management and alert governance
- Inventory optimization and safety stock under lead-time uncertainty
- Supplier onboarding and collaboration portals
- Supply chain risk intelligence and geospatial exposure analysis
- Control tower KPIs and benefit realization tracking