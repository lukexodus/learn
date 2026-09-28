## Throughput Accounting

### Overview

Throughput Accounting (TA) is the management-accounting framework derived from the Theory of Constraints, developed as an explicit alternative to traditional standard-cost accounting for operational decision-making. Where standard cost accounting allocates overhead across products and evaluates decisions based on unit cost and local efficiency variances, Throughput Accounting evaluates decisions based on their impact on three system-level measures — Throughput, Investment, and Operating Expense — always assessed relative to the system's constraint, since only constraint-relevant impacts change actual system-wide financial performance. TA was developed specifically because Goldratt and others argued that traditional cost accounting's allocation-based logic routinely produces decisions (e.g., maximizing local machine utilization, pursuing "optimal" batch sizes to absorb overhead) that are individually rational under cost-accounting rules but actively harmful to overall system throughput.

### Key Points

- TA's three core measures: **Throughput (T)**, **Investment/Inventory (I)**, and **Operating Expense (OE)** — all system-level, not allocated to individual products or work centers.
- **Throughput** is defined narrowly as the rate at which the system generates money through sales — critically, it is **revenue minus totally variable cost (TVC)**, not revenue minus fully allocated cost, and a unit only contributes to Throughput once it is *sold*, not merely produced.
- TA deliberately **avoids allocating fixed overhead to individual products**, treating nearly all costs other than truly variable costs (primarily raw materials) as a single lump Operating Expense incurred to run the system as a whole, regardless of product mix.
- Because Throughput is generated only by the constraint's output (in a constraint-limited system), TA directs all product-mix, pricing, and investment decisions toward maximizing **Throughput per unit of constraint time**, not toward minimizing per-unit fully-allocated cost.
- TA is frequently positioned as the accounting counterpart to the Five Focusing Steps and Drum-Buffer-Rope: while DBR governs physical scheduling around the constraint, TA governs the financial decision logic (pricing, product mix, make-vs-buy, capital investment) around that same constraint.

### The Three Core Measures

$$T = \text{Sales Revenue} - TVC$$

Where $TVC$ (Totally Variable Cost) is cost that varies directly and immediately with each unit sold — almost always limited to raw material and directly purchased components; labor and most overhead are explicitly **excluded** from TVC in TA (treated instead as part of Operating Expense), because in the short-to-medium term, direct labor and overhead do not vary unit-by-unit with sales volume the way raw material does.

$$I = \text{Money tied up in inventory, equipment, and other assets the system owns}$$

Investment ($I$) includes raw material, WIP, and finished goods inventory valued at TVC only (not at fully absorbed cost, avoiding the standard-costing practice of capitalizing labor/overhead into inventory value), plus capital equipment and facilities.

$$OE = \text{All money the system spends to convert Investment into Throughput}$$

Operating Expense ($OE$) is the sum of all costs other than TVC — direct labor, indirect labor, utilities, depreciation, rent, administrative costs — treated as a single period expense not allocated to individual units or products.

### Derived Financial Metrics

$$Net\ Profit = T - OE$$



$$ROI = \frac{T - OE}{I}$$



$$Productivity = \frac{T}{OE}$$



$$Inventory\ Turns = \frac{T}{I}$$

Note the structural contrast with traditional accounting: traditional net income calculations typically compute Revenue − COGS (where COGS includes allocated labor/overhead), whereas TA computes $T - OE$ where $T$ itself already nets out only truly variable cost, and $OE$ is a single lump-sum figure independent of product mix or volume decisions.

### Throughput per Constraint Unit — The Core Decision Metric

Because system throughput is capped by the constraint's capacity, TA's central decision-making tool for product mix, pricing, and prioritization is **Throughput per unit of constraint time**, not per-unit profit margin calculated via traditional allocated costing:

$$T/CU = \frac{T_{product}}{Constraint\ Time\ Required_{product}}$$

When multiple products compete for limited constraint capacity, TA prescribes ranking and prioritizing products by $T/CU$ (highest first) — a product with a lower per-unit margin under traditional costing can be the *more* profitable choice system-wide if it consumes very little constraint time relative to its throughput contribution, and vice versa. This is the single most consequential departure from traditional cost-accounting-driven product-mix decisions.

```mermaid
flowchart TD
    A["Multiple products compete<br/>for constraint capacity (svg_diagram)"] --> B[Calculate T per unit<br/>Revenue minus TVC]
    B --> C[Calculate constraint time<br/>required per unit]
    C --> D["Rank products by<br/>T / Constraint-Time"]
    D --> E[Allocate constraint capacity<br/>to highest T/CU products first]
    E --> F[Traditional 'high margin' products<br/>may rank LOWER if constraint-time-heavy]
```

### Throughput Accounting vs. Traditional Cost Accounting

| Dimension | Traditional (Standard/Absorption) Costing | Throughput Accounting |
| --- | --- | --- |
| Overhead treatment | Allocated to products via cost drivers (labor hours, machine hours) | Not allocated; treated as lump-sum Operating Expense |
| Inventory valuation | Fully absorbed cost (material + labor + overhead) | TVC only (materials/direct purchases) |
| Product profitability metric | Gross margin per unit (revenue − fully allocated cost) | Throughput per unit of constraint time |
| Decision bias risk | Favors maximizing local machine/labor utilization and large batch sizes to "absorb" fixed overhead | Favors maximizing constraint throughput; may deliberately leave non-constraint resources idle |
| Variance reporting | Labor efficiency variance, overhead absorption variance, purchase price variance | Minimal variance reporting; focus on T, I, OE trend and constraint T/CU ranking |
| Common unintended consequence | "Cost-efficient" decisions (e.g., large batches, high machine utilization) that increase system WIP/lead time without increasing actual throughput | Requires organizational comfort with intentionally idle non-constraint capacity |

