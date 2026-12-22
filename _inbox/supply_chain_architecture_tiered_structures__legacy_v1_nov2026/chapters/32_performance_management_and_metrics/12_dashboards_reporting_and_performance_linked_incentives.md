## Dashboards, Reporting and Performance Linked Incentives


### Overview

In a tiered supply chain, a brand owner or OEM relies on Tier 1 suppliers (direct), Tier 2 suppliers (suppliers to Tier 1), Tier 3 suppliers and raw material sources. Three mechanisms keep this structure aligned with commercial goals:

- **Dashboards** are interactive, role-specific views of KPIs, used for monitoring and decision-making.
- **Reporting** is the structured, scheduled, auditable communication of performance (scorecards, exception reports, business reviews).
- **Performance linked incentives** are contractual mechanisms (bonuses, penalties, volume allocation, payment terms, gainshare) that tie commercial outcomes to measured performance.

The three form a closed loop: data becomes metrics, metrics are visualized and reported, reported results trigger incentives or corrective action, and incentives shape the behavior that generates the next round of data.

**Key Points**

- Visibility generally degrades with each tier, so measurement design must account for sub-tier blind spots.
- A KPI that is not governed (definition, data source, owner, dispute process) cannot safely be tied to money.
- Incentives amplify measurement errors: a flawed metric with a financial consequence produces gaming, disputes or distorted behavior.
- Dashboards inform and reports formalize, while incentives and contract terms enforce.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| KPI | A metric tied to a strategic or contractual objective, with a target and an owner |
| Leading indicator | Predicts future performance (e.g., supplier capacity utilization, open past-due PO count, forecast bias) |
| Lagging indicator | Measures realized outcomes (e.g., OTIF, defect PPM, landed cost variance) |
| SLA | Service Level Agreement, a contractual commitment with a defined metric, target and measurement method |
| Scorecard | A periodic, weighted, multi-KPI evaluation of a supplier |
| Dashboard | A visual, often near-real-time interface for monitoring KPIs and drilling to detail |
| Control tower | A cross-functional visibility layer that integrates multi-tier data, alerts and workflows |
| Gate metric | A pass/fail threshold that must be met before any incentive is paid (e.g., no critical quality escapes) |
| Gainshare / painshare | Sharing of cost savings or overruns against a target between buyer and supplier |
| Bonus-malus | A contractual scheme paying a bonus above target and charging a malus (penalty) below a floor |
| Privity of contract | The legal relationship between direct contracting parties; an OEM typically has none with Tier 2 and beyond |
| Flow-down clause | A clause obligating a Tier 1 supplier to impose equivalent requirements on its own suppliers |

### The Performance Loop Across Tiers

