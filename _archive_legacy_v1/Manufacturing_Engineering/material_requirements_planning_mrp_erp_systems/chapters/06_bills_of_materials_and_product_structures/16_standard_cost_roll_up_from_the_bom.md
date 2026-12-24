## Standard Cost Roll Up from the BOM

### Overview

Standard Cost Roll-Up is the process by which an ERP system calculates the total standard cost of a manufactured item by aggregating the costs of all components and operations defined in its Bill of Materials and routing, working bottom-up through every BOM level. The roll-up traverses the indented BOM structure — starting at the lowest-level purchased components and building upward through each sub-assembly to the top-level finished good — accumulating material, labor, and overhead costs at each level. The result is a standard cost that becomes the basis for inventory valuation, variance analysis, pricing decisions, and profitability reporting.

### Why Cost Roll-Up Matters

- **Inventory valuation**: Standard costs value on-hand inventory on the balance sheet under standard costing methodology.
- **Variance analysis**: Actual costs incurred during production are compared against standard cost to generate purchase price variance, usage variance, and labor/overhead variance — key management accounting signals.
- **Pricing and margin analysis**: Product cost is the foundation for setting sell prices and analyzing gross margin by product line.
- **Make vs. buy decisions**: Accurate rolled-up costs inform sourcing strategy comparisons.
- **BOM/routing quality signal**: Unexpected or erratic cost roll-up results often reveal underlying BOM or routing data errors (see BOM Accuracy Auditing).

### Cost Components Aggregated in the Roll-Up

| Cost Element | Source | Description |
| --- | --- | --- |
| Direct Material Cost | BOM component costs × quantity-per | Sum of all purchased/manufactured component costs at each level |
| Direct Labor Cost | Routing operation standard times × labor rate | Labor hours per operation multiplied by the standard labor rate |
| Manufacturing Overhead (Variable) | Overhead rate applied to labor hours or machine hours | Costs that vary with production volume (utilities, indirect materials) |
| Manufacturing Overhead (Fixed) | Overhead rate applied per unit or per labor/machine hour | Costs that do not vary with volume (depreciation, facility costs) |
| Outside Processing Cost | Subcontract/outside operation costs on the routing | Cost of operations performed by external vendors (e.g., plating, heat treat) |
| Setup Cost (if amortized) | Routing setup time × labor rate ÷ standard lot size | Setup cost allocated per unit based on expected run quantity |

### Roll-Up Calculation Logic

For a single BOM level, the rolled cost of a parent item is:

$$C_{parent} = \sum_{i=1}^{n} (Q_i \times C_i) + L_{parent} + OH_{parent} + OP_{parent}$$

Where:

- $Q_i$ = quantity-per of component $i$ required per parent unit
- $C_i$ = rolled standard cost of component $i$ (itself potentially a rolled-up sub-assembly cost)
- $L_{parent}$ = direct labor cost incurred at this level (from routing operations)
- $OH_{parent}$ = overhead applied at this level
- $OP_{parent}$ = outside processing cost at this level

This calculation is recursive: a sub-assembly's $C_i$ is itself the output of running this same formula one level down. The system therefore must roll up starting from the lowest-level (purchased, no-BOM) items and work upward — this is why the process is called a "roll-up" rather than a simple lookup.

### Roll-Up Process Flow

```mermaid
flowchart TD
    A[Identify Lowest-Level Purchased Items] --> B[Assign Purchase Cost / Standard Material Cost]
    B --> C[Roll Up to Next BOM Level]
    C --> D[Add Labor Cost from Routing at This Level]
    D --> E[Add Overhead Cost at This Level]
    E --> F[Add Outside Processing Cost if Applicable]
    F --> G{More Levels Above?}
    G -->|Yes| C
    G -->|No| H[Top-Level Standard Cost Established]
    H --> I[Publish/Freeze as New Standard]
    I --> J[Variance Reporting vs. Actuals Begins]
```

### Worked Example: Multi-Level Roll-Up

Consider a simple two-level assembly:

**Level 0 (Purchased Components)**

| Component | Cost per Unit | Qty per Sub-Assembly |
| --- | --- | --- |
| Bracket-Raw | $1.20 | 2 |
| Fastener-M4 | $0.05 | 6 |
| Wire-Harness | $3.50 | 1 |

**Level 1: Sub-Assembly (SA-100)**

Material cost:

$$(2 \times \$1.20) + (6 \times \$0.05) + (1 \times \$3.50) = \$2.40 + \$0.30 + \$3.50 = \$6.20$$

Add labor (0.25 hr at $28/hr standard rate) and overhead (150% of labor):

$$L = 0.25 \times \$28 = \$7.00 \qquad OH = 1.50 \times \$7.00 = \$10.50$$

Total SA-100 rolled cost:

$$C_{SA\text{-}100} = \$6.20 + \$7.00 + \$10.50 = \$23.70$$

**Level 2: Top-Level Assembly (Assy-4410)** — uses 1× SA-100, plus a purchased housing at $4.80, plus 0.4 hr final assembly labor at $28/hr and 150% overhead:

