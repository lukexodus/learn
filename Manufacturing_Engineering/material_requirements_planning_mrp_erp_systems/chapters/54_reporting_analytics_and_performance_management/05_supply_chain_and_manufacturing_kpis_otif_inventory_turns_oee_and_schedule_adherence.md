## Supply Chain and Manufacturing KPIs: OTIF, Inventory Turns, OEE, and Schedule Adherence


### Overview

Key Performance Indicators (KPIs) translate operational reality into numbers that can be monitored, compared, and acted on. Four KPIs sit at the center of supply chain and manufacturing performance management because together they cover the four questions every manufacturer must answer:

| KPI | Core Question | Perspective |
| --- | --- | --- |
| **OTIF** (On-Time In-Full) | Do we deliver what was promised, when it was promised? | Service / reliability to customers (outbound) or from suppliers (inbound) |
| **Inventory Turns** | How efficiently do we convert inventory investment into sales? | Working capital and flow efficiency |
| **OEE** (Overall Equipment Effectiveness) | How much of our scheduled equipment time produces good product at full speed? | Asset productivity |
| **Schedule Adherence** | Do we execute the plan we committed to? | Execution discipline and plan credibility |

These metrics are interdependent. Poor schedule adherence disrupts material flow and causes late or short shipments (OTIF falls). Low OEE reduces capacity, forcing expediting, overtime, and buffer inventory (turns fall). Buffer inventory raised to protect OTIF lowers turns and ties up cash. Optimizing any one KPI in isolation frequently degrades another, so they must be governed as a **balanced set** with clearly documented definitions.

In an ERP and MRP context, these KPIs are computed from data the ERP already holds (sales orders, deliveries, goods receipts, production orders, confirmations, inventory valuation, planning results), often combined with shop-floor data from MES and machine sensors. Definitions, calculation grain, snapshotting, and exclusion rules determine whether the numbers are trustworthy.

**Key Points**

- A KPI is only as good as its **definition**: the formula, the grain (line, order, day), the time window and tolerance rules, the exclusions, the data sources, and the owner must all be explicit.
- The same KPI name can mean different things: "OTIF" varies by measurement point (request date vs. promised date), tolerance window, and unit of measure; "inventory turns" varies by numerator (COGS vs. sales) and denominator (average vs. ending inventory); "OEE" varies by how planned downtime is treated; "schedule adherence" varies by what counts as "on schedule." Always document, and never compare numbers built on different definitions.
- Aggregation must be done correctly: ratios are recomputed from additive numerators and denominators rather than averaged.
- Benchmarks and targets quoted in this material are illustrative (for example, OEE of 85% is often cited as "world class" for discrete manufacturing, but appropriate targets depend on industry, process type, and product mix) and must be validated locally.
- KPIs drive behavior. Poorly designed measures invite gaming (for example, shipping partial orders to hit a date, running unneeded product to raise OEE, or padding lead times to look punctual), so pair KPIs with balancing measures and audits.

---

### KPI Framework and Relationships

```mermaid
flowchart TD
    FA[Forecast Accuracy<br/>and Plan Quality] --> SA[Schedule Adherence]
    LTV[Supplier OTIF and<br/>Lead-time Variability] --> MAT[Material Availability]
    MAT --> SA
    OEE[OEE<br/>Availability x Performance x Quality] --> CAP[Effective Capacity]
    CAP --> SA
    SA --> OTIF[Customer OTIF]
    MAT --> OTIF
    OEE --> COST[Unit Cost and<br/>Overtime / Expedite Cost]
    SA --> INV[Inventory Levels<br/>WIP and Buffers]
    OTIF -. pressure to add buffer .-> INV
    INV --> TURNS[Inventory Turns]
    TURNS --> WC[Working Capital and<br/>Cash Conversion Cycle]
    OTIF --> REV[Revenue Retention<br/>and Customer Satisfaction]
    COST --> MARGIN[Margin]
    TURNS --> MARGIN
```

The diagram highlights the interlock: material availability and schedule adherence are common drivers of OTIF, while the inventory buffers that protect OTIF depress turns unless upstream reliability (supplier OTIF, OEE, schedule adherence) improves.

---

### Part 1: OTIF (On-Time In-Full)

#### Definition and Variants

OTIF measures the proportion of orders (or order lines) delivered **on time** and **in full**. A delivery must satisfy *both* conditions to count as a success; failing either fails the whole measure. It is used in two directions:

| Direction | Also Called | Measures |
| --- | --- | --- |
| Outbound (customer OTIF) | Delivery performance to customer, perfect order component | Reliability of the company's deliveries to its customers |
| Inbound (supplier OTIF) | Supplier delivery performance | Reliability of suppliers' deliveries against purchase orders |

Basic formula:

$$\text{OTIF} = \frac{N_{\text{on-time and in-full}}}{N_{\text{due}}} \times 100\%$$

where $N_{\text{due}}$ is the count of order lines (or orders) that were due in the measurement period and $N_{\text{on-time and in-full}}$ is the count meeting both criteria.

Component metrics are usually reported alongside:

$$\text{On-Time \%} = \frac{N_{\text{on-time}}}{N_{\text{due}}}, \qquad \text{In-Full \%} = \frac{N_{\text{in-full}}}{N_{\text{due}}}$$

Because a line must satisfy both, OTIF is always at most the smaller of the two components:

$$\text{OTIF} \le \min(\text{On-Time \%},\ \text{In-Full \%})$$

If the two failure modes were statistically independent, a rough estimate would be $\text{OTIF} \approx \text{On-Time \%} \times \text{In-Full \%}$. [Inference] In practice they are correlated (late deliveries are often partial), so the product is only a rough guide and the actual value is measured directly.

#### Design Decisions That Change the Number

| Decision | Options | Impact |
| --- | --- | --- |
| Unit of measurement | Order header, order line, or schedule line | Header-level is harsher (one failing line fails the order); line-level is more granular and common |
| Reference date | Customer requested date, originally confirmed date, or latest confirmed (re-promised) date | Measuring against the *requested* date exposes lead-time gaps; against the *latest confirmation* hides re-promising |
| On-time window | Exact day, or tolerance such as 0 days early to 0 days late, or early up to N days and late up to M days | Wider windows raise the score; retailers often specify strict windows (for example, a delivery slot) |
| Early deliveries | Counted as on time, counted as failures, or allowed within a window | Early shipments can cause storage and cost problems for customers and are penalized in some contracts |
| In-full tolerance | 100% exact, or a quantity tolerance band (for example, 98% to 102%) | Over-delivery treatment also matters (some customers reject it) |
| Delivery date basis | Ship date, goods issue date, arrival/proof-of-delivery date | Arrival-based measures include transit performance; ship-based measures isolate the plant/warehouse |
| Partial deliveries | Whether backorders fulfilled later count as "in full" | Usually a partial delivery counts as not in full for the original due date |
| Exclusions | Customer-caused delays, force majeure, cancelled or changed lines, samples, returns | Must be documented; excessive exclusions inflate scores |
| Aggregation weighting | By line count, by order value, by quantity, or by customer importance | Line-count OTIF can hide poor performance on high-value orders |

