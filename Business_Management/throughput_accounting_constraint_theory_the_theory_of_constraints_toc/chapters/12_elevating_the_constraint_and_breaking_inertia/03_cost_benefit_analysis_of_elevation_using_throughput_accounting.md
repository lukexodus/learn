## Cost Benefit Analysis of Elevation Using Throughput Accounting

### Conceptual Foundation

Cost benefit analysis of elevation decisions under Theory of Constraints (TOC) uses Throughput Accounting as its evaluative framework instead of traditional cost accounting methods such as fully-allocated unit costing, standard costing, or conventional payback-period analysis. Elevation — the fourth of the Five Focusing Steps — nearly always requires spending money (overtime premiums, outsourcing fees, additional shift labor, or capital investment), and TOC argues that traditional cost accounting systematically produces misleading signals about whether that spending is justified, because it allocates fixed and overhead costs on a per-unit basis in ways that obscure the true system-level impact of a capacity decision made at a single resource.

### The Three Core Throughput Accounting Measures

Throughput Accounting evaluates every decision, including elevation spending, through three measures:

$$T = \text{Throughput} = \text{Sales Revenue} - \text{Totally Variable Cost (TVC)}$$



$$I = \text{Investment} = \text{Money tied up in the system (inventory, equipment, capital assets)}$$



$$OE = \text{Operating Expense} = \text{All money spent turning Investment into Throughput (labor, overhead, depreciation, etc.)}$$

From these, Net Profit and Return on Investment are derived:

$$NP = T - OE$$



$$ROI = \frac{NP}{I}$$

**Key Points**

- Throughput ($T$) is defined only at the point of sale — work-in-process or finished goods sitting in inventory generates zero throughput until sold, which discourages building unsold inventory even when it would improve traditional cost-accounting efficiency metrics.
- Totally Variable Cost (TVC) includes only costs that vary directly and proportionally with each additional unit sold (typically raw materials and, in some formulations, sales commissions) — direct labor is generally treated as an Operating Expense rather than a variable cost under Throughput Accounting, since most labor cost does not disappear when one fewer unit is produced.
- [Inference] This treatment of labor as largely fixed Operating Expense rather than variable cost is one of the most significant departures from traditional cost accounting and is often the source of the largest divergence between Throughput Accounting and conventional unit-cost conclusions on elevation decisions.

### The Elevation Decision Rule

An elevation option is financially justified under Throughput Accounting when the change in throughput it enables exceeds the change in operating expense (and, for investment-heavy options, when the resulting return on the change in investment is acceptable):

$$\Delta T - \Delta OE > 0 \implies \text{Elevation option increases Net Profit}$$



$$\frac{\Delta T - \Delta OE}{\Delta I} = ROI_{marginal}$$

**Key Points**

- The relevant $\Delta T$ is the throughput generated specifically by the additional capacity the elevation option provides — typically previously unmet market demand that can now be fulfilled — not the total throughput of the resource after the change.
- Elevation options evaluated purely on whether they increase per-unit cost (traditional accounting) can be wrongly rejected even when they are strongly throughput-positive at the system level, because per-unit cost calculations spread fixed overhead across a denominator (units produced) that traditional accounting treats as if overhead were caused by each unit individually, when in fact overhead is often driven by time-based capacity commitments unrelated to unit volume.

### Worked Comparison: Traditional Cost Accounting vs. Throughput Accounting

```mermaid
flowchart TD
    Decision["Elevation Option:
Authorize Overtime at Constraint"] --> TCA["Traditional Cost
Accounting View"]
    Decision --> TA["Throughput Accounting View"]

    TCA --> TCA1["Calculate fully-loaded
unit cost including
overtime wage premium"]
    TCA1 --> TCA2["Unit cost appears higher
than standard cost"]
    TCA2 --> TCA3["Decision: REJECT
(cost per unit increased)"]

    TA --> TA1["Calculate ΔT from
additional units sold
via freed constraint capacity"]
    TA1 --> TA2["Calculate ΔOE from
overtime wage premium only"]
    TA2 --> TA3{"ΔT - ΔOE > 0?"}
    TA3 -->|Yes| TA4["Decision: ACCEPT
(net profit increases)"]
```

**Example**

A constraint resource can produce 100 additional units per week through overtime. Each unit sells for $50 with a totally variable cost of $20, giving a per-unit throughput of $30. The overtime wage premium required to produce these units totals $2,200/week. Standard (non-overtime) fully-allocated cost accounting assigns $35 of overhead and labor cost per unit to this resource, making the overtime-produced units appear to cost $35 (standard) + overtime premium allocation, often exceeding the $50 selling price once overhead is spread across the smaller overtime batch — leading a traditional cost analysis to reject the overtime as "unprofitable."

Throughput Accounting calculation:

