## Capital Budgeting Decisions using Throughput, Investment, and Operating Expense

### Background Refresher

Throughput Accounting evaluates decisions using three measures: **Throughput ($T$)**, the rate at which the system generates money through sales (revenue minus totally variable cost, primarily raw materials); **Investment ($I$)**, the money tied up in inventory, equipment, and other assets the system needs to generate Throughput; and **Operating Expense ($OE$)**, all the money the system spends turning Investment into Throughput. These three measures replace traditional cost-accounting's reliance on fully-absorbed unit cost and local efficiency metrics for evaluating decisions.

### Key Points

- Capital budgeting under Throughput Accounting evaluates a proposed capital expenditure by its effect on **system-wide** $T$, $I$, and $OE$ — not by its effect on the local efficiency or unit cost of the department receiving the investment.
- The central question for any capital investment is: does it elevate the **system constraint**? An investment that adds capacity to a non-bottleneck resource does not increase system Throughput, regardless of how favorably it scores on traditional ROI or payback-period calculations computed in isolation.
- Net Profit ($NP$) and Return on Investment ($ROI$) are derived, not primary, measures in this framework:

$$NP = T - OE$$



$$ROI = \frac{T - OE}{I}$$

- A capital budgeting decision is evaluated by its **delta** to these three measures: $\Delta T$, $\Delta I$, $\Delta OE$, and the resulting $\Delta NP$ and $\Delta ROI$, rather than by an isolated calculation of the new asset's standalone payback period.

### The Decision Framework

For any proposed capital expenditure, Throughput Accounting analysis proceeds through the following questions in order:

1. **Where is the current system constraint?** If the constraint has not been correctly identified, no capital budgeting analysis downstream is reliable, because capacity added anywhere except at the constraint changes little or nothing about system Throughput.
2. **Does the proposed investment act directly on the constraint** (elevating a bottleneck's capacity), or does it act on a non-constraint resource?
3. **If it acts on the constraint**, what is the expected $\Delta T$ from the additional constraint capacity, given current unfulfilled market demand? Throughput can only increase if there is unmet demand the additional capacity can capture; capacity added beyond market demand does not translate into $\Delta T$.
4. **What is the $\Delta I$** — the investment's own purchase cost plus any associated tied-up capital (installation, training, additional inventory needed to feed the new capacity) — and **what is the $\Delta OE$** — the ongoing cost of operating and maintaining the new asset (labor, energy, maintenance contracts)?
5. **Compute $\Delta NP = \Delta T - \Delta OE$ and $\Delta ROI = \Delta NP / \Delta I$**, and compare this against alternative uses of the same capital, including non-capital alternatives such as batch-size reduction or setup-time reduction at the existing constraint, which frequently deliver comparable $\Delta T$ at a fraction of the $\Delta I$.

### Example: Comparing Two Capital Investment Options

A plant identifies its constraint as a heat-treatment furnace running at 100% utilization against unmet market demand. Two options are proposed:

**Option A — New furnace (adds capacity directly at the constraint)**

- Cost (Investment): $500,000
- Additional annual capacity captures: 20,000 additional units/year sold, at a per-unit Throughput (selling price − totally variable cost) of $15/unit
- $\Delta T = 20{,}000 \times \$15 = \$300{,}000$/year
- Additional Operating Expense (extra utilities, an additional operator, maintenance contract): $80,000/year
- $\Delta NP = \$300{,}000 - \$80{,}000 = \$220{,}000$/year
- $\Delta ROI = \$220{,}000 / \$500{,}000 = 44\%$/year

**Option B — Automated packaging line upgrade (a non-constraint resource with existing excess capacity)**

- Cost (Investment): $500,000
- The packaging line was already running at 60% utilization; it is not the constraint, so faster packaging cannot increase the rate at which the heat-treatment furnace (the actual constraint) supplies finished product.
- $\Delta T \approx \$0$ (system Throughput is unchanged, because the bottleneck is unaffected)
- $\Delta OE$: potentially reduced local labor cost at the packaging line, but this reduction is an $OE$ saving, not a $T$ increase
- $\Delta NP$ is limited to whatever $OE$ reduction is realized locally, and $\Delta ROI$ is correspondingly modest or negative once the $500,000 Investment is factored in

**Conclusion**: Traditional accounting might evaluate both options on standalone payback period or the packaging line's local labor-efficiency gain and find Option B superficially attractive due to visible headcount reduction. Throughput Accounting analysis correctly identifies that only Option A affects system-wide $T$, because only Option A elevates the actual constraint. [Inference: the specific dollar figures above are illustrative for demonstrating the calculation method, not derived from a documented real-world case.]

### Diagram: Capital Budgeting Decision Flow (svg_diagram)

```mermaid
flowchart TD
    A["Proposed capital expenditure (svg_diagram)"] --> B{"Does it act on the<br/>current system constraint?"}
    B -->|No| C["Delta T approx 0<br/>Local OE savings only, if any"]
    B -->|Yes| D{"Is there unmet market<br/>demand to absorb new capacity?"}
    D -->|No| E["Delta T approx 0<br/>Capacity added beyond demand"]
    D -->|Yes| F["Compute Delta T from<br/>captured additional sales"]
    F --> G["Compute Delta I<br/>(purchase + install + related WIP)"]
    G --> H["Compute Delta OE<br/>(labor, energy, maintenance)"]
    H --> I["Delta NP = Delta T - Delta OE<br/>Delta ROI = Delta NP / Delta I"]
    I --> J["Compare against alternative<br/>constraint-elevation options"]
```

### Comparison with Traditional Capital Budgeting Metrics

| Traditional Metric | Throughput Accounting Reframing |
| --- | --- |
| Payback period on the asset's own standalone cash flows | $\Delta I / \Delta NP$, where $\Delta NP$ is measured at the **system** level, not the department level |
| Net Present Value (NPV) using department-level cash-flow projections | NPV computed on system-level $\Delta T$, $\Delta OE$ streams; the discount rate mechanics are unchanged, but the cash-flow inputs are constraint-filtered |
| Internal Rate of Return (IRR) on local department savings | IRR computed only on $\Delta NP$ that survives the constraint-elevation test — non-constraint local savings are usually excluded or heavily discounted in the analysis |
| Cost-per-unit-produced improvement | Explicitly de-emphasized; a lower unit cost at a non-constraint resource does not by itself justify the investment |

Note that traditional discounted-cash-flow mechanics (NPV, IRR, discount rates) are not discarded under Throughput Accounting — the *inputs* fed into those formulas are filtered through the constraint-identification step first, so that non-constraint local savings do not masquerade as system-level financial gains.

### Common Pitfalls in Practice

- **Investing at the wrong resource**: The most frequent error is capital expenditure directed at whichever resource shows the highest local utilization or the most visible bottleneck symptom (e.g., a queue that is visually obvious on the shop floor), rather than the resource that is mathematically the true constraint against system-wide demand.
- **Ignoring the "Elevate" step order**: The Five Focusing Steps place capital investment (Elevate) *after* Exploit and Subordinate. Spending capital on the constraint before first exploiting its existing capacity (eliminating idle time, reducing setups, offloading unnecessary work to non-constraints) frequently means the capital expenditure was unnecessary or oversized.
- **Static demand assumption**: $\Delta T$ calculations that assume unmet market demand will remain constant over the investment's life ignore market elasticity and competitive response; this is a genuine forecasting uncertainty rather than a flaw in the T-I-OE method itself. [Inference: the degree of demand-forecast risk is case-specific and cannot be generalized numerically.]

### Related Topics

- The Five Focusing Steps and where capital investment ("Elevate") fits in the sequence
- Throughput Dollar-Days and Investment Dollar-Days as constraint-scheduling and inventory-priority metrics
- Product-mix decisions under a single constraint using Throughput-per-constraint-unit ranking
- Traditional cost-accounting distortions this framework is designed to correct (cost-plus pricing, unit-cost allocation of fixed overhead)
- Building a Strategy and Tactics (S&T) tree to sequence multiple capital投资 decisions across successive constraints