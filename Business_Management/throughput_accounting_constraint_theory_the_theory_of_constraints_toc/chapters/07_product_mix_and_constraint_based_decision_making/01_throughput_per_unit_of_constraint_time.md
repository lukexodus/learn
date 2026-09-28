## Throughput per Unit of Constraint Time

### Definition

Throughput per Unit of Constraint Time — commonly denoted $T/CU$ (Throughput per Constraint Unit) — is the central ranking metric in Theory of Constraints (TOC) product-mix decision-making. It measures how much Throughput a product generates for every unit of time (minute, hour) it consumes on the system's binding constraint resource. When a constraint limits total system output relative to demand, $T/CU$ determines the profit-maximizing order in which products should be scheduled through that constraint, and is considered the correct replacement for margin-based or unit-cost-based product prioritization.

### Formula

$$T = \text{Sales Price} - \text{Totally Variable Cost (TVC)}$$



$$T/CU = \frac{T}{\text{Time consumed on the constraint per unit}}$$

Totally Variable Cost includes only costs that change directly and proportionally with each additional unit produced — typically raw materials and any genuinely piece-rate variable cost. Direct labor, overhead, and other operating costs are generally excluded from TVC and instead treated as part of lump-sum Operating Expense ($OE$), since they do not usually change with a single incremental unit in the short run. [Inference: whether direct labor should be included in TVC depends on whether the specific workforce is compensated in a genuinely variable, per-unit way; this varies by organization and should be assessed case by case.]

### Why Time on the Constraint Is the Correct Denominator

A constrained system's total output is bounded by the throughput capacity of its slowest resource relative to demand — the constraint. Since the constraint has a fixed amount of available time in any period, every minute allocated to producing one product is a minute *not* available for producing another. The opportunity cost of constraint time is therefore the single most consequential scarce resource in the entire system, and product prioritization must optimize the return earned on that scarce resource specifically — not on labor cost, not on total production cost, and not on any other resource that has surplus (non-binding) capacity.

$$\text{Maximize } \sum_i (T_i \times \text{Units}_i) \quad \text{subject to} \quad \sum_i (\text{Constraint Time}_i \times \text{Units}_i) \leq \text{Available Constraint Time}$$

This is a classic bounded-resource optimization problem, and the solution — ranking products by $T/CU$ in descending order and allocating constraint time accordingly until either capacity or demand is exhausted — is the TOC-prescribed decision rule for exploiting the constraint (Step 2 of the Five Focusing Steps).

### Worked Example: Ranking Three Products

A bottleneck work center has 3,000 minutes of available capacity per week. Weekly demand exceeds capacity for all three products.

| Product | Price | TVC | $T$ | Constraint min/unit | $T/CU$ | Weekly Demand (units) |
| --- | --- | --- | --- | --- | --- | --- |
| Alpha | $120 | $50 | $70 | 10 min | $7.00/min | 200 |
| Beta | $90 | $30 | $60 | 12 min | $5.00/min | 150 |
| Gamma | $75 | $25 | $50 | 5 min | $10.00/min | 300 |

**Step 1 — Rank by $T/CU$ descending:** Gamma ($10.00) → Alpha ($7.00) → Beta ($5.00)

**Step 2 — Allocate constraint time in that order, up to demand:**

$$\text{Gamma: } 300 \text{ units} \times 5 \text{ min} = 1{,}500 \text{ min used (remaining: } 1{,}500 \text{ min)}$$



$$\text{Alpha: } 200 \text{ units} \times 10 \text{ min} = 2{,}000 \text{ min needed — only } 1{,}500 \text{ min available}$$



$$\text{Alpha producible: } \frac{1{,}500}{10} = 150 \text{ units (remaining: } 0 \text{ min)}$$

Beta receives **zero** allocation this week — all constraint capacity is exhausted by Gamma and partial Alpha production.

**Total weekly Throughput:**

$$(300 \times \$50) + (150 \times \$70) = \$15{,}000 + \$10{,}500 = \$25{,}500$$

A margin-based or unit-cost-based ranking that ignored constraint-minute consumption could easily have prioritized Alpha or Beta first (both have higher absolute $T$ per unit than Gamma), producing a lower total Throughput outcome despite looking equally or more "profitable" on a per-unit basis.

### Diagram — Constraint Time Allocation Waterfall