**Example line-level classification logic (illustrative)**

```sql
-- Illustrative: table and column names differ by ERP/warehouse.
SELECT  d.delivery_line_key,
        d.customer_key,
        d.material_key,
        d.requested_date,
        d.confirmed_date,
        d.actual_delivery_date,
        d.ordered_qty,
        d.delivered_qty,
        CASE WHEN d.actual_delivery_date BETWEEN d.requested_date - 1 AND d.requested_date + 0
             THEN 1 ELSE 0 END                                                AS on_time_flag,
        CASE WHEN d.delivered_qty >= d.ordered_qty * 0.98
              AND d.delivered_qty <= d.ordered_qty * 1.02
             THEN 1 ELSE 0 END                                                AS in_full_flag
FROM    fact_delivery_line d
WHERE   d.requested_date BETWEEN :period_start AND :period_end
  AND   d.cancelled_flag = 0
  AND   d.exclusion_reason IS NULL;
```

```sql
-- Correct aggregation: recompute from additive components, never average line percentages.
SELECT  calendar_month,
        customer_group,
        SUM(CASE WHEN on_time_flag = 1 AND in_full_flag = 1 THEN 1 ELSE 0 END) * 1.0
          / NULLIF(COUNT(*), 0)                               AS otif_pct,
        SUM(on_time_flag) * 1.0 / NULLIF(COUNT(*), 0)         AS on_time_pct,
        SUM(in_full_flag) * 1.0 / NULLIF(COUNT(*), 0)         AS in_full_pct,
        COUNT(*)                                              AS lines_due
FROM    mart.v_delivery_line_classified
GROUP BY calendar_month, customer_group;
```

#### OTIF Variants and Related Measures

| Measure | Definition | Use |
| --- | --- | --- |
| Perfect Order Rate | Share of orders that are on time, in full, damage-free, and with correct documentation/invoice | Broader end-to-end customer experience metric; roughly the product of component rates if independent |
| Fill Rate | Quantity shipped divided by quantity ordered | Volume-based service level; ignores timing |
| Line Fill Rate | Share of lines shipped complete | Completeness at line level |
| Order Fill Rate | Share of orders shipped complete | Stricter than line fill rate |
| On-Time Delivery (OTD) | On-time only, regardless of quantity | Timing reliability alone |
| Supplier OTIF | On-time in-full receipts against purchase order schedule lines | Supplier scorecards; input to safety stock and lead-time settings |
| Backorder rate / aging | Unfilled quantity and how long it has been open | Diagnostic and prioritization |
| Cycle-time / lead-time attainment | Actual vs. quoted order-to-delivery time | Promise-date credibility |
| Days late (average, distribution) | Magnitude of lateness | Severity beyond a binary flag |

The **Perfect Order Rate** for independent stages is approximated by:

$$\text{POR} \approx \prod_{k=1}^{m} p_k$$

where $p_k$ is the success rate of each stage (on time, in full, damage-free, correct documentation, and so on). Because successive failures compound, a chain of individually high rates can still yield a much lower perfect-order figure. For example, four stages at 95% each give roughly $0.95^4 \approx 81\%$.

#### Root-Cause Analysis for OTIF Misses

Classification of misses drives improvement more than the headline percentage.

| Root Cause Category | Typical Sub-causes | ERP/MRP Data Signals |
| --- | --- | --- |
| Material shortage | Late supplier delivery, quality rejection, planning parameter error (lead time, safety stock), forecast underestimate | Shortage lists, purchase order confirmations vs. actual receipts, MRP exception messages |
| Capacity/production | Machine downtime, yield loss, changeover overrun, labor shortage | OEE loss categories, order confirmations, schedule adherence |
| Planning / scheduling | Unrealistic promise dates, missed rescheduling, late order release | ATP/CTP checks, order release dates vs. required dates |
| Warehouse / logistics | Pick/pack errors, carrier delays, dock scheduling, damage | Warehouse task timestamps, carrier events |
| Order management | Data entry errors, credit holds, late confirmation | Order change logs, block reasons |
| Customer-driven | Date changes, site closed, refused delivery | Change history, delivery attempts |
| Data/process | Incorrect master data (lead time, packaging quantity), system defects | Master data audits |

A **Pareto analysis** of miss reasons focuses effort on the vital few. For categories sorted in descending order of misses $c_1 \ge c_2 \ge \dots \ge c_n$:

$$\text{Cum}_k = \frac{\sum_{i=1}^{k} c_i}{\sum_{i=1}^{n} c_i}$$

**Illustrative Pareto (hypothetical data)**

| Root Cause | OTIF-failed Lines | Share | Cumulative |
| --- | --- | --- | --- |
| Material shortage (supplier late) | 420 | 35% | 35% |
| Production delay (downtime, yield) | 300 | 25% | 60% |
| Inaccurate promise date | 180 | 15% | 75% |
| Warehouse/logistics | 150 | 12.5% | 87.5% |
| Customer-driven changes | 90 | 7.5% | 95% |
| Other | 60 | 5% | 100% |

#### Improving OTIF

- Make promise dates credible: use capable-to-promise logic that considers finite capacity and material, and avoid promising from optimistic standard lead times.
- Reduce supplier variability: supplier scorecards, collaborative forecasting, vendor-managed inventory where justified.
- Improve planning parameters: replace static planned delivery times with observed lead-time statistics; recalibrate safety stock using demand and lead-time variability.
- Strengthen schedule adherence and OEE (see below), because production reliability feeds delivery reliability.
- Improve order management discipline: confirm quickly, control changes, and communicate proactively when dates slip.
- Use buffer inventory *selectively* (for high-service or high-variability items) rather than broadly, to protect turns.

Safety stock under lead-time and demand variability (normal approximation) links OTIF targets to inventory investment:

$$SS = z\,\sqrt{L\,\sigma_d^{2} + d^{2}\,\sigma_L^{2}}$$

where $z$ is the service-level factor for the target cycle service level, $L$ is mean lead time, $d$ mean demand per period, $\sigma_d$ demand standard deviation per period, and $\sigma_L$ lead-time standard deviation. This textbook approximation assumes independence and near-normal distributions; intermittent or lumpy demand needs different methods. The formula shows why reducing lead-time variability ($\sigma_L$) directly reduces the inventory needed to sustain a given OTIF.

---

### Part 2: Inventory Turns

#### Definition and Variants

Inventory turnover measures how many times inventory is sold (or consumed) and replaced over a period. Higher turns generally indicate leaner inventory relative to throughput, lower carrying cost, and lower obsolescence risk, but extremely high turns can signal stockout risk and poor service.

Standard formula (cost-based):

