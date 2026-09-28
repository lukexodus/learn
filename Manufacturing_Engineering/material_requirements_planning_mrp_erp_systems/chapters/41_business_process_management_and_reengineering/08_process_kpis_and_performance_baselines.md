## Process KPIs and Performance Baselines


### Overview

Process KPIs and performance baselines are the quantitative measurement layer that makes every prior discipline in this chapter verifiable rather than aspirational. As-Is/To-Be modeling requires baseline metrics to demonstrate improvement; Lean and Six Sigma require measured variance and cycle-time data to drive DMAIC decisions; BPR requires target performance to justify radical redesign; SCOR and the APQC PCF provide standardized metric vocabularies for benchmarking. This section treats KPI design and baseline establishment as a discipline in its own right — the methodology for selecting the right metrics, measuring them correctly, and using them to anchor process decisions throughout the ERP/MRP process management lifecycle.

### Why Baselines Precede Improvement Claims

**Key Points**

- A performance baseline is the measured, current-state value of a KPI captured before any process change — without it, any claimed improvement is unverifiable, since there is no reference point to compare against.
- This directly extends the baseline metrics capture step introduced under As-Is process modeling: a baseline is not merely descriptive documentation but the quantitative anchor that later performance claims are measured against.
- Baselines must be captured using the same measurement methodology that will be used post-implementation — a baseline measured one way and a post-implementation result measured a different way produces an invalid comparison, even if both numbers are individually accurate.

### KPI Hierarchy: Strategic to Operational

```mermaid
flowchart TD
    A[Strategic KPIs (svg_diagram)] --> B[Tactical/Process KPIs]
    B --> C[Operational/Activity Metrics]
    A --> D["e.g., Perfect Order Rate, Cash-to-Cash Cycle Time"]
    B --> E["e.g., MRP Planned-vs-Actual Variance, On-Time Delivery"]
    C --> F["e.g., Individual Transaction Processing Time, Data Entry Error Rate"]
```



