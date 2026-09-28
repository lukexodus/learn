## ABC Classification and XYZ Analysis

### Overview

ABC Classification and XYZ Analysis are complementary inventory categorization techniques used within MRP and ERP systems to prioritize inventory control effort, allocate planning resources, and determine appropriate replenishment policies. ABC classification segments items by **consumption value** (economic significance), while XYZ analysis segments items by **demand variability** (forecast reliability). Combined into a matrix, these techniques let planners assign differentiated control policies—safety stock levels, review frequency, forecasting methods, and lot-sizing rules—to items based on both their financial importance and the predictability of their demand.

### ABC Classification

#### Underlying Principle

ABC classification applies the Pareto principle (80/20 rule) to inventory: a small percentage of SKUs typically accounts for a large percentage of total consumption value. This is an empirical regularity observed across most inventory populations rather than a fixed law—the exact ratios vary by industry and product mix. [Inference]

#### Classification Categories

- **A items**: Typically ~10-20% of SKUs, accounting for ~70-80% of total consumption value. High-priority items requiring tight control, frequent review, and accurate forecasting.
- **B items**: Typically ~20-30% of SKUs, accounting for ~15-25% of total consumption value. Moderate control with periodic review.
- **C items**: Typically ~50-70% of SKUs, accounting for ~5-10% of total consumption value. Low-priority items managed with simple, low-effort policies (e.g., two-bin systems, high safety stock buffers).

These percentage bands are conventional guidelines, not universal thresholds; organizations often define their own cutoffs based on cumulative value curves. [Inference]

#### Calculation Methodology

**Step 1: Determine annual consumption value per item**

$$AV_i = D_i \times C_i$$

Where $D_i$ is annual demand (units) for item $i$, and $C_i$ is unit cost.

**Step 2: Rank items** in descending order of $AV_i$.

**Step 3: Compute cumulative value and cumulative percentage** of total value.

**Step 4: Assign classes** based on cumulative percentage thresholds (e.g., A up to 80%, B up to 95%, C up to 100%), or based on cumulative % of item count.

**Example:**

| Item | Annual Demand | Unit Cost | Annual Value ($) | % of Total | Cumulative % | Class |
| --- | --- | --- | --- | --- | --- | --- |
| SKU-001 | 500 | $200 | 100,000 | 40.0% | 40.0% | A |
| SKU-002 | 2,000 | $30 | 60,000 | 24.0% | 64.0% | A |
| SKU-003 | 10,000 | $4 | 40,000 | 16.0% | 80.0% | A |
| SKU-004 | 5,000 | $5 | 25,000 | 10.0% | 90.0% | B |
| SKU-005 | 8,000 | $2 | 16,000 | 6.4% | 96.4% | B |
| SKU-006 | 3,000 | $1 | 3,000 | 1.2% | 97.6% | C |
| SKU-007 | 4,500 | $0.50 | 2,250 | 0.9% | 98.5% | C |
| SKU-008 | 3,750 | $1 | 3,750 | 1.5% | 100.0% | C |

Total annual value: $250,000

#### ABC-Based Control Policies

| Class | Review Frequency | Safety Stock Approach | Forecasting Effort | Typical System Method |
| --- | --- | --- | --- | --- |
| A | Continuous / daily | Statistical, tightly calculated | High (advanced models, frequent updates) | Perpetual inventory, MRP-driven |
| B | Weekly / biweekly | Moderate buffer | Medium | MRP with periodic review |
| C | Monthly / quarterly | High buffer, simple rules | Low (or none) | Two-bin, min-max, kanban |

### XYZ Analysis

#### Underlying Principle

XYZ analysis classifies items by the **coefficient of variation (CV)** of demand, measuring how predictable or erratic demand is over time. This determines how much safety stock and forecasting sophistication an item needs, independent of its monetary value.

#### Classification Categories

- **X items**: Low demand variability (CV typically < 0.5). Demand is stable and highly predictable; suited to standard statistical forecasting and lower safety stock.
- **Y items**: Moderate variability (CV typically 0.5–1.0). Demand shows trends or seasonal patterns but remains reasonably forecastable with adjusted models.
- **Z items**: High variability (CV typically > 1.0). Demand is sporadic, irregular, or driven by one-off events; difficult to forecast, requiring higher safety stock or alternative planning approaches (e.g., make-to-order).

