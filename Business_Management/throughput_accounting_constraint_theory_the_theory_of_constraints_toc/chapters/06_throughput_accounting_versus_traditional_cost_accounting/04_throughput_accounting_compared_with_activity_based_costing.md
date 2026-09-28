## Throughput Accounting Compared with Activity Based Costing


### Overview

Throughput Accounting (TA) and Activity-Based Costing (ABC) are both responses to the shortcomings of traditional single-rate absorption costing, but they solve the problem in fundamentally opposite directions. ABC seeks *greater precision* in allocating overhead to products by tracing costs to the specific activities that drive them. Throughput Accounting rejects overhead allocation to units altogether, treating almost all operating cost as a single period expense and instead focusing decision-making on a small number of system-level, constraint-aware metrics. Understanding both — and why they diverge — clarifies what each is actually optimized for.

### Activity-Based Costing: Core Mechanics

ABC refines absorption costing by recognizing that overhead is driven by multiple distinct activities, not a single volume-based measure like direct labor hours. It assigns costs in two stages:

**Stage 1 — Cost pools.** Overhead costs are grouped into pools aligned with activities (e.g., machine setup, quality inspection, material handling, engineering support).

**Stage 2 — Cost drivers.** Each pool is allocated to products using a driver that reflects what actually causes that cost to be incurred (e.g., number of setups, number of inspections, number of purchase orders) rather than a single blanket base like labor hours.

$$\text{Activity Rate} = \frac{\text{Total Cost in Activity Pool}}{\text{Total Activity Driver Volume}}$$



$$\text{Cost Assigned to Product} = \sum (\text{Activity Rate}_i \times \text{Driver Consumption}_i)$$

**Example:** A $120,000 machine-setup cost pool, driven by 400 total setups across all products, yields an activity rate of $300/setup. A low-volume, high-variety product requiring 8 setups/year absorbs $2,400 of setup cost, while a high-volume standardized product requiring 1 setup/year absorbs only $300 — a far more accurate reflection of what actually drives that cost than a labor-hour-based allocation would produce.

### Throughput Accounting: Core Mechanics

TA classifies costs into just three categories and evaluates decisions using system-level metrics rather than product-level unit costs:

$$T = \text{Sales Price} - \text{Totally Variable Cost (TVC)}$$



$$NP = T - OE$$



$$ROI = \frac{NP}{I}$$

Where $T$ is Throughput (the rate at which the system generates money through sales), $OE$ is Operating Expense (all costs required to convert Investment into Throughput, treated as a lump-sum period cost — labor, overhead, depreciation, rent), $NP$ is Net Profit, and $I$ is Investment/Inventory (money tied up in inventory, equipment, and other assets). Product prioritization, especially under a binding constraint, uses:

$$T/CU = \frac{T}{\text{Time consumed on the constraint}}$$

Crucially, $OE$ is never allocated into a unit cost. It is managed and evaluated as a whole, against the Throughput the whole system generates.

### Where They Fundamentally Diverge

| Dimension | Activity-Based Costing | Throughput Accounting |
| --- | --- | --- |
| Treatment of overhead | Traced and allocated to products via multiple activity drivers | Not allocated to products; treated as a single period expense ($OE$) |
| Goal | More *accurate* unit cost per product | Reject the unit-cost paradigm; focus on system-level Throughput |
| Time horizon assumption | Long-run — assumes overhead is ultimately variable with activity | Short-run — most overhead is fixed and does not change with one unit/order |
| Decision focus | Product profitability, pricing, cost reduction by activity | Constraint exploitation, product mix, system-wide profit maximization |
| Complexity/data burden | High — requires extensive activity and driver data collection | Low — requires TVC, constraint time, and system OE only |
| Handles constraints explicitly | No — does not identify or prioritize a binding bottleneck | Yes — constraint identification is central via $T/CU$ |
| Risk of decision distortion | Can still mislead product-mix decisions if fixed activity costs are treated as avoidable per unit | Designed specifically to avoid this by never per-unitizing fixed costs |

### Where ABC Improves on Traditional Costing (and Where It Still Falls Short)

ABC genuinely fixes one major problem with plant-wide absorption costing: it stops assuming all overhead varies with a single volume measure like labor hours, which causes low-volume, high-complexity products to be systematically undercosted and high-volume, simple products to be overcosted under traditional allocation.

