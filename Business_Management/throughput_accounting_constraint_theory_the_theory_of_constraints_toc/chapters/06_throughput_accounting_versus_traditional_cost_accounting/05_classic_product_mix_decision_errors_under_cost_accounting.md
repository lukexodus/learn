## Classic Product Mix Decision Errors Under Cost Accounting

### Definition

Product mix decision errors occur when management uses traditional cost-accounting figures — fully absorbed unit cost, gross margin percentage, or return on sales — to decide which products to prioritize, promote, discontinue, or allocate limited capacity toward, without accounting for how much of a scarce constraint resource each product actually consumes. Because these accounting figures were not designed to reflect constraint scarcity, they produce a set of recurring, well-documented decision errors, each of which typically reduces total system profit while appearing correct on a standard cost report.

### Error 1: Prioritizing the Highest Gross Margin Percentage Product

**The error:** Ranking products by gross margin % (or fully-absorbed unit profit) and allocating scarce constraint time to the highest-ranked products first.

**Why it fails:** Margin percentage says nothing about how much constraint time is required to earn that margin. A product with a lower margin percentage but much lower constraint-time consumption can generate far more total profit per unit of scarce capacity.

**Correct approach:** Rank by Throughput per unit of constraint time:

$$T/CU = \frac{\text{Sales Price} - \text{Totally Variable Cost}}{\text{Time consumed on the constraint}}$$

This was demonstrated numerically in the constrained-systems cost-per-unit fallacy: a product with a 30% margin but low constraint-minute consumption can outperform a product with a 62.5% margin but high constraint-minute consumption, by a factor of two in total system Throughput.

### Error 2: Dropping "Unprofitable" Products Based on Fully Allocated Cost

**The error:** Discontinuing a product because its fully-absorbed cost report shows negative or thin margin, without checking whether it still generates positive Throughput that covers a portion of common fixed overhead.

**Worked example:**

|  | Product A | Product B | Product C |
| --- | --- | --- | --- |
| Sales Price | $80 | $60 | $50 |
| Totally Variable Cost | $30 | $35 | $20 |
| Throughput ($T$) | $50 | $25 | $30 |
| Allocated Fixed Overhead | $35 | $35 | $35 |
| Fully Absorbed "Profit" | $15 | ($10) | ($5) |

Under fully absorbed costing, Products B and C both look unprofitable and are candidates for discontinuation. But both generate *positive* Throughput ($25 and $30 respectively) that contributes toward covering the company's total fixed Operating Expense. If neither product's discontinuation actually reduces total $OE$ (the fixed overhead persists — rent, salaried staff, depreciation continue regardless), dropping either product removes its Throughput contribution while $OE$ stays the same, directly reducing total Net Profit:

$$NP = \sum T - OE$$

Removing a product with positive $T$ but "negative" absorbed profit reduces $\sum T$ without reducing $OE$, so $NP$ falls — the opposite of the intended effect.

### Error 3: Treating Allocated Fixed Overhead as Avoidable

**The error:** Assuming that because a unit cost report shows $35 of "fixed overhead" attached to a product, eliminating that product eliminates $35 per unit of real cost.

**Why it fails:** The allocation base (direct labor hours, machine hours) simply spreads a company-wide fixed cost across whatever volume happens to be budgeted. Unless discontinuing the product genuinely allows a specific piece of overhead to be eliminated (e.g., closing a dedicated production line, laying off a dedicated supervisor), the fixed cost persists — it is simply re-allocated across the remaining products' unit costs, making the remaining products look *more* expensive, potentially triggering a cascading series of further "unprofitable" product eliminations. This phenomenon is sometimes called a "death spiral" of overhead reallocation.

### Diagram — The Overhead Reallocation Death Spiral

```mermaid
flowchart TD
    A["Product C shows negative
absorbed profit"] --> B["Drop Product C"]
    B --> C["Product C's share of fixed
overhead is now spread across
fewer remaining products"]
    C --> D["Remaining products' unit costs
rise — Product B now looks
unprofitable too"]
    D --> E["Drop Product B"]
    E --> F["Overhead reallocated again —
Product A's cost rises"]
    F --> G["Total system Throughput has
shrunk while total fixed OE
is unchanged"]
    style G fill:#eeccc,stroke:#aa3333
```

### Error 4: Ignoring Which Resource Is the Actual Constraint

**The error:** Applying cost-based prioritization uniformly across all resources, without first identifying which single resource actually limits system output.

**Why it fails:** If capacity is abundant everywhere except one resource, only that resource's consumption pattern matters for product-mix decisions. Optimizing based on labor cost, material cost, or overhead absorption at non-constraint resources has no effect on total system Throughput — the constraint alone determines it. Decisions optimized against the wrong resource can inadvertently *worsen* constraint utilization (e.g., prioritizing a product because it is "cheap" in labor cost while it consumes large amounts of scarce constraint time).

