## Executive Dashboards Built Around Throughput Measures

### Overview

An executive dashboard built around Throughput Accounting departs structurally from a conventional financial dashboard. Rather than leading with revenue, gross margin, and departmental cost variances, a Throughput-based dashboard organizes its top-level view around the Three Measurements — Throughput ($T$), Investment/Inventory ($I$), Operating Expense ($OE$) — and their derived indicators (Net Profit, ROI, Throughput Dollar-Days), with the system constraint's status positioned as the central operational signal driving all of them. The design goal is to give executives a single coherent view in which every metric visibly ties back to the Goal (making more money now and in the future), and in which no displayed metric can be improved locally in a way that damages the metrics around it.

### Key Points

- **The constraint is the dashboard's organizing element**, not a department or cost center; every other panel is interpreted in relation to constraint status.
- **Leading indicators (constraint buffer status, throughput rate at the constraint) are placed alongside lagging indicators ($T$, $NP$, $ROI$)**, so executives can see early warning signs before financial results are affected.
- **No panel is included that could be locally maximized against the Goal** — the dashboard deliberately omits or reframes traditional metrics identified as counterproductive.
- **Throughput Dollar-Days (TDD) and Inventory Dollar-Days (IDD)** are typically included as control metrics for schedule adherence and inventory discipline, replacing efficiency and utilization percentages.
- **The dashboard is hierarchical**: a top-level summary view for executives, with drill-down layers for constraint managers and shop-floor/process owners, all built on the same underlying data model so no layer's metrics contradict another's.

### Core Metrics and Their Formulas

$$T = \text{Sales Revenue} - TVC$$



$$NP = T - OE$$



$$ROI = \frac{NP}{I}$$

**Throughput Dollar-Days (TDD)**: measures the magnitude and duration of missed due dates on constraint-scheduled orders, used as a control metric rather than a performance-maximization target.

$$TDD = \sum_{\text{late orders}} (T_{\text{order}} \times \text{days late})$$

**Inventory Dollar-Days (IDD)**: measures excess inventory held beyond its planned/authorized level, weighted by duration, used to control $I$ discipline without reverting to unit-cost minimization behavior.

$$IDD = \sum_{\text{excess items}} (\text{Value}_{\text{item}} \times \text{days held beyond target})$$

### Dashboard Architecture: Layered View

#### Layer 1 — Executive Summary (Top-Level)

- Net Profit (actual vs. budget, trend)
- ROI (actual vs. budget, trend)
- Total Throughput $T$ (actual vs. budget, trend)
- Total Operating Expense $OE$ (actual vs. budget)
- Total Investment $I$ (actual vs. budget)
- Constraint identification and status (which resource/market/policy is the current constraint, and whether it has shifted)

#### Layer 2 — Constraint and Flow Health

- Constraint utilization and throughput rate (units or dollars of $T$ per period at the constraint)
- Constraint buffer status (percentage of time buffer consumed vs. remaining, typically shown in red/yellow/green zones)
- Throughput Dollar-Days (TDD) — trend and current period
- Buffer penetration alerts — count of orders in the red zone requiring expediting attention

#### Layer 3 — Investment and Inventory Discipline

- Inventory Dollar-Days (IDD) — trend and current period
- Raw material, WIP, and finished-goods Investment levels vs. buffer-based targets
- Aging analysis of inventory beyond target buffer levels

#### Layer 4 — Product/Market Mix

- Throughput per constraint-unit ($T/CU$) ranking by product/service line
- Actual mix vs. Throughput-optimized mix (variance analysis)
- Market constraint indicators where relevant (order backlog, quoted lead time trend)

### Illustrative Diagram: Dashboard Data Flow and Hierarchy