```
**Key Points**
- Strategic KPIs (often drawn directly from SCOR's standardized metric set, as covered under reference models) measure end-to-end supply chain or enterprise outcomes and are typically reported to executive leadership.
- Tactical/process KPIs measure the performance of specific processes discussed throughout this chapter (order-to-cash, procure-to-pay, MRP planning accuracy) and are the primary operational management layer.
- Operational/activity metrics measure granular, often system-generated data points (individual step cycle times, error rates) that roll up into and explain variance in the tactical KPIs above them.
- A well-designed KPI hierarchy ensures traceability: if a strategic KPI (e.g., perfect order rate) degrades, the tactical and operational layers below it should allow root-cause drill-down — directly analogous to the DMAIC Analyze phase and the lineage/impact-analysis capability discussed under metadata and data lineage.

### Characteristics of Well-Designed KPIs

#### SMART Criteria

| Criterion | Meaning | ERP/MRP Example |
|---|---|---|
| Specific | Clearly defined, unambiguous scope | "On-time delivery to original customer-requested date" rather than "delivery performance" |
| Measurable | Quantifiable using available, reliable data | Extractable from ERP transactional data (actual goods issue date vs. requested delivery date) |
| Achievable | Realistic given current process and system constraints | Set relative to current baseline plus a justified improvement target, not an arbitrary round number |
| Relevant | Tied to a genuine business outcome, not measured for its own sake | Connects to customer satisfaction or working capital, not a vanity metric |
| Time-bound | Measured over a defined, consistent period | Monthly rolling measurement rather than ad hoc snapshot comparison |

**Key Points**
- A KPI that fails the "Measurable" criterion using existing system data is not a viable KPI until the underlying data capture gap is closed — this connects directly to the data quality dimensions (completeness, accuracy) discussed earlier, since a KPI is only as trustworthy as the data feeding it.
- Vanity metrics — measures that are easy to capture and look good but don't connect to genuine business outcomes — are a common design failure; every KPI should be traceable to a specific business decision or action it would inform if it moved.

### Common Process KPI Categories for ERP/MRP

| Category | Example KPIs | Data Source |
|---|---|---|
| Planning Accuracy | Forecast accuracy (MAPE), planned-vs-actual order variance | MRP run output vs. actuals |
| Delivery Performance | On-time delivery rate, perfect order rate | Sales order/delivery documents |
| Inventory Efficiency | Inventory turns, days of inventory on hand, stockout rate | Inventory master/movement data |
| Procurement Performance | Purchase order cycle time, vendor on-time delivery, price variance | Vendor master and PO history |
| Production Performance | Schedule adherence, first-pass yield, changeover time | Production/process order data |
| Master Data Quality | Completeness/accuracy/uniqueness rates (as defined earlier) | Data quality monitoring tooling |
| Process Cycle Time | Order-to-cash cycle time, procure-to-pay cycle time | Cross-document timestamp analysis |

**Key Points**
- Forecast accuracy is commonly measured using Mean Absolute Percentage Error (MAPE) or similar variance metrics, quantifying the gap between forecasted and actual demand — directly informing the safety stock and lot-sizing parameters covered under material master data configuration.

$$\text{MAPE} = \frac{100\%}{n}\sum_{t=1}^{n}\left|\frac{A_t - F_t}{A_t}\right|$$

where $A_t$ is the actual value and $F_t$ is the forecasted value at period $t$.

- Master Data Quality KPIs directly reuse the metric formulas established under data quality dimensions and metrics — this is a deliberate continuity, since master data quality is itself a leading indicator for downstream process KPI performance (e.g., inaccurate lead time data directly degrades planning accuracy KPIs).

### Baseline Establishment Methodology

```mermaid
flowchart TD
    A[Define KPI and Measurement Formula (svg_diagram)] --> B[Identify Data Source and Extraction Method]
    B --> C[Validate Data Quality of Source]
    C --> D[Capture Baseline Over Representative Period]
    D --> E[Document Baseline with Context]
    E --> F[Set Improvement Target]
    F --> G[Define Ongoing Measurement Cadence]
```
```

#### 1. Define the KPI and Measurement Formula Precisely

- Ambiguity in definition ("on-time delivery" measured against requested date, promised date, or original order date) produces different numeric results from the same underlying data — the formula must be explicitly documented, not assumed shared knowledge.

#### 2. Identify Data Source and Extraction Method

- Determine which system/table/field combination provides the raw data, and whether extraction requires custom reporting, standard ERP transactions, or a BI/reporting layer.

#### 3. Validate Source Data Quality

- Directly apply the data quality dimensions discussed earlier: a baseline built on incomplete or inconsistent underlying data produces an unreliable baseline, undermining every subsequent comparison against it.

#### 4. Capture Over a Representative Period

- A baseline captured over too short a period risks reflecting anomalous conditions (a holiday season spike, a one-time system outage) rather than typical performance; the measurement window should be long enough to smooth out normal variation while remaining recent enough to reflect current operating conditions.

**Key Points**

- Seasonality is a common baseline distortion risk in MRP/manufacturing contexts specifically — a baseline captured only during a low-demand period will understate true operational variance and set an unrealistically favorable improvement target.

#### 5. Document Baseline with Context

- Record not just the numeric baseline but the conditions under which it was measured (system version, process configuration, known exceptions during the measurement window) — this context is what allows a future comparison to be judged valid or invalid if conditions have materially changed.

#### 6. Set Improvement Targets

- Targets should be grounded in the baseline plus a justified expected improvement (informed by reference model benchmarks, as discussed under SCOR/PCF, or by the specific process changes planned), not set arbitrarily.

#### 7. Define Ongoing Measurement Cadence

- Establish how frequently the KPI will be re-measured post-baseline (daily, weekly, monthly) and through what reporting mechanism — directly connecting to the data quality monitoring and reconciliation approaches discussed under data quality dimensions and ERP-APS integration.

### Baseline Validity Threats

**Key Points**

