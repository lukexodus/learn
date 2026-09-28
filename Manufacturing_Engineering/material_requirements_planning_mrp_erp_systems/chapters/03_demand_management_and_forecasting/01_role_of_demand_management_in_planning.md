## Role of Demand Management in Planning


### Definition and Core Concept

Demand Management is the function within the broader planning hierarchy responsible for identifying, aggregating, and prioritizing all sources of demand for a firm's products and translating them into a single, coherent statement of total demand that downstream planning processes (Sales and Operations Planning, Master Production Scheduling, MRP) can act upon. It sits at the very top of the manufacturing planning and control (MPC) hierarchy, functioning as the interface between the market (customers, sales channels, distribution) and the firm's internal supply-side planning processes.

Demand Management is frequently, and incorrectly, conflated with forecasting alone. Forecasting is only one of several demand sources demand management must reconcile — actual customer orders, interplant/interwarehouse transfers, service parts requirements, promotional/marketing-driven demand, and safety stock/hedge demand are all additional demand sources that demand management must capture and integrate alongside statistical forecasts.

### Position in the Manufacturing Planning and Control Hierarchy

```mermaid
flowchart TD
    A[Strategic/Business Planning] --> B[Sales and Operations Planning - S&OP]
    B --> C[Demand Management]
    C --> D[Master Production Schedule - MPS]
    D --> E[Material Requirements Planning - MRP]
    E --> F[Capacity Requirements Planning - CRP]
    F --> G[Shop Floor Control / Production Activity Control]
    C -.feeds demand input to.-> B
```

Demand Management occupies a pivotal position: it receives strategic volume/mix guidance from Sales and Operations Planning (S&OP) at the aggregate level, and it must simultaneously provide the detailed, item-level demand statement that drives the Master Production Schedule. This dual role — aggregating detail upward into S&OP-level summaries, and disaggregating S&OP-level plans downward into item-level MPS inputs — is a defining structural characteristic of the function.

### The Core Functions of Demand Management

**1. Forecasting**

Generating a statistical projection of future independent demand (demand not derived from any other item's BOM — i.e., finished goods and service parts sold directly to customers) using historical demand history and appropriate forecasting techniques (moving average, exponential smoothing, seasonal decomposition, causal/regression models). This is covered in depth as its own topic elsewhere in this chapter; within demand management's scope, forecasting is one input stream among several, not the entirety of the function.

**2. Order Entry and Order Promising**

Capturing actual customer orders as they arrive and reconciling them against the forecast (forecast consumption, discussed under Make to Stock) so that the total demand picture reflects known, firm orders rather than double-counting both the forecast and the actual order for the same underlying demand.

$$\text{Remaining Forecast for Period} = \max\left(0, \; \text{Original Forecast} - \text{Actual Orders Received to Date}\right)$$

**3. Demand Consolidation Across Sources**

Aggregating all distinct demand streams for a given item into a single total demand figure that MPS/MRP can net against supply:

$$\text{Total Demand}_{i,t} = \text{Forecast}_{i,t} + \text{Firm Customer Orders}_{i,t} + \text{Interplant/Warehouse Transfer Orders}_{i,t} + \text{Service Parts Demand}_{i,t} + \text{Promotional/Marketing Demand}_{i,t}$$

Each term in this equation typically originates from a different organizational source (sales, service/aftermarket, marketing, distribution) and often resides in a different system, making the consolidation itself — not merely the statistical forecasting calculation — a significant coordination challenge.

**4. Communication of Priorities**

Establishing which demand sources take priority when total demand exceeds available supply — e.g., whether firm customer orders are always fulfilled ahead of forecast-driven stock replenishment, or whether certain key accounts or channels receive allocation priority during a shortage.

**5. Demand Shaping Input**

Providing the interface through which planned demand-side interventions (promotions, pricing changes, new product introductions, product phase-outs) are communicated into the supply planning process, so that supply plans can be adjusted proactively rather than reactively discovering demand shifts after they occur.

### Independent vs. Dependent Demand

A foundational distinction demand management is responsible for maintaining correctly is between **independent demand** and **dependent demand**:

- **Independent demand**: Demand for an item that arises directly from the external market and is not derived from the demand for any other item — finished goods sold to customers, service/spare parts sold directly. This is the demand type that must be *forecast*, because it originates outside the firm's internal planning system.
- **Dependent demand**: Demand for an item that is *derived mathematically* from the demand for a parent item via the BOM — e.g., component demand calculated by MRP explosion of a finished item's demand. Dependent demand should never be independently forecast; doing so violates the basic logic of MRP and typically produces inconsistent, inflated, or contradictory planning signals, since the correct dependent-demand quantity is fully and exactly determined once the parent item's demand and BOM quantity-per are known.

$$\text{Dependent Demand}_{\text{component}} = \sum_{\text{parents}} \left( \text{Demand}_{\text{parent}} \times \text{BOM Quantity-per} \right)$$

Demand management's scope is properly limited to independent demand; dependent demand is the domain of MRP explosion logic downstream. **Misclassifying dependent demand as independent** (e.g., forecasting a component separately from its parent's forecast) is one of the most consequential and common structural errors in demand planning, since it can cause double-counting of requirements and systematic over-planning.

