## The Cost Per Unit Fallacy in Constrained Systems

### Definition

This is the specific manifestation of the broader cost-per-unit fallacy that arises when a system contains a binding constraint (bottleneck) — a resource whose capacity is less than the demand placed on it. In this setting, ranking products or orders by their fully-allocated unit cost or unit margin ignores how much of the scarce constraint resource each product consumes, and can lead to a product mix that maximizes reported per-unit profitability while minimizing the total profit the constrained system is actually capable of generating.

A constraint, in Theory of Constraints (TOC) terms, is any resource — a machine, a work center, a skilled labor pool, or even a market/demand limit — whose capacity is lower than the demand placed upon it, such that it governs the maximum output (and thus profit) of the entire system.

### Why Unit Cost Breaks Down Specifically Under a Constraint

Traditional absorption-based unit cost treats all resources as if capacity were interchangeable and freely available: a product's cost is built by summing direct materials, direct labor, variable overhead, and allocated fixed overhead, with no distinction between time spent on a scarce bottleneck resource and time spent on a resource with abundant idle capacity. When a constraint exists, this omission is fatal to decision quality, because the true limiting factor on total system profit is not total cost per unit but *throughput generated per unit of the constraint's limited time*.

### The $T/CU$ Metric

Throughput Accounting replaces unit-cost ranking with Throughput per Constraint Unit:

$$T/CU = \frac{\text{Throughput per unit } (T)}{\text{Time on the constraint per unit}}$$

where

$$T = \text{Sales Price} - \text{Totally Variable Cost}$$

Products should be prioritized for production — and for allocation of scarce constraint time — in descending order of $T/CU$, not in order of lowest unit cost or highest gross margin percentage.

### Worked Example: The Classic Fallacy Trap

A factory has one bottleneck machine with 2,400 minutes of capacity available per week. It makes two products:

| Metric | Product A | Product B |
| --- | --- | --- |
| Selling Price | $100 | $80 |
| Totally Variable Cost | $40 | $20 |
| Throughput ($T$) per unit | $60 | $60 |
| Allocated Fixed Overhead per unit | $30 | $10 |
| Fully Absorbed Unit Cost | $70 | $30 |
| Fully Absorbed Margin | $30 (30%) | $50 (62.5%) |
| Constraint (bottleneck) minutes per unit | 15 min | 30 min |

**Fallacious reasoning based on unit cost/margin:** "Product B has a far better margin (62.5% vs. 30%), so we should prioritize Product B whenever the bottleneck is fully booked."

**Correct reasoning using $T/CU$:**

$$T/CU_A = \frac{\$60}{15 \text{ min}} = \$4.00 \text{ per constraint minute}$$



$$T/CU_B = \frac{\$60}{30 \text{ min}} = \$2.00 \text{ per constraint minute}$$

Product A generates **twice** the Throughput per minute of scarce bottleneck time, despite having the "worse" fully-absorbed margin. If the bottleneck has 2,400 minutes/week and demand exceeds capacity for both products, prioritizing Product A over Product B yields:

$$2{,}400 \text{ min} \times \$4.00/\text{min} = \$9{,}600 \text{ Throughput/week (all Product A)}$$

versus only

$$2{,}400 \text{ min} \times \$2.00/\text{min} = \$4{,}800 \text{ Throughput/week (all Product B)}$$

Following the fully-absorbed-margin ranking (favoring B) would have cut potential system Throughput in half.

### Diagram — Ranking Reversal Under a Constraint

```mermaid
flowchart TD
    A["Traditional Ranking:
Unit Margin %"] --> A1["Product B ranked #1
(62.5% margin)"]
    A --> A2["Product A ranked #2
(30% margin)"]
    B["Throughput Ranking:
T per Constraint Minute"] --> B1["Product A ranked #1
($4.00/min)"]
    B --> B2["Product B ranked #2
($2.00/min)"]
    A1 -.->|Conflicting Conclusion| B1
    style A1 fill:#eecccc,stroke:#aa3333
    style B1 fill:#cceecc,stroke:#33aa33
```

### The Five Focusing Steps and Where This Fallacy Intervenes

The TOC decision process for constrained systems is:

1. **Identify** the system's constraint.
2. **Exploit** the constraint — get maximum Throughput from it without new capital investment (this is where $T/CU$ ranking applies directly).
3. **Subordinate** everything else to that decision — non-constraint resources adjust their pace to support the constraint's optimal schedule, not run at "efficient" local maximum output.
4. **Elevate** the constraint — invest in additional capacity if exploitation and subordination are insufficient to meet demand.
5. **Repeat** — once the constraint moves (or is broken), return to Step 1 and avoid letting inertia (old costing rules, old routing preferences) become the new constraint.

