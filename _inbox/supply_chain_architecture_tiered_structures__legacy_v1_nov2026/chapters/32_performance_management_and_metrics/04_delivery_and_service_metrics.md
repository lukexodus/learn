## Delivery and Service Metrics


### Overview

Delivery and service metrics quantify how reliably, quickly, and accurately a supply chain node fulfills commitments to the node downstream of it. In a **tiered supply chain**, an OEM or brand owner sits at the top, Tier 1 suppliers deliver directly to it, Tier 2 suppliers feed Tier 1, Tier 3 suppliers feed Tier 2, and so on. Each tier-to-tier handoff is both a customer-supplier relationship and a measurement point. Delivery performance at deep tiers propagates upward and compounds, so the metric design has to cover individual interfaces and the end-to-end chain.

**Key Points**

- Delivery metrics measure timing, quantity, condition, and documentation of fulfilled orders.
- Service metrics measure responsiveness, accuracy, and issue resolution around those orders.
- Metrics are only comparable when definitions (date anchors, tolerance windows, aggregation level) are fixed and documented.
- In multi-tier structures, end-to-end performance is bounded by the weakest and most numerous interfaces.

### Taxonomy of Metrics

| Category | Representative Metrics | Primary Question Answered |
| --- | --- | --- |
| Timeliness | On-Time Delivery (OTD), On-Time Shipment, schedule adherence, mean tardiness | Did it arrive when promised or requested? |
| Completeness | Line fill rate, unit fill rate, order fill rate, backorder rate | Did the right quantity arrive? |
| Composite reliability | OTIF (DIFOT), Perfect Order Fulfillment | Was everything right at once? |
| Speed | Order fulfillment cycle time, supplier lead time, transit time, dock-to-stock time | How long does it take? |
| Predictability | Lead time variability, lead time adherence, ETA accuracy | How consistent is the timing? |
| Condition and accuracy | Damage claim rate, pick accuracy, ASN accuracy, invoice accuracy | Was it intact and correctly documented? |
| Responsiveness | Order acknowledgement time, RFQ response time, change-order response, expedite success rate | How quickly does the partner react? |
| Customer service | Complaint resolution time, first-contact resolution, return (RMA) cycle time, CSAT, NPS | How well are issues handled? |
| Leading indicators | Forecast commit accuracy, capacity utilization, ASN timeliness | What predicts future misses? |

The SCOR (Supply Chain Operations Reference) model groups supply chain performance into attributes such as Reliability, Responsiveness, Agility, Costs, and Asset Management Efficiency. Delivery and service metrics map mainly to Reliability (for example, Perfect Order Fulfillment) and Responsiveness (for example, Order Fulfillment Cycle Time).

### Core Delivery Metrics

#### On-Time Delivery (OTD)

OTD is the share of order lines (or shipments) delivered within an agreed time window:

$$OTD = \frac{N_{\text{on-time}}}{N_{\text{total}}} \times 100\%$$

A line is on time when $-E \le d \le +L$, where $d$ is delivery date minus the reference date in days, $E$ is the allowed early tolerance, and $L$ is the allowed late tolerance. Many programs penalize early deliveries as well as late ones because early arrivals cause inventory, space, and cash-flow issues.

#### In-Full and Fill Rate

Fill rate has several variants:

- **Unit fill rate**: $\frac{\sum \text{delivered units}}{\sum \text{ordered units}}$
- **Line fill rate**: lines delivered completely divided by lines ordered
- **Order fill rate**: orders with all lines complete divided by orders placed
- **Value fill rate**: delivered value divided by ordered value

A line is typically "in full" when $\ell \le \frac{q_{\text{delivered}}}{q_{\text{ordered}}} \le h$, for example $\ell = 0.98$ and $h = 1.02$, depending on contract tolerance.

Related metrics are **backorder rate** (backordered lines divided by total lines), **stockout rate**, and **backorder aging** (days a shortage stays open).

#### On-Time In-Full (OTIF / DIFOT)

OTIF counts a line or order as successful only if it is both on time and in full:

$$OTIF = \frac{N_{\text{on-time} \wedge \text{in-full}}}{N_{\text{total}}} \times 100\%$$

OTIF is always less than or equal to $\min(OTD, \text{In-Full})$, and is usually much lower than either. It is also very sensitive to aggregation level: order-level OTIF is stricter than line-level OTIF because one failed line fails the whole order.

#### Perfect Order Fulfillment

A perfect order meets every dimension at once. Under an independence assumption:

$$POF = OTD \times \text{InFull} \times \text{DamageFree} \times \text{DocAccurate}$$

**Example**: with OTD = 95%, In-Full = 97%, Damage-Free = 99%, and Documentation Accurate = 98%:

$$POF = 0.95 \times 0.97 \times 0.99 \times 0.98 \approx 0.894$$

Four components that each look healthy yield only about 89.4% perfect orders. If the components are correlated (for example, rushed shipments increase both lateness and damage), the true rate can differ from the product [Inference]. The most reliable approach is to evaluate each order against all criteria directly rather than multiplying aggregates.

```mermaid
flowchart TD
    A["Perfect Order Fulfillment"] --> B["On Time"]
    A --> C["In Full"]
    A --> D["Damage Free"]
    A --> E["Documentation Accurate"]
    B --> B1["Supplier ship timeliness"]
    B --> B2["Transit time variance"]
    B --> B3["Dock appointment compliance"]
    C --> C1["Line fill rate"]
    C --> C2["Unit fill rate"]
    C --> C3["Backorder rate"]
    D --> D1["Damage claim rate"]
    D --> D2["Packaging compliance"]
    E --> E1["ASN accuracy"]
    E --> E2["Invoice accuracy"]
    E --> E3["Label and compliance accuracy"]
```

#### Lead Time Metrics

- **Order fulfillment cycle time (OFCT)**: $OFCT = t_{\text{customer receipt}} - t_{\text{order placed}}$
- **Supplier lead time**: purchase order release to goods receipt
- **Transit time**: ship date to receipt date
- **Dock-to-stock time**: receipt at dock to availability in inventory
- **Lead time variability**: standard deviation $\sigma_L$, or coefficient of variation $CV_L = \frac{\sigma_L}{\bar{L}}$
- **Lead time adherence**: share of lines where actual lead time is at most the quoted lead time
- **Percentile lead times** (P50, P90, P95): used for planning because averages hide long tails

#### Tardiness Measures

Average OTD hides how late late deliveries are. Tardiness for line $i$ is $T_i = \max(0, d_i)$. Report both mean tardiness over all lines and mean tardiness over late lines only.

### Core Service Metrics

**Order and transactional service**

- **Order entry accuracy**: orders captured without error divided by orders captured
- **Order acknowledgement time**: PO receipt to confirmed acknowledgement
- **Quote or RFQ response time**
- **Change responsiveness**: time to accept, reject, or counter a schedule or quantity change
- **Expedite success rate**: expedites that achieved the accelerated date divided by expedites requested

**Post-delivery service**

- **Return (RMA) cycle time**: return authorization to credit or replacement
- **Return rate**: returned units divided by delivered units
- **Claims rate**: shortage, damage, or quality claims per 1,000 lines
- **Complaint resolution time** and **first-contact resolution rate**
- **Customer satisfaction metrics**: CSAT, Net Promoter Score (NPS), Customer Effort Score (CES)

**Aftermarket and service parts**

- **Service parts availability**: demand lines filled from stock at first request
- **First-time-fix rate**: service events resolved on the first visit (relevant when parts availability drives field service)

**Leading indicators**

- **Forecast commit accuracy**: supplier commitments versus actual output
- **Weighted MAPE (WMAPE)** for forecast quality: $WMAPE = \frac{\sum_t \lvert A_t - F_t \rvert}{\sum_t A_t}$
- **ASN timeliness**: advance ship notices sent before the carrier departs

### Measurement Rules

Most disputes about delivery metrics come from definitions rather than performance. Define each of the following explicitly.

