## Product Family Definition and Aggregation

### Definition and Purpose

A product family is an aggregation of individual stock-keeping units (SKUs) or end items grouped together because they share similar demand patterns, production resources, planning characteristics, or a common unit of measure for planning purposes. In Sales and Operations Planning (S&OP) and Integrated Business Planning (IBP), product families serve as the primary planning level, sitting above individual SKUs but below the total business/plant level in the planning hierarchy.

The core purpose of aggregation is to make demand and supply planning computationally and organizationally tractable. Forecasting and balancing hundreds or thousands of individual SKUs at a monthly or weekly S&OP cadence is statistically noisy and operationally overwhelming. Aggregating into families smooths demand variability (per the law of large numbers), reduces forecast error at the aggregate level, and aligns planning granularity with the decision-making horizon — S&OP decisions (capacity, headcount, major sourcing) do not require SKU-level precision.

### Planning Hierarchy Position

```mermaid
flowchart TD
    A[Business / Total Company] --> B[Product Group / Division]
    B --> C[Product Family]
    C --> D[Product Subfamily / Planning BOM Group]
    D --> E[SKU / End Item]
    E --> F[Component / Raw Material]

    style C fill:#f5f5f5,stroke:#333,stroke-width:2px
```

The product family level is typically where:

- Executive S&OP volume decisions are made (units, tons, cases, standard hours)
- Rough-Cut Capacity Planning (RCCP) is performed
- Sales forecasts are reconciled with financial plans
- Disaggregation later cascades volumes down to SKU-level Master Production Schedules (MPS)

### Criteria for Grouping SKUs into Families

**Key Points**

- **Common resource consumption**: SKUs that share the same production line, work center, or bottleneck resource are natural aggregation candidates, since capacity planning at the family level must reflect shared constraints.
- **Similar demand pattern**: Items with correlated seasonality, trend, or demand drivers (e.g., same customer segment) aggregate more meaningfully — mixing high-seasonality and flat-demand items in one family distorts the aggregate forecast signal.
- **Common unit of measure**: A family typically needs a consistent planning UOM (units, cases, kilograms, standard labor hours, or "equivalent units") so volumes can be summed meaningfully across SKUs of different sizes or configurations.
- **Common Bill of Material (BOM) structure or planning BOM**: Families often correspond to a "planning BOM" or "super BOM" — a pseudo-BOM representing an average or composite product used to disaggregate the family forecast into option/feature mixes.
- **Marketing/commercial logic**: Product managers, brand teams, and sales organizations often already segment products into families for reporting; aligning S&OP families with commercial families improves cross-functional buy-in during Consensus Demand Review.
- **Sourcing/supplier commonality**: Items sharing critical long-lead-time components may be grouped for supply risk aggregation even if demand patterns differ.

### Aggregation Methods

**1. Simple Unit Aggregation**

When all SKUs in a family share a common, interchangeable unit (e.g., liters of a beverage, meters of cable), volumes are summed directly:

$$V_{family} = \sum_{i=1}^{n} V_i$$

where $V_i$ is the forecast volume of SKU $i$ within the family.

**2. Standard/Equivalent Unit Conversion**

When SKUs differ in size, complexity, or resource consumption, each SKU volume is converted to an equivalent unit using a conversion factor before summing:

$$V_{family} = \sum_{i=1}^{n} V_i \cdot c_i$$

where $c_i$ is the conversion factor for SKU $i$ (e.g., labor-hours-per-unit relative to a base item, or weight-equivalence factor).

**3. Standard Hours / Capacity-Based Aggregation**

Common in RCCP, where each family's volume is translated into required standard hours on a critical resource:

$$H_{required} = V_{family} \times t_{std}$$

where $t_{std}$ is the standard processing time per unit at the bottleneck work center.

**4. Revenue or Value-Based Aggregation**

Used primarily for financial reconciliation in IBP, where dollar value rather than physical units is the aggregation currency — necessary when comparing plans against the financial P&L in the Management Business Review step.