Data and reports travel upward through the tiers, while targets, requirements and incentives cascade downward.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">Tiered Reporting and Incentive Flows (svg_diagram)</title>
<rect x="0" y="0" width="760" height="450" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Tiered Reporting and Incentive Flows (svg_diagram)</text>
<rect x="250" y="60" width="260" height="64" rx="8" fill="#e8f0fb" stroke="#1f5fa8" stroke-width="1.5" />
<text x="380" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">OEM / Brand Owner</text>
<text x="380" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Control tower, portfolio scorecards</text>
<rect x="250" y="150" width="260" height="64" rx="8" fill="#e8f0fb" stroke="#1f5fa8" stroke-width="1.5" />
<text x="380" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 1 Suppliers</text>
<text x="380" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Supplier scorecards: OTIF, PPM, cost</text>
<rect x="250" y="240" width="260" height="64" rx="8" fill="#e8f0fb" stroke="#1f5fa8" stroke-width="1.5" />
<text x="380" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 2 Suppliers</text>
<text x="380" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Sub-tier visibility: capacity, quality</text>
<rect x="250" y="330" width="260" height="64" rx="8" fill="#e8f0fb" stroke="#1f5fa8" stroke-width="1.5" />
<text x="380" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 3 / Raw Materials</text>
<text x="380" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Traceability, ESG, origin data</text>
<line x1="380" y1="124" x2="380" y2="150" stroke="#555555" stroke-width="1.5" />
<line x1="380" y1="214" x2="380" y2="240" stroke="#555555" stroke-width="1.5" />
<line x1="380" y1="304" x2="380" y2="330" stroke="#555555" stroke-width="1.5" />
<line x1="250" y1="92" x2="215" y2="92" stroke="#1f5fa8" stroke-width="1.5" />
<line x1="250" y1="182" x2="215" y2="182" stroke="#1f5fa8" stroke-width="1.5" />
<line x1="250" y1="272" x2="215" y2="272" stroke="#1f5fa8" stroke-width="1.5" />
<line x1="250" y1="362" x2="215" y2="362" stroke="#1f5fa8" stroke-width="1.5" />
<line x1="215" y1="365" x2="215" y2="90" stroke="#1f5fa8" stroke-width="2.5" marker-end="url(#arrowBlue)" />
<line x1="510" y1="92" x2="545" y2="92" stroke="#2a7f3f" stroke-width="1.5" />
<line x1="510" y1="182" x2="545" y2="182" stroke="#2a7f3f" stroke-width="1.5" />
<line x1="510" y1="272" x2="545" y2="272" stroke="#2a7f3f" stroke-width="1.5" />
<line x1="510" y1="362" x2="545" y2="362" stroke="#2a7f3f" stroke-width="1.5" />
<line x1="545" y1="90" x2="545" y2="365" stroke="#2a7f3f" stroke-width="2.5" marker-end="url(#arrowGreen)" />
<text x="20" y="200" font-family="Arial, sans-serif" font-size="13" fill="#1f5fa8">Performance data</text>
<text x="20" y="218" font-family="Arial, sans-serif" font-size="13" fill="#1f5fa8">and reports</text>
<text x="20" y="236" font-family="Arial, sans-serif" font-size="13" fill="#1f5fa8">(upward)</text>
<text x="565" y="200" font-family="Arial, sans-serif" font-size="13" fill="#2a7f3f">Incentives, targets</text>
<text x="565" y="218" font-family="Arial, sans-serif" font-size="13" fill="#2a7f3f">and flow-down terms</text>
<text x="565" y="236" font-family="Arial, sans-serif" font-size="13" fill="#2a7f3f">(downward)</text>
<text x="380" y="428" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Dashboards aggregate upward; contractual incentives and requirements cascade downward.</text>
</svg>

### KPI Framework for Tiered Supply Chains

A balanced KPI set covers delivery, quality, cost, agility, risk and sustainability. Each KPI needs a written definition, grain, data source, owner and threshold.

| Domain | KPI | Typical Grain | Direction | Primary Audience |
| --- | --- | --- | --- | --- |
| Delivery | OTIF (On-Time In-Full) | PO schedule line | Higher is better | Buyers, supplier managers |
| Delivery | Fill rate | Order line or unit | Higher is better | Planners, customer service |
| Delivery | Lead-time adherence | PO line | Higher is better | Planners |
| Quality | Defect rate (PPM) | Lot or shipment | Lower is better | Quality, supplier development |
| Quality | Corrective action closure time | CAR/8D record | Lower is better | Quality |
| Cost | Total cost of ownership variance | Part number | Lower is better | Category managers |
| Cost | Purchase price variance (PPV) | Part number | Context-dependent | Finance, procurement |
| Planning | Forecast accuracy (WAPE) and bias | SKU-location-period | WAPE lower, bias near zero | Demand planners |
| Working capital | Cash-to-cash cycle time | Company or segment | Lower is better | Finance, executives |
| Agility | Quote or change-order response time | Request | Lower is better | Buyers |
| Risk | Sub-tier mapping coverage | Part or spend | Higher is better | Risk, executives |
| Risk | Single-source share of critical parts | Part | Lower is better | Risk, category managers |
| Sustainability | Supplier emissions data coverage (Scope 3) | Supplier | Higher is better | Sustainability |

**Core Formulas**

On-Time In-Full at line level:

$$OTIF = \frac{N_{\text{on-time and in-full lines}}}{N_{\text{total lines due}}} \times 100\%$$

Perfect Order Rate, a compound measure that penalizes failure in any component:

$$POR = OT \times IF \times DF \times DA$$

where $OT$, $IF$, $DF$ and $DA$ are the fractions of orders on time, in full, damage-free and documentation-accurate. For example, 0.97, 0.98, 0.99 and 0.98 give $POR \approx 0.922$ (92.2%).

Defect rate in parts per million:

$$PPM = \frac{\text{defective units}}{\text{units received}} \times 10^{6}$$