```mermaid
flowchart TD
    A["Available Constraint Time:
3,000 min/week"] --> B["Rank products by T/CU
descending"]
    B --> C["1st: Gamma ($10.00/min)
Allocate up to demand:
300 units = 1,500 min"]
    C --> D["Remaining: 1,500 min"]
    D --> E["2nd: Alpha ($7.00/min)
Allocate up to demand:
200 units needs 2,000 min
Only 150 units fit = 1,500 min"]
    E --> F["Remaining: 0 min"]
    F --> G["3rd: Beta ($5.00/min)
Zero units this period —
constraint fully consumed"]
    style C fill:#cceecc,stroke:#33aa33
    style G fill:#eeccc,stroke:#aa3333
```

### Diagram — T/CU as the Optimization Objective

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="Helvetica, Arial, sans-serif">
<title>Throughput per Constraint Minute Ranking (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="25" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">T/CU Ranking Drives Allocation Priority (svg_diagram)</text>
<line x1="90" y1="250" x2="580" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="90" y1="250" x2="90" y2="60" stroke="#333" stroke-width="1.5" />
<text x="335" y="280" font-size="12" text-anchor="middle" fill="#333">Product</text>
<text x="35" y="155" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 35 155)">T / CU ($ per minute)</text>
<rect x="140" y="90" width="80" height="160" fill="#33aa33" />
<text x="180" y="270" font-size="12" text-anchor="middle" fill="#333">Gamma</text>
<text x="180" y="80" font-size="12" text-anchor="middle" fill="#333">$10.00</text>
<text x="180" y="235" font-size="10" text-anchor="middle" fill="#fff">Rank 1</text>
<rect x="280" y="138" width="80" height="112" fill="#6699cc" />
<text x="320" y="270" font-size="12" text-anchor="middle" fill="#333">Alpha</text>
<text x="320" y="128" font-size="12" text-anchor="middle" fill="#333">$7.00</text>
<text x="320" y="235" font-size="10" text-anchor="middle" fill="#fff">Rank 2</text>
<rect x="420" y="170" width="80" height="80" fill="#cc6666" />
<text x="460" y="270" font-size="12" text-anchor="middle" fill="#333">Beta</text>
<text x="460" y="160" font-size="12" text-anchor="middle" fill="#333">$5.00</text>
<text x="460" y="235" font-size="10" text-anchor="middle" fill="#fff">Rank 3</text>
</svg>

### Handling Multiple Constraints or Multi-Step Routing

When a product's production route passes through more than one potentially limiting resource, $T/CU$ must be calculated relative to the *actual* binding constraint, not simply the resource with the longest processing time for that specific product. If two candidate resources are both heavily loaded, further analysis (e.g., linear programming for complex multi-constraint systems) may be required to correctly identify which resource truly binds system output, since the constraint can differ depending on the overall product mix being evaluated, not just a single product's routing. [Inference: for most single-clear-bottleneck situations, straightforward $T/CU$ ranking suffices, but the complexity of the correct approach increases in environments with multiple near-equally-loaded resources or highly variable product routings.]

### When Demand — Not Internal Capacity — Is the Constraint

If no internal resource is fully loaded and market demand is below available capacity everywhere, the constraint is the market itself. In this case $T/CU$ ranking against an internal resource is not the relevant decision rule; instead, decisions center on maximizing total $T$ across all sellable volume (since capacity is not the limiting factor) and/or on sales and marketing actions to increase demand, which then may reveal or create an internal constraint once demand grows.

### Relationship to the Five Focusing Steps

$T/CU$ ranking is the operational mechanism for **Step 2: Exploit the constraint** — extracting maximum Throughput from existing constraint capacity without new capital investment. It presumes Step 1 (correctly identifying the constraint) has already been completed; applying $T/CU$ against the wrong resource produces a ranking with no bearing on actual system profit.

### Common Pitfalls

- Calculating $T/CU$ against a resource that only appears busy or important, rather than the resource that is verified to actually bind system output relative to demand.
- Ignoring demand ceilings when allocating constraint time — the highest-$T/CU$ product still cannot be produced beyond what customers will actually buy.
- Failing to include setup/changeover time in the constraint-minutes-per-unit figure, which can materially distort rankings if setup times differ significantly across products.
- Treating a single $T/CU$ ranking as permanent; it must be recalculated whenever prices, costs, product mix demand, or the constraint itself changes.
- Applying $T/CU$ logic in a multi-constraint or demand-constrained environment without adjusting the analysis, since the simple single-constraint ranking rule assumes one clearly binding resource.

### Related Topics

- The Cost Per Unit Fallacy in Constrained Systems
- Classic product mix decision errors under cost accounting
- The Five Focusing Steps of the Theory of Constraints
- Identifying the system constraint
- Throughput ($T$), Investment/Inventory ($I$), Operating Expense ($OE$) framework
- Drum-Buffer-Rope scheduling
- Linear programming approaches to multi-constraint product mix