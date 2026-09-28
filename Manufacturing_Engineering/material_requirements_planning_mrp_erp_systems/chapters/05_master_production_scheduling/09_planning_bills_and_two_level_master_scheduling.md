## Planning Bills and Two Level Master Scheduling

### Definition and Purpose

Two-Level Master Scheduling is a master scheduling methodology designed for products with high configuration variety, in which the schedule is built at two distinct levels: a super/planning bill level (representing options, modules, or common components) and a final assembly/finished-item level. The technique directly addresses the combinatorial explosion problem introduced in Master Scheduling Units — when the number of possible finished-good combinations is too large to forecast or schedule individually, but the underlying set of options or modules is limited and manageable, two-level master scheduling allows accurate planning at the module level while deferring final configuration decisions to actual customer order receipt.

A **Planning Bill of Material** (also called a super bill, pseudo bill, or planning package) is the structural device that enables this: an artificial BOM-like structure with a fictitious "parent" (often representing a generic base model or an entire product family) whose "components" are the actual options/modules, each carried at a planned usage percentage rather than a fixed per-unit quantity.

### Two-Level Master Scheduling Structure

```mermaid
flowchart TD
    A[Level 1: Super/Planning Bill<br/>Base Model - MPS Scheduled Here] --> B[Option Category: Color]
    A --> C[Option Category: Engine]
    A --> D[Option Category: Trim]
    B --> B1[Red - 40%]
    B --> B2[Blue - 35%]
    B --> B3[Green - 25%]
    C --> C1[Standard - 70%]
    C --> C2[Performance - 30%]
    D --> D1[Base - 60%]
    D --> D2[Premium - 40%]
    E[Level 2: Final Assembly Schedule<br/>Actual Customer Order Configuration] -->|Triggered by real order| F[Specific Finished Configuration Built]
```

**Key Points**

- **Level 1 (Planning/Super Bill Level)**: The MPS is actually scheduled here, at the base model or option/module level — this is where forecasting occurs and where the item-level plan reconciles back to the product family volume approved in S&OP.
- **Level 2 (Final Assembly Level)**: Not separately forecast; final assembly is triggered directly by actual customer orders specifying the exact configuration desired, drawing on the modules/options already planned and available from Level 1.
- The term "two-level" refers specifically to this split: forecast-driven planning at the option/module level, and order-driven execution at the final configuration level — directly implementing the decoupling point concept discussed in the MPS purpose/role topic.

### Structure of a Planning Bill

**Key Points**

- Unlike a standard manufacturing BOM (which reflects actual physical assembly quantities, e.g., "4 wheels per unit"), a planning bill's "components" are assigned a **usage percentage** reflecting historical or planned option mix, and these percentages within an option category sum to 100%.
- The planning bill's fictitious parent item typically has **no independent physical existence** — it is never actually built; it exists purely as a forecasting and scheduling artifact used to disaggregate an aggregate quantity down to option-level planned quantities.
- Different option categories (color, engine, trim, in the earlier example) are typically modeled as **independent** planning bill branches, since a real order can combine any option from one category with any option from another — this independence is what keeps the total number of planning bill "components" manageable (additive across categories) rather than combinatorial (multiplicative across categories).

**Example — Planning Bill Structure with Percentages:**

| Level | Item | Type | Usage % |
| --- | --- | --- | --- |
| 0 | Base Model XJ-100 (planning parent) | Pseudo/Planning item | 100% (of forecast volume) |
| 1 | Color: Red | Option | 40% |
| 1 | Color: Blue | Option | 35% |
| 1 | Color: Green | Option | 25% |
| 1 | Engine: Standard | Option | 70% |
| 1 | Engine: Performance | Option | 30% |
| 1 | Trim: Base | Option | 60% |
| 1 | Trim: Premium | Option | 40% |

If the MPS quantity for Base Model XJ-100 is 200 units in a given week, the planning bill disaggregates this into planned option quantities:

$$PlannedQty_{option} = MPS_{parent} \times UsagePercent_{option}$$



$$PlannedQty_{Red} = 200 \times 0.40 = 80$$



$$PlannedQty_{PerformanceEngine} = 200 \times 0.30 = 60$$

### The Two-Level Scheduling Process Flow

```mermaid
flowchart LR
    A[SOP Family Forecast] --> B[Disaggregate to Base Model MPS]
    B --> C[Explode through Planning Bill]
    C --> D[Planned Module/Option Quantities]
    D --> E[Procure and Build Modules to Plan]
    F[Actual Customer Order: Specific Configuration] --> G[Final Assembly Schedule]
    E --> G
    G --> H[Configured Finished Unit Shipped]
```

**Key Points**