Cash-to-cash cycle time:

$$C2C = DIO + DSO - DPO$$

where $DIO$ is days inventory outstanding, $DSO$ is days sales outstanding and $DPO$ is days payables outstanding.

Weighted absolute percentage error and bias for forecast accuracy:

$$WAPE = \frac{\sum_t |A_t - F_t|}{\sum_t A_t}, \qquad Bias = \frac{\sum_t (F_t - A_t)}{\sum_t A_t}$$

Min-max normalization for composite scorecards, which makes heterogeneous KPIs comparable:

$$n_i = \frac{x_i - x_{\text{floor}}}{x_{\text{target}} - x_{\text{floor}}}, \quad n_i \in [0,1] \text{ after clipping}$$

Composite supplier score:

$$S = \sum_{i=1}^{m} w_i \, n_i, \qquad \sum_{i=1}^{m} w_i = 1$$

Because the floor and target are set per KPI, the same expression works for "higher is better" and "lower is better" metrics (for PPM, the floor is the larger number and the target the smaller one).

### Data Architecture for Dashboards and Reports

A reliable performance system rests on a governed pipeline from source systems to a semantic layer that all dashboards, reports and incentive calculations share.

```mermaid
flowchart LR
    subgraph Sources["Source Systems"]
        ERP["ERP: POs, Receipts, Invoices"]
        WMS["WMS / TMS: Shipments, ASN"]
        QMS["QMS: Inspections, NCRs"]
        SRM["SRM / Supplier Portal"]
        EXT["EDI / API / IoT / ESG Feeds"]
    end
    Sources --> ING["Ingestion and Validation"]
    ING --> DW["Warehouse / Lakehouse"]
    MDM["Master Data: Supplier Hierarchy, Item, Site"] --> DW
    DW --> SEM["Semantic Layer: Governed KPI Definitions"]
    SEM --> DASH["Dashboards"]
    SEM --> REP["Scheduled Reports and Scorecards"]
    SEM --> ALR["Alerts and Escalation"]
    SEM --> INC["Incentive Calculation Engine"]
    INC --> FIN["AP Settlement / Credit Notes"]
```

**Architecture Principles**

1. **Single source of metric truth.** Define each KPI once in a semantic layer (or metrics registry) and reuse it everywhere. Divergent OTIF numbers on different dashboards are a leading cause of supplier disputes.
2. **Supplier hierarchy master data.** Model parent-child supplier relationships (e.g., Tier 2 supplies Tier 1) with stable identifiers (DUNS, GLN or internal IDs), effective dates, and part-to-supplier mappings. Without it, multi-tier roll-ups are impossible.
3. **Data contracts.** Specify the schema, freshness, completeness and timeliness expected from each source, whether internal or supplier-provided.
4. **Lineage and auditability.** Every incentive-relevant number must be traceable to source records and reproducible as of a "frozen" period snapshot.
5. **Latency tiers.** Operational dashboards may need minutes-level freshness; scorecards used for payment should be calculated from period-closed, validated data.

**Example: Governed Metric Definition**

```yaml
metric: otif_line_level
version: 2.3
owner: supply-chain-analytics
description: Share of PO schedule lines received on time and in full.
grain: po_schedule_line
date_basis: original_confirmed_promise_date   # not the re-promised date
parameters:
  early_tolerance_days: 2
  late_tolerance_days: 0
  short_tolerance_pct: 0
  over_tolerance_pct: 5
numerator: >
  lines with receipt_date within [promise_date - early_tolerance_days,
  promise_date + late_tolerance_days] AND received_qty within
  [ordered_qty * (1 - short_tolerance_pct/100),
   ordered_qty * (1 + over_tolerance_pct/100)]
denominator: lines with promise_date inside the reporting period
exclusions:
  - force_majeure_approved
  - buyer_requested_reschedule
refresh: daily
thresholds:
  green: ">= 98"
  amber: ">= 95 and < 98"
  red: "< 95"
change_control: requires KPI council approval and supplier notice period
```

**Example: OTIF by Supplier, Tier and Month**