```mermaid
flowchart TD
    subgraph L1[Layer 1: Executive Summary]
        NP[Net Profit]
        ROI[ROI]
        T[Total Throughput T]
        OE[Total OE]
        I[Total Investment I]
        CS[Constraint Status]
    end

    subgraph L2[Layer 2: Constraint and Flow Health]
        CU[Constraint Utilization<br/>and Throughput Rate]
        BS[Buffer Status<br/>Red/Yellow/Green]
        TDD[Throughput Dollar-Days]
        BPA[Buffer Penetration Alerts]
    end

    subgraph L3[Layer 3: Investment Discipline]
        IDD[Inventory Dollar-Days]
        INV[Inventory vs.<br/>Buffer Targets]
    end

    subgraph L4[Layer 4: Product Mix]
        TCU[T per Constraint-Unit<br/>Ranking]
        MIXV[Actual vs. Optimized<br/>Mix Variance]
    end

    L2 --> L1
    L3 --> L1
    L4 --> L1
    CS -.drives.-> CU
    CU -.feeds.-> T
    BS -.early warning for.-> TDD
    style CS fill:#f96,stroke:#333
    style NP fill:#9cf,stroke:#333
    style ROI fill:#9cf,stroke:#333
```

### Design Principles: What the Dashboard Deliberately Excludes or Reframes

- **No standalone labor or machine efficiency/utilization percentage for non-constraint resources** is displayed as a headline metric, since maximizing it does not correlate with $T$ and has been identified as a source of counterproductive local behavior.
- **No fully-allocated unit cost or standard cost variance panel** is used as a top-level indicator; if unit-cost information is retained for statutory/tax reporting, it is kept in a separate reporting layer clearly distinguished from the operational decision-making dashboard.
- **No cost-per-unit-declining-with-volume framing**, to avoid incentivizing overproduction for the sake of apparent cost absorption.
- **Purchase Price Variance (PPV)** is either omitted or, where retained for procurement tracking, is always paired with an Inventory Dollar-Days or total landed-cost figure so a favorable price variance cannot be read in isolation from its Investment impact.

### Example: Executive Dashboard Panel Set for a Manufacturing Firm

| Panel | Metric | Typical Refresh | Alert Trigger |
| --- | --- | --- | --- |
| Financial Summary | $T$, $NP$, $ROI$ vs. budget | Weekly / Monthly | $NP$ or $ROI$ below budget threshold |
| Constraint Health | Constraint throughput rate, buffer status | Daily | Buffer penetration into red zone |
| Schedule Reliability | Throughput Dollar-Days (TDD) | Weekly | TDD trending upward over 2+ periods |
| Inventory Discipline | Inventory Dollar-Days (IDD) | Weekly | IDD exceeding target by defined margin |
| Product Mix | $T/CU$ ranking, mix variance | Monthly | Actual mix diverging from optimized mix beyond tolerance |

**Interpretation walkthrough**: if the Constraint Health panel shows buffer penetration trending into the red zone while the Financial Summary panel still shows $NP$ on budget, this is treated as a leading indicator — a warning that current-period financial results have not yet reflected an emerging flow problem, prompting investigation before the lagging $NP$/$ROI$ figures deteriorate. [Inference: the specific lead time between a buffer-status warning and its financial effect is process- and industry-dependent, and is typically calibrated empirically for each implementation rather than assumed universally.]

### Implementation Considerations

- **Data source integration**: constraint throughput rate and buffer status typically require near-real-time data from production/scheduling systems (MES, ERP scheduling modules), while $T$, $NP$, $ROI$ are typically drawn from financial/ERP systems on a standard accounting close cycle; reconciling these different refresh cadences is a common technical design challenge.
- **Buffer zone thresholds** (red/yellow/green cutoffs) must be calibrated to the specific process's variability; thresholds copied directly from another implementation without local calibration risk generating false alarms or missed warnings. [Inference: exact threshold values are context-specific and are not standardized across TOC implementations in published literature.]
- **Governance of metric changes**: because a core purpose of the dashboard is preventing local-optimization behavior, changes to which metrics are displayed (or reintroduction of a previously removed metric such as utilization percentage) should be evaluated against the Three Questions before being added back, to avoid reintroducing counterproductive incentives.

### Next Steps

- Buffer Management and buffer zone calibration methodology
- Throughput Dollar-Days and Inventory Dollar-Days: calculation detail and worked examples
- Drum-Buffer-Rope data requirements for real-time constraint monitoring
- Designing incentive compensation aligned with Throughput-based dashboards
- Data architecture for integrating scheduling systems with financial reporting systems
- Common pitfalls when migrating from cost-based to Throughput-based executive reporting