| Decision | Options | Impact |
| --- | --- | --- |
| Reference date | Original requested date, confirmed (promised) date, latest rescheduled date | Measuring against the latest date hides chronic lateness |
| Event date | Ship date, carrier delivery date, goods receipt posting date | Receipt posting often lags physical arrival |
| Tolerance window | Days early and days late allowed | Wider windows inflate OTD |
| Aggregation level | Line, shipment, order | Order-level is stricter |
| Weighting | Equal, by value, by units, by part criticality | Equal weighting lets low-value lines mask critical misses |
| Exclusions | Customer-initiated changes inside frozen horizon, force majeure, customer-caused delays | Must be agreed and audited |
| Partial shipments | Count first receipt, count final receipt, count each | Changes both OTD and in-full |
| Time zone and calendar | Local vs UTC, working days vs calendar days | Affects boundary cases |

Report both **OTD to request** and **OTD to commit**. The gap between them reveals whether a supplier consistently promises dates later than needed.

A weighted variant:

$$OTD_w = \frac{\sum_i w_i x_i}{\sum_i w_i}, \quad x_i \in \{0,1\}$$

where $w_i$ may be line value, units, or a criticality score.

### Metrics in Tiered Structures

#### Compounding Reliability

If each tier $i$ delivers on time with probability $p_i$, and delays at one tier are independent and are not absorbed by buffers, the end-to-end on-time probability is approximately:

$$OTD_{\text{e2e}} \approx \prod_{i=1}^{n} p_i$$

**Example**: Tier 3 = 96%, Tier 2 = 94%, Tier 1 = 97%, OEM = 98%:

$$0.96 \times 0.94 \times 0.97 \times 0.98 \approx 0.858$$

Interface performance in the 94 to 98% range yields about 85.8% end-to-end. Safety stock, schedule slack, and expediting break the independence and no-buffer assumptions, so actual end-to-end performance usually differs from this product. Treat it as a planning approximation rather than a measured value.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 290" width="640" height="290" role="img" aria-labelledby="tt dd">
<title id="tt">Cumulative On-Time Delivery Across Tiers (svg_diagram)</title>
<desc id="dd">Horizontal bars showing cumulative on-time delivery shrinking from 96.0 percent at Tier 3 to 85.8 percent after the OEM stage.</desc>
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Cumulative On-Time Delivery Across Tiers (svg_diagram)</text>
<line x1="150" y1="40" x2="150" y2="245" stroke="currentColor" stroke-width="1" />
<line x1="550" y1="40" x2="550" y2="245" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<text x="550" y="256" text-anchor="middle" font-size="11" fill="currentColor">100%</text>
<text x="150" y="256" text-anchor="middle" font-size="11" fill="currentColor">0%</text>

<text x="140" y="80" text-anchor="end" font-size="12" fill="currentColor">Tier 3 (p = 96%)</text>

<rect x="150" y="60" width="384" height="30" fill="`#4C78A8`" />

<text x="526" y="80" text-anchor="end" font-size="12" fill="`#FFFFFF`">96.0%</text>

<text x="140" y="130" text-anchor="end" font-size="12" fill="currentColor">+ Tier 2 (p = 94%)</text>

<rect x="150" y="110" width="361" height="30" fill="`#4C78A8`" />

<text x="503" y="130" text-anchor="end" font-size="12" fill="`#FFFFFF`">90.2%</text>

<text x="140" y="180" text-anchor="end" font-size="12" fill="currentColor">+ Tier 1 (p = 97%)</text>

<rect x="150" y="160" width="350" height="30" fill="`#4C78A8`" />

<text x="492" y="180" text-anchor="end" font-size="12" fill="`#FFFFFF`">87.5%</text>

<text x="140" y="230" text-anchor="end" font-size="12" fill="currentColor">+ OEM (p = 98%)</text>

<rect x="150" y="210" width="343" height="30" fill="`#E45756`" />

<text x="485" y="230" text-anchor="end" font-size="12" fill="`#FFFFFF`">85.8%</text>