$$Material = (1 \times \$23.70) + (1 \times \$4.80) = \$28.50$$



$$L = 0.4 \times \$28 = \$11.20 \qquad OH = 1.50 \times \$11.20 = \$16.80$$



$$C_{Assy\text{-}4410} = \$28.50 + \$11.20 + \$16.80 = \$56.50$$

**Example — Final Cost Breakdown**

| Cost Element | Amount |
| --- | --- |
| Material (incl. rolled sub-assembly) | $28.50 |
| Labor | $11.20 |
| Overhead | $16.80 |
| **Total Standard Cost** | **$56.50** |

### Cost Roll-Up Report Structure (Typical)

| Level | Item | Material | Labor | Overhead | Outside Proc. | Total |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | Bracket-Raw | $1.20 | — | — | — | $1.20 |
| 0 | Fastener-M4 | $0.05 | — | — | — | $0.05 |
| 0 | Wire-Harness | $3.50 | — | — | — | $3.50 |
| 1 | SA-100 | $6.20 | $7.00 | $10.50 | — | $23.70 |
| 1 | Housing (purchased) | $4.80 | — | — | — | $4.80 |
| 2 | Assy-4410 (top level) | $28.50 | $11.20 | $16.80 | — | $56.50 |

### Overhead Allocation Methods

**Key Points**

- **Labor-hour based**: Overhead rate expressed as a percentage of direct labor cost or dollars per labor hour — traditional method, simplest to implement.
- **Machine-hour based**: Used in highly automated environments where labor hours poorly represent resource consumption; overhead applied per machine hour on the routing.
- **Activity-Based Costing (ABC)**: Overhead allocated based on cost drivers specific to each activity (number of setups, number of purchase orders, material handling moves) rather than a single volume-based rate; more accurate but significantly more complex to maintain.
- **Fixed vs. variable overhead split**: Many ERP systems allow separate rates for fixed and variable overhead, supporting more granular variance analysis (spending variance vs. volume variance).

### Standard Cost vs. Actual Cost: Variance Types

| Variance Type | Formula (Conceptual) | What It Reveals |
| --- | --- | --- |
| Purchase Price Variance (PPV) | (Actual Price − Standard Price) × Qty Purchased | Procurement price performance vs. standard |
| Material Usage Variance | (Actual Qty Used − Standard Qty per BOM) × Standard Price | Scrap, yield loss, or BOM quantity-per errors |
| Labor Efficiency Variance | (Actual Hours − Standard Hours) × Standard Rate | Production efficiency vs. routing standard times |
| Labor Rate Variance | (Actual Rate − Standard Rate) × Actual Hours | Wage rate differences from standard assumptions |
| Overhead Volume Variance | Difference between applied overhead and budgeted overhead at actual volume | Under/over-absorption of fixed overhead |

### When Cost Roll-Ups Are Executed

- **Scheduled/periodic roll-up**: Typically run at the start of a new fiscal year or standard cost period (annual or semi-annual standard cost setting).
- **Ad hoc roll-up**: Triggered after a significant BOM or routing change (new ECO), major raw material price change, or labor rate revision.
- **Simulation/what-if roll-up**: Run in a non-posting simulation mode to evaluate cost impact of a proposed design or sourcing change before committing to a new standard.
- **New item roll-up**: Executed when a new item is released to establish its initial standard cost before production begins.

### Common Pitfalls

- **Rolling up with an inaccurate BOM**: Any BOM error (see BOM Accuracy Auditing) directly distorts the cost roll-up output; garbage BOM data produces garbage cost data.
- **Stale component costs**: Purchased item costs not updated to reflect current vendor pricing before running the roll-up, causing systematic variance at the PPV level.
- **Circular BOM references**: A structural BOM error where an assembly indirectly references itself, causing the roll-up process to fail or loop indefinitely — most ERP systems include validation to detect this before roll-up execution.
- **Mixing phantom and stocked sub-assemblies incorrectly**: Phantom assemblies (not separately stocked, consumed directly into the parent) require different cost-roll treatment than normal stocked sub-assemblies; misconfiguration can double-count or omit labor/overhead. [Behavior may vary by specific ERP system's phantom item configuration and costing method settings.]
- **Overhead rate not recalibrated after volume changes**: Using an outdated overhead absorption rate after a significant change in production volume, causing systematic over- or under-absorption.
- **Confusing standard costing with actual/average costing outputs**: Reports or KPIs inadvertently blending costing methods, producing misleading margin analysis.

### Related Topics

- BOM Accuracy Auditing
- Engineering Change Management: ECR, ECO, and ECN
- Routing and Standard Time Determination
- Phantom BOM Items and Their Costing Treatment
- Activity-Based Costing (ABC) in Manufacturing
- Purchase Price Variance and Usage Variance Analysis
- Inventory Valuation Methods (Standard, Actual, Moving Average, FIFO)
- Overhead Absorption and Rate Setting
- Make-vs-Buy Cost Analysis