```sql
-- Dialect: PostgreSQL-style; adapt date functions for your warehouse.
WITH line_perf AS (
    SELECT
        s.supplier_id,
        s.tier_level,
        DATE_TRUNC('month', l.confirmed_promise_date) AS period_month,
        CASE
            WHEN l.receipt_date BETWEEN l.confirmed_promise_date - INTERVAL '2 days'
                                    AND l.confirmed_promise_date
            THEN 1 ELSE 0
        END AS on_time_flag,
        CASE
            WHEN l.received_qty >= l.ordered_qty
             AND l.received_qty <= l.ordered_qty * 1.05
            THEN 1 ELSE 0
        END AS in_full_flag
    FROM po_schedule_lines l
    JOIN dim_supplier s ON s.supplier_id = l.supplier_id
    WHERE l.status IN ('RECEIVED', 'OPEN_PAST_DUE')
      AND l.exclusion_code IS NULL
)
SELECT
    supplier_id,
    tier_level,
    period_month,
    COUNT(*)                                   AS lines_total,
    SUM(on_time_flag * in_full_flag)           AS lines_otif,
    ROUND(100.0 * SUM(on_time_flag * in_full_flag) / COUNT(*), 2) AS otif_pct
FROM line_perf
GROUP BY supplier_id, tier_level, period_month
ORDER BY period_month, otif_pct;
```

Open past-due lines have `NULL` receipt dates and quantities, so they evaluate to 0 in both flags and correctly count as failures. Excluding them is a common error that overstates performance.

### Dashboard Design

**Three Dashboard Levels**

| Level | Audience | Cadence | Typical Content |
| --- | --- | --- | --- |
| Strategic | Executives, CPO, COO | Monthly, quarterly | Portfolio scorecard, risk heat map, cost trend, sub-tier mapping coverage, incentive payout summary |
| Tactical | Category and supplier managers | Weekly | Supplier league tables, trend vs. target, root cause Pareto, corrective action status |
| Operational | Buyers, planners, expeditors | Daily or near-real-time | Past-due lines, ASN exceptions, inbound ETA risk, quality holds, capacity alerts |

**Design Principles**

- **One purpose per dashboard.** Answer a specific decision question (e.g., "Which Tier 1 suppliers need intervention this week?").
- **Limit headline KPIs** to roughly 5 to 9 per view, with drill-down for detail.
- **Show context, not just values:** target, prior period, trend line and variance.
- **Use consistent RAG thresholds** that match contract definitions, and pair color with icons or text for accessibility.
- **Separate signal from noise.** Use statistical process control so that normal variation does not trigger escalation.
- **Make drill paths follow the supply chain:** portfolio, then tier, then supplier, then site, then part, then PO line.
- **Display data freshness.** Every widget should show "as of" time and flag stale or incomplete feeds.

**Control Limits for Proportion Metrics**

For a proportion such as OTIF measured on $n$ lines per period with long-run average $\bar{p}$, a p-chart uses:

$$UCL = \bar{p} + 3\sqrt{\frac{\bar{p}(1-\bar{p})}{n}}, \qquad LCL = \bar{p} - 3\sqrt{\frac{\bar{p}(1-\bar{p})}{n}}$$

Points outside the limits (or sustained runs on one side of the centerline) signal a likely special cause worth investigating. Behavior depends on sample size and process stability, so validate against your own data.

**Example: Tactical Supplier Dashboard Layout**

```plaintext
+--------------------------------------------------------------+
| Filters: Region | Category | Tier | Period | Supplier         |
+----------------+----------------+----------------+-----------+
| OTIF %  96.4   | PPM    182     | Past-due lines | Risk score|
| target 98 [A]  | target 100 [R] | 37 (+5 WoW)    | 3.2 / 5   |
+----------------+----------------+----------------+-----------+
| OTIF trend (12 months) with UCL/LCL | Defect Pareto by cause |
+--------------------------------------+-----------------------+
| Supplier league table (sortable, RAG, composite score)       |
+--------------------------------------------------------------+
| Open corrective actions: age, owner, due date, status        |
+--------------------------------------------------------------+
```

**Alerting Design**

- Trigger on thresholds, trend breaks and leading indicators (e.g., ASN missing 48 hours before promise date).
- Route alerts to the accountable role with an escalation ladder (buyer, category manager, director).
- Suppress duplicates and set quiet periods to avoid alert fatigue.
- Log acknowledgments and resolutions so alert response time can itself be reported.

### Multi-Tier Visibility Challenges