However, from a TOC perspective, ABC still commits the core error that Throughput Accounting was designed to eliminate: it treats fixed costs as if they become variable and avoidable at the unit level once "properly" traced to an activity. Even a very precise $300/setup activity rate is still an *average*, built on an assumed volume of setups; if that volume assumption changes, the per-unit assigned cost changes too — the same volume-sensitivity problem that undermines simple absorption costing, just with more granular allocation bases. [Inference: the degree to which this remains problematic in practice depends on how closely a company's actual activity volumes track the volumes assumed when activity rates were calculated.]

### Worked Comparison Example

A company produces two products and must decide which to prioritize when its single laser-cutting machine (the constraint) is fully booked.

| Metric | Product X | Product Y |
| --- | --- | --- |
| Selling Price | $150 | $120 |
| Direct Materials (TVC) | $50 | $40 |
| ABC-Allocated Overhead (setups, inspections, handling) | $60 | $20 |
| ABC Fully-Costed Unit Profit | $40 | $60 |
| Constraint (laser) minutes per unit | 20 min | 8 min |

**ABC-based conclusion:** Product Y shows a higher fully-costed unit profit ($60 vs. $40), suggesting Y should be prioritized.

**Throughput Accounting conclusion:**

$$T_X = \$150 - \$50 = \$100 \qquad T/CU_X = \frac{\$100}{20} = \$5.00/\text{min}$$



$$T_Y = \$120 - \$40 = \$80 \qquad T/CU_Y = \frac{\$80}{8} = \$10.00/\text{min}$$

In this particular case both methods happen to favor Product Y, but only by coincidence of the numbers chosen — the ABC ranking (based on allocated overhead which includes fixed setup/inspection costs) and the TA ranking (based purely on constraint-minute consumption) are derived from entirely different logic and will frequently diverge; a small change in allocated setup cost under ABC (e.g., if Product Y required more frequent setups than assumed) could flip the ABC ranking without changing the true constraint economics at all, since $T/CU$ is unaffected by how fixed overhead happens to be allocated.

### Diagram — Two Philosophies of Overhead

```mermaid
flowchart TD
    OH["Overhead / Operating Expense"] --> ABC["Activity-Based Costing"]
    OH --> TA["Throughput Accounting"]

    ABC --> ABC1["Trace to Activity Pools"]
    ABC1 --> ABC2["Assign via Cost Drivers"]
    ABC2 --> ABC3["Unit Cost per Product"]
    ABC3 --> ABC4["Product-level profitability ranking"]

    TA --> TA1["Kept as single lump-sum OE"]
    TA1 --> TA2["Never allocated to units"]
    TA2 --> TA3["Throughput T = Price - TVC"]
    TA3 --> TA4["T/CU ranking at the constraint"]

    style ABC4 fill:#eeddcc,stroke:#996633
    style TA4 fill:#cceecc,stroke:#33aa33
```

### When Each Approach Is More Appropriate

**ABC tends to be favored for:**

- Long-run strategic cost management and pricing strategy across a broad product portfolio
- Identifying genuinely non-value-added activities for process improvement (a use case closer to operational excellence than short-run decision-making)
- Environments with no single dominant constraint, where overhead diversity across products is the primary cost-distortion issue

**Throughput Accounting tends to be favored for:**

- Short-run production and product-mix decisions, especially when a clear bottleneck exists
- Environments where fixed costs dominate and are not meaningfully avoidable in the relevant decision horizon
- Situations requiring fast, low-data-burden decision rules (accept/reject an order, sequence production, evaluate overtime)

[Inference: many organizations in practice use ABC for long-term strategic costing and pricing while applying Throughput Accounting principles for short-term operational and constraint-related decisions; this dual-use pattern is a common practitioner recommendation rather than a universally mandated standard.]

### Common Pitfalls

- Using ABC-derived "fully costed" unit profitability to make short-term accept/reject or product-mix decisions, reintroducing the cost-per-unit fallacy that ABC's added precision does not actually eliminate.
- Assuming ABC and Throughput Accounting will always agree on product-mix rankings; they frequently diverge once time on a specific constraint resource differs meaningfully from the general activity-driver pattern.
- Treating ABC's activity rates as if they represent truly variable, avoidable costs in the short run, when many activity-pool costs (supervisory salaries, equipment depreciation) remain fixed regardless of activity volume in the near term.
- Believing Throughput Accounting ignores cost management entirely; it does not — it manages $OE$ holistically and still cares about cost control, but refuses to let allocated cost distort constraint-based production decisions.

### Related Topics

- Full absorption costing and overhead allocation
- The Cost Per Unit Fallacy in Production Decisions and in Constrained Systems
- Throughput ($T$), Investment/Inventory ($I$), Operating Expense ($OE$) framework
- Throughput per constraint unit ($T/CU$) and product-mix optimization
- The Five Focusing Steps of the Theory of Constraints
- Cost driver analysis and activity pool design in ABC
- Relevant costing versus fully-allocated costing in decision-making