<text x="320" y="280" text-anchor="middle" font-size="11" fill="currentColor">Cumulative value = product of per-tier OTD (independence assumption)</text>

</svg>

#### Cumulative Lead Time

For a serial chain without inventory buffers, cumulative lead time is the sum of tier lead times:

$$LT_{\text{cum}} = \sum_{i=1}^{n} LT_i$$

**Example**: Tier 3 raw material 21 days, Tier 2 components 14 days, Tier 1 module 7 days, OEM assembly 3 days, outbound delivery 2 days gives $LT_{\text{cum}} = 47$ days. If finished modules are held in stock at the **decoupling point** (the inventory buffer that separates forecast-driven from order-driven activity) at Tier 1, the customer-visible lead time falls to $3 + 2 = 5$ days. Decoupling-point placement is therefore a major lever on service metrics.

#### Multi-Tier Visibility and Attribution

OEMs often have direct measurement only at the Tier 1 interface. Common mechanisms to extend visibility:

- **Metric flow-down clauses**: contractual requirements for Tier 1 to measure and report the same metrics for its own suppliers
- **Shared data platforms**: EDI and API feeds, or multi-tier visibility and control tower tools
- **Delay attribution codes**: a standard root-cause taxonomy (for example, own production, upstream supplier, carrier, customs, customer change) applied to every miss

**Example**: of 100 late OEM deliveries in a period, attribution might show 40 from Tier 1's own operations, 30 from Tier 2, 10 from Tier 3, 15 from logistics, and 5 from OEM-internal causes. A Pareto view of this attribution prioritizes where to invest improvement effort. It also shows that 40% of lateness originates beyond the direct supplier, which Tier 1-only scorecards cannot reveal.

#### Demand Signal Amplification

Order variability often increases moving upstream, known as the bullwhip effect, measured as:

$$BWE = \frac{\text{Var}(\text{orders placed})}{\text{Var}(\text{demand observed})}$$

Values above 1 indicate amplification. Upstream tiers then face erratic schedules, which degrades their fill rate and OTD, so service metrics at deep tiers partly reflect upstream demand behavior as well as supplier capability.

### Statistical Foundations

#### Cycle Service Level vs Fill Rate

These are frequently confused:

- **Cycle service level (CSL)**: probability of no stockout during a replenishment cycle, $CSL = \Phi(z)$
- **Fill rate**: fraction of demand satisfied from stock

For normally distributed lead-time demand with standard deviation $\sigma_{DL}$ and order quantity $Q$, expected shortage per cycle and fill rate are:

$$ESC = \sigma_{DL} \cdot G(z), \qquad FR = 1 - \frac{ESC}{Q}$$

where $G(z) = \varphi(z) - z\,[1 - \Phi(z)]$ is the standard normal loss function.

**Example**: $Q = 500$, $\sigma_{DL} = 80$, $z = 1.28$. Then $CSL = \Phi(1.28) \approx 0.90$ and $G(1.28) \approx 0.0475$, so $ESC \approx 80 \times 0.0475 = 3.8$ units and $FR \approx 1 - 3.8/500 \approx 0.992$. A 90% cycle service level corresponds to about 99.2% fill rate here. The two metrics can differ sharply, so contracts must state which one applies.

#### Safety Stock with Demand and Lead Time Variability

$$SS = z \sqrt{\bar{L}\,\sigma_D^2 + \bar{D}^2\,\sigma_L^2}$$

where $\bar{L}$ is mean lead time, $\sigma_L$ its standard deviation, $\bar{D}$ mean demand per period, and $\sigma_D$ its standard deviation. Reducing supplier lead time variability $\sigma_L$ directly reduces required safety stock, which is why lead time predictability is a service metric with a direct cost impact.

#### Control Charts for OTD

A p-chart monitors the proportion of on-time lines per period with sample size $n$:

$$UCL, LCL = \bar{p} \pm 3\sqrt{\frac{\bar{p}(1-\bar{p})}{n}}$$