| Challenge | Description | Mitigation |
| --- | --- | --- |
| No direct contract with sub-tiers | The OEM cannot compel Tier 2 or Tier 3 reporting | Flow-down clauses, directed-buy arrangements, mandatory participation in a shared platform |
| Data inconsistency | Different part numbers, units and calendars across tiers | Standardized data contracts, GS1/industry identifiers, unit-of-measure mapping |
| Competitive sensitivity | Suppliers resist sharing costs and customer lists | Aggregation, anonymization, neutral third-party platforms, role-based access |
| Latency | Sub-tier data arrives late or manually | Event-based APIs, EDI 856 ASNs, supplier portal forms, periodic attestation |
| Mapping effort | Building multi-tier maps is labor-intensive | Prioritize by spend, criticality and risk; map critical parts first and iterate |

Sharing performance data across suppliers can raise competition-law and confidentiality concerns in some jurisdictions. Involve legal counsel when designing multi-party data sharing; requirements vary by region and industry.

### Reporting

**Report Types**

| Report | Purpose | Cadence | Audience |
| --- | --- | --- | --- |
| Exception report | Lists items breaching thresholds | Daily or weekly | Buyers, expeditors |
| Supplier scorecard | Weighted multi-KPI evaluation | Monthly or quarterly | Supplier, category manager |
| Supplier Business Review (SBR/QBR) | Strategic review of performance, roadmap, risks | Quarterly | Executives of both parties |
| Root cause and corrective action report (8D/CAPA) | Documents investigation and fix for failures | Event-driven | Quality, supplier |
| Incentive statement | Itemizes bonus, malus, gainshare calculations | Per settlement period | Finance, supplier |
| Risk and resilience report | Sub-tier exposure, single-source dependency, recovery time | Quarterly | Risk committee, executives |
| Sustainability report | Emissions, audit status, compliance | Annual or semiannual | Sustainability, compliance |

**Reporting Standards**

1. **Defined period and cutoff.** Freeze data at a stated close date, with late-arriving corrections handled by an explicit adjustment rule.
2. **Reproducibility.** Store a snapshot of inputs and the KPI definition version used.
3. **Transparency.** Provide suppliers with line-level detail behind every aggregate so they can verify.
4. **Dispute window.** Allow a fixed period (e.g., 10 business days) for the supplier to challenge records before the scorecard is final.
5. **Version control.** Record changes to targets, weights or definitions with effective dates and notice periods.

**Example: Scorecard Statement Structure**

```plaintext
Supplier: ACME Components (Tier 1)      Period: 2026-Q3     Version: KPI-Def v2.3
-------------------------------------------------------------------------
KPI                 Weight  Floor  Target  Actual  Attainment  Weighted
OTIF (%)            40%     90     98      96      0.75        0.300
Defect PPM          30%     500    100     200     0.75        0.225
Quote response (%)  15%     80     95      95      1.00        0.150
Audited sub-tier %  15%     50     80      65      0.50        0.075
-------------------------------------------------------------------------
Gate: no critical quality escapes ........ PASSED
Composite score ........................... 0.750
```

### Performance Linked Incentives

**Incentive Instruments**

| Instrument | Mechanism | Best Suited For |
| --- | --- | --- |
| Bonus | Payment for exceeding targets | Strategic suppliers where outperformance has clear value |
| Malus / penalty | Charge, credit or chargeback for missing a floor | Delivery and quality failures with quantifiable cost |
| Bonus-malus | Symmetric combination | Long-term contracts with stable, measurable KPIs |
| Gainshare / painshare | Share savings or overruns against a target cost | Cost-reduction and joint-improvement programs |
| Volume allocation | Reallocate share of business by score | Multi-sourced categories |
| Preferred status / contract extension | Longer terms, tier promotion | Relationship-based incentives |
| Performance-linked payment terms | Faster payment or dynamic discounting for strong scores | Supplier liquidity, supply chain finance programs |
| Joint investment / co-development | Funding of tooling, capacity or innovation | Strategic or sole-source suppliers |

**Design Principles**

