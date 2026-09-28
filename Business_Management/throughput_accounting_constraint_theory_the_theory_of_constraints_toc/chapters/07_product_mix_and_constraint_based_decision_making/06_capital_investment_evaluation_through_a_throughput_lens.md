## Capital Investment Evaluation Through a Throughput Lens

### Overview

Capital investment decisions — purchasing new equipment, expanding a production line, automating a process step — are traditionally evaluated using cost-reduction metrics such as labor savings per unit, machine efficiency improvements, or fully absorbed cost reduction. Throughput Accounting evaluates capital investment through a fundamentally different lens: an investment is justified only to the extent that it increases system-level Throughput or reduces Operating Expense, and its value depends critically on whether it acts on the system's binding constraint. This connects directly to the fifth of the Theory of Constraints' Five Focusing Steps — **Elevate the constraint** — which is specifically about adding capacity to the resource that limits total system output, as distinct from adding capacity anywhere else.

### The Core Investment Evaluation Principle

**Key Point**: An investment that increases the capacity or efficiency of a **non-constrained** resource does not increase system Throughput, no matter how large the local efficiency gain, because system output is capped by the binding constraint regardless of how much spare capacity exists elsewhere. An investment that increases the capacity of the **binding constraint itself** can directly increase system Throughput, because it relaxes the ceiling that was limiting output for the entire product mix.

This principle directly extends the Subordination logic addressed under Ranking and Selecting Product Mix Through a Bottleneck and Multiple Constraint and Combined Constraint Scenarios: just as optimizing local efficiency at non-constrained resources does not improve system profit in the operational (product mix) decision, investing capital to improve local efficiency at non-constrained resources does not improve system profit in the capital allocation decision. The two are the same underlying insight applied to different decision types.

### Formal Evaluation Framework

For an investment at the binding constraint, the relevant financial test compares the **incremental Throughput enabled** against the **incremental Operating Expense required** (including the capital cost, typically annualized or evaluated via standard time-value-of-money techniques):

$$\Delta \text{Net Profit} = \Delta T - \Delta OE$$

Where $\Delta T$ is computed using the T/CU ranking logic: additional constraint capacity is filled first by currently unmet demand for the highest-T/CU product(s), per the same greedy allocation procedure established under the single-constraint ranking methodology.

For an investment at a **non-constrained** resource, the correct test is narrower: does the investment reduce Operating Expense (e.g., via genuine labor reduction, maintenance cost reduction, or energy savings) without requiring the constraint itself to change? If so:

$$\Delta \text{Net Profit} = -\Delta OE \quad (\text{cost-reduction investment, no Throughput effect})$$

If the investment at a non-constrained resource does *not* reduce Operating Expense and does not relax the actual constraint, it destroys value by consuming capital for a return of zero system-level Throughput or Operating Expense benefit, regardless of any local efficiency metric it improves (e.g., local machine utilization percentage, units produced per labor hour at that specific station).

### Worked Example: Investment at the Constraint

Returning to the Machine Z scenario from Comparing Activity Based Costing and Throughput Accounting on product mix, where Machine Z has 1,800 minutes/week of capacity and Product E (T/CU = $7.50/min) has unmet demand beyond what current capacity allows.

A proposed capital investment would add **300 minutes/week** of capacity to Machine Z, at an annualized incremental Operating Expense (financing cost plus incremental maintenance) of $45,000/year (≈ $865/week, assuming a 52-week year).

If the additional 300 minutes are filled with unmet demand for Product E (the highest-ranked product, per the T/CU ranking) at $7.50/min:

$$\Delta T = 300 \text{ min/week} \times \$7.50/\text{min} = \$2{,}250/\text{week}$$



$$\Delta \text{Net Profit} = \$2{,}250 - \$865 = \$1{,}385/\text{week gain} \approx \$72{,}020/\text{year}$$

**This investment is justified** — it directly relaxes the binding constraint and the additional capacity is filled with high-T/CU production, producing incremental profit well in excess of its incremental cost.

### Worked Example: Investment at a Non-Constrained Resource (Value-Destroying Case)

A separate proposal would add capacity to a different machine — call it Machine Y — which currently operates at 70% utilization and is not the binding constraint. The investment costs $30,000/year (annualized) and is justified in the proposal by a projected 15% increase in Machine Y's throughput rate.

**Throughput Accounting evaluation**: Since Machine Y is not the binding constraint, increasing its capacity does not increase system-level Throughput — Machine Z remains the ceiling on total output regardless of how much additional spare capacity Machine Y gains. Unless this investment also reduces Operating Expense directly (e.g., by eliminating a shift's worth of labor cost at Machine Y), it produces:

$$\Delta \text{Net Profit} = \$0 (\Delta T) - \$30{,}000 (\Delta OE) = -\$30{,}000/\text{year}$$

**This investment destroys value** despite its favorable-looking local efficiency metric (15% throughput rate improvement at that station), because the local metric has no bearing on system output while the constraint remains elsewhere. This is a direct capital-budgeting instance of the local-optimization risk addressed under TOC critiques of cost driver allocation logic.

### Investment Evaluation Procedure

```mermaid
flowchart TD
    A[Proposed capital investment] --> B{Does the investment add capacity to the current binding constraint?}
    B -- Yes --> C[Determine additional constraint-minutes gained]
    C --> D[Identify which product's unmet demand fills the additional capacity, using T/CU ranking]
    D --> E[Compute incremental Throughput = additional minutes times T/CU of the filling product]
    E --> F[Compute incremental Operating Expense: financing, maintenance, any added fixed cost]
    F --> G{Incremental Throughput greater than incremental Operating Expense?}
    G -- Yes --> H[Justified investment - increases Net Profit]
    G -- No --> I[Reject - cost exceeds Throughput benefit]
    B -- No, targets a non-constrained resource --> J{Does the investment reduce Operating Expense directly, e.g. genuine labor or cost elimination?}
    J -- Yes --> K[Evaluate purely as a cost-reduction investment against its own OE savings]
    J -- No --> L[Reject regardless of local efficiency gains - constraint remains elsewhere, no system Throughput effect]
```

### The "Elevate" Decision Within the Five Focusing Steps

Capital investment at the constraint corresponds specifically to the **Elevate** step of the Five Focusing Steps (Identify, Exploit, Subordinate, Elevate, and return to Identify), and TOC methodology explicitly places Elevate *after* Exploit and Subordinate rather than as a first resort:

- **Exploit first**: before committing capital, verify the constraint's *existing* capacity is being used to its fullest via the T/CU-optimal mix (per Ranking and Selecting Product Mix Through a Bottleneck). Capital investment to add capacity is often unnecessary if exploitation alone — better mix selection, reduced setup time, eliminated downtime — can relax the effective constraint without new spending.
- **Subordinate before Elevate**: ensure non-constrained resources are properly subordinated to the constraint's pace before evaluating capital investment, since a poorly subordinated system may exhibit symptoms (queues, expediting costs) that appear to call for capacity investment but are actually caused by scheduling and coordination failures rather than genuine physical capacity shortage.
- **Elevate only when Exploit and Subordinate are insufficient**: capital investment is the appropriate response only once the constraint's practical capacity — after full exploitation — remains insufficient to meet profitable demand, at which point the evaluation procedure above applies.
- **Re-Identify after Elevate**: per the constraint migration principle established under Multiple Constraint and Combined Constraint Scenarios, a successful Elevate action that sufficiently increases the former constraint's capacity may shift the binding constraint to a different resource, requiring the entire five-step cycle to restart with a new constraint identification.

### Post-Investment Constraint Migration Consideration

An investment sized to add capacity at the current constraint should be evaluated with explicit attention to where the constraint will migrate afterward, since adding capacity beyond what is needed to shift the bottleneck elsewhere provides no further system benefit past that point. [Inference: precisely sizing an Elevate investment to the minimum increment needed before the constraint migrates, versus investing further, is a capital-planning judgment that depends on the cost structure of the next-binding resource and is not resolved by the Throughput Accounting framework alone.] If the 300-minute Machine Z investment in the worked example above would shift the constraint to Machine Y at, say, 200 additional minutes rather than the full 300, the marginal value of the final 100 minutes of the proposed investment should be evaluated against Machine Y's now-binding T/CU ranking rather than Machine Z's, since Machine Z's constraint status would have already been relieved at that point.

### Comparative Summary

| Investment Target | Traditional Evaluation Focus | Throughput Accounting Evaluation |
| --- | --- | --- |
| At the binding constraint | Local efficiency, payback period on that resource's cost savings | Incremental Throughput (via T/CU-ranked demand fill) vs. incremental Operating Expense |
| At a non-constrained resource | Local efficiency, utilization improvement, unit cost reduction | Zero Throughput effect unless it independently reduces Operating Expense |
| Sizing consideration | Often sized to a target utilization or efficiency benchmark | Sized against where the constraint would migrate after the investment |
| Sequencing relative to operational fixes | Often proposed first, before operational improvements | Should follow Exploit and Subordinate steps — capital investment is a last resort, not a first response |

**Related Topics**

- Exploit and Subordinate as capital-conserving alternatives to Elevate
- Constraint migration and its effect on investment sizing decisions
- Payback period and net present value methods adapted to Throughput-based cash flow projections
- Local optimization risk in capital budgeting versus operational decisions
- The Five Focusing Steps as an iterative, cyclical improvement methodology