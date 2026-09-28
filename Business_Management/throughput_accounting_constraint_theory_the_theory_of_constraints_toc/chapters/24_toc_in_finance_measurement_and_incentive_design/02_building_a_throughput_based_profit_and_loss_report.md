## Building a Throughput-Based Profit and Loss Report

### Purpose and Departure from Conventional P&L Structure

A Throughput-based Profit and Loss (P&L) report restructures the standard income statement around TOC's three global measures — Throughput ($T$), Investment/Inventory ($I$), and Operating Expense ($OE$) — rather than around the conventional cost-of-goods-sold and allocated-overhead structure used in absorption costing or standard cost accounting. The defining structural difference is that a Throughput P&L subtracts only **totally variable cost (TVC)** from revenue to arrive at Throughput, then subtracts total **Operating Expense as a single undifferentiated block** — deliberately avoiding the allocation of fixed costs to individual products, departments, or cost centers that characterizes conventional costing methods.

$$T = \text{Sales Revenue} - TVC$$



$$\text{Net Profit} = \sum T - OE$$



$$ROI = \frac{\sum T - OE}{I}$$

This restructuring is not cosmetic — it is designed to eliminate the specific distortions TOC identifies in conventional cost accounting, particularly the practice of allocating fixed overhead to individual products or orders, which produces per-unit "cost" figures that vary depending on volume and allocation methodology rather than reflecting the actual incremental cost of producing one additional unit.

### Defining Totally Variable Cost Precisely

The single most consequential design decision in building a Throughput P&L is correctly defining **totally variable cost** — costs that change directly and proportionally with each additional unit sold or produced, with no allocation judgment involved. Getting this definition wrong (including costs that are not truly variable, or excluding costs that are) undermines the entire report's validity as a throughput-world decision tool.

| Cost Category | Typically Totally Variable (included in TVC)? | Rationale |
| --- | --- | --- |
| Raw materials consumed per unit | Yes | Directly and proportionally tied to each unit produced |
| Purchased components/subassemblies | Yes | Directly tied to unit volume |
| Sales commissions calculated per-unit or per-order | Yes | Scales directly with the specific transaction |
| Per-unit shipping/freight (when directly attributable) | Yes | Varies directly with unit volume shipped |
| Direct labor (hourly production workers) | Generally No, unless genuinely paid per-piece or trivially scalable with output in the short term | Labor is frequently a largely fixed cost in the short term (workers are paid regardless of exact unit count within normal scheduling), making its inclusion in TVC a common and significant point of methodological disagreement |
| Machine depreciation, factory rent, utilities (fixed portion) | No | Does not change with unit-level production volume; belongs in $OE$, not $TVC$ |
| Allocated corporate overhead | No | By definition an allocation, not a genuinely variable cost tied to the specific unit |
| Sales salaries (non-commission portion) | No | Fixed regardless of unit volume; belongs in $OE$ |

**The direct-labor question** is the most commonly debated line item in Throughput P&L construction: strict throughput-accounting practice treats direct labor as part of $OE$ (a largely fixed cost in the short-to-medium term, since headcount does not scale instantaneously with each incremental unit), while some looser adaptations include a variable-labor component in $TVC$ when compensation is genuinely piece-rate or when short-term overtime is directly attributable to specific orders. [Inference] The strict treatment (labor in $OE$) is more consistent with Goldratt's original formulation and is the position more commonly defended in rigorous throughput-accounting literature, though practitioner adaptations vary and this entry does not treat the looser variable-labor treatment as incorrect so much as a documented point of methodological variation requiring explicit, consistent decision within any given organization's report design.

### Report Structure

```mermaid
flowchart TD
    Rev["Sales Revenue
(by product/order/segment)"]
    TVC["Less: Totally Variable Cost
(materials, per-unit commissions,
direct shipping)"]
    T["= Throughput (T)
per product/order/segment"]
    SumT["Sum T across all products/
orders to get Total Throughput"]
    OE["Less: Total Operating Expense
(undifferentiated — labor,
rent, depreciation, admin,
all fixed costs)"]
    NP["= Net Profit"]
    I["Investment/Inventory (I)
(tracked separately, not
subtracted from Net Profit
directly — used for ROI)"]
    ROI["ROI = Net Profit / I"]

    Rev --> TVC --> T
    T --> SumT --> OE --> NP
    NP --> ROI
    I --> ROI
```

