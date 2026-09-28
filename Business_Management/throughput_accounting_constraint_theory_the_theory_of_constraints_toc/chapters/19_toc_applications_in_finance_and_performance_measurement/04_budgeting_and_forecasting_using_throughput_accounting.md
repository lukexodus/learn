## Budgeting and Forecasting Using Throughput Accounting

### Overview

Traditional budgeting relies on cost allocation, standard costing, and department-level expense targets, which — as established in Throughput Accounting critiques of conventional cost systems — encourage local optimization disconnected from system-level profitability. A Throughput Accounting (TA) approach to budgeting and forecasting replaces cost-centric targets with targets built directly on the three fundamental measurements: Throughput ($T$), Investment/Inventory ($I$), and Operating Expense ($OE$). The resulting budget is built bottom-up from the system constraint's capacity rather than top-down from historical departmental spending patterns.

The central shift is philosophical: a traditional budget asks "what will each department spend, and how do we control it to a target?" A Throughput Accounting budget asks "how much Throughput can the constraint generate, and what Operating Expense and Investment are required to support that flow?"

### Key Points

- **Budgets are built around the constraint's capacity**, not around historical department spending or planned headcount by function.
- **Forecasted Throughput, not forecasted revenue, is the primary top-line planning figure.** Revenue and Throughput diverge whenever Totally Variable Cost (TVC) — costs that vary strictly with each unit sold — is material, so budgeting on revenue alone can mask actual profit-generating capacity.
- **OE is planned as a largely fixed, capacity-related cost pool** rather than allocated per unit; this avoids the "cost per unit falls as volume rises" distortion that pushes overproduction.
- **Investment/Inventory targets are set based on required buffer sizes** (protective capacity, time buffers) at and around the constraint, not on minimizing raw unit cost of inventory.
- **Product/customer mix decisions in the forecast are prioritized by Throughput per constraint-unit**, not by traditional gross margin or unit contribution margin.

### Core Formulas Used in TA Budgeting

$$T = \text{Sales Revenue} - TVC$$



$$NP = T - OE$$



$$ROI = \frac{NP}{I}$$

Where $T$ is Throughput, $TVC$ is Totally Variable Cost (typically raw materials, per-unit purchased components, sales commissions directly tied to the unit), $NP$ is Net Profit, $OE$ is Operating Expense, $I$ is Investment (inventory, equipment, and other assets tied up to generate $T$), and $ROI$ is Return on Investment.

A budget built on Throughput Accounting forecasts each of $T$, $I$, and $OE$ separately and derives $NP$ and $ROI$ from them, rather than forecasting a single "profit" line built up from allocated unit costs.

### Step-by-Step Throughput Accounting Budgeting Process

#### Step 1: Identify the Current or Planned System Constraint

Before any budget figure is set, the constraint (internal capacity constraint, market/demand constraint, or policy constraint) governing the system over the budget horizon must be identified, since $T$ is bounded by throughput at the constraint.

#### Step 2: Forecast Sales Mix and Compute Throughput per Constraint-Unit

For each product or service line:

$$T_i = P_i - TVC_i$$



$$T/CU_i = \frac{T_i}{\text{Constraint time required per unit}_i}$$

Products are ranked by $T/CU_i$ (Throughput per constraint-unit, e.g., per constraint-minute) rather than by gross margin percentage, because two products with identical margins can consume very different amounts of scarce constraint capacity.

#### Step 3: Allocate Constraint Capacity to Maximize Total Forecasted Throughput

Given total available constraint capacity for the budget period, the forecast prioritizes filling that capacity with the highest $T/CU$ products first, subject to market/demand ceilings for each product, then works down the ranked list until capacity is exhausted. This produces the **Throughput-optimized sales and production budget**, which may differ substantially from a budget built on raw sales targets or historical unit mix.

#### Step 4: Budget Operating Expense as a Capacity-Related Pool

$OE$ in TA is treated largely as a step-fixed cost tied to sustaining current capacity (direct and indirect labor not classified as TVC, depreciation, facilities, administration, sustaining engineering). The budget for $OE$ is set based on:

- Capacity levels required to support the forecasted constraint throughput, including protective capacity at non-constraints.
- Planned capacity changes (elevating the constraint, adding shifts) evaluated explicitly against their effect on $T$ before being approved as $OE$ increases.

$OE$ increases are only budgeted when they are expected to increase $T$, $I$-efficiency, or Net Profit by more than the added expense — evaluated using the same Three Questions used in day-to-day TOC decision-making (does this increase $T$, decrease $I$, decrease $OE$).

#### Step 5: Budget Investment/Inventory Based on Buffer Requirements

Rather than an inventory-turns or inventory-value target driven by unit cost minimization, TA budgets $I$ around the buffer sizes needed to protect the constraint's throughput against variability:

- **Constraint buffer**: time buffer of WIP ahead of the constraint sized to absorb upstream disruption without starving the constraint.
- **Shipping buffer**: time buffer protecting delivery dates from disruption after the constraint.
- **Assembly/convergence buffers**: where non-constraint parts must synchronize with constraint output.

Buffer sizes are typically expressed in time (days/hours of constraint consumption) and translated into a dollar Investment figure using TVC (not fully-allocated cost), consistent with TA's convention of valuing inventory at TVC only, without added labor or overhead absorption.

#### Step 6: Derive Net Profit and ROI Forecasts

$$NP_{\text{forecast}} = \sum_i T_i(\text{units budgeted}) - OE_{\text{forecast}}$$



$$ROI_{\text{forecast}} = \frac{NP_{\text{forecast}}}{I_{\text{forecast}}}$$

This gives a forecast Net Profit and ROI derived transparently from the constraint-based sales/production plan, the capacity-based $OE$ plan, and the buffer-based $I$ plan.

### Illustrative Diagram: Throughput Accounting Budget Flow

```mermaid
flowchart TD
    A[Identify System Constraint] --> B[Forecast Product/Service Mix]
    B --> C[Compute T per Constraint-Unit<br/>for each product]
    C --> D[Rank Products by T/CU]
    D --> E[Allocate Constraint Capacity<br/>to Maximize Total T]
    E --> F[Budgeted Throughput T]
    G[Budget OE as Capacity Pool<br/>tied to sustaining current<br/>and planned capacity] --> H[Budgeted Operating Expense OE]
    I[Set Buffer Sizes:<br/>Constraint, Shipping,<br/>Assembly Buffers] --> J[Budgeted Investment I]
    F --> K[Net Profit Forecast<br/>NP = T minus OE]
    H --> K
    K --> L[ROI Forecast<br/>ROI = NP divided by I]
    J --> L
    style F fill:#9cf,stroke:#333
    style K fill:#f96,stroke:#333
```

### Example: Comparing Traditional vs. Throughput Accounting Forecast

**Scenario**: A company forecasts sales for two products, A and B, for the coming quarter. The constraint is a single finishing machine with 4,000 available minutes for the quarter.

| Item | Product A | Product B |
| --- | --- | --- |
| Forecast unit price | $100 | $80 |
| Totally Variable Cost (TVC) per unit | $60 | $30 |
| Throughput ($T$) per unit | $40 | $50 |
| Constraint minutes per unit | 10 | 20 |
| Forecast demand (units) | 500 | 300 |

**Traditional forecast approach**: Product A shows a 40% margin, Product B shows a 62.5% margin on TVC; a naive margin-based forecast might prioritize Product B without checking constraint consumption.

**Throughput Accounting forecast approach**:

$$T/CU_A = \frac{\$40}{10} = \$4.00 \text{ per constraint-minute}$$



$$T/CU_B = \frac{\$50}{20} = \$2.50 \text{ per constraint-minute}$$

Despite Product B's higher unit margin, Product A generates more Throughput per unit of scarce constraint capacity. The TA-based forecast allocates constraint minutes to Product A first (500 units × 10 minutes = 5,000 minutes — this alone exceeds the 4,000-minute constraint capacity), meaning the forecast would prioritize as much Product A volume as the 4,000-minute capacity allows (400 units), before allocating any remaining capacity to Product B, rather than budgeting the originally forecast unit mix. [Inference: real-world forecasts would also weigh contractual commitments, customer relationships, and market constraints not captured in this simplified numeric example.]

**Resulting Throughput budget**:

$$T_{\text{budget}} = (400 \text{ units} \times \$40) = \$16{,}000 \text{ for the quarter (constraint-limited)}$$

This differs materially from a naive revenue-based forecast that would simply multiply forecast unit sales by unit margin without checking constraint capacity — a common source of budget variance when traditional forecasting methods are used in a constrained system.

### Common Distortions Avoided by Throughput-Based Forecasting

- **Overhead absorption forecasting**: traditional budgets sometimes forecast producing above sales demand to "absorb fixed overhead" and improve forecasted unit cost; TA forecasting explicitly rejects this because it inflates $I$ without increasing $T$.
- **Margin-based product mix errors**: as shown above, ranking products by gross margin percentage rather than $T/CU$ can lead the forecast to prioritize the wrong products relative to true profit-generating capacity.
- **Departmental spending caps disconnected from constraint needs**: traditional budgets often set flat percentage cuts or increases across departments; TA budgeting instead evaluates each proposed $OE$ change against its effect on constraint throughput.

### Limitations and Considerations

- Throughput Accounting budgeting assumes the constraint can be reliably identified and is reasonably stable over the budget horizon; a shifting or ambiguous constraint (multiple resources near-equally loaded) complicates the ranking-by-$T/CU$ method and may require simulation or more advanced constraint-identification techniques. [Inference: this scenario is acknowledged in TOC literature as more complex and sometimes requires treating capacity as a "wandering bottleneck" case.]
- Forecast accuracy still depends on the quality of demand forecasting for $T$ and reasonable estimation of TVC per unit; TA changes *which* figures are forecast and how they are used, but does not eliminate ordinary forecasting uncertainty.
- Buffer-based Investment budgeting requires reasonably reliable data on process variability; buffer sizing that is too tight under-protects the constraint, while buffer sizing that is too generous re-inflates $I$ unnecessarily.

### Next Steps

- Throughput per constraint-unit ($T/CU$) ranking in multi-constraint and multi-period scenarios
- Buffer management and Buffer Penetration reporting for Investment control
- Capacity elevation decisions: evaluating capital budgeting proposals via the Three Questions
- Rolling forecasts and Drum-Buffer-Rope scheduling integration with financial planning
- Throughput Dollar-Days as a forecast variance and control metric
- Comparing TA-based budgets to activity-based costing (ABC) budgets