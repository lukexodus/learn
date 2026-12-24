## Common Cognitive Traps in Cost-Based Decision Making


### Overview

Traditional cost accounting was designed for financial reporting, not decision support, yet managers routinely reach for its outputs—unit cost, overhead absorption rate, gross margin per product—when making decisions about pricing, product mix, capacity investment, and outsourcing. This mismatch between tool and task produces systematic, predictable errors. Throughput Accounting (TA), grounded in the Theory of Constraints (TOC), identifies these errors as **cognitive traps**: mental shortcuts and inherited accounting conventions that feel rigorous but routinely lead to decisions that reduce, rather than increase, a system's ability to generate money.

This module catalogs the most consequential traps, explains the mechanism behind each, and shows the throughput-based correction.

---

### Trap 1: The Allocated Cost Illusion

**Description**: Fixed overhead (rent, depreciation, supervision, corporate allocations) is spread across products or departments using an allocation base—typically direct labor hours or machine hours—producing a "fully loaded" unit cost. Decision makers then treat this number as if it represents a real, avoidable cost per unit.

**Why it's a trap**: Allocated overhead does not change when volume changes in the short-to-medium run. Allocation is an accounting convenience for inventory valuation under GAAP/IFRS, not a causal statement about cost behavior. Comparing "cost" across products that share the same fixed-cost pool, using different allocation bases, produces numbers that are artifacts of the allocation method rather than facts about the business.

**Mechanism**: Allocation bases (e.g., machine hours) implicitly assume overhead is driven by that base. When it isn't—when overhead is driven by product complexity, number of setups, or batch count instead—products that consume little of the allocation base but a lot of the true driver appear artificially cheap, and vice versa. This is the classic critique underlying Activity-Based Costing (ABC), but TA goes further: it argues that *any* allocation of period fixed costs to units, however refined the driver, still confuses a period expense with a decision-relevant variable cost.

**TA correction**: Classify costs as Totally Variable Cost (TVC)—cost that varies strictly with each unit sold, essentially raw material and other truly variable inputs—and Operating Expense (OE)—everything the organization spends to convert TVC into Throughput (T), treated as a lump sum for the period, not allocated to units.

$$T = \text{Sales Revenue} - TVC$$

**Example**: A furniture maker allocates $200,000/month of factory overhead across two product lines using machine hours. Product A uses 2 machine hours/unit and appears to cost $45 fully loaded; Product B uses 0.5 machine hours/unit and appears to cost $18. Management drops Product A as "unprofitable." After the drop, overhead does not fall by the amount previously allocated to Product A — the machines, supervisors, and lease payments remain. Total profit falls because Throughput from Product A was lost while OE stayed essentially fixed.

---

### Trap 2: Unit Cost as a Decision Variable

**Description**: Treating "cost per unit" as a stable number usable directly in decisions ("Product X costs $12, so don't sell below $12" or "outsourcing at $9 is cheaper than making at $11").

**Why it's a trap**: Unit cost is only valid at the volume and mix at which it was computed. It embeds an assumption about how many units absorb the fixed cost pool. Change the volume or mix, and the "true" unit cost changes—but the reported number does not update in real time, so it silently becomes wrong the moment conditions shift.

**Mechanism**: Unit cost = TVC/unit + (allocated OE/unit). The second term is a quotient, not a constant; it varies inversely with volume. A decision rule anchored to a quotient that depends on the very volume being decided is circular and unstable.

**TA correction**: Evaluate decisions using **Throughput per unit of the constraint** ($T/CU$), not total unit cost, because only the constraint's finite capacity determines what the system can actually produce and sell in a period.

$$\text{Priority ranking} = \frac{T_i}{\text{constraint-minutes required per unit of product } i}$$

**Example**: A job shop with a single bottleneck machine compares two products. Product A: price $100, TVC $60, so $T = \$40$; requires 10 minutes of bottleneck time → $T/CU = \$4.00/\text{min}$. Product B: price $80, TVC $50, so $T = \$30$; requires 5 minutes → $T/CU = \$6.00/\text{min}$. Traditional unit-cost accounting (with overhead allocated by labor hours) might rank A as more "profitable" per unit; the constraint-based ranking correctly favors B, because it generates more money per scarce minute of the bottleneck.

---

### Trap 3: Sunk Cost and the Fixed-Cost/Variable-Cost Conflation

**Description**: Depreciation, existing tooling investment, or "we already spent the money on capacity" is folded into decisions about whether to run a job, accept an order, or invest further.

**Why it's a trap**: TA insists on separating cost by *behavior* (does it change with a specific decision?) not by *accounting category* (is it capitalized, expensed, direct, indirect?). A cost that has already been incurred, or that will be incurred regardless of the decision, is irrelevant to that decision — yet unit-cost systems bury sunk and fixed costs inside "cost per unit," resurrecting them as if they were incremental.

**Mechanism**: Decision relevance requires isolating the *differential* cash flow between alternatives. Fully-absorbed costing violates this by spreading historical or committed costs across future units, making irrelevant costs look relevant.