### Illustrative Report Layout

| Line Item | Product A | Product B | Product C | Total |
| --- | --- | --- | --- | --- |
| Sales Revenue | $500,000 | $300,000 | $200,000 | $1,000,000 |
| Less: Totally Variable Cost | $150,000 | $180,000 | $60,000 | $390,000 |
| **Throughput (T)** | **$350,000** | **$120,000** | **$140,000** | **$610,000** |
| Throughput % of Revenue | 70% | 40% | 70% | 61% |
|  |  |  |  |  |
| Total Operating Expense (undifferentiated) |  |  |  | $450,000 |
| **Net Profit** |  |  |  | **$160,000** |
|  |  |  |  |  |
| Investment/Inventory (I) |  |  |  | $800,000 |
| **ROI** |  |  |  | **20%** |

**Interpretive note distinguishing this from a conventional product-line P&L**: A conventional absorption-costing P&L would allocate a share of the $450,000 Operating Expense to each product line, potentially making Product B (with the lowest $T$-margin percentage) appear unprofitable on a fully-allocated basis and triggering a discontinuation decision. The Throughput P&L deliberately withholds that allocation, since Product B's $120,000 contribution to covering $OE$ is real and immediate — discontinuing it would not reduce total $OE$ by a proportional amount (since $OE$ is substantially fixed) and would instead directly reduce total $T$ and therefore Net Profit. This is the central decision-quality argument for the Throughput P&L format: it avoids product-discontinuation and pricing decisions driven by allocation artifacts rather than actual incremental financial impact.

### Constraint-Weighted Throughput Analysis

A Throughput P&L becomes substantially more decision-useful when extended to show **$T$ per unit of constraint capacity consumed**, rather than $T$ or $T$-percentage alone, since product mix decisions should prioritize throughput-per-scarce-resource rather than throughput-per-revenue-dollar when a physical constraint is binding:

$$\text{T per constraint-minute} = \frac{T_{\text{product}}}{\text{Constraint-minutes required per unit}}$$

|  | Product A | Product B | Product C |
| --- | --- | --- | --- |
| T per unit | $350 | $400 | $233 |
| Constraint-minutes required per unit | 25 | 40 | 15 |
| **T per constraint-minute** | **$14.00** | **$10.00** | **$15.53** |

This extended view can reverse the apparent priority suggested by $T$-percentage or absolute $T$ alone: in this illustration, Product B shows the highest per-unit $T$ in absolute dollar terms but the lowest $T$-per-constraint-minute, meaning that under constrained capacity, prioritizing Product C (despite its lower absolute $T$) produces more total system throughput per unit of the scarce constraint resource consumed. Building this constraint-weighted view into the P&L structure — rather than stopping at simple $T$ and $T$-percentage — is what connects the report directly to Five Focusing Steps Step 2 (Exploit) decision-making.

### Reconciling with Statutory Financial Statements

A Throughput P&L is generally maintained as an **internal management report**, not a replacement for GAAP/IFRS-compliant statutory financial statements, since external financial reporting requirements typically mandate absorption costing or other standardized methods for inventory valuation and cost-of-goods-sold reporting that a pure Throughput P&L does not follow. Organizations implementing throughput accounting internally commonly maintain both systems in parallel: the Throughput P&L for internal decision-making (pricing, product mix, capacity investment, incentive design) and the conventional statutory P&L for external reporting and compliance, with a reconciliation schedule (translating $OE$-block treatment of labor and overhead back into allocated cost-of-goods-sold format) maintained to satisfy audit and regulatory requirements.

[Inference] This dual-report reconciliation approach is the practical resolution documented across throughput-accounting implementation literature, since replacing statutory reporting methodology entirely is generally not permitted under standard accounting frameworks regardless of internal management-reporting preference — the specific reconciliation schedule format varies by organization and accounting system rather than following one standardized template.