**Example**: $\bar{p} = 0.92$, $n = 200$ lines per week gives $\sqrt{0.92 \times 0.08 / 200} \approx 0.0192$, so the limits are about 97.8% (upper) and 86.2% (lower). A weekly OTD of 88% is within normal variation, while 85% signals a special cause worth investigating. This prevents reacting to noise.

### Worked Example

#### Dataset

Eight order lines with a requested date, actual delivery date, and quantities. The business rules are: on time means 0 to 2 days early and no days late; in full means 98% to 102% of ordered quantity.

| PO Line | Ordered | Delivered | Requested | Actual | Days vs Request |
| --- | --- | --- | --- | --- | --- |
| A1-1 | 100 | 100 | 2026-11-03 | 2026-11-03 | 0 |
| A1-2 | 50 | 50 | 2026-11-03 | 2026-11-02 | -1 |
| A2-1 | 200 | 180 | 2026-11-04 | 2026-11-04 | 0 |
| A3-1 | 80 | 80 | 2026-11-05 | 2026-11-07 | +2 |
| A4-1 | 60 | 60 | 2026-11-05 | 2026-11-02 | -3 |
| A5-1 | 120 | 120 | 2026-11-06 | 2026-11-06 | 0 |
| A6-1 | 40 | 40 | 2026-11-06 | 2026-11-09 | +3 |
| A7-1 | 90 | 90 | 2026-11-07 | 2026-11-07 | 0 |

#### Calculation in Python

```python
import pandas as pd

lines = pd.DataFrame(
    {
        "po_line": ["A1-1", "A1-2", "A2-1", "A3-1", "A4-1", "A5-1", "A6-1", "A7-1"],
        "ordered_qty": [100, 50, 200, 80, 60, 120, 40, 90],
        "delivered_qty": [100, 50, 180, 80, 60, 120, 40, 90],
        "requested_date": pd.to_datetime(
            ["2026-11-03", "2026-11-03", "2026-11-04", "2026-11-05",
             "2026-11-05", "2026-11-06", "2026-11-06", "2026-11-07"]
        ),
        "actual_date": pd.to_datetime(
            ["2026-11-03", "2026-11-02", "2026-11-04", "2026-11-07",
             "2026-11-02", "2026-11-06", "2026-11-09", "2026-11-07"]
        ),
    }
)

EARLY_TOL_DAYS = 2          # maximum days early
LATE_TOL_DAYS = 0           # maximum days late
QTY_LOW, QTY_HIGH = 0.98, 1.02

lines["po"] = lines["po_line"].str.split("-").str[0]
lines["days_vs_request"] = (lines["actual_date"] - lines["requested_date"]).dt.days
lines["on_time"] = lines["days_vs_request"].between(-EARLY_TOL_DAYS, LATE_TOL_DAYS)
lines["qty_ratio"] = lines["delivered_qty"] / lines["ordered_qty"]
lines["in_full"] = lines["qty_ratio"].between(QTY_LOW, QTY_HIGH)
lines["otif"] = lines["on_time"] & lines["in_full"]
lines["tardiness"] = lines["days_vs_request"].clip(lower=0)

order_otif = lines.groupby("po")["otif"].all().mean()

print(f"OTD (line):                  {lines['on_time'].mean():.1%}")
print(f"In-full (line):              {lines['in_full'].mean():.1%}")
print(f"OTIF (line):                 {lines['otif'].mean():.1%}")
print(f"OTIF (order):                {order_otif:.1%}")
print(f"Unit fill rate:              {lines['delivered_qty'].sum() / lines['ordered_qty'].sum():.1%}")
print(f"Mean tardiness (all lines):  {lines['tardiness'].mean():.3f} days")
print(f"Mean tardiness (late lines): {lines.loc[lines['tardiness'] > 0, 'tardiness'].mean():.1f} days")
```

**Output**

```text
OTD (line):                  62.5%
In-full (line):              87.5%
OTIF (line):                 50.0%
OTIF (order):                42.9%
Unit fill rate:              97.3%
Mean tardiness (all lines):  0.625 days
Mean tardiness (late lines): 2.5 days
```