**TA correction**: Ask only: (1) does this decision change TVC? (2) does it change OE? (3) does it change T through the system constraint? Everything else is noise for that decision.

**Example**: A company is deciding whether to accept a one-time special order at a discounted price using idle non-constraint capacity. If unit cost (including allocated depreciation on equipment already owned) exceeds the offered price, a naive analysis rejects the order. Since the equipment cost is sunk and non-constraint capacity is otherwise idle, the correct test is whether price exceeds TVC (Trap 3 correction), not whether it exceeds fully-loaded unit cost.

---

### Trap 4: The Local Efficiency Fallacy

**Description**: Managers are evaluated on, and therefore optimize for, local efficiency metrics — machine utilization %, labor efficiency variance, overhead absorption — for every resource, including non-constraints.

**Why it's a trap**: Maximizing utilization on a non-constraint resource does not increase system output; it only builds inventory (Work-in-Process, or WIP) in front of the constraint or after it, increasing Investment/Inventory (I) and Operating Expense without increasing Throughput. Because cost accounting rewards "keeping everyone busy," it actively encourages this waste.

**Mechanism**: In TOC, only the constraint's utilization determines system throughput. A non-constraint, by definition, has spare capacity (Capacity-Constrained Resource logic per Goldratt); running it at 100% utilization produces output faster than downstream steps or the market can absorb, so the surplus becomes excess inventory, not sales.

**TA correction**: Apply **Drum-Buffer-Rope (DBR)** scheduling — the constraint (Drum) sets the pace, a time Buffer protects it from starvation, and a Rope releases material to the front of the line synchronized to the Drum's consumption rate, deliberately leaving non-constraints idle when they have no work that serves the Drum.

```mermaid
flowchart LR
    A[Material Release - Rope] --> B[Non-Constraint 1]
    B --> C[Constraint / Drum]
    C --> D[Non-Constraint 2]
    D --> E[Shipped Product]
    F[Time Buffer] -.protects.-> C
```

**Example**: A plant manager praised for 95% utilization on a cutting machine that feeds a slower welding bottleneck is, in TA terms, generating WIP inventory the system cannot use — tying up cash and floor space while T stays capped by the welding station.

---

### Trap 5: Overhead Absorption as a Volume Incentive

**Description**: In absorption costing, producing more units — even unsold ones — lowers reported unit cost by spreading fixed overhead over more units, which can inflate reported gross profit and net income in the period produced.

**Why it's a trap**: This creates a perverse incentive to overproduce, especially near non-constraint resources, building finished-goods or WIP inventory that does not correspond to real sales. Reported profitability improves on paper while cash, storage cost, obsolescence risk, and lead time all worsen.

**Mechanism**: Under absorption costing, fixed manufacturing overhead is deferred into inventory on the balance sheet rather than expensed immediately, so producing-to-stock literally manufactures reported profit. TA/variable costing expense OE entirely in the period incurred, removing the incentive.

**TA correction**: Recognize T only on actual sales (not production), so building inventory never manufactures reported profit; measure system performance with the triad:

$$\text{Net Profit} = T - OE \qquad \text{ROI} = \frac{T - OE}{I}$$

where $I$ (Investment/Inventory) explicitly penalizes excess stock rather than rewarding it.

---

### Trap 6: The Product-Mix Ranking Error

**Description**: Ranking products by gross margin percentage or contribution margin per unit, ignoring the resource that actually limits total output.

**Why it's a trap**: Margin percentage and even simple contribution margin (price − variable cost) ignore *how much of the scarce resource* each product consumes to generate that margin. A high-margin product that hogs the bottleneck can be far less valuable to the system than a modest-margin product that barely touches it.

**Mechanism**: Total system profit is bounded by what the constraint can produce in the period. Maximizing total $T$ subject to constraint-minutes available is a constrained optimization problem; ranking by margin alone solves the wrong objective function (margin per unit, not margin per unit of the scarce resource).

**TA correction**: Rank exclusively by $T$ per unit of constraint time, as shown in Trap 2, and build the production/sales mix greedily from the top of that ranking down until constraint capacity is exhausted, subject to market demand limits per product.

**Illustrative optimization table**:

| Product | Price | TVC | T | Constraint min/unit | T/CU (rank) |
| --- | --- | --- | --- | --- | --- |
| A | $100 | $60 | $40 | 10 | $4.00 (2nd) |
| B | $80 | $50 | $30 | 5 | $6.00 (1st) |
| C | $150 | $120 | $30 | 12 | $2.50 (3rd) |

Produce to full demand for B first, then A, then C, until the constraint's available minutes are exhausted — not in price or margin-percentage order.

---

### Trap 7: Make-or-Buy and Outsourcing Miscalculation

**Description**: Comparing an external supplier's quoted price directly against internally reported "full cost" per unit to decide whether to outsource.

**Why it's a trap**: Full cost per unit includes allocated OE that will not disappear if the item is outsourced (the factory, supervisors, and equipment remain, now underutilized). Outsourcing decisions made on this basis frequently look attractive on paper but destroy net profit in practice, because OE doesn't actually decrease while Throughput/purchase-payment leaves the business.

**Mechanism**: The relevant comparison is: outsourcing price vs. (TVC saved + opportunity cost of freed constraint capacity, if the item currently consumes constraint time) — not vs. fully absorbed cost.

**TA correction**: If the outsourced item does not consume the constraint, compare the supplier's price only to TVC saved (usually outsourcing loses this comparison badly, since suppliers must cover their own OE and profit). If the item does consume constraint time, add the value of the freed constraint-minutes (their best alternative $T/CU$) to the comparison.

**Example**: An internal part shows a fully loaded cost of $25; a supplier offers $20. TVC to make internally is only $14 and the part does not touch the constraint. The true comparison is $20 (buy) vs. $14 (make), and outsourcing actually costs the company $6/unit more in real cash terms, despite looking $5 cheaper on the absorption-cost report.

---

### Trap 8: Confusing Cost Reduction with Throughput Improvement

**Description**: Treating cost-cutting (headcount reduction, cheaper materials, overhead squeezes) as equivalent in value to increasing Throughput, because both appear to move net profit in the same direction on paper.

**Why it's a trap**: Cost has a floor of zero and is bounded; Throughput is, in principle, unbounded (constrained only by market demand and capacity). Organizations that chronically prioritize cost-cutting over constraint exploitation optimize a bounded lever while ignoring an unbounded one, and repeated cost-cutting eventually damages capacity, quality, or morale in ways that reduce future Throughput.

**Mechanism**: This is partly a framing/anchoring bias — cost reduction is visible, immediate, and easily attributed to a manager's action, while Throughput gains from constraint-focused improvement are systemic and often delayed, making them less salient despite typically offering greater magnitude.

**TA correction**: Apply Goldratt's **Five Focusing Steps** as the standing improvement discipline, ensuring constraint exploitation is evaluated before, and alongside, cost reduction:

```mermaid
flowchart TD
    A[1. IDENTIFY the constraint] --> B[2. EXPLOIT the constraint]
    B --> C[3. SUBORDINATE everything else to the constraint decision]
    C --> D[4. ELEVATE the constraint if still binding]
    D --> E[5. Return to Step 1 - avoid inertia becoming the new constraint]
```

---

### Trap 9: Anchoring on Historical Cost Standards

**Description**: Standard costing systems set a predetermined "should cost" per unit (standard labor rate × standard hours, standard overhead rate, etc.) and evaluate performance via variances from that standard.

**Why it's a trap**: Standards anchor decision makers to a historical or budgeted allocation base that may no longer reflect the actual constraint or actual market conditions. Favorable labor or overhead variances are frequently achieved by exactly the local-efficiency behavior described in Trap 4 (running non-constraints hard to "absorb" more overhead and look good against standard), which harms the system.

**Mechanism**: Variance analysis rewards conformity to a static, allocation-based model rather than to current system throughput. It is a confirmation-bias amplifier: once a standard is set, subsequent performance is judged against it rather than against whether it still describes reality.

**TA correction**: Replace standard-cost variance reviews, for decision-making purposes, with direct tracking of T, I, and OE at the system level, and evaluate local resource behavior only against whether it serves the current constraint (DBR schedule adherence), not against a labor/overhead standard.

---

### Summary Comparison of Traps and Corrections

| Trap | Flawed Signal | TA/TOC Correction |
| --- | --- | --- |
| Allocated Cost Illusion | Fully loaded unit cost | TVC + OE (unallocated) |
| Unit Cost as Decision Variable | Cost/unit at assumed volume | T/CU at the constraint |
| Sunk Cost Conflation | Absorbed depreciation/fixed cost | Differential cash flow only |
| Local Efficiency Fallacy | Utilization % everywhere | Drum-Buffer-Rope |
| Overhead Absorption Incentive | Profit on production | Profit on sales (T recognized at sale) |
| Product-Mix Ranking Error | Margin % or margin/unit | T per unit of constraint |
| Make-or-Buy Miscalculation | Full cost vs. quote | TVC saved (+ freed constraint value) vs. quote |
| Cost-Reduction Bias | Symmetric treatment of cost cuts and T gains | Five Focusing Steps priority |
| Standard-Cost Anchoring | Variance from historical standard | Direct T, I, OE tracking |

---

**Related Topics**

- Five Focusing Steps and continuous improvement cadence in TOC
- Drum-Buffer-Rope scheduling mechanics and buffer management
- Activity-Based Costing (ABC) as a partial corrective, and why TA argues it still falls short
- Throughput-per-constraint-unit optimization under multiple simultaneous constraints
- Measuring divisional and managerial performance without local-efficiency metrics
- Capacity-Constrained Resources (CCRs) vs. true bottlenecks
- Behavioral economics foundations of sunk-cost fallacy and anchoring bias in managerial accounting