The cost-per-unit fallacy corrupts Step 2 directly: a manager exploiting the constraint using unit-cost or unit-margin rankings will systematically choose the wrong product mix, because unit cost was never designed to reflect scarcity of a single resource — it reflects an average allocation across *all* resources, constrained or not.

### Diagram — Constraint Flow and Decision Point

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="Helvetica, Arial, sans-serif">
<title>Product Mix Decision at the Constraint (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="25" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Where the Fallacy Bites: The Bottleneck Gate (svg_diagram)</text>
<rect x="40" y="80" width="120" height="50" rx="6" fill="#dde6f0" stroke="#335577" />
<text x="100" y="110" font-size="12" text-anchor="middle" fill="#333">Non-Constraint</text>
<text x="100" y="124" font-size="10" text-anchor="middle" fill="#333">(ample capacity)</text>
<rect x="260" y="80" width="140" height="50" rx="6" fill="#f0dede" stroke="#aa3333" />
<text x="330" y="105" font-size="12" text-anchor="middle" fill="#333">Constraint / Bottleneck</text>
<text x="330" y="122" font-size="10" text-anchor="middle" fill="#333">Fixed capacity: 2,400 min/wk</text>
<rect x="480" y="80" width="120" height="50" rx="6" fill="#dde6f0" stroke="#335577" />
<text x="540" y="105" font-size="12" text-anchor="middle" fill="#333">Non-Constraint</text>
<text x="540" y="124" font-size="10" text-anchor="middle" fill="#333">(ample capacity)</text>
<line x1="160" y1="105" x2="260" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="400" y1="105" x2="480" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="330" y="180" font-size="12" text-anchor="middle" fill="#333">Product mix through this gate must be ranked by</text>

<text x="330" y="198" font-size="13" font-weight="bold" text-anchor="middle" fill="`#aa3333`">T / CU — not unit cost or margin %</text>

<text x="330" y="230" font-size="10" text-anchor="middle" fill="#666">System profit is capped by what flows through the narrowest point</text>

</svg>

### Broader Consequences of the Fallacy in Constrained Environments

**Misdirected capital investment.** Managers may approve automation or efficiency projects on non-constraint resources because unit-cost analysis shows "savings," while the actual bottleneck remains unaddressed and system throughput is unchanged — a classic TOC observation that local efficiency improvements away from the constraint do not improve global system performance.

**Mistaken sales incentives.** Sales teams compensated or directed to push high-margin (by absorption costing) products may inadvertently steer demand toward low-$T/CU$ products, degrading total company profit even as individual product "margins" look strong.

**Overtime and expedite decisions distorted.** Accepting overtime or rush costs is only justified when it protects or increases Throughput through the constraint; unit-cost comparisons alone cannot answer whether the incremental Throughput gained exceeds the incremental Operating Expense of the overtime.

**Batch-sizing errors.** Reducing setup frequency on the constraint (larger batches) can increase $T/CU$ realized per week even if it appears to increase per-unit cost via allocated fixed overhead spread differently — another case where unit-cost intuition and constraint-optimal action diverge. [Inference: the direction and magnitude of this effect depends on the specific relationship between setup time, batch size, and constraint capacity in the system being analyzed.]

### Common Pitfalls

- Applying $T/CU$ ranking to a resource that is *not* actually the constraint — the ranking is only valid relative to the specific binding constraint; a different resource's minutes are not scarce in the same way.
- Assuming the constraint is fixed and permanent; once exploited and subordinated to, the constraint can shift to a different resource or to the market itself, requiring the ranking to be recalculated (Step 5 of the Five Focusing Steps).
- Ignoring setup/changeover time on the constraint when calculating minutes-per-unit, which can materially change the $T/CU$ ranking if setup times differ significantly by product.
- Using $T/CU$ rankings to justify dropping a low-ranking product entirely, when in practice minimum order commitments, market strategy, or by-product relationships may make full discontinuation inappropriate even if production priority is lowered.

### Related Topics

- Full absorption costing and overhead allocation
- The Cost Per Unit Fallacy in Production Decisions (general case, unconstrained)
- The Five Focusing Steps of the Theory of Constraints
- Identifying and exploiting the system constraint
- Drum-Buffer-Rope scheduling
- Throughput, Investment/Inventory, and Operating Expense ($T$, $I$, $OE$) framework
- Batch sizing and setup time reduction at the constraint