### Why Traditional Costing Can Mislead Production Decisions

A classic TOC critique: traditional cost accounting allocates fixed overhead per unit based on labor or machine hours, making each unit's *reported* cost dependent on production volume — producing more units "absorbs" more fixed cost per unit, making unit cost *appear* lower, incentivizing overproduction of high-volume/low-complexity items even when they consume disproportionate constraint time relative to their contribution margin. TA removes this distortion entirely by never allocating overhead to units in the first place, evaluating every mix/pricing/investment decision solely on its incremental effect on system-wide $T$, $I$, and $OE$.

### Integration with MRP/ERP Systems

- **Costing module configuration conflict**: Most commercial ERP costing modules default to standard or actual absorption costing (material + labor + overhead allocation) for inventory valuation and margin reporting — full native support for Throughput Accounting's TVC-only valuation is uncommon in mainstream ERP costing modules, so organizations adopting TA typically run **parallel reporting**: standard ERP costing for statutory/financial reporting (GAAP/IFRS compliance generally requires absorption or similar costing for external reporting) alongside a separate TA-based decision-support report or spreadsheet for internal product-mix and pricing decisions.
- **Product-mix decision support outside standard MRP logic**: Standard MRP does not natively rank planned orders by $T/CU$; where constraint-aware product-mix prioritization is required, it is typically implemented as a custom report or an APS (Advanced Planning and Scheduling) overlay pulling BOM/routing data (to calculate constraint time per unit) and sales order/pricing data (to calculate $T$ per unit) from the ERP.
- **Make-vs-buy and capital investment evaluation**: TA reframes standard ERP-generated make-vs-buy cost comparisons (which typically compare fully-allocated internal cost against purchase price) by instead asking whether internal production consumes scarce constraint time better deployed on higher-$T/CU$ products — a decision lens not natively supported by standard ERP cost-comparison reports.
- **Inventory valuation divergence**: Because TA values inventory at TVC only while most ERP inventory modules value it at standard/absorbed cost for balance-sheet purposes, organizations must reconcile the two views rather than expect the ERP's native inventory valuation to directly support TA decision-making.

### Worked Example

A plant's single constraint is a heat-treatment furnace with 400 hours/week available capacity. Two products compete for furnace time:

|  | Product A | Product B |
| --- | --- | --- |
| Selling price/unit | $120 | $85 |
| Raw material (TVC)/unit | $40 | $20 |
| Furnace (constraint) time/unit | 0.8 hr | 0.3 hr |
| Weekly demand | 300 units | 500 units |

$$T_A = 120 - 40 = \$80/unit \qquad T_B = 85 - 20 = \$65/unit$$

Traditional costing (comparing margin per unit) would likely favor Product A ($80 margin vs. $65). But ranking by **Throughput per constraint hour**:

$$T/CU_A = \frac{80}{0.8} = \$100/hr \qquad T/CU_B = \frac{65}{0.3} = \$216.67/hr$$

Product B generates **more than double** the throughput per hour of scarce furnace time. Given 400 hours/week available: fully meeting Product B's demand (500 units × 0.3 hr = 150 hrs) leaves 250 hours for Product A (250 ÷ 0.8 = 312 units, exceeding A's 300-unit demand — so both demands can actually be met in this case). Weekly Throughput:

$$T_{total} = (300 \times 80) + (500 \times 65) = 24{,}000 + 32{,}500 = \$56{,}500/week$$

Had the plant instead prioritized Product A first (following traditional per-unit-margin logic) in a capacity-constrained scenario where not all demand could be met, it would have generated less total system throughput than prioritizing by $T/CU$ — this is the central illustrative case TA uses to demonstrate why per-unit margin ranking can misallocate scarce constraint capacity.

### Common Pitfalls

- Ranking products by traditional per-unit gross margin rather than Throughput per unit of constraint time, leading to product-mix decisions that reduce total system throughput despite appearing individually profitable.
- Attempting to fully replace statutory/GAAP-compliant absorption costing with TA reporting — TA is a decision-support framework, not typically a substitute for required external financial reporting standards.
- Applying $T/CU$ ranking without first correctly identifying the actual system constraint — the metric is only meaningful relative to the resource that is genuinely capacity-constrained; ranking against a non-constraint resource's time provides no valid prioritization signal.
- Continuing to chase local labor/machine efficiency variances (a standard-costing artifact) as a performance metric for non-constraint resources, which conflicts directly with TOC's subordination principle.
- Assuming TVC is limited to raw materials in every context without examining whether other costs (e.g., sales commissions, certain outsourced processing) also vary directly and immediately with each unit sold in the specific business being analyzed.

### Related Topics

- Five Focusing Steps and constraint-focused decision prioritization
- Drum-Buffer-Rope (DBR) scheduling and the physical/financial linkage
- Standard costing, variance analysis, and absorption costing fundamentals
- Product-mix optimization under capacity constraints
- Make-vs-buy decision frameworks
- Activity-Based Costing (ABC) as an alternative overhead-allocation approach for comparison