1. **Controllable.** Pay only for outcomes the supplier can materially influence.
2. **Measurable and auditable.** Definitions, data sources and calculation rules are written into the contract.
3. **Balanced.** Combine delivery, quality, cost and responsiveness so that optimizing one does not hurt another.
4. **Proportionate.** Incentive size should be meaningful relative to the cost of the behavior change. Bonus pools in the low single-digit percent of annual spend are often cited as workable [Inference: ranges vary widely by industry and relationship].
5. **Symmetric where possible.** One-sided penalties tend to encourage defensive behavior and disputes.
6. **Capped and floored.** Limit exposure for both parties.
7. **Timely.** Settle close to the performance period so cause and effect remain visible.
8. **Gated.** Require safety, compliance or critical-quality gates before any bonus is paid.

**Mathematical Models**

Linear attainment function between floor and target for KPI $i$:

$$f_i(A_i) = \min\left(1, \max\left(0, \frac{A_i - T_{i,\text{floor}}}{T_{i,\text{target}} - T_{i,\text{floor}}}\right)\right)$$

Weighted bonus with gate $g \in \{0,1\}$ and bonus pool $P$:

$$B = g \cdot P \cdot \sum_{i=1}^{m} w_i \, f_i(A_i)$$

Gainshare and painshare against a target cost $C_t$, actual cost $C_a$, volume $V$ and supplier share $\alpha$:

$$G = \alpha \,(C_t - C_a)\, V$$

A negative $G$ represents painshare. A collar typically bounds the result: $G \in [-G_{\max}, +G_{\max}]$.

Annualized return implied by an early-payment discount $d$ when payment is accelerated from standard terms of $N$ days to $n$ days:

$$R_{\text{annual}} \approx \frac{d}{1-d} \times \frac{365}{N-n}$$

For example, a 1% discount for paying on day 40 instead of day 60 gives $R_{\text{annual}} \approx 0.0101 \times 18.25 \approx 18.4\%$. If the supplier's own cost of funds is lower than this, the offer is attractive to the supplier. Tying discount eligibility or rates to scorecard tiers turns payment terms into a performance incentive.

One possible volume-allocation rule shares a category's volume $V$ among $K$ suppliers in proportion to scores, with a sensitivity parameter $\gamma \ge 0$:

$$V_j = V \cdot \frac{S_j^{\gamma}}{\sum_{k=1}^{K} S_k^{\gamma}}$$

Larger $\gamma$ rewards top performers more aggressively. In practice such rules are bounded by qualification, capacity and risk constraints.

**Example: Annual Bonus Calculation**

Scenario: a Tier 1 supplier with annual spend of $10,000,000 and a bonus pool of 2\% of spend ($200,000). KPI weights, floors and targets match the statement above, and the quality gate is passed.

```python
from dataclasses import dataclass

@dataclass
class Kpi:
    name: str
    weight: float
    floor: float
    target: float
    actual: float

    def attainment(self) -> float:
        # Orientation is encoded by floor/target, so the same formula
        # handles both "higher is better" and "lower is better" KPIs.
        span = self.target - self.floor
        raw = (self.actual - self.floor) / span
        return max(0.0, min(1.0, raw))

def compute_bonus(pool: float, kpis: list[Kpi], gate_passed: bool = True):
    assert abs(sum(k.weight for k in kpis) - 1.0) < 1e-9, "weights must sum to 1"
    if not gate_passed:
        return 0.0, 0.0
    score = sum(k.weight * k.attainment() for k in kpis)
    return score, pool * score

kpis = [
    Kpi("OTIF %",            0.40,  90,  98,  96),
    Kpi("Defect PPM",        0.30, 500, 100, 200),
    Kpi("Quote response %",  0.15,  80,  95,  95),
    Kpi("Audited sub-tier %",0.15,  50,  80,  65),
]

for k in kpis:
    print(f"{k.name}: attainment={k.attainment():.2f}")

score, payout = compute_bonus(pool=200_000, kpis=kpis, gate_passed=True)
print(f"Composite score: {score:.4f}")
print(f"Bonus payout: {payout:,.2f}")
```

**Output**

```plaintext
OTIF %: attainment=0.75
Defect PPM: attainment=0.75
Quote response %: attainment=1.00
Audited sub-tier %: attainment=0.50
Composite score: 0.7500
Bonus payout: 150,000.00
```

The supplier earns $150,000 of the $200,000 pool. Had the quality gate failed, the payout would be $0 regardless of the other KPIs.

**Example: Gainshare and Painshare**

A target unit cost is $100, annual volume is 50,000 units, and the supplier share $\alpha$ is 50%.