### Disaggregation (The Reverse Process)

Aggregation is only half the mechanism; the family-level plan must eventually be *disaggregated* back to SKU level to drive the Master Production Schedule. This is typically done via a **planning BOM** (also called a "super bill" or "pseudo BOM") using historical or planned percentage mix splits:

$$V_i = V_{family} \times m_i$$

where $m_i$ is the mix percentage for SKU $i$ (with $\sum m_i = 1$), derived from historical sales mix, statistical forecasts, or sales/marketing input.

**Example**

| SKU | Description | Mix % | Family Forecast (units) | Disaggregated SKU Forecast |
| --- | --- | --- | --- | --- |
| SKU-100 | Widget – Red | 40% | 10,000 | 4,000 |
| SKU-101 | Widget – Blue | 35% | 10,000 | 3,500 |
| SKU-102 | Widget – Green | 25% | 10,000 | 2,500 |

This two-way flow (aggregate → plan → disaggregate) is the essence of hierarchical planning consistency in S&OP/IBP.

```mermaid
flowchart LR
    A[SKU-level Historical Demand] --> B[Aggregate to Product Family]
    B --> C[Statistical Forecast at Family Level]
    C --> D[S&OP Consensus / Executive Review]
    D --> E[Approved Family Volume Plan]
    E --> F[Disaggregate via Planning BOM / Mix %]
    F --> G[SKU-level MPS Input]
```

### ERP System Implementation

**Key Points**

- In SAP APO/IBP and SAP S/4HANA, this is implemented via **Characteristics-Based Forecasting (CBF)** or **Product Hierarchies**, where a planning object structure (POS) defines aggregation/disaggregation levels.
- In Oracle Demantra and Oracle Fusion Demand Management, families are modeled through **forecast hierarchies** with defined roll-up/roll-down rules and proportional disaggregation profiles.
- In Kinaxis RapidResponse, aggregation is handled dynamically via **worksheets** built on resource/dimension hierarchies rather than physically stored aggregate records, allowing real-time re-aggregation.
- Most legacy MRP-only systems (without a dedicated S&OP module) require the product family to be maintained as a master data attribute on the item master (e.g., "Product Group" or "MRP Group" field), with aggregation performed in a bolt-on spreadsheet or BI layer. [Inference: exact field naming varies by ERP vendor and version]

**Example** — Item master attribute (generic ERP schema):

| Field | Value |
| --- | --- |
| Item Number | SKU-100 |
| Item Description | Widget – Red |
| Product Family | WIDGET-STD |
| Planning UOM | EA |
| Conversion Factor to Family UOM | 1.0 |
| Mix % (rolling 12-month) | 40% |

### Common Pitfalls

- **Over-aggregation**: Grouping dissimilar demand patterns into one family masks meaningful signal (e.g., a declining product hidden inside a growing family average), leading to poor disaggregated forecasts. [Inference: severity depends on demand variance within the family]
- **Static mix percentages**: Using outdated or infrequently refreshed mix percentages for disaggregation causes SKU-level forecasts to drift from actual demand shifts, particularly for products with short life cycles.
- **Misaligned family definitions across functions**: When Sales, Finance, and Supply Planning use different family groupings, reconciliation in the Executive S&OP meeting becomes difficult — a core reason IBP methodology emphasizes a single, shared hierarchy across all planning views.
- **Ignoring capacity heterogeneity**: Summing units without standard-hour conversion when SKUs consume drastically different capacity can produce a feasible-looking aggregate plan that is infeasible at the resource level.

### Related Topics

- Planning Bills of Material (Super BOMs) and Pseudo-Items
- Rough-Cut Capacity Planning (RCCP)
- Statistical Forecasting Hierarchies and Forecast Consistency
- Demand Segmentation and Forecast Value Added (FVA)
- Disaggregation Logic and Proportional Profiles
- Consensus Demand Review Process
- Master Production Schedule (MPS) Development from Family Plans