**Interpretation**

- Unit fill rate (97.3%) looks strong, yet only half of lines are OTIF, because a small quantity shortfall on one line and several timing misses are hidden by unit-weighted averaging.
- Line A4-1 fails on timing even though it arrived early, so the early tolerance matters.
- Order-level OTIF (3 of 7 orders) is lower than line-level because order A3, order A4, order A6, and order A2 each fail at least one criterion, while order A1 passes with both lines.

#### Calculation in SQL

```sql
-- Behavior may vary by SQL dialect; date subtraction shown is PostgreSQL-style.
-- Assumes one receipt row per PO line; aggregate partial receipts first if needed.
WITH line_eval AS (
  SELECT
    s.supplier_id,
    s.tier,
    l.po_id,
    l.po_line_no,
    (r.receipt_date - l.requested_date)      AS days_vs_request,
    r.received_qty::numeric / l.ordered_qty  AS qty_ratio
  FROM po_lines  l
  JOIN suppliers s ON s.supplier_id = l.supplier_id
  JOIN receipts  r ON r.po_id = l.po_id AND r.po_line_no = l.po_line_no
)
SELECT
  supplier_id,
  tier,
  COUNT(*) AS lines,
  AVG(CASE WHEN days_vs_request BETWEEN -2 AND 0 THEN 1.0 ELSE 0 END) AS otd,
  AVG(CASE WHEN qty_ratio BETWEEN 0.98 AND 1.02 THEN 1.0 ELSE 0 END)  AS in_full,
  AVG(CASE WHEN days_vs_request BETWEEN -2 AND 0
            AND qty_ratio BETWEEN 0.98 AND 1.02 THEN 1.0 ELSE 0 END)  AS otif
FROM line_eval
GROUP BY supplier_id, tier
ORDER BY otif ASC;
```

### Data Sources and Pipeline

Reliable metrics depend on timestamped events captured at each handoff.

```mermaid
flowchart LR
    PO["Purchase order and schedule lines"] --> ACK["Order acknowledgement with confirmed date"]
    ACK --> ASN["Advance ship notice"]
    ASN --> TRK["Carrier status events"]
    TRK --> GR["Goods receipt posting"]
    PO --> CALC["Metric calculation layer"]
    ACK --> CALC
    ASN --> CALC
    TRK --> CALC
    GR --> CALC
    CALC --> SC["Scorecards and alerts"]
    SC --> CAR["Corrective action requests"]
    CAR --> PO
```

Common message standards (names vary by trading partner and region):

| Event | EDI X12 | EDIFACT |
| --- | --- | --- |
| Purchase order | 850 | ORDERS |
| Order acknowledgement | 855 | ORDRSP |
| Order change | 860 | ORDCHG |
| Advance ship notice | 856 | DESADV |
| Shipment status | 214 | IFTSTA |
| Receiving advice | (varies) | RECADV |

Many organizations now supplement or replace EDI with REST APIs, carrier tracking APIs, and IoT or telematics feeds for ETA prediction.

**Data quality controls**

- Reconcile receipt timestamps with physical dock events rather than only posting dates
- Validate that every PO line has a requested date and confirmed date at order creation
- Lock metric definitions in a data dictionary with versioning
- Audit exclusion codes to prevent misuse

### Scorecards, Targets, and Governance

#### Weighted Supplier Scorecard

A composite score combines normalized metric scores $s_i$ with weights $w_i$:

$$Score = \sum_i w_i s_i, \qquad \sum_i w_i = 1$$

**Example**

| Metric | Weight | Normalized Score | Contribution |
| --- | --- | --- | --- |
| OTIF | 0.40 | 0.88 | 0.352 |
| Lead time adherence | 0.20 | 0.95 | 0.190 |
| Order acknowledgement time | 0.15 | 0.90 | 0.135 |
| ASN accuracy | 0.10 | 0.97 | 0.097 |
| Claims performance | 0.15 | 1.00 | 0.150 |
| **Total** | 1.00 |  | **0.924** |