$$\Delta T = 100 \text{ units} \times \$30/\text{unit} = \$3{,}000/\text{week}$$



$$\Delta OE = \$2{,}200/\text{week (overtime premium only)}$$



$$\Delta NP = \$3{,}000 - \$2{,}200 = \$800/\text{week net profit increase}$$

The overtime is financially justified: it increases net profit by $800/week, despite appearing "unprofitable" under a per-unit fully-allocated cost view. [Inference] This divergence arises because the fixed overhead being allocated per unit does not actually increase as a direct consequence of running overtime — it was already being incurred regardless, so spreading it across overtime-produced units as though it were caused by them misrepresents the actual incremental cost of the decision.

### Applying the Framework Across Elevation Options

| Elevation Option | Primary ΔT Driver | Primary ΔOE Driver | Primary ΔI Driver |
| --- | --- | --- | --- |
| Overtime | Units sold from freed constraint capacity | Wage premium | None (typically) |
| Additional Shift | Units sold from added capacity | New labor cost, shift coordination overhead | Minimal (occasionally minor equipment/facility cost) |
| Outsourcing | Units sold from combined internal + external capacity | Vendor fees net of any internal cost avoided | None (typically) |
| Capital Investment | Units sold from new permanent capacity | Depreciation, maintenance, added operating labor | Full capital outlay |

**Key Points**

- Options with little or no $\Delta I$ (overtime, outsourcing) can be evaluated using the simpler $\Delta T - \Delta OE > 0$ threshold alone, since there is no meaningful investment base against which to calculate a return.
- Options with substantial $\Delta I$ (capital investment) require the additional $ROI_{marginal} = (\Delta T - \Delta OE) / \Delta I$ calculation, since a small positive net profit gain may still represent a poor return relative to the capital committed, or relative to alternative uses of that capital.
- [Inference] Because reversible options (overtime, outsourcing) usually involve no investment commitment, they generally carry a lower analytical bar for justification and lower downside risk than capital investment, which is one reason TOC guidance typically favors evaluating them first in the elevation sequence.

### Handling Multi-Product or Mixed-Order Elevation Decisions

When elevation capacity will be used across multiple products or customer orders with different margins, the analysis should prioritize the throughput-per-constraint-unit of each candidate use of the additional capacity, not simply the average throughput across all products.

$$Priority = \frac{Throughput\ per\ unit}{Constraint\ time\ per\ unit}$$

**Key Points**

- If elevation capacity is limited (e.g., a fixed number of overtime hours or a fixed outsourcing volume cap), it should be allocated first to the product or order with the highest throughput per constraint-minute, following the same logic used in constraint exploitation and product-mix decisions.
- [Inference] Failing to apply this prioritization — for example, allocating overtime capacity on a first-come, first-served basis rather than by throughput-per-constraint-unit — can result in a technically throughput-positive elevation decision that nonetheless leaves substantial additional profit unrealized compared to an optimally prioritized allocation.

### Common Pitfalls

- **Using fully-allocated unit cost to evaluate elevation options**: Produces systematically biased conclusions by treating largely fixed overhead as if it varied proportionally with the elevation decision, when much of that overhead is unaffected by the decision.
- **Ignoring the ROI-on-investment step for capital-heavy elevation options**: A positive $\Delta NP$ alone does not confirm capital investment is the best use of funds; the marginal ROI should be compared against the organization's cost of capital or alternative investment opportunities.
- **Applying elevation capacity without regard to throughput-per-constraint-unit priority**: Wastes scarce elevated capacity on lower-margin work when higher-margin demand exists and could have captured greater net profit from the same additional capacity.
- **Treating $\Delta OE$ calculations as static over time**: Sustained overtime, extended outsourcing arrangements, or aging capital equipment can see their actual operating expense drift from initial estimates (rising overtime premiums from fatigue-driven inefficiency, escalating vendor pricing, increasing maintenance cost) — [Inference] periodic reassessment of the original cost-benefit calculation is generally advisable for elevation decisions maintained over an extended period, though the appropriate review cadence depends on the specific option and industry context.
- **Conflating Investment reduction with Operating Expense reduction**: Throughput Accounting treats these as distinct categories with different financial implications (Investment ties up capital and affects ROI; Operating Expense is a recurring cost against Net Profit) — conflating them can distort the marginal ROI calculation for capital-heavy elevation options.

**Next Steps**

- Elevation options including overtime, shifts, and outsourcing
- Capital investment as an elevation strategy
- Throughput Accounting fundamentals: Throughput, Investment, and Operating Expense (T, I, OE)
- Product mix optimization by throughput per constraint-minute
- Traditional cost accounting pitfalls in constraint-related decision making
- The Five Focusing Steps and the sequencing rationale for exploitation before elevation