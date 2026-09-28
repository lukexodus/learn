## Tooling, Fixtures, and Setup Costs

### Overview

Tooling, Fixtures, and Setup Costs are the operating-cost category covering the consumable and semi-permanent items required to configure a machine for a specific job, plus the labor and downtime incurred each time that configuration changes. Unlike ownership costs, which accrue regardless of usage, these costs are driven directly by production activity — specifically by the number of distinct jobs, part changeovers, and tool replacements a machine undergoes. They are a significant and frequently underestimated component of Total Cost of Ownership (TCO) in manufacturing.

### Component Breakdown

**Key Points**

- **Cutting/Forming Tooling**: consumable tools (drill bits, inserts, dies, molds) that wear and require periodic replacement or reconditioning.
- **Fixtures and Jigs**: work-holding devices that position and secure parts during processing; may be dedicated (single-part) or modular/reconfigurable.
- **Setup Labor**: technician or operator time spent changing tooling, loading programs, and calibrating the machine between job runs.
- **Setup-Related Downtime**: machine non-productive time during changeover, representing lost throughput capacity rather than a direct cash cost.
- **First-Article Inspection and Scrap**: cost of verifying the new setup, including scrapped parts produced while dialing in the process.
- **Tool Storage and Management**: inventory carrying cost, tool crib labor, and tracking systems (e.g., tool life management software).

### Tooling Cost Model

#### Per-Unit Tooling Cost

For consumable cutting tools, cost is typically allocated per part based on tool life:

$$C_{tool/unit} = \frac{C_{tool}}{L_{tool}}$$

Where $C_{tool}$ is the cost of a single tool (or insert/edge) and $L_{tool}$ is its expected life in parts or operations before replacement.

**Example**

A carbide insert costing $18 with an expected life of 450 parts before requiring replacement:

$$C_{tool/unit} = \frac{18}{450} = \$0.04 \text{ per part}$$

For a multi-tool operation, total tooling cost per unit is the sum across all tools engaged in that operation:

$$C_{tooling/unit} = \sum_{i=1}^{k} \frac{C_{tool,i}}{L_{tool,i}}$$

#### Fixture Amortization

Dedicated fixtures represent a capital-like investment amortized over the expected production volume of the part, similar in principle to depreciation but tied to units produced rather than elapsed time:

$$C_{fixture/unit} = \frac{C_{fixture}}{V_{expected}}$$

Where $C_{fixture}$ is the fixture's total cost (design plus fabrication) and $V_{expected}$ is the total expected production volume over the fixture's useful life.

[Inference] Modular or reconfigurable fixturing systems typically carry a higher upfront cost than dedicated fixtures but amortize across multiple part families, which can lower the effective per-unit fixture cost when production volume per individual part number is low — the specific breakeven point depends on part-mix volume and reconfiguration time.

### Setup Cost Model

Setup cost combines direct labor cost with the opportunity cost of lost machine capacity during changeover:

$$C_{setup} = (T_{setup} \times R_{labor}) + (T_{setup} \times R_{machine})$$

Where $T_{setup}$ is setup time, $R_{labor}$ is the labor rate, and $R_{machine}$ is the machine's burdened hourly rate (representing the ownership and overhead cost of the machine sitting idle during changeover).

To allocate setup cost per unit, it is spread across the batch/lot size produced in that setup:

$$C_{setup/unit} = \frac{C_{setup}}{Q_{batch}}$$

**Example**

A setup requiring 45 minutes of technician time at $35/hour and a machine burden rate of $60/hour, producing a batch of 200 units:

$$C_{setup} = (0.75 \times 35) + (0.75 \times 60) = 26.25 + 45 = \$71.25$$



$$C_{setup/unit} = \frac{71.25}{200} = \$0.356 \text{ per unit}$$

This relationship shows why batch size is a first-order driver of setup cost per unit: halving batch size doubles the per-unit setup cost burden, independent of any change in tooling wear cost.

### SMED and Setup Time Reduction

Single-Minute Exchange of Die (SMED) is the standard methodology for reducing setup cost by decomposing changeover into internal setup (tasks requiring the machine to be stopped) and external setup (tasks that can be performed while the machine still runs the prior job), then converting as many internal tasks to external as possible.

```mermaid
flowchart TD
    A[Observe and Document Current Setup Process] --> B[Separate Internal vs External Elements]
    B --> C[Convert Internal Elements to External Where Possible]
    C --> D[Streamline Remaining Internal Elements]
    D --> E[Standardize and Document New Procedure]
    E --> F[Measure Reduced Setup Time]
    F --> G{Further Reduction Feasible?}
    G -->|Yes| B
    G -->|No| H[Lock In Standard Work]
```

### Economic Order Quantity Interaction

Setup cost per unit and inventory carrying cost per unit trade off against each other as batch size changes, which is the basis of the classic Economic Order Quantity (EOQ) model applied to production lot sizing:

$$Q^* = \sqrt{\frac{2DC_{setup}}{H}}$$

Where $D$ is annual demand, $C_{setup}$ is cost per setup, and $H$ is annual holding cost per unit. Reducing setup cost (via SMED or tooling investment) lowers the optimal batch size $Q^*$, enabling smaller, more frequent production runs — a key lever in lean manufacturing and just-in-time systems.

### Tooling and Setup Cost in TCO and Make-or-Buy Context

**Key Points**

- High tooling and fixture costs for low-volume or highly specialized parts often shift the Make-or-Buy Analysis toward outsourcing, since a supplier may amortize dedicated tooling across multiple customers.
- When evaluating Capital Equipment Selection Analysis, machines with faster changeover capability (e.g., quick-change tooling systems, pallet-shuttle setups) can show a lower effective per-unit cost than a cheaper machine with longer setup times, once batch size and product mix are factored in.
- Tool life data used in these models should reflect actual shop-floor wear rates rather than manufacturer nominal ratings alone. [Unverified] Actual tool life varies with material hardness, coolant condition, feed/speed parameters, and machine rigidity, so nominal vendor tool-life figures typically require validation against internal production data.

### Common Pitfalls

**Key Points**

- Amortizing fixture cost against an optimistic production volume forecast, understating true per-unit fixture cost if actual volume falls short.
- Treating setup labor cost in isolation without including the machine's burden rate for idle time during changeover.
- Ignoring first-article scrap and inspection cost when calculating true setup cost.
- Failing to revisit tool-life assumptions periodically, allowing stale per-unit tooling cost estimates to drift from actual consumption rates.
- Optimizing batch size purely for setup cost minimization without accounting for the resulting increase in inventory carrying cost (the EOQ trade-off).

**Related Topics**

- Capital Equipment Selection Analysis
- Machine and Equipment Ownership Costs
- Economic Order Quantity (EOQ) and Batch Sizing
- SMED and Lean Changeover Methodology
- Make-or-Buy Analysis Framework
- Total Cost of Ownership (TCO) Modeling for Capital Assets
- Tool Life Management and Predictive Replacement Scheduling