The composite is 92.4%. Composite scores can mask a severe weakness in one metric, so pair them with minimum thresholds on critical metrics (for example, a floor on OTIF regardless of total score).

#### Targets and Segmentation

Targets should reflect part criticality and supply risk rather than being uniform:

- **Critical or single-source parts**: tightest targets, shortest tolerance windows
- **High-volume, multi-source parts**: standard targets
- **Low-value C-class items**: relaxed targets or simplified measurement

Typical corporate targets for key suppliers in high-reliability industries are often in the mid-to-high 90s percent for OTD, but acceptable levels depend on industry, contract, and buffer strategy [Inference].

Many retailers and OEMs also run compliance programs that charge penalties when OTIF falls below a threshold. Terms differ by customer and change over time, so check current agreements.

#### RAG Status Example

| Status | OTIF Range (illustrative) | Action |
| --- | --- | --- |
| Green | At or above target | Maintain |
| Amber | Within a defined band below target | Supplier improvement plan |
| Red | Below the lower band | Escalation, corrective action request, possible sourcing review |

#### Improvement Loop

1. Detect: control charts and alerts flag special-cause deviations
2. Attribute: delay attribution codes identify the originating tier or cause
3. Analyze: Pareto analysis ranks causes; root-cause methods (for example, 8D or 5-Why) investigate the top items
4. Correct: corrective and preventive actions are assigned, dated, and tracked
5. Verify: post-action metrics are compared against the control limits

### Common Pitfalls

- **Moving-goalpost reference dates**: measuring against the latest rescheduled date inflates OTD
- **Averaging away severity**: reporting OTD alone hides how late late lines are; add tardiness metrics
- **Unit-weighted blind spots**: high-volume lines can dominate unit fill rate while many small lines fail
- **Mixing aggregation levels**: comparing one partner's line-level OTIF to another's order-level OTIF
- **Gaming**: splitting shipments, padding promised dates, or posting receipts early to hit windows
- **Ignoring early deliveries**: penalizing only lateness encourages shipping early
- **Simpson's paradox**: improvements in every segment can coexist with a worse overall rate if the mix shifts, so segment before concluding
- **Lagging-only dashboards**: without leading indicators (ASN timeliness, commit accuracy, capacity load), problems are discovered after the customer is affected
- **Tier 1-only visibility**: deep-tier causes of lateness go unattributed

### Emerging Practices

- **Predictive ETA and risk scoring**: models combining carrier telemetry, weather, port congestion, and historical lead times to forecast delivery misses before they occur (accuracy depends heavily on data quality and model validation) [Unverified for any specific vendor claim]
- **Control towers**: centralized visibility layers that merge order, inventory, and transport events across tiers
- **Event-based metrics**: calculating metrics from streaming status events instead of periodic batch reports
- **Collaborative commit processes**: suppliers confirm capacity and dates at the schedule-line level, improving commit reliability
- **Multi-tier mapping**: structured mapping of sub-tier suppliers to attribute disruptions to the correct node

**Conclusion**

Delivery and service metrics turn fulfillment performance into measurable, comparable, and improvable quantities. Well-run programs fix their definitions (reference date, tolerance window, aggregation level, weighting, exclusions), measure both timing and quantity together, add predictability and responsiveness measures, and apply statistical monitoring to separate noise from real change. In tiered structures, reliability compounds across interfaces and lead times accumulate along the chain, so measurement must extend beyond the direct supplier and attribute misses to their true origin.

**Related Topics**

- Supplier scorecards and tiered performance reviews
- Service level agreements and penalty structures
- Inventory buffer and decoupling point strategy
- Multi-tier supply chain visibility and mapping
- Supply chain risk and resilience metrics
- Quality metrics (PPM, defect rates, cost of poor quality)
- Cost and asset efficiency metrics (inventory turns, cash-to-cash cycle)
- Demand forecasting accuracy and bullwhip mitigation
- Transportation and logistics performance metrics
- Root-cause analysis and corrective action methods