- Actual cost $94: savings are $(100-94) \times 50{,}000 = \$300{,}000$, and the supplier earns $0.5 \times \$300{,}000 = \$150{,}000$.
- Actual cost $106: the overrun is $300,000, and the supplier bears $\$150{,}000$ (subject to any contractual collar).

**Example: Malus for Late Delivery**

A contract may specify a charge of 0.5% of late line value per day, capped at 5% of the line value. A $40,000 line delivered 4 days late incurs $0.005 \times 4 \times \$40{,}000 = \$800$, well under the $2,000 cap. Buyer-caused delays, approved force majeure and buyer-requested reschedules should be excluded from the calculation.

### Incentive Settlement Workflow

```mermaid
flowchart TD
    A["Contract KPI Schedule"] --> B["Measure and Collect Data"]
    B --> C["Validate and Freeze Period"]
    C --> D{"Dispute Window Open?"}
    D -->|"Dispute raised"| E["Joint Reconciliation"]
    E --> C
    D -->|"No dispute"| F["Calculate Scorecard"]
    F --> G{"Gate Metrics Passed?"}
    G -->|"No"| H["Zero Bonus and Corrective Action Plan"]
    G -->|"Yes"| I["Compute Bonus or Malus"]
    I --> J["Settlement via AP or Credit Note"]
    H --> K["Business Review"]
    J --> K
    K --> L["Recalibrate Targets Annually"]
    L --> A
```

### Cascading Incentives Across Tiers

An OEM usually contracts only with Tier 1, yet many failures originate deeper in the chain. Common cascade mechanisms:

| Mechanism | Description | Trade-off |
| --- | --- | --- |
| Flow-down clauses | The Tier 1 contract requires equivalent KPI, quality and compliance obligations from its suppliers | Depends on Tier 1 enforcement; compliance is hard to verify |
| Tier 1 accountability for sub-tier performance | Tier 1 scorecards include sub-tier-originated failures | Can feel unfair if Tier 1 lacks leverage over its sources |
| Directed buy / nominated suppliers | The OEM selects or negotiates with a Tier 2 supplier but Tier 1 purchases from it | Greater control but shared responsibility and liability must be clearly allocated |
| Shared KPI definitions and platform | All tiers use the same metric definitions and reporting tool | Platform adoption costs and data-sharing concerns |
| Supplier development programs | The OEM co-funds training or audits for sub-tiers | Investment without direct contractual return |
| Open-book costing and joint savings pools | Savings from sub-tier improvements are shared across tiers | Requires cost transparency and trust |
| Sustainability and compliance audits | Auditing sub-tiers with consequences for Tier 1 status | Audit coverage is resource-intensive |

The contract schedule governing performance incentives should include: the KPI list with definitions and version, data sources, calculation method, target and floor values, weights, gate conditions, exclusions, settlement timing, dispute process, data and audit rights, cure periods, and change-control rules.

### Governance

**Roles (RACI sketch)**

| Activity | Category Manager | Analytics | Supplier | Finance | Legal |
| --- | --- | --- | --- | --- | --- |
| Define KPI and target | A | R | C | C | C |
| Maintain metric definitions | C | A/R | I | I | I |
| Validate period data | C | R | R | I | I |
| Resolve disputes | A | R | R | C | C |
| Approve and settle incentives | C | R | I | A | C |

(R = Responsible, A = Accountable, C = Consulted, I = Informed.)

**Governance Practices**

- A **KPI council** approves new metrics, definition changes and target resets, with a notice period for suppliers.
- **Periodic calibration** (e.g., annual) revisits targets, weights and caps against market conditions and capability.
- **Audit trail:** retain inputs, definition versions, calculation outputs and approvals.
- **Fairness checks:** compare scores across suppliers for systematic bias (e.g., differing product complexity, region, order profile) and normalize where justified.
- **Data privacy and confidentiality:** restrict supplier-identifiable data by role and contract; legal review is advisable for cross-supplier benchmarking.

### Gaming, Perverse Incentives and Mitigations

Goodhart's law is the observation that a measure used as a target tends to lose its value as a measure. Incentives make this effect stronger.