### Error 5: Setting Prices or Accepting Orders Based on Full Cost Plus Markup

**The error:** Rejecting orders priced below "full cost plus standard markup," even when the order would use idle non-constraint capacity and the price exceeds Totally Variable Cost.

**Why it fails:** As shown in the cost-per-unit fallacy analysis, allocated fixed overhead does not disappear if an order is rejected — it simply goes unabsorbed by that particular unit and is spread across others instead. If the order does not consume scarce constraint capacity beyond what is already available, any price above TVC contributes positive Throughput and should generally be evaluated on that basis, subject to non-financial considerations such as channel conflict or long-term price expectations. [Inference: whether accepting a below-"full-cost" order is genuinely advisable also depends on strategic factors — such as effects on regular customers' pricing expectations — that a purely financial TVC comparison does not capture.]

### Error 6: Confusing Batch-Level Efficiency with System-Level Profitability

**The error:** Choosing large production runs of "efficient" products (low setup cost per unit, high labor efficiency) at the expense of smaller runs of high-$T/CU$ products, because the large-run products look better on a standard cost report.

**Why it fails:** Standard cost reports reward minimizing cost per unit through volume, not maximizing constraint-minute Throughput. A product that is "cheap to run in bulk" but has poor $T/CU$ can crowd out higher-value products from scarce constraint time, reducing total profit even as the cost report shows improved efficiency and lower unit costs.

### Comparative Summary Table

| Classic Error | Cost-Accounting Signal | Throughput Accounting Correction |
| --- | --- | --- |
| Prioritize by margin % | Highest margin % wins | Rank by $T/CU$ at the actual constraint |
| Drop "unprofitable" products | Negative fully-absorbed profit | Check if $T$ is positive; check if $OE$ actually falls |
| Treat overhead as avoidable | $X/unit fixed overhead looks removable | Confirm which specific overhead costs are truly eliminated |
| Ignore the constraint | Optimize every resource's local cost | Identify and optimize only around the true constraint |
| Reject below-"full-cost" orders | Price < full cost = reject | Compare price to TVC and check constraint impact |
| Favor large "efficient" batches | Lower cost/unit from volume | Rank by Throughput generated per constraint minute |

### Diagram — Decision Flow to Avoid These Errors

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" font-family="Helvetica, Arial, sans-serif">
<title>Corrected Product Mix Decision Flow (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="25" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Avoiding Classic Product Mix Errors (svg_diagram)</text>
<rect x="230" y="45" width="180" height="45" rx="6" fill="#dde6f0" stroke="#335577" />
<text x="320" y="72" font-size="12" text-anchor="middle" fill="#333">Identify the constraint</text>
<rect x="230" y="115" width="180" height="45" rx="6" fill="#dde6f0" stroke="#335577" />
<text x="320" y="142" font-size="12" text-anchor="middle" fill="#333">Calculate T per product</text>
<rect x="230" y="185" width="180" height="45" rx="6" fill="#dde6f0" stroke="#335577" />
<text x="320" y="212" font-size="12" text-anchor="middle" fill="#333">Calculate T/CU at constraint</text>
<rect x="230" y="255" width="180" height="45" rx="6" fill="#cceecc" stroke="#33aa33" />
<text x="320" y="278" font-size="12" text-anchor="middle" fill="#333">Rank and allocate constraint</text>
<text x="320" y="292" font-size="12" text-anchor="middle" fill="#333">time by T/CU, highest first</text>
<line x1="320" y1="90" x2="320" y2="115" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="320" y1="160" x2="320" y2="185" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="320" y1="230" x2="320" y2="255" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<text x="320" y="330" font-size="10" text-anchor="middle" fill="#666">Never rank by unit cost, margin %, or absorbed overhead</text>

</svg>

### Common Pitfalls

- Applying $T/CU$ ranking without first correctly identifying the true system constraint; ranking by constraint-minute consumption on a non-constraint resource has no bearing on system profit.
- Forgetting to re-evaluate the product mix ranking after the constraint shifts (e.g., after capacity is added at the old constraint, exposing a new one downstream).
- Using $T/CU$ purely mechanically without considering demand limits — even the highest-$T/CU$ product cannot be produced beyond what the market will absorb.
- Failing to distinguish between decisions that genuinely change $OE$ (e.g., closing an entire production line) versus decisions that only reallocate existing fixed overhead on paper.

### Related Topics

- The Cost Per Unit Fallacy in Production Decisions and in Constrained Systems
- Throughput per constraint unit ($T/CU$) and optimal product mix under a bottleneck
- Cost world thinking versus throughput world thinking
- Full absorption costing and overhead allocation
- The Five Focusing Steps of the Theory of Constraints
- Relevant costing and incremental analysis for special orders
- Drum-Buffer-Rope scheduling