- **Measurement Inconsistency**: changing the underlying formula or data source between baseline and re-measurement invalidates comparison — a frequent, easily overlooked error when a system migration changes how a metric is calculated or sourced.
- **Confounding Changes**: multiple simultaneous changes (a new ERP go-live coinciding with a new sales channel launch) make it difficult to attribute a KPI shift to any single cause — isolating the effect of a specific process change generally requires controlling for other concurrent variables where possible.
- **Survivorship/Selection Bias**: measuring only a subset of transactions (e.g., only completed orders, excluding cancelled ones) can systematically distort the baseline if that subset isn't representative of the full population the KPI is meant to describe.
- **Gaming Risk**: once a KPI becomes a formal target tied to performance evaluation, front-line behavior may shift to optimize the measured number specifically rather than the underlying business outcome it was meant to represent (a well-known general risk with any incentivized metric) — periodic validation that the KPI still reflects genuine outcome improvement, not just favorable manipulation of the measurement itself, is a reasonable governance practice.

### KPI Governance and Ownership

**Key Points**

- KPI definitions, like master data standards discussed under data governance frameworks, benefit from a designated owner accountable for the metric's definition, data source integrity, and ongoing relevance — an ungoverned KPI is prone to silent redefinition or inconsistent calculation across different reports.
- A KPI dictionary or catalog — documenting each KPI's formula, data source, owner, and baseline — serves the same function as the business glossary discussed under metadata and lineage, making metrics discoverable and consistently understood across the organization rather than tribal knowledge held by whoever built the original report.

### Connecting KPIs to the Broader Process Management Lifecycle

```mermaid
flowchart LR
    A[As-Is Baseline (svg_diagram)] --> B[Process Change: BPR, Lean, Six Sigma, or ERP Configuration]
    B --> C[Post-Change Measurement]
    C --> D{Target Met?}
    D -->|Yes| E[Document Success, Update Baseline]
    D -->|No| F[Root-Cause Analysis - Return to DMAIC Analyze]
    E --> G[Ongoing Monitoring Against New Baseline]
```



```
**Key Points**
- This closes the loop across every methodology covered in this chapter: process mapping and notation techniques document the process, As-Is/To-Be modeling and BPR determine what changes, Lean/Six Sigma provide structured improvement methodology, reference models provide standardized metric vocabulary, and KPIs/baselines provide the measurement discipline that determines whether any of it actually worked.
- Post-implementation, the "new" performance level becomes the updated baseline for the next iteration of continuous improvement — consistent with Lean's "Pursue Perfection" principle treating improvement as ongoing rather than a single discrete project.

### Common Pitfalls

**Key Points**
- Proceeding with process change initiatives (ERP configuration, BPR, Lean/Six Sigma projects) without capturing a rigorous baseline first, leaving no credible basis to demonstrate the initiative's actual impact afterward.
- Defining KPIs ambiguously enough that different reports or stakeholders calculate the "same" metric differently, undermining trust in the numbers and making cross-team comparison meaningless.
- Selecting vanity metrics that are easy to measure but don't connect to a genuine business decision or outcome, diluting attention from KPIs that would actually inform action.
- Capturing a baseline over an unrepresentative period (too short, seasonally skewed) and consequently setting improvement targets that are either trivially easy or unrealistically difficult.
- Allowing KPI definitions to drift or be redefined without governance oversight, making before/after comparisons across a system migration or process change invalid without anyone noticing.
- Ignoring the data quality of the underlying source feeding a KPI, producing a baseline and subsequent measurements that are precise in appearance but not actually accurate.

### Related Topics
- SCOR DS standardized metrics as a source for strategic-level KPI definitions (covered under reference models)
- DMAIC Measure and Analyze phase methodology for rigorous baseline and variance analysis
- Master data quality metrics as leading indicators for downstream process KPI performance
- KPI dictionary/catalog design and metric governance ownership models
- Statistical process control and process capability (Cpk) as advanced baseline analysis techniques
- Benefit realization tracking and post-implementation performance review methodology


```