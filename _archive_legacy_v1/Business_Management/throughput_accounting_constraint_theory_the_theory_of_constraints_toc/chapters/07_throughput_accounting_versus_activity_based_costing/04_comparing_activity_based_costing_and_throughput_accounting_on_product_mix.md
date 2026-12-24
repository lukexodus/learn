## Comparing Activity Based Costing and Throughput Accounting on product mix


### Overview

Product mix decisions — which products to produce, in what quantities, when total demand exceeds available capacity — provide the sharpest point of comparison between Activity Based Costing and Throughput Accounting, because the two frameworks can produce directly contradictory rankings from the same underlying operational data. This section consolidates the mechanics of each approach applied to a single shared numerical scenario, to make the divergence and its causes explicit, building on the individual treatments in Core Principles of Activity Based Costing, Ranking and Selecting Product Mix Through a Bottleneck, and TOC critiques of cost driver allocation logic.

### The Two Methodologies Restated

**ABC's product mix approach**: Compute a fully allocated unit cost for each product by tracing direct costs plus activity-driven overhead (via resource and activity cost drivers across the cost hierarchy), then rank products by resulting margin per unit or margin percentage to decide priority when capacity is scarce.

**Throughput Accounting's product mix approach**: Compute Throughput per unit ($T = \text{Price} - TVC$) for each product, divide by the time each product consumes on the system's binding constraint, and rank products by this Throughput per constraint unit (T/CU) ratio, filling capacity from the highest ratio downward.

### Shared Scenario for Direct Comparison

A plant produces three products on **Machine Z**, the sole binding constraint, with **1,800 minutes/week** of available capacity. Annual overhead (indirect labor, equipment depreciation, utilities) totals $450,000, driven substantially by machine setups: 900 setups/year across all products, giving an ABC Activity Driver Rate of $500/setup.

| Product | Price | Direct Material (TVC) | Machine Z min/unit | Setups req'd/week | Weekly Demand |
| --- | --- | --- | --- | --- | --- |
| D | $90 | $30 | 12 | 2 | 80 units |
| E | $70 | $25 | 6 | 3 | 150 units |
| F | $150 | $50 | 20 | 1 | 60 units |

**ABC allocated setup cost per unit** (setup cost ÷ weekly demand, illustrating the batch-cost-per-unit mechanism from the cost hierarchy):

- D: (2 × $500) / 80 = $12.50/unit
- E: (3 × $500) / 150 = $10.00/unit
- F: (1 × $500) / 60 ≈ $8.33/unit

**ABC fully allocated margin per unit** = Price − Direct Material − Allocated Setup Cost:

- D: $90 − $30 − $12.50 = **$47.50**
- E: $70 − $25 − $10.00 = **$35.00**
- F: $150 − $50 − $8.33 = **$91.67**

**ABC ranking (descending margin per unit)**: F ($91.67) > D ($47.50) > E ($35.00)

**Throughput per unit** ($T = \text{Price} - TVC$):

- D: $90 − $30 = $60
- E: $70 − $25 = $45
- F: $150 − $50 = $100

**T/CU** (Throughput ÷ Machine Z minutes/unit):

- D: $60 / 12 = **$5.00/min**
- E: $45 / 6 = **$7.50/min**
- F: $100 / 20 = **$5.00/min**

**Throughput Accounting ranking (descending T/CU)**: E ($7.50) > D ($5.00) = F ($5.00)

### The Rankings Directly Contradict Each Other

**Key Point**: ABC ranks Product F as the single most attractive product; Throughput Accounting ranks Product E highest and places F in a tie for last. This is not a rounding artifact — it reflects the two frameworks measuring fundamentally different things. ABC's margin per unit contains no reference to constraint-minute consumption at all; Product F's high nominal margin is achieved in part by consuming 20 minutes of the scarce Machine Z resource per unit, more than any other product, a fact entirely invisible in the $91.67 margin figure.

### Resulting System Throughput Under Each Ranking

**If capacity is allocated per the ABC ranking (F, then D, then E)**:

1. F: 60 units × 20 min = 1,200 min. Remaining: 1,800 − 1,200 = 600 min.
2. D: 600 min / 12 min per unit = 50 units producible (out of 80 demanded).
3. E: 0 minutes remain.

$$T_{ABC-guided} = (60 \times \$100) + (50 \times \$60) + (0 \times \$45) = \$6{,}000 + \$3{,}000 + \$0 = \$9{,}000/\text{week}$$

**If capacity is allocated per the T/CU ranking (E, then D and F tied — allocate proportionally or by secondary criterion)**:

1. E: 150 units × 6 min = 900 min. Remaining: 1,800 − 900 = 900 min.
2. D and F are tied at $5.00/min; splitting remaining 900 minutes toward D first (arbitrary tie-break): D: 80 units × 12 min = 960 min — exceeds remaining capacity, so D is capped at 900/12 = 75 units, consuming all remaining capacity; F receives 0 additional minutes under this tie-break.