| Gaming Behavior | Cause | Mitigation |
| --- | --- | --- |
| Re-promising dates to look on time | OTIF measured against the latest promise | Measure against the original confirmed date; track re-promise rate |
| Shipping partial or padded quantities | In-full tolerance too loose or too tight | Set explicit tolerance bands; monitor over/short patterns |
| Pre-shipping early to hit "on time" | One-sided lateness penalties | Penalize excessive earliness too (inventory cost) |
| Skipping inspections to lower reported defects | Defects self-reported by supplier | Independent or incoming inspection; audit sampling |
| Reclassifying defects or disputing everything | Penalties tied to defect counts | Clear defect taxonomy; dispute-rate tracking |
| Cherry-picking KPIs | Weights favor easily improved metrics | Balanced scorecard with gates |
| Cost-cutting that harms quality | Narrow cost-only gainshare | Quality and delivery gates on cost incentives |
| Short-term optimization | Quarterly payouts only | Include multi-period or rolling measures |

### Implementation Roadmap

1. **Define objectives and scope.** Identify critical categories, tiers and decisions the dashboards must support.
2. **Baseline.** Measure current performance using a draft KPI set, without financial consequences, to learn data quality and variability.
3. **Establish data foundation.** Supplier hierarchy, source integrations, data contracts and the semantic layer.
4. **Pilot dashboards and scorecards** with a small supplier group; gather feedback and refine definitions.
5. **Run a shadow period.** Calculate incentives but do not pay them; compare against intuition and dispute outcomes.
6. **Contract integration.** Embed KPI schedules, dispute processes and settlement rules into agreements.
7. **Scale and extend to sub-tiers,** adding flow-down requirements and supplier development.
8. **Operate and improve.** Run governance cadence, recalibrate and retire stale metrics.

### Tooling Landscape

| Layer | Examples (non-exhaustive; capabilities vary by version and license) |
| --- | --- |
| BI and visualization | Power BI, Tableau, Looker, Qlik, Apache Superset, Metabase, Grafana |
| Data platform | Cloud warehouses and lakehouses, dbt-style transformation, metrics layers |
| Supply chain planning and control towers | SAP IBP, Kinaxis, o9, Blue Yonder, e2open |
| Visibility and transportation | project44, FourKites, and similar network platforms |
| Supplier portals and SRM | SAP Ariba, Coupa, Jaggaer, Oracle SCM suites |
| Quality and compliance | Dedicated QMS and supplier audit platforms |

Tool selection should follow the decision and data requirements. The same KPI definition must be reproducible regardless of the visualization tool used.

### Common Pitfalls

- Tying money to a metric before the data quality is proven.
- Letting each dashboard define KPIs independently, creating "multiple versions of the truth."
- Measuring supplier performance without separating buyer-caused failures (late POs, forecast volatility, spec changes).
- Overloading dashboards with dozens of KPIs and no decision purpose.
- Setting targets that are unattainable given process capability, which demotivates rather than motivates.
- Ignoring sub-tier risk because Tier 1 scorecards look healthy.
- Changing definitions mid-period without notice or effective dates.
- Treating the incentive as the whole relationship and neglecting joint problem-solving.

**Key Points**

- Dashboards serve decisions, reports create accountability, and incentives shape behavior; all three depend on governed, auditable metrics.
- Multi-tier chains require supplier hierarchy master data, flow-down contracts and shared definitions to extend visibility and accountability beyond Tier 1.
- Normalized, weighted, gated scorecards translate heterogeneous KPIs into transparent incentive calculations.
- Incentive design must anticipate gaming, include dispute and change-control processes, and be calibrated regularly.
- Behavior of specific platforms, legal enforceability of contract clauses and typical incentive magnitudes vary by jurisdiction, industry and implementation; validate against your own context.

**Conclusion**

Effective performance management in tiered supply chains combines a trusted data foundation, role-appropriate dashboards, disciplined reporting and carefully engineered incentives. Governed metric definitions, symmetric and gated incentive structures, and contracts that cascade requirements to sub-tiers allow each tier to see how it is performing and understand what it earns or loses as a result.

**Related Topics**

- Supplier scorecard methodology and weighting techniques
- Multi-tier supply chain mapping and sub-tier visibility
- Supply chain control towers and event-driven alerting
- Service level agreements and contract schedule design
- Supply chain finance and dynamic discounting
- Gainshare, open-book costing and target-cost agreements
- Statistical process control for supplier quality
- Supplier development and collaborative improvement programs
- Scope 3 emissions data collection from suppliers
- Data contracts and master data management for supplier hierarchies