### Interfaces with Sales and Operations Planning (S&OP)

Demand Management provides the demand-side input to the monthly S&OP cycle and is, in most mature planning frameworks, formally structured as the **demand review** step of that cycle:

1. **Statistical forecast generation** at an appropriate level of aggregation (often product family or item level).
2. **Forecast review and consensus process**: sales, marketing, and demand planning collaborate to adjust the statistical baseline for known factors the statistical model cannot capture (planned promotions, competitive actions, new product launches, market intelligence) — commonly formalized as a **consensus forecasting** or **collaborative forecasting** process.
3. **Reconciliation with the financial/business plan**: the consensus volume forecast is checked against revenue and financial targets, with gaps flagged for executive resolution.
4. **Hand-off to Supply Planning/S&OP balancing**: the reconciled demand plan becomes the demand-side input against which supply planning proposes a matching production/capacity plan, with any resulting demand-supply gaps escalated to the executive S&OP meeting for resolution.

```mermaid
flowchart LR
    A[Statistical Forecast] --> B[Sales/Marketing Override & Consensus Review]
    B --> C[Financial Reconciliation]
    C --> D[Demand Plan Handoff to Supply Planning]
    D --> E[S&OP Executive Balancing Meeting]
    E -.feedback loop.-> A
```

### Forecast Levels and Disaggregation

Demand management typically operates across multiple levels of aggregation simultaneously, since different planning horizons and purposes require different levels of detail:

- **Product family / aggregate level**: Used for S&OP volume planning and capacity/resource planning, where item-level detail would introduce unnecessary forecast noise (aggregate forecasts are generally more accurate than the sum of disaggregated item-level forecasts, per the same statistical pooling logic discussed under Assemble to Order and Postponement).
- **Item/SKU level**: Required to drive the Master Production Schedule and MRP explosion, since production and procurement ultimately occur at the individual item level.
- **Disaggregation logic**: Converts the more reliable aggregate-level forecast into item-level detail using historical mix percentages or planning ratios, conceptually identical to the planning-percentage mechanism used in ATO planning BOMs:

$$\text{Forecast}_{item} = \text{Forecast}_{family} \times \text{Historical Mix \%}_{item}$$

### Time Fences and Their Role in Demand Management

As introduced under Make to Stock, **time fences** govern the transition from forecast-driven to order-driven demand as the planning horizon approaches the present. Demand management is directly responsible for maintaining and applying:

- **Demand Time Fence (DTF)**: Inside this fence, only actual orders drive the demand statement; forecast is suppressed.
- **Planning Time Fence (PTF)**: Beyond this fence, the system can freely adjust plans based on forecast; between the DTF and PTF, forecast and actual orders are reconciled via consumption logic.

These time fences are a demand management responsibility because they directly determine *which* demand source (forecast vs. actual order) is authoritative for a given item in a given time bucket — a core demand consolidation decision.

### Demand Management's Role in Exception Management

A significant, often underappreciated function of demand management is monitoring for and escalating **demand exceptions** — situations where actual demand significantly diverges from forecast, requiring active intervention:

- **Forecast bias detection**: systematic over- or under-forecasting detected via running measures such as Mean Percentage Error (tracking signal), triggering forecast model review.
- **Unplanned large orders**: a single order large enough to materially disrupt the planned supply picture, requiring explicit review rather than silent absorption into the standard netting logic.
- **New item / phase-in and phase-out management**: items with no meaningful demand history (new product introductions) or items being discontinued (phase-outs) cannot rely on standard statistical forecasting and require explicit demand management judgment, often using analog/comparable-item forecasting or manual override.

$$\text{Tracking Signal} = \frac{\sum(\text{Actual} - \text{Forecast})}{\text{Mean Absolute Deviation}}$$

A tracking signal persistently outside an established control range (commonly $\pm 4$ to $\pm 6$, though thresholds vary by organization) signals a systematic forecast bias requiring investigation rather than random forecast error.

### Why Demand Management Is Organizationally Distinct from Sales

**[Inference]** Mature demand management practice generally treats the demand management function as organizationally distinct from — though closely collaborating with — the sales function, on the reasoning that sales incentives (closing individual deals, meeting sales quotas) are not always aligned with producing an unbiased, planning-quality demand forecast; sales inputs are a critical input to the consensus forecasting process, but the demand planning function is typically expected to apply independent judgment and statistical discipline rather than simply adopting sales' most optimistic view unchanged. This organizational separation is a common best practice recommendation rather than a universal requirement, and smaller organizations frequently combine the functions out of practical necessity.