$$T_{TOC-guided} = (150 \times \$45) + (75 \times \$60) + (0 \times \$100) = \$6{,}750 + \$4{,}500 + \$0 = \$11{,}250/\text{week}$$

**Result**: The T/CU-guided mix generates **$2,250/week more Throughput** ($11,250 vs. $9,000) than the ABC-guided mix, despite using the identical constraint capacity, identical prices, and identical cost structure. [Inference: this specific dollar gap is a function of the scenario's chosen numbers; the direction and existence of a gap whenever rankings genuinely contradict is the structurally robust conclusion, not this precise figure.]

### Why the Gap Exists: Root Cause Analysis

```mermaid
flowchart TD
    A[Same underlying operational data: prices, materials, setups, constraint times] --> B[ABC Path]
    A --> C[Throughput Accounting Path]
    B --> D[Allocate setup cost via Activity Driver Rate per setup]
    D --> E[Compute margin per unit = Price minus Material minus Allocated Overhead]
    E --> F[Rank by margin per unit - no reference to constraint minutes]
    C --> G[Compute Throughput per unit = Price minus Material only]
    G --> H[Divide by constraint minutes consumed per unit]
    H --> I[Rank by T per CU - directly weighted by constraint scarcity]
    F --> J[Product mix selected]
    I --> K[Product mix selected]
    J -.can diverge from.-> K
    K --> L[Provably maximizes Throughput for single-constraint case]
    J --> M[No such guarantee - ignores constraint-minute consumption entirely]
```

The divergence traces to one specific mechanical difference: ABC's allocated overhead is spread by *setup count*, a batch-level driver, while the actual scarcity in this scenario is *constraint minutes*, a resource entirely uncounted in the ABC calculation. Product F requires relatively few setups (favorable under ABC's driver) but consumes a large number of constraint minutes per unit (unfavorable under Throughput Accounting) — the two drivers are simply measuring different resource consumption patterns, and only one of them (constraint minutes) corresponds to the resource that is actually scarce in this system.

### When the Two Frameworks Would Agree

The rankings do **not** always contradict each other; agreement is more likely under specific conditions:

- **If the ABC activity driver happens to be highly correlated with constraint-minute consumption** — for example, if setups themselves consumed the majority of Machine Z's scarce time (rather than being a separate batch-level cost), the two rankings would converge, since ABC's driver would then implicitly be weighting by the same scarce resource.
- **If no resource is genuinely capacity-constrained** — the entire premise of the T/CU ranking assumes a binding constraint exists; absent one, ABC's fully allocated margin figures can be used for pricing and profitability analysis without the risk of contradicting a constraint-optimal mix, because there is no constraint-optimal mix to contradict.
- **If overhead is genuinely proportional to constraint-minute consumption** — in cost structures where indirect costs scale closely with machine time on the constrained resource specifically (rather than with setups, product complexity, or other batch/product-level activities), ABC's allocated cost per unit approaches a linear transformation of constraint-minute consumption, narrowing the practical gap between the two rankings.

### Comparative Summary Table

| Dimension | Activity Based Costing | Throughput Accounting |
| --- | --- | --- |
| Ranking metric | Fully allocated margin per unit | Throughput per unit of constraint (T/CU) |
| Overhead treatment | Traced to products via activity drivers | Treated as period Operating Expense, excluded from ranking |
| Reference to constraint scarcity | None, unless the activity driver happens to coincide with it | Explicit and direct — the denominator of the ranking metric |
| Optimality for single-constraint mix selection | Not guaranteed; can be arbitrarily suboptimal | Provably optimal (see Ranking and Selecting Product Mix Through a Bottleneck) |
| Best use case | Long-run cost visibility, process improvement, customer/channel profitability | Short-run product mix, pricing floors, make-or-buy under a binding constraint |
| Data requirements | Activity identification, driver measurement across the cost hierarchy | Constraint identification, per-unit constraint time, Totally Variable Cost |

### Practical Synthesis

The two frameworks are not strictly substitutes serving the same purpose, despite the direct numerical contradiction demonstrated above. ABC's strength — accurate, activity-traced visibility into what drives overhead across a diverse product and activity landscape — remains valuable for long-run pricing, customer profitability, and process improvement, none of which this comparison disputes. The specific claim demonstrated here is narrower and sharper: for the specific decision of *which product mix to run this week given a known binding constraint*, ABC's fully allocated margin ranking carries no guarantee of maximizing system Throughput and can, as shown, select a materially inferior mix relative to the T/CU ranking, because it optimizes against a cost driver (setups, or whichever activity measure is used) rather than against the resource that is actually scarce.

**Related Topics**

- Conditions under which ABC and T/CU rankings converge versus diverge
- Selecting the correct constraint-relevant driver when activity drivers and constraint time differ
- Combining ABC's long-run cost visibility with Throughput Accounting's short-run mix decisions
- Multiple Constraint and Combined Constraint Scenarios and their effect on ranking validity
- Time-Driven Activity Based Costing as a potential bridge between the two frameworks