$$\text{Inventory Turns} = \frac{\text{Cost of Goods Sold (annualized)}}{\text{Average Inventory Value}}$$

Related measures:

$$\text{Days of Inventory on Hand (DIO)} = \frac{365}{\text{Inventory Turns}} = \frac{\text{Average Inventory Value}}{\text{COGS}} \times 365$$



$$\text{Weeks of Supply (forward-looking)} = \frac{\text{Current Inventory Quantity or Value}}{\text{Average Forecast Weekly Demand}}$$

For a period shorter than a year, annualize the numerator:

$$\text{Turns}_{annualized} = \frac{\text{COGS}_{period}}{\text{Avg. Inventory}} \times \frac{365}{\text{days in period}}$$

**Average inventory** should reflect the period's pattern. Simple two-point averages (beginning and ending) can mislead for seasonal businesses; a multi-point (for example, monthly or daily) average is more representative:

$$\overline{I} = \frac{1}{n}\sum_{t=1}^{n} I_t$$

#### Definition Decisions That Change the Number

| Decision | Options | Impact |
| --- | --- | --- |
| Numerator | COGS (preferred for consistency with inventory valued at cost), sales revenue (mixes margin into the ratio), or units consumed | Using revenue overstates turns relative to cost-based measures |
| Denominator | Average, ending, or peak inventory; monthly vs. daily averaging | Ending inventory can distort seasonal businesses |
| Inventory scope | Raw materials, WIP, finished goods, spare parts, consignment, in-transit | Consolidated turns hide differences among categories; measure each separately as well |
| Valuation basis | Standard cost, moving average price, FIFO | Valuation method affects both numerator and denominator; changes in standards cause discontinuities |
| Inclusion of obsolete/excess stock | Included at book value, or net of reserves | Reserves change apparent turns |
| Time basis | Trailing 12 months, quarterly annualized, fiscal year | Trailing windows smooth noise; annualizing short periods amplifies volatility |
| Segmentation | By plant, product family, ABC class, supplier | Aggregate turns can mask a small set of slow movers |

#### Turns by Inventory Category

| Category | Purpose of Measurement | Typical Drivers |
| --- | --- | --- |
| Raw materials and components | Purchasing and supplier performance, lot-size policies | Lead times, minimum order quantities, supplier reliability, safety stock |
| Work in Process (WIP) | Flow efficiency and lead-time reduction | Batch sizes, queue times, bottlenecks, changeovers, schedule adherence |
| Finished goods | Demand forecasting and service policy | Forecast accuracy, replenishment policy, make-to-stock vs. make-to-order mix |
| Spare parts and MRO | Maintenance readiness | Criticality-based stocking, obsolescence |
| Total | Overall working capital efficiency | All of the above |

WIP turns can also be related to lead time through **Little's Law**:

$$L = \lambda W \quad\Longrightarrow\quad \text{WIP} = \text{Throughput} \times \text{Flow Time}$$

so for a given throughput, reducing average flow time reduces WIP proportionally, a foundational relationship for lean manufacturing.

#### ABC/XYZ Segmentation and Targeted Improvement

Aggregate turns are dominated by a small number of high-value items. Segment inventory to focus action.

| Segment | Definition (illustrative) | Policy Direction |
| --- | --- | --- |
| A items | Top ~70-80% of annual consumption value (about 10-20% of SKUs) | Tight control, frequent review, low safety stock through supplier reliability |
| B items | Next ~15-20% of value | Moderate control |
| C items | Remaining ~5% of value (many SKUs) | Simple rules, larger lot sizes, minimal effort |
| X items | Stable, predictable demand (low coefficient of variation) | Statistical replenishment, lean buffers |
| Y items | Moderate variability | Balanced safety stock |
| Z items | Erratic or intermittent demand | Make-to-order where possible, postponement, careful safety stock |

Demand variability is commonly measured by the coefficient of variation:

$$CV = \frac{\sigma_d}{\mu_d}$$

with thresholds (for example, below 0.5 as X, between 0.5 and 1.0 as Y, above 1.0 as Z) set locally, since they are conventions rather than standards.

**Example: turns by ABC class (hypothetical data)**

| Class | Share of Inventory Value | Annual COGS | Avg. Inventory | Turns | DIO |
| --- | --- | --- | --- | --- | --- |
| A | 68% | 74.0 M | 8.1 M | 9.1 | 40 days |
| B | 22% | 18.0 M | 2.6 M | 6.9 | 53 days |
| C | 10% | 4.0 M | 1.2 M | 3.3 | 110 days |
| Total | 100% | 96.0 M | 11.9 M | 8.1 | 45 days |

The total looks respectable, but class C (and excess within A and B) holds disproportionate slow stock relative to its consumption. Aggregates can therefore hide improvement opportunities.

#### Excess and Obsolete (E&O) Stock

Turns can be complemented by stock health measures:

$$\text{Excess Stock Value} = \sum_{i} \max\!\left(0,\ Q_i - D_i^{(H)}\right) \times c_i$$

where $Q_i$ is on-hand quantity of item $i$, $D_i^{(H)}$ forecast or expected consumption over a policy horizon $H$ (for example, 12 months), and $c_i$ unit cost. Items with no movement for a defined period (for example, 12 months) are flagged as slow-moving or obsolete candidates.

#### Cash and Financial Linkages

Inventory performance connects to working capital through the **Cash Conversion Cycle**:

$$\text{CCC} = \text{DIO} + \text{DSO} - \text{DPO}$$

where DSO is days sales outstanding and DPO days payables outstanding. The carrying cost of inventory is often estimated as a percentage of inventory value:

$$C_{carry} = \overline{I} \times (r_{capital} + r_{storage} + r_{insurance} + r_{obsolescence})$$

Illustratively, if average inventory is 12 million and the combined carrying cost rate is 20%, annual carrying cost is about 2.4 million. [Inference] Carrying cost rates vary widely by company and industry, so use finance-approved rates rather than generic figures.

The financial value of a turns improvement, holding COGS constant, is the released inventory:

$$\Delta I = \text{COGS}\left(\frac{1}{T_0} - \frac{1}{T_1}\right)$$

where $T_0$ and $T_1$ are baseline and improved turns. For example, with COGS of 96 million, improving turns from 8.1 to 9.5 releases roughly $96\,(0.1235 - 0.1053) \approx 1.75$ million of working capital (one-time cash release), plus ongoing carrying-cost savings.

#### Improving Inventory Turns

- Reduce lead times and lead-time variability (shorter, more reliable replenishment lowers cycle and safety stock).
- Reduce lot sizes and changeover times (smaller batches reduce cycle stock and WIP).
- Improve forecast accuracy and demand sensing; adopt postponement and make-to-order for high-variability items.
- Tune MRP parameters: safety stock, lot-sizing procedures, planned delivery times, rounding values, and minimum order quantities based on data rather than legacy defaults.
- Segment policies by ABC/XYZ rather than applying uniform rules.
- Improve inventory record accuracy (cycle counting), since phantom stock hides shortages and inflates apparent inventory.
- Actively manage excess and obsolescence: review slow movers, stop replenishment, return, rework, or dispose according to policy.
- Use supplier arrangements such as consignment or vendor-managed inventory where they reduce owned inventory without transferring unacceptable risk.