### Advantages of a Well-Structured Demand Management Function

- **Single, consistent demand statement** feeding all downstream planning, eliminating the confusion and over-planning risk of multiple, uncoordinated demand signals reaching MPS/MRP independently.
- **Improved forecast accuracy** through disciplined consensus processes that combine statistical rigor with market intelligence unavailable to a purely statistical model.
- **Faster, more informed response to demand shifts**, since a dedicated function is actively monitoring exceptions rather than discovering demand changes only when they manifest as inventory shortages or excesses downstream.
- **Better alignment between sales/marketing plans and supply capability**, since demand-shaping activities (promotions, launches) are communicated into supply planning proactively via the demand management interface rather than being discovered reactively.

### Disadvantages and Risks of Poor Demand Management

- **Double-counting or under-counting demand** when multiple demand sources (forecast, orders, transfers, service parts) are not properly consolidated, leading to systematic over- or under-planning.
- **Forecast bias from unmanaged sales input**: if sales forecasts are accepted uncritically into the demand statement without independent review, systematic optimism or conservatism bias can persist undetected for extended periods.
- **Bullwhip amplification**: poor demand signal management (e.g., failing to properly apply time fences and forecast consumption logic) can introduce or amplify demand variability as it propagates upstream through the supply chain — a core driver of the well-documented bullwhip effect.
- **Misclassified dependent demand**: as noted above, treating component-level demand as independently forecastable rather than correctly derived via MRP explosion produces internally inconsistent and typically inflated total demand signals.

### Key Performance Indicators

- **Forecast accuracy metrics** (MAPE, Weighted MAPE, bias) — covered in depth under the forecasting-specific topic, but demand management is accountable for the process producing these outcomes.
- **Forecast Value Added (FVA)**: measures whether each step in the consensus forecasting process (statistical baseline → sales override → executive adjustment) actually *improves* accuracy relative to the prior step, rather than simply adding process overhead without improving the outcome.

$$FVA_{\text{step}} = \text{Accuracy Metric}(\text{Forecast after step}) - \text{Accuracy Metric}(\text{Forecast before step})$$

A negative FVA for a given process step indicates that step is making the forecast worse, not better — a diagnostic increasingly used to justify simplifying or eliminating low-value manual override steps in the consensus process.

- **Demand plan stability**: frequency and magnitude of changes to the demand statement within the planning/frozen horizon, since excessive volatility undermines downstream MPS/MRP stability (planning "nervousness").
- **On-time, in-full (OTIF) performance**, as a downstream outcome measure reflecting whether the demand statement demand management produced was ultimately actionable and accurate enough to support good customer service.

### Worked Example: Demand Consolidation

An item has the following demand inputs for the upcoming week: a statistical forecast of 500 units, firm customer orders already received totaling 320 units (which should consume, not add to, the forecast), a scheduled interplant transfer request of 150 units, and a marketing-flagged promotional uplift estimated at an additional 100 units beyond the baseline forecast.

$$\text{Remaining Forecast (after consumption)} = \max(0, 500 - 320) = 180 \text{ units}$$



$$\text{Total Demand} = \text{Firm Orders (320)} + \text{Remaining Forecast (180)} + \text{Promotional Uplift (100)} + \text{Interplant Transfer (150)} = 750 \text{ units}$$

This total — not simply the original 500-unit statistical forecast — is what should be passed to the Master Production Schedule, illustrating why demand management's consolidation role is materially distinct from, and more comprehensive than, forecasting alone.

### Common Pitfalls

- Treating demand management as synonymous with statistical forecasting, neglecting the equally important order consumption, consolidation, and exception management responsibilities.
- Allowing sales-provided forecast inputs into the consensus process without independent statistical baseline comparison, permitting undetected optimism or conservatism bias to persist.
- Failing to apply time fence and forecast consumption logic correctly, causing forecast and actual orders to be double-counted in the total demand statement.
- Forecasting dependent-demand items independently rather than relying on MRP explosion, producing internally inconsistent and inflated total demand.
- Neglecting Forecast Value Added analysis, allowing low-value or actively harmful manual override steps to persist in the consensus forecasting process indefinitely.

**Next Steps**

- Forecasting Techniques (Moving Average, Exponential Smoothing, Seasonal Models)
- Forecast Error Measurement (MAPE, Bias, Tracking Signal)
- Sales and Operations Planning (S&OP) Process
- Consensus and Collaborative Forecasting
- Independent vs. Dependent Demand and MRP Explosion
- Time Fences and Forecast Consumption Logic
- Forecast Value Added (FVA) Analysis
- Bullwhip Effect and Demand Signal Distortion