CV thresholds vary across organizations and industries; the values above are commonly cited conventions rather than fixed standards. [Inference]

#### Calculation Methodology

**Step 1: Calculate the mean demand** ($\bar{D}$) over a defined period (e.g., monthly demand across 12 months).

**Step 2: Calculate the standard deviation** ($\sigma$) of demand across those periods.

**Step 3: Compute the coefficient of variation**

$$CV = \frac{\sigma}{\bar{D}}$$

**Step 4: Assign X, Y, or Z class** based on CV thresholds.

**Example:**

| Item | Monthly Demand (12 months) | Mean ($\bar{D}$) | Std Dev ($\sigma$) | CV | Class |
| --- | --- | --- | --- | --- | --- |
| SKU-001 | 40,42,38,41,39,40,43,41,39,40,42,38 | 40.25 | 1.54 | 0.038 | X |
| SKU-004 | 300,150,500,100,600,50,400,200,350,80,450,120 | 275 | 178.6 | 0.649 | Y |
| SKU-007 | 0,0,500,0,0,0,1200,0,0,0,0,300 | 166.7 | 366.4 | 2.198 | Z |

#### XYZ-Based Planning Implications

| Class | Demand Pattern | Forecasting Method | Safety Stock Strategy |
| --- | --- | --- | --- |
| X | Stable, low variance | Moving average, exponential smoothing | Low, statistically calculated |
| Y | Trending/seasonal | Trend-adjusted or seasonal models | Moderate, with seasonal buffers |
| Z | Erratic, sporadic | Judgment-based, MTO, or demand sensing | High, or safety-lead-time based |

### Combined ABC-XYZ Matrix

Overlaying both classifications produces a 3×3 (or larger) matrix used to define nine distinct inventory management policies.

```mermaid
quadrantChart
    title ABC-XYZ Policy Matrix (conceptual placement, not to scale)
    x-axis Low Variability --> High Variability
    y-axis Low Value --> High Value
    quadrant-1 AX: Tight control, high forecast investment
    quadrant-2 CX: Simple automated reorder
    quadrant-3 CZ: Loose control, high buffer
    quadrant-4 AZ: High value, high risk - special handling
```

|  | X (Stable) | Y (Variable) | Z (Erratic) |
| --- | --- | --- | --- |
| **A (High Value)** | AX: Tight control, JIT-capable, accurate forecasts | AY: Close monitoring, safety stock + trend forecasting | AZ: High-value & unpredictable — critical risk, consider safety lead time, buffer stock, or MTO with expediting |
| **B (Medium Value)** | BX: Standard MRP control, periodic review | BY: Periodic review with seasonal adjustment | BZ: Elevated safety stock, judgmental forecasting |
| **C (Low Value)** | CX: Automated reorder point, min-max, kanban | CY: Simple reorder with buffer | CZ: Loose control, large buffer or make-to-order, minimal planning effort |

**Key Points:**

- **AX** items justify the highest planning investment (advanced statistical forecasting, JIT, tight safety stock).
- **AZ** items are the most operationally risky: high financial exposure combined with unpredictable demand. These often warrant exception-based management, cross-functional review, or contractual supply arrangements rather than pure algorithmic control.
- **CZ** items are typically managed with the least sophistication (large buffers, simple visual systems) because the cost of stockouts and excess control effort is low relative to value.

### Implementation in ERP/MRP Systems

#### System Configuration

Most ERP systems (SAP, Oracle, Microsoft Dynamics, Infor, NetSuite) support ABC classification as a native materials management function, typically executed as a periodic batch run:

- **SAP**: ABC analysis is run via cycle counting/inventory management modules (e.g., transaction `MC44` for ABC analysis for materials based on consumption or usage value); results are stored in the material master's ABC indicator field.
- **Oracle Cloud SCM / Oracle EBS**: ABC classification is generated through the "ABC Classification" concurrent process, assigning ABC classes based on user-defined compile criteria (e.g., current on-hand value, historical usage).
- **Generic ERP pattern**: The system extracts historical consumption/usage data over a defined horizon, computes annual usage value, ranks items, applies cutoff percentages (configurable), and writes the resulting class to the item master for downstream use in cycle counting, reorder policy assignment, and reporting.

XYZ classification is less universally native as a standard module and is often implemented via:

- Custom calculated fields or analytics/BI layers (e.g., Power BI, SAP Analytics Cloud) computing CV from historical demand tables.
- Custom Z-fields (SAP) or flexfields (Oracle) added to the item/material master to store the XYZ class.
- Third-party demand planning or inventory optimization add-ons that natively support multi-dimensional (ABC-XYZ or ABC-FSN) classification.

Behavior may vary by system version, configuration, and licensed modules; consult current vendor documentation for exact transaction codes and field names. [Unverified]

#### Data Requirements

- Historical consumption/demand data (minimum 12 months recommended for stable CV calculation; longer for seasonal items)
- Unit cost or standard cost data
- Item master records with classification fields enabled
- Defined analysis horizon and refresh cadence (commonly recalculated quarterly or annually, since classifications drift as demand patterns and pricing change)

#### Integration with Other MRP Functions

- **Cycle counting**: A items counted more frequently (e.g., monthly), C items less frequently (e.g., annually)—a direct application of ABC to inventory accuracy programs.
- **Safety stock calculation**: XYZ class often modifies the safety factor or service level target used in safety stock formulas.
- **Lot-sizing policy**: A/X items may use lot-for-lot or dynamic lot-sizing (e.g., Wagner-Whitin); C/Z items may use fixed order quantities or periodic order quantities.
- **Reorder point systems**: CX and CZ items are prime candidates for simplified reorder point or kanban/two-bin systems outside full MRP planning.

### Diagram: ABC-XYZ Classification Process Flow

```mermaid
flowchart TD
    A[Extract historical demand and cost data] --> B[Calculate annual consumption value per item]
    B --> C[Rank items descending by value]
    C --> D[Compute cumulative percentage]
    D --> E[Assign ABC class per cutoff thresholds]

    A --> F[Calculate mean and std dev of periodic demand]
    F --> G[Compute coefficient of variation CV]
    G --> H[Assign XYZ class per CV thresholds]

    E --> I[Combine into ABC-XYZ matrix]
    H --> I
    I --> J[Assign differentiated policies:
    safety stock, review cycle,
    forecasting method, lot sizing]
    J --> K[Update item master classification fields]
    K --> L[Periodic reclassification - quarterly/annually]
```

### Limitations and Considerations

- **Static snapshot risk**: ABC/XYZ classes are calculated from historical data and can lag behind real demand shifts (new product ramp-up, seasonality changes, discontinuations); periodic recalculation is necessary. [Inference]
- **New items lack history**: New SKUs have no consumption history for CV calculation, requiring provisional classification (often defaulted to a conservative class like BY or AZ) until sufficient data accumulates.
- **Single-criterion bias**: ABC alone ignores variability, and XYZ alone ignores value—hence the rationale for combining them. Some organizations extend further with FSN (Fast/Slow/Non-moving) or VED (Vital/Essential/Desirable) analysis for additional dimensions.
- **Threshold sensitivity**: Cutoff percentages for both ABC and XYZ are somewhat arbitrary and should be validated against the specific value/variability distribution of the organization's inventory rather than applied as fixed universal rules. [Inference]

### Related Topics

- Economic Order Quantity (EOQ) and lot-sizing techniques
- Safety stock calculation methods (service-level based, statistical)
- Cycle counting programs and inventory accuracy metrics
- Reorder point (ROP) and reorder quantity systems
- FSN Analysis (Fast/Slow/Non-moving) and VED Analysis (Vital/Essential/Desirable)
- Demand forecasting methods (moving average, exponential smoothing, seasonal decomposition)
- Master Production Schedule (MPS) and its relationship to classification-driven planning
- Kanban and two-bin replenishment systems for low-value/high-volume items