### Building the Report: Implementation Steps

1. **Define totally variable cost explicitly and consistently** across all products or service lines, documenting the specific inclusion/exclusion decision for each cost category (particularly direct labor) so the definition is applied uniformly rather than varying by product or by analyst.
2. **Restructure the chart of accounts or reporting layer** to separate genuinely variable costs from all other costs, since most conventional accounting systems are not natively structured to distinguish totally variable cost from other variable-but-allocated or step-fixed costs.
3. **Calculate $T$ per unit, per order, and per product line**, avoiding any allocation of $OE$ items into these calculations.
4. **Identify the current system constraint** (or confirm no binding physical constraint exists, indicating a market-constraint condition) to determine whether constraint-weighted $T$-per-unit analysis is the relevant decision lens or whether $T$ alone suffices.
5. **Aggregate $T$ across all products/orders and subtract total $OE$** as a single block to arrive at Net Profit, explicitly avoiding department-level or product-level $OE$ allocation.
6. **Track $I$ separately** (inventory value, capital equipment, and other investment) to calculate ROI, recognizing that $I$ reduction is a distinct lever from $T$ increase or $OE$ reduction and should be reported and analyzed as such rather than folded into the Net Profit calculation.
7. **Build a reconciliation schedule** to statutory financial statement format for audit and external-reporting purposes, maintaining the Throughput P&L as an internal decision-support layer rather than a full statutory-reporting replacement.

### Common Implementation Pitfalls

**Silently reintroducing allocated cost into $TVC$**: The most common and most damaging implementation error is including step-fixed or allocated costs (a portion of factory overhead, an averaged labor cost per unit) within the $TVC$ calculation, which reintroduces the exact allocation distortion the Throughput P&L format is designed to eliminate — the report should be periodically audited specifically for this creep.

**Reporting $T$-percentage or absolute $T$ without constraint-weighting when a physical constraint exists**: Presenting only $T$ or $T$-margin percentage, without the constraint-weighted $T$-per-constraint-unit view, can lead product-mix decisions astray whenever a genuine capacity constraint is binding, since $T$-percentage alone does not capture scarce-resource consumption.

**Treating the Throughput P&L as a replacement for, rather than a complement to, statutory reporting**: Attempting to use throughput-accounting figures directly for external financial reporting without the required reconciliation to standard cost-accounting format risks non-compliance with applicable accounting standards.

[Unverified] This entry describes standard throughput-accounting P&L construction methodology as documented in TOC-oriented management accounting literature; it does not cite specific named-company implementation figures, since such figures are typically reported in proprietary consulting or case-study contexts without independent audit.

**Key Points**

- The defining structural feature of a Throughput P&L is subtracting only totally variable cost from revenue to calculate $T$, then subtracting Operating Expense as a single undifferentiated block — deliberately avoiding the fixed-cost allocation to individual products that characterizes conventional absorption costing and that TOC identifies as a source of misleading product-discontinuation and pricing decisions.
- Correctly defining totally variable cost — particularly the treatment of direct labor, which is frequently a point of methodological variation — is the single most consequential design decision, since misclassifying step-fixed or allocated costs as variable reintroduces the distortion the report format is meant to eliminate.
- When a physical constraint is binding, the report should extend beyond simple $T$ and $T$-percentage to show $T$-per-unit-of-constraint-capacity-consumed, since absolute or percentage $T$ alone can produce a misleading product-mix priority relative to actual scarce-resource-constrained system throughput.

**Related Topics**

- Aligning local measurements with global Throughput for the broader measurement-system context this report supports
- Aligning sales incentives with Throughput goals as a downstream application of constraint-weighted $T$ data
- Five Focusing Steps Step 2 (Exploit) decision-making using constraint-weighted throughput analysis
- Value-based selling using Throughput logic for customer-facing application of $T$, $I$, $OE$ concepts
- Manufacturing and Discrete Production Case Studies illustrating product-mix decisions under constraint-weighted throughput analysis