**Guardrails**: track OTIF and stockout incidents alongside turns so that inventory cuts do not silently damage service.

---

### Part 3: OEE (Overall Equipment Effectiveness)

#### Definition

OEE measures how effectively a manufacturing asset is used relative to its full potential during the time it is scheduled to run. It multiplies three factors, each capturing a class of loss:

$$\text{OEE} = \text{Availability} \times \text{Performance} \times \text{Quality}$$



$$\text{Availability} = \frac{\text{Run Time}}{\text{Planned Production Time}}$$



$$\text{Performance} = \frac{\text{Ideal Cycle Time} \times \text{Total Count}}{\text{Run Time}}$$



$$\text{Quality} = \frac{\text{Good Count}}{\text{Total Count}}$$

Equivalent formulation using time:

$$\text{OEE} = \frac{\text{Fully Productive Time}}{\text{Planned Production Time}}, \qquad \text{Fully Productive Time} = \text{Ideal Cycle Time} \times \text{Good Count}$$

**Worked example (illustrative)**

| Item | Value |
| --- | --- |
| Shift length | 480 minutes |
| Planned breaks (excluded from planned production time) | 30 minutes |
| Planned production time | 450 minutes |
| Unplanned stops and changeovers | 45 minutes |
| Run time | 405 minutes |
| Ideal cycle time | 0.5 minutes per unit |
| Total count produced | 700 units |
| Good count | 672 units |

$$\text{Availability} = \frac{405}{450} = 0.900$$



$$\text{Performance} = \frac{0.5 \times 700}{405} = \frac{350}{405} \approx 0.864$$



$$\text{Quality} = \frac{672}{700} = 0.960$$



$$\text{OEE} = 0.900 \times 0.864 \times 0.960 \approx 0.746 \;(74.6\%)$$

The equivalent time-based check: fully productive time $= 0.5 \times 672 = 336$ minutes, and $336 / 450 \approx 0.747$, matching within rounding.

#### The Six Big Losses

OEE's diagnostic power comes from categorizing losses so improvement targets the largest ones.

| OEE Factor | Loss Category | Description | Example Causes |
| --- | --- | --- | --- |
| Availability | 1. Equipment failure (breakdowns) | Unplanned stops due to failure | Mechanical/electrical faults, tooling breakage |
| Availability | 2. Setup and adjustments (changeovers) | Time to switch products or adjust | Tool changes, cleaning, first-piece approval |
| Performance | 3. Idling and minor stoppages | Short stops (often under a few minutes) | Jams, sensor blockages, waiting for material |
| Performance | 4. Reduced speed | Running below ideal rate | Worn equipment, operator caution, material variation |
| Quality | 5. Process defects (production rejects) | Scrap and rework during steady-state | Process drift, poor settings |
| Quality | 6. Reduced yield (startup rejects) | Defects during startup or after changeover | Warm-up scrap, adjustment losses |

```mermaid
flowchart TD
    A[Calendar Time] --> B[Scheduled Time<br/>Excluding non-scheduled periods<br/>e.g., no demand, holidays]
    B --> C[Planned Production Time<br/>Excluding planned stops<br/>breaks, planned maintenance]
    C --> D[Availability Loss:<br/>Breakdowns, Changeovers<br/>= Unplanned Stops]
    C --> E[Run Time]
    E --> F[Performance Loss:<br/>Minor Stops, Reduced Speed]
    E --> G[Net Run Time<br/>at ideal rate]
    G --> H[Quality Loss:<br/>Scrap, Rework, Startup Rejects]
    G --> I[Fully Productive Time<br/>Good units at ideal rate]
    I --> J[OEE = Fully Productive Time / Planned Production Time]
```

#### Related Measures and Definition Choices

| Measure | Formula / Meaning | Note |
| --- | --- | --- |
| TEEP (Total Effective Equipment Performance) | $\text{OEE} \times \text{Loading}$, where Loading = Planned Production Time / Calendar Time | Includes capacity not scheduled; shows utilization of the total asset time |
| OOE (Overall Operations Effectiveness) | Same factors but denominator is operating time scheduled for the operation | Terminology differs across sources |
| Utilization | Time used / time available | Simpler; does not consider speed or quality |
| MTBF | Mean Time Between Failures | Reliability metric |
| MTTR | Mean Time To Repair | Maintainability metric |
| Changeover time (SMED metric) | Time from last good unit of one product to first good unit of next | Primary lever for availability and smaller batches |
| First-pass yield (FPY) | Units passing without rework / units started | Quality measure beyond scrap |
| Rolled throughput yield | Product of FPY across steps | Multistep quality view |

Availability relates to reliability and maintainability through:

$$A_{inherent} = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

**Key definitional decisions**

| Decision | Options | Impact |
| --- | --- | --- |
| Planned downtime treatment | Excluded from planned production time (typical), or counted as loss | Excluding hides planned maintenance and breaks; including yields TEEP-like numbers |
| Ideal cycle time | Design/nameplate rate, best demonstrated rate, or standard rate | Nameplate produces lower OEE than a conservative standard; must be consistent and documented |
| Minor stoppage threshold | Stops under N minutes counted as performance loss vs. availability loss | Changes attribution of losses |
| Changeover classification | Availability loss (usual) or separately tracked planned event | Affects comparability across lines |
| Rework | Counted as defective (typical strict view) or good after rework | Strict treatment shows true first-pass effectiveness |
| Multi-product lines | Use product-specific ideal cycle times and weight by time | Averaging OEE across products requires care |
| Measurement level | Machine, line, work center, plant | Line OEE for serial machines is limited by the bottleneck, not the average |
| Bottleneck vs. non-bottleneck | OEE improvements at non-bottlenecks may not increase output | Prioritize the constraint (Theory of Constraints) |

**Aggregation**: OEE across machines or periods should be computed by aggregating time and counts, not by averaging percentages:

$$\text{OEE}_{group} = \frac{\sum_{j} \text{Ideal Cycle Time}_j \times \text{Good Count}_j}{\sum_{j} \text{Planned Production Time}_j}$$

#### Data Capture and Integration

| Data Element | Typical Source | Notes |
| --- | --- | --- |
| Planned production time | ERP/MES shift calendars, production schedule | Must reflect actual planned stops |
| Run status and stop events | Machine signals (PLC, OPC UA, sensors), MES | Automatic capture is preferred over manual logging to reduce bias |
| Stop reasons | Operator selection with standardized reason codes, or automatic classification | Reason code taxonomy needs discipline and limited depth |
| Total and good counts | Machine counters, quality stations, MES confirmations | Reconcile to ERP production order confirmations |
| Ideal cycle time | Routing standards in ERP, engineering standards | Keep master data current; stale standards distort performance |
| Product and order context | ERP production orders, MES work orders | Allows OEE by product, order, and crew |