- Modules and options are procured and/or subassembled to the Level 1 plan **ahead of** actual customer orders, since their lead time typically exceeds the delivery lead time customers are willing to accept.
- Final assembly — combining the specific customer-selected options into the finished configuration — is a comparatively short-lead-time step, occurring only after the actual order is received, which is what allows the business to offer high configuration variety without carrying finished-goods inventory for every possible combination.
- This structure is the operational foundation of the **Assemble-to-Order (ATO)** manufacturing strategy: the "assemble" step is order-triggered, while everything upstream of it is forecast-driven.

### Benefits of Two-Level Master Scheduling

**Key Points**

- **Forecast accuracy improvement**: Forecasting at the option/module level, where each option typically has meaningfully higher volume than any single finished-good combination, benefits from the same statistical smoothing logic that favors aggregation generally (a direct parallel to Product Family Definition and Aggregation, applied one level down in the product structure).
- **Reduced finished-goods inventory**: Because finished configurations are not pre-built and stocked, working capital tied up in finished goods inventory is substantially reduced compared to a pure Make-to-Stock approach across a highly configurable product line.
- **Maintained delivery responsiveness**: Since modules/options are already available when the order arrives, only the shorter final assembly lead time is exposed to the customer, allowing competitive delivery times despite high configuration variety.
- **Simplified master scheduling volume**: Scheduling and forecasting perhaps 20–30 individual options across several categories is vastly more manageable than attempting to schedule potentially thousands of unique finished-good combinations individually.

### Maintaining and Updating Planning Bill Percentages

**Key Points**

- Usage percentages should be derived from and periodically refreshed against actual historical order mix data, since customer preferences shift over time (a new color option gaining popularity, an older engine option declining) — stale percentages cause systematic over- or under-planning at the module level even while the aggregate base-model forecast remains accurate.
- Percentage updates are typically reviewed on a periodic cadence (e.g., quarterly or aligned with a demand review cycle) rather than continuously, to avoid introducing excessive schedule nervousness at the module level from short-term mix fluctuations.
- Statistical forecasting techniques can be applied directly to historical option-level order data (rather than deriving percentages solely as a fixed split of the base model forecast) in more mature implementations, allowing each option's mix percentage to itself reflect trend or seasonality rather than being treated as static. [Inference: the sophistication of percentage-setting methodology varies by organization and system capability]

### Two-Level Master Scheduling vs. Single-Level Scheduling

| Aspect | Single-Level (End Item) Scheduling | Two-Level (Planning Bill) Scheduling |
| --- | --- | --- |
| Forecast granularity | Individual finished SKU | Option/module level |
| Appropriate product variety | Low to moderate configuration count | High/combinatorial configuration count |
| Finished goods inventory | Often held to support MTS delivery speed | Minimal; final assembly is order-triggered |
| Forecast accuracy per unit forecast | Degrades as SKU count grows and per-SKU volume shrinks | Benefits from aggregation at option level |
| Manufacturing strategy fit | Make-to-Stock | Assemble-to-Order, Configure-to-Order |

### Common Pitfalls

- **Modeling option categories as dependent when they're actually independent**: Incorrectly structuring the planning bill to reflect fixed finished-good combinations (rather than independently combinable categories) reintroduces the combinatorial explosion the technique is meant to avoid.
- **Neglecting percentage maintenance**: As noted, allowing usage percentages to go stale relative to actual evolving customer preference is one of the most common and consequential planning bill maintenance failures.
- **Underestimating final assembly lead time in customer promising**: If the final assembly step's actual lead time (however short) is not properly reflected in Available-to-Promise/Capable-to-Promise logic, delivery commitments can be made that don't account for the real, if brief, configuration-to-shipment time.
- **Applying two-level scheduling to genuinely low-variety products**: Introducing planning bill complexity for products that don't actually face combinatorial variety adds unnecessary planning overhead without the forecast-accuracy or inventory benefits the technique is designed to deliver.

**Conclusion**

Two-Level Master Scheduling, enabled by the planning bill structure, resolves the fundamental tension between high product configuration variety and manageable, accurate forecasting by scheduling at the option/module level (where volume and forecastability are favorable) while deferring the actual finished-configuration decision to real customer orders at final assembly. This structure is foundational to Assemble-to-Order and Configure-to-Order manufacturing strategies and directly extends the aggregation principles established at the product family level down into the master scheduling process itself.

### Related Topics

- Master Scheduling Units: Product Families, End Items, and Options
- Purpose and Role of the Master Production Schedule
- Available to Promise Logic: Discrete and Cumulative
- Capable to Promise
- Product Family Definition and Aggregation
- Assemble-to-Order and Configure-to-Order Manufacturing Strategies