```mermaid
flowchart LR
    subgraph SHOP[Shop Floor]
        M[Machines / PLCs / Sensors]
        OP[Operator Terminals<br/>Reason Codes]
    end
    subgraph EDGE[Edge and Integration]
        GW[Edge Gateway / OPC UA / MQTT]
        MES[MES / Production Monitoring]
    end
    subgraph ENT[Enterprise]
        ERP[(ERP<br/>Orders, Routings, Standards)]
        DW[(Warehouse / Lakehouse<br/>OEE Facts)]
        BI[OEE Dashboards and Loss Analysis]
    end
    M --> GW --> MES
    OP --> MES
    ERP -->|Orders, ideal cycle times, calendars| MES
    MES -->|Confirmations, counts, scrap| ERP
    MES --> DW
    ERP --> DW
    DW --> BI
```

**Example: OEE calculation from event data (Python-style, illustrative)**

```python
import pandas as pd

def compute_oee(events: pd.DataFrame, planned_minutes: float, ideal_cycle_min: float) -> dict:
    """events: one row per production interval with columns:
       state ('RUN','STOP'), minutes, total_count, good_count"""
    run_time = events.loc[events.state == "RUN", "minutes"].sum()
    total = events["total_count"].sum()
    good = events["good_count"].sum()

    availability = run_time / planned_minutes if planned_minutes else 0.0
    performance  = (ideal_cycle_min * total) / run_time if run_time else 0.0
    quality      = good / total if total else 0.0

    # Cap performance at 1.0 only if data validation rules require it; values above 1
    # usually indicate a wrong ideal cycle time or count error worth investigating.
    oee = availability * performance * quality
    return {"availability": availability, "performance": performance,
            "quality": quality, "oee": oee}
```

#### Interpreting and Using OEE

- **Benchmarks**: an OEE of about 85% is often cited as a "world-class" reference for discrete manufacturing, with rough tiers such as below 60% as low and 60% to 75% as typical. These figures are conventions and vary with process type (batch, continuous, discrete), product complexity, and definition, so use them cautiously and prefer internal trend and loss analysis.
- **Focus on losses, not the score**: the percentage is an indicator, while the loss breakdown (Pareto of stop reasons, speed losses, defect types) directs action.
- **Constraint-focused improvement**: OEE gains at the bottleneck raise plant output; gains at non-bottlenecks may only increase idle time.
- **Avoid perverse incentives**: pushing OEE up by producing unneeded product, avoiding necessary changeovers or maintenance, or manipulating reason codes. Balance with schedule adherence, inventory, and OTIF.
- **Improvement levers**: TPM (Total Productive Maintenance), autonomous maintenance, SMED (quick changeover), standard work, poka-yoke, predictive maintenance, and root-cause methods (5 Whys, fishbone, A3).

The value of an availability improvement in capacity terms (at a bottleneck) is approximately:

$$\Delta \text{Output} \approx \frac{\Delta t_{run}}{\text{Ideal Cycle Time}} \times \text{Performance} \times \text{Quality}$$

for an additional $\Delta t_{run}$ minutes of run time.

---

### Part 4: Schedule Adherence

#### Definition and Variants

Schedule adherence (also called schedule attainment, schedule compliance, or production plan adherence) measures how closely execution follows the schedule that was committed. It reveals whether the plan is realistic and whether the shop floor and supply chain can deliver it. Because it measures *conformance to plan*, its definition depends on what is considered "the plan" and how tolerance is treated.

Common formulations:

| Variant | Formula | Meaning |
| --- | --- | --- |
| Order-level on-time completion | $\dfrac{\text{Orders completed on or before scheduled finish (within tolerance)}}{\text{Orders scheduled to finish in period}}$ | Share of production orders finished as scheduled |
| Quantity attainment (plan attainment) | $\dfrac{\text{Actual quantity produced}}{\text{Scheduled quantity}}$ (capped or two-sided) | Volume conformance |
| Schedule adherence, "hit the plan" (time and quantity) | Share of scheduled orders completed on time and in the right quantity | Combines time and quantity, analogous to OTIF for production |
| Sequence adherence | $\dfrac{\text{Jobs run in scheduled sequence}}{\text{Jobs scheduled}}$ | Matters where sequence drives changeover and material call-offs |
| Start-time adherence | Share of orders started within tolerance of scheduled start | Leading indicator of finish adherence |
| Schedule stability / freeze-zone violations | Count or percentage of changes made inside the frozen horizon | Plan credibility and upstream/downstream disruption |
| Attainment at the work center (bottleneck) | Planned vs. actual loaded hours or units at the constraint | Focuses on the resource that limits output |
| Days early/late (average and distribution) | Signed difference between actual and scheduled completion | Severity and bias (early vs. late) |

Basic formula (order-level):

$$\text{Schedule Adherence} = \frac{N_{\text{orders on schedule}}}{N_{\text{orders scheduled}}} \times 100\%$$

Quantity-based attainment for order $i$ with scheduled quantity $Q^{s}_i$ and actual quantity $Q^{a}_i$, capped to prevent overproduction from offsetting shortfalls:

$$\text{Attainment} = \frac{\sum_i \min\!\left(Q^{a}_i,\ Q^{s}_i\right)}{\sum_i Q^{s}_i}$$

A **two-sided** view tracks both shortfall and overproduction, since making product that was not scheduled consumes capacity and material and creates inventory:

$$\text{Mix/Volume Deviation} = \frac{\sum_i \left|Q^{a}_i - Q^{s}_i\right|}{\sum_i Q^{s}_i}$$

#### Definition Decisions That Change the Number

| Decision | Options | Impact |
| --- | --- | --- |
| Which schedule is the baseline | The schedule at the start of the period, at the frozen-horizon boundary, or the latest rescheduled version | Measuring against the latest reschedule hides instability; measuring against the frozen baseline is more honest |
| Tolerance | Exact day/shift, or a window (for example, plus or minus one shift) | Wider tolerance raises scores; align to how downstream consumers experience lateness |
| Unit of measure | Orders, operations, units, hours, or value | Order count may over-weight small jobs; hours or value weights by effort or importance |
| Handling of early completion | Counts as on schedule, or penalized (creates WIP and early consumption of material) | Early can be harmful in synchronized or just-in-time flows |
| Overproduction | Ignored, capped, or penalized | Uncapped quantity attainment can mask shortfalls elsewhere |
| Rescheduling policy | Allowed changes inside frozen horizon (with approval) | Frequent changes signal planning problems |
| Scope of resources | All work centers or only the constraint | Bottleneck adherence often matters more than plant-wide averages |
| Exclusions | Customer-driven changes, engineering changes, force majeure | Must be documented and reviewed |

#### Schedule Adherence and the Planning Horizon

MRP and scheduling operate across horizons with different degrees of firmness:

```mermaid
flowchart LR
    A[Frozen / Fixed Horizon<br/>Firm orders, changes need approval<br/>Adherence measured tightly] --> B[Slushy / Time-Fence Zone<br/>Limited changes,<br/>materials committed] --> C[Liquid / Planning Horizon<br/>MRP proposals change freely<br/>Stability monitored, not adherence]
    A -. Schedule adherence and stability .-> A
    C -. Forecast accuracy and plan quality .-> C
```

Schedule adherence is meaningful mainly in the frozen/firm zone, where the organization has committed materials, labor, and capacity. Beyond that, *plan stability* and *forecast quality* are more appropriate measures.

#### Related Measures

| Measure | Definition | Use |
| --- | --- | --- |
| Plan stability index | Share of scheduled quantity unchanged between planning runs or versions within a horizon | Detects nervousness (excessive rescheduling) |
| MRP nervousness / reschedule frequency | Number of reschedule messages per order or per period | Quantifies planning noise |
| Frozen-horizon violation rate | Changes made inside the frozen window / total changes | Discipline of the freeze policy |
| Production lead time attainment | Actual vs. planned throughput time | Flow performance |
| Changeover adherence | Planned vs. actual changeover time | Schedule realism and SMED progress |
| Work order release adherence | Orders released by planned release date | Upstream execution discipline |
| Material readiness at release | Share of released orders with all components available | Predicts execution success |
| Schedule loss / attainment gap by cause | Missed schedule categorized by reason | Root-cause focus |

Plan stability across two consecutive versions of the schedule can be expressed as:

$$\text{Stability} = 1 - \frac{\sum_i \left|Q^{(v+1)}_i - Q^{(v)}_i\right|}{\sum_i Q^{(v)}_i}$$

where $Q^{(v)}_i$ is the scheduled quantity for item or slot $i$ in version $v$ of the plan. Values close to 1 indicate a stable plan.

#### Root Causes of Missed Schedules

| Category | Examples | Signals |
| --- | --- | --- |
| Material | Component shortage, late supplier, quality hold, inventory record errors | Shortage reports at release, GR delays, count discrepancies |
| Equipment | Breakdowns, longer changeovers, slow running | OEE loss categories |
| Labor | Absenteeism, skill gaps, overtime constraints | Attendance vs. plan, crew qualification data |
| Planning | Infeasible schedule (ignoring finite capacity), wrong routings/standards, optimistic lead times | Chronic overload at work centers; actual vs. standard time gaps |
| Quality | Rework loops, holds, inspections | Yield and hold data |
| Demand changes | Priority changes, hot orders, customer changes | Change logs |
| Information/master data | Incorrect BOMs, routings, or standards | Master data audit findings, engineering change frequency |

**Illustrative miss analysis (hypothetical)**

| Cause | Missed Orders | Share |
| --- | --- | --- |
| Component shortage | 62 | 38% |
| Equipment downtime | 41 | 25% |
| Infeasible schedule (capacity overload) | 28 | 17% |
| Quality hold or rework | 17 | 10% |
| Labor availability | 10 | 6% |
| Other | 6 | 4% |

#### Improving Schedule Adherence

- **Make the schedule feasible**: use finite-capacity scheduling or capacity leveling, include realistic setup and run times, and update standards from actuals.
- **Check material and capacity before release**: release orders only when components are available or confirmed to arrive in time (clear-to-build), reducing partially built WIP.
- **Freeze and govern**: enforce frozen horizons with change approval; log and review violations.
- **Reduce variability at the constraint**: protect the bottleneck with buffers (drum-buffer-rope logic), prioritize its OEE improvement, and sequence to minimize changeovers.
- **Short-interval control**: hourly or shift-level tracking of plan vs. actual, with rapid escalation of deviations.
- **Improve master data**: accurate routings, cycle times, yields, and BOMs so the plan reflects reality.
- **Align planning cycle with reality**: the frequency of MRP runs, rescheduling policy, and communication of changes should avoid whipsaw effects.

---

### Cross-KPI Interactions and Trade-offs

| Action | Effect on OTIF | Effect on Turns | Effect on OEE | Effect on Schedule Adherence |
| --- | --- | --- | --- | --- |
| Add safety stock across the board | Improves (often) | Worsens | Neutral | Neutral to slightly better (fewer shortages) |
| Reduce lot sizes / faster changeovers | Neutral to better (more flexibility) | Improves | May reduce availability initially if changeovers increase before SMED gains | Improves (shorter runs, more flexibility) |
| Run long batches to maximize OEE | May worsen (less responsive) | Worsens (more WIP and finished goods) | Improves | May worsen (mix deviation) |
| Improve supplier reliability | Improves | Improves (lower safety stock) | Improves (fewer material waits) | Improves |
| Freeze schedule more strictly | Improves (stable execution) | Neutral to better | Neutral to better | Improves |
| Improve promise-date accuracy (realistic CTP) | Improves | Neutral | Neutral | Improves |
| Reduce lead-time variability | Improves | Improves | Neutral | Improves |
| Cut inventory aggressively without fixing reliability | Worsens | Improves | May worsen (stoppages waiting for material) | Worsens |

The pattern: improvements in **reliability and flexibility** (supplier consistency, quick changeovers, accurate data, feasible plans) lift several KPIs simultaneously, whereas **buffer-based** fixes trade one KPI against another.

**Balancing scorecard principle**: pair each KPI with a counterweight.

| Primary KPI | Counterbalancing KPI | Reason |
| --- | --- | --- |
| OTIF | Inventory turns / days of supply | Prevents buying service with excess buffers |
| Inventory turns | OTIF and stockout incidents | Prevents starving the process |
| OEE | Schedule adherence, finished goods inventory | Prevents overproduction to inflate utilization |
| Schedule adherence | OEE, schedule stability, overtime cost | Prevents padding the schedule or burning overtime to hit dates |

---

### Data Architecture, Definitions, and Governance

#### Source Data in ERP and MES

| KPI | Key Data Objects | Snapshot Needs |
| --- | --- | --- |
| OTIF | Sales orders, schedule lines, deliveries/goods issue, proof of delivery, purchase order schedule lines, goods receipts | Preserve original request date and confirmed dates (ERP often overwrites on change) |
| Inventory turns | Stock balances by material/plant/location/batch, valuation, COGS postings, stock in transit | Daily or period-end inventory snapshots |
| OEE | Machine states, stop reasons, counts, scrap, ideal cycle times, shift calendars, production orders and confirmations | Event-level history from MES/sensors plus routing standards over time |
| Schedule adherence | Production orders (planned dates), scheduling results, order confirmations, release dates, planning versions | Snapshot of the schedule at the freeze boundary and after each planning run |

**Historization is essential**: ERP systems overwrite dates and quantities when orders are rescheduled. Without snapshots of the original commitments, adherence and OTIF can only be measured against the latest (possibly already revised) plan, which flatters results.

#### KPI Definition Template

```plaintext
KPI:                 Customer OTIF (Line Level)
Business question:   Do we deliver each order line on time and in full versus the customer request?
Formula:             Lines (on-time AND in-full) / Lines due in period
Grain:               Delivery schedule line; reported by customer group, plant, product family, month
Reference date:      Customer requested delivery date (original); re-confirmed dates tracked separately
On-time rule:        Delivery within [requested date - 1 day, requested date + 0 days] (illustrative)
In-full rule:        Delivered quantity within 98% to 102% of ordered quantity (illustrative)
Date basis:          Goods issue date + standard transit days by lane (or POD date when available)
Exclusions:          Customer-initiated date changes after confirmation, force majeure, cancelled lines
Aggregation:         Recompute from counts; never average line percentages
Weighting:           Primary: line count; secondary: order value (both published)
Source systems:      ERP sales/delivery tables; carrier POD feed
Refresh:             Daily by 06:00 local
Owner:               VP Customer Supply; Data steward: Supply Chain Analytics
Target:              95% (illustrative); Threshold: amber < 92%, red < 88%
Version/effective:   v2.1 effective 2026-07-01; prior v2.0 retained for restatement comparison
```

#### Governance Practices

- Maintain a **KPI catalog** with definitions, owners, targets, thresholds, and version history; publish it and link dashboards to it.
- Define metrics once in a **semantic layer** so operational, analytical, and embedded views agree.
- **Reconcile** to authoritative sources (for example, inventory value to the general ledger, delivery counts to shipping records, machine counts to production confirmations).
- **Audit** data capture: sample stop-reason coding, verify machine counters, check delivery date logic.
- **Version** definition changes and restate history or annotate breaks, so trends remain interpretable.
- Protect against **gaming**: review exclusions, watch for unusual patterns (for example, dates changed shortly before due), and rotate audits.
- Ensure **security parity** (row-level access by plant or business unit) and appropriate access to customer- and supplier-specific data.

---

### Dashboard and Reporting Considerations

Applying dashboard design principles to these KPIs:

| KPI | Suggested Visuals | Design Notes |
| --- | --- | --- |
| OTIF | KPI tile with target and delta; trend line with target; sorted bar by customer/plant; Pareto of miss causes; small multiples by product family | Show on-time and in-full components; display line counts alongside percentages; note the definition and reference date |
| Inventory turns | KPI tile with trend; bullet chart vs. target by plant; ABC/XYZ scatter (value vs. turns) with quadrants; stacked bar by inventory category; E&O trend | Segment by category and class; show DIO and value released opportunity |
| OEE | OEE tile with factor breakdown (A/P/Q); waterfall of losses from planned time to fully productive time; Pareto of downtime reasons; line/machine heat map by shift; control chart of OEE | Focus on losses, not only the score; display by constraint resource; include timestamps and data-capture completeness |
| Schedule adherence | Tile with attainment and stability; Gantt-style plan vs. actual; work-center attainment bars; sequence adherence matrix; miss-cause Pareto | Separate frozen-zone adherence from long-horizon stability; highlight the constraint |

**Alerting examples (illustrative thresholds)**

```plaintext
IF customer_otif_rolling_7d < 90%  FOR 2 consecutive days   -> notify Customer Supply lead
IF supplier_otif_30d < 85% AND material_class = 'A'          -> notify Purchasing and Planning
IF oee_line_shift < 60% OR unplanned_downtime_minutes > 45   -> notify Shift supervisor and Maintenance
IF frozen_horizon_changes_week > 10                          -> notify Planning manager
IF projected_days_of_supply < lead_time_days AND class = 'A' -> notify MRP controller
```

Alert thresholds should come from historical variability and business impact, using control limits where appropriate:

$$\text{UCL/LCL} = \bar{x} \pm 3\sigma$$

so that alerts fire on genuine shifts rather than normal variation. [Inference] The three-sigma rule assumes reasonably stable, approximately symmetric data; count-based or bounded percentages may need alternative charting methods.

---

### Setting Targets and Driving Improvement

**Target-setting approach**

1. Establish a **baseline** using the agreed definition over a representative period.
2. Understand **variability** and its causes before setting targets; a target inside natural variation is noise.
3. Use **internal best demonstrated performance**, customer requirements, and (carefully definition-matched) external benchmarks.
4. Set **stretch but achievable** targets, staged over time, with owners and action plans.
5. Review **trade-offs** with counterbalancing KPIs and financial impact.
6. Recalibrate periodically as processes, products, and volumes change.

**Improvement frameworks commonly applied**

| Framework | Application |
| --- | --- |
| PDCA / DMAIC | Structured problem solving for KPI gaps |
| Lean / value stream mapping | Flow, WIP, and lead-time reduction (turns, schedule adherence) |
| TPM and SMED | OEE loss reduction, faster changeovers |
| Theory of Constraints | Focus on bottleneck to increase throughput and schedule reliability |
| Sales and Operations Planning (S&OP) | Aligning demand, supply, and financial plans; improves OTIF and plan credibility |
| Supplier development and collaborative planning | Inbound OTIF and lead-time variability |
| Statistical process control | Distinguishing common-cause from special-cause variation |
| Demand sensing and forecast value added analysis | Reducing forecast error that drives inventory and shortages |

**Illustrative value estimation (hypothetical)**

| Initiative | Primary KPI Movement | Illustrative Financial Effect |
| --- | --- | --- |
| Supplier reliability program on top 20 suppliers | Supplier OTIF 84% to 92%; customer OTIF up 3 points; safety stock reduced | Lower expediting cost; released inventory from reduced buffers |
| SMED on constraint line | Changeover time down 40%; availability +4 points; OEE +3 points | Added capacity worth of about N units per month without capex |
| Data-driven lead-time and safety-stock recalibration | Turns from 8.1 to 9.0 | Working capital release of roughly $\text{COGS}\,(1/8.1 - 1/9.0)$ |
| Finite-capacity scheduling and clear-to-build release | Schedule adherence 78% to 90% | Fewer late orders, less overtime, more reliable promise dates |

---

### Implementation Roadmap

```plaintext
Phase 1 - Define
  - Workshop with operations, supply chain, finance, sales, and IT to agree KPI definitions
  - Document formulas, grain, reference dates, tolerances, exclusions, and owners in a KPI catalog
  - Identify balancing metrics and initial targets from a measured baseline

Phase 2 - Data Foundation
  - Map source data (ERP, MES, WMS, carrier feeds, machine signals)
  - Build snapshots for commitments and plans that ERP overwrites (requested/confirmed dates, schedules, planning versions)
  - Implement event capture and reason-code taxonomy for downtime and quality (automate where possible)
  - Design dimensional models and a semantic layer with reconciliation controls

Phase 3 - Build and Validate
  - Build calculations, dashboards, and drill paths (customer, supplier, plant, work center, product)
  - Reconcile against source reports; test edge cases (partial deliveries, split orders, cancelled lines, changeovers)
  - Pilot with a limited scope (one plant or product family) and gather user feedback

Phase 4 - Operationalize
  - Embed KPIs in review cadences: daily tier meetings (OEE, schedule adherence), weekly supply review (OTIF, shortages), monthly S&OP (all four, plus inventory)
  - Establish alerting, escalation paths, and action tracking
  - Train users on definitions, interpretation, and root-cause methods

Phase 5 - Improve and Govern
  - Run structured improvement projects on the largest loss and miss categories
  - Audit data quality and gaming risk; version definitions; restate history when definitions change
  - Review targets, thresholds, and balancing measures periodically
```

**Program health metrics**

| Metric | Purpose |
| --- | --- |
| Percentage of KPI data captured automatically vs. manually | Data reliability |
| Reconciliation variance to source | Trust in numbers |
| Time from period end to KPI availability | Timeliness |
| Share of misses with assigned root cause | Diagnostic coverage |
| Action closure rate and time | Improvement discipline |
| Number of conflicting KPI definitions in use | Governance health |
| Correlation between KPI movement and financial outcomes | Value realization |

---

### Worked Example: Integrated Reading of the Four KPIs

**Situation (hypothetical)**: A discrete manufacturer with one constrained assembly line reports the following quarterly results.

| KPI | Result | Target |
| --- | --- | --- |
| Customer OTIF (line level) | 86% | 95% |
| Inventory turns (annualized) | 7.2 | 9.0 |
| OEE (assembly line) | 62% | 75% |
| Schedule adherence (frozen horizon, order level) | 71% | 90% |

**Diagnostic reasoning**

1. Schedule adherence is low, and the constraint line's OEE is also low. Loss analysis shows availability is the largest loss (frequent changeovers and breakdowns), followed by minor stoppages waiting for components.
2. Pareto of OTIF misses shows 38% traced to component shortages and 25% to production delays; a further 15% traces to promise dates set with static lead times shorter than observed performance.
3. Inventory turns are also below target because planners have added safety stock and expedited early releases to protect service, while excess slow-moving stock accumulates on low-volume items.
4. Overtime and expediting costs are elevated, indicating that reactive firefighting substitutes for a stable plan.

**Integrated action plan**

| Action | Targeted KPIs |
| --- | --- |
| Apply SMED and reliability-centered maintenance at the constraint line; standardize stop-reason codes | OEE (availability), schedule adherence, OTIF |
| Recalibrate planned delivery times and safety stock from observed lead-time statistics; supplier development for top late suppliers | OTIF, turns, schedule adherence |
| Implement clear-to-build checks before order release; enforce frozen-horizon governance | Schedule adherence, OEE (fewer material waits) |
| Use capable-to-promise logic for quoting; stop promising against static lead times | OTIF |
| Segment inventory with ABC/XYZ; stop replenishment on excess; make-to-order for erratic Z items | Turns |
| Snapshot original requested/confirmed dates and schedule baselines for honest measurement | All (measurement integrity) |

**Expected interplay (directional, to be validated)**: as availability improves and material waits fall, schedule adherence should rise; with more reliable execution and better promise dates, OTIF rises without additional buffers; with stable supply and shorter, more predictable lead times, safety stock can be reduced, improving turns. The sequence matters: reducing inventory before fixing reliability would likely worsen OTIF and OEE.

---

### Common Pitfalls

**Key Points**

- **Undefined or shifting definitions**: reference dates, tolerance windows, planned-downtime treatment, and averaging conventions change between reports, so numbers do not reconcile or compare.
- **Measuring against the moving target**: computing OTIF or schedule adherence against the latest re-promised or rescheduled date, which hides failures; snapshot original commitments.
- **Averaging ratios**: averaging line-level or machine-level percentages instead of recomputing from additive components.
- **Gaming and perverse incentives**: shipping partial or early to hit dates, changing promise dates late, coding downtime to favorable categories, running unneeded product to raise OEE, or padding lead times.
- **Optimizing one KPI in isolation**: pushing turns down while service collapses, or inflating OEE while building unneeded inventory.
- **Using OEE as a plant-wide vanity number**: averaging across non-bottleneck machines, or comparing OEE across dissimilar lines and definitions.
- **Manual, biased downtime capture**: unreliable reason codes and inconsistent counts; automate capture and audit.
- **Stale standards**: outdated ideal cycle times, routings, or lead times distort performance, OTIF promise dates, and MRP results.
- **Ignoring segmentation**: aggregate turns or OTIF hide the customers, products, or suppliers that drive the problem.
- **No historization**: ERP overwrites dates and quantities, so trend and adherence analysis has no trustworthy baseline.
- **Inventory record inaccuracy**: phantom or missing stock distorts turns, shortages, and schedule adherence.
- **Benchmark misuse**: comparing against "world-class" numbers with different definitions or process types.
- **Dashboards without action paths**: KPIs that show problems but lack root-cause categories, owners, and follow-through.
- **Treating measurement as improvement**: reporting KPIs without structured problem solving and resource commitment.

---

### Conclusion

OTIF, inventory turns, OEE, and schedule adherence form a complementary core of supply chain and manufacturing performance management: OTIF captures the customer-facing outcome, schedule adherence captures plan credibility and execution discipline, OEE captures asset productivity and loss structure, and inventory turns capture the working capital cost of achieving those outcomes. Their real value emerges when they are defined precisely (formula, grain, reference dates, tolerances, exclusions), computed correctly from additive components, historized so that original commitments are preserved, governed through a shared semantic layer, and read together with their trade-offs rather than in isolation. Sustainable improvement comes from raising reliability and flexibility (dependable suppliers, quick changeovers, feasible schedules, accurate master data, and constraint-focused maintenance) rather than from buffering, which trades one KPI against another. Targets, benchmarks, thresholds, and financial estimates presented here are illustrative and should be validated against local baselines, definitions, and business context.

**Next Steps**

- Perfect Order Rate and end-to-end supply chain scorecard design
- Supplier performance management and collaborative planning
- Safety stock and service-level optimization methods (including intermittent demand)
- TPM, SMED, and OEE loss reduction methodologies
- Finite-capacity scheduling, capable-to-promise, and frozen-horizon governance
- Theory of Constraints and drum-buffer-rope scheduling
- ABC/XYZ segmentation and inventory policy design
- Forecast accuracy metrics (WAPE, bias) and forecast value added
- Sales and Operations Planning (S&OP) KPI cadence
- Statistical process control and alert threshold design for operational KPIs

**Related Topics**

- Dashboard Design Principles
- Business Intelligence Tools and Embedded Analytics
- Data Warehousing and Data Lake Concepts
- Operational vs Analytical Reporting
- Master Data Management and data governance
- Fraud Detection and Continuous Controls Monitoring
- Process mining for procure-to-pay and order-to-cash