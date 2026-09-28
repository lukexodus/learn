## Elevation Options Including Overtime, Shifts, and Outsourcing

### Conceptual Foundation

Elevating the constraint is the fourth of the Five Focusing Steps in Theory of Constraints (TOC): after identifying the constraint, exploiting it (maximizing its output using existing capacity), and subordinating all other resources to that decision, elevation means increasing the constraint's actual capacity when exploitation alone is insufficient to meet market demand. Elevation is deliberately sequenced *after* exploitation because elevation options typically require spending money (Investment or Operating Expense), whereas exploitation options are usually free or low-cost. Applying elevation before exhausting exploitation options risks investing capital to add capacity that a policy change could have unlocked at zero cost.

Overtime, additional shifts, and outsourcing are among the most common tactical elevation options because they can typically be implemented quickly, without long capital-equipment lead times, making them useful both as immediate bridges while longer-term capacity investments (new equipment, facility expansion) are evaluated, and as standalone solutions when the capacity gap is expected to be temporary.

### Overtime as an Elevation Option

Overtime extends the constraint's available working hours beyond standard shift length, directly increasing throughput capacity without adding headcount or equipment.

$$\Delta Capacity_{OT} = Hours_{OT} \times Rate_{constraint}$$

**Key Points**

- Overtime should be applied selectively to the constraint resource only; authorizing overtime at non-constraint resources produces no system throughput gain and only increases operating expense, since non-constraint capacity is already sufficient.
- The financial justification for overtime under TOC uses Throughput Accounting rather than traditional cost accounting: overtime is justified whenever the additional throughput generated exceeds the additional operating expense (overtime wage premium), not based on whether the resulting "fully loaded" unit cost appears higher.

$$\Delta T - \Delta OE_{overtime\ premium} > 0 \implies \text{Overtime is financially justified}$$

- [Inference] Traditional cost accounting frequently discourages overtime because it inflates the per-unit labor cost allocation, even in cases where the overtime is throughput-positive at the system level — this is a commonly cited example in TOC literature of cost accounting producing locally rational but globally harmful decisions.
- Overtime is best treated as an exploitation-adjacent, low-commitment elevation tactic: it requires no capital investment and can be scaled up or down quickly in response to demand fluctuations, but sustained overtime carries risks of worker fatigue, quality degradation, and elevated labor cost that may erode its throughput advantage over time.

### Additional Shifts as an Elevation Option

Adding a full additional shift (e.g., moving from one shift to two, or two shifts to three) increases constraint capacity in larger increments than overtime and is typically pursued when the capacity gap is substantial and expected to persist.

**Example**

A constraint machine operates one 8-hour shift per day, five days per week, yielding 40 hours of weekly constraint capacity. Market demand requires 60 hours per week of constraint processing time. Adding a second shift (8 additional hours per day, five days per week) increases weekly capacity to 80 hours — closing the gap with 20 hours of spare capacity, which can then be used to build additional protective buffer or accommodate demand growth.

$$Capacity_{2-shift} = 2 \times 8 \times 5 = 80 \text{ hours/week} > Demand_{60\ hours/week}$$

**Key Points**

- Additional shifts require securing qualified labor (hiring or cross-training), which introduces a longer implementation lead time than overtime, along with associated recruiting, training, and onboarding operating expense.
- Shift addition should be sized against verified market demand for constraint output, not against theoretical maximum capacity — adding more shift capacity than the market can absorb elevates the constraint past the point where a different resource (or the market itself) becomes the new constraint, without generating corresponding throughput.
- [Inference] Multi-shift operations commonly introduce coordination costs not present in single-shift operation — handoff communication between shifts, consistent buffer status reporting across shift changes, and potential quality variance between shift teams — which should be factored into the elevation decision alongside raw capacity gain.

### Outsourcing as an Elevation Option

Outsourcing shifts a portion of the constraint's workload to an external vendor, freeing internal constraint capacity for the remaining work while still delivering the full required output to the market.

```mermaid
flowchart TD
    Demand["Total Market Demand
for Constraint Output"] --> Split{Capacity
Allocation Decision}
    Split -->|Portion retained| Internal["Internal Constraint
Capacity"]
    Split -->|Portion outsourced| External["External Vendor
Capacity"]
    Internal --> Output["Combined Output
Meets Full Demand"]
    External --> Output
    Output --> ThroughputCheck["Throughput Accounting Check:
ΔT - ΔOE_outsourcing > 0?"]
```

**Key Points**

- The Throughput Accounting justification for outsourcing compares the throughput enabled by the freed internal capacity (redirected to higher-margin or higher-priority work) plus the throughput from outsourced units, against the incremental operating expense of the outsourcing arrangement — not simply a per-unit cost comparison between internal and external production.
- Outsourcing is often used selectively for the **lowest-margin or lowest-priority product/order mix** passing through the constraint, reserving scarce internal constraint capacity for the highest-throughput-per-constraint-minute work — a direct extension of constraint exploitation logic (prioritizing product mix by throughput per constraint-unit) applied across the make-versus-buy boundary.
- [Inference] Outsourcing decisions should also weigh non-financial factors not captured directly in a single-period Throughput Accounting calculation — quality control risk, intellectual property exposure, vendor reliability and lead time variability, and potential long-term erosion of the internal capability being outsourced — since these can affect throughput reliability in future periods even when the immediate financial calculation appears favorable.
- Outsourcing does not need to be all-or-nothing; a hybrid approach that outsources only the demand volume exceeding internal capacity ("overflow outsourcing") is common, keeping the internal constraint fully utilized while using external capacity purely as a supplement.

### Comparative Evaluation Framework

| Option | Typical Lead Time | Typical Cost Structure | Reversibility | Best Suited For |
| --- | --- | --- | --- | --- |
| Overtime | Immediate | Variable (wage premium) | Highly reversible | Short-term or fluctuating demand spikes |
| Additional Shift | Weeks to months (hiring/training) | Largely variable (labor), some fixed | Moderately reversible | Sustained demand increase justifying ongoing capacity |
| Outsourcing | Days to weeks (vendor onboarding) | Variable (per-unit vendor cost) | Highly reversible | Overflow demand, low-margin mix, or bridging capital investment lead time |

**Key Points**

- All three options share the advantage of avoiding large capital expenditure, making them attractive first-line elevation tactics before committing to equipment purchase or facility expansion.
- [Inference] A common sequencing pattern discussed in TOC practice is to apply overtime first (fastest, most reversible), then evaluate outsourcing for overflow or low-margin work, then consider an additional shift or capital investment if the demand gap proves sustained and outtime/outsourcing costs erode profitability — though the actual optimal sequence depends on each option's specific cost structure and available lead time in a given situation.

### Implementation Steps

1. **Confirm exploitation has been exhausted**: Verify the constraint is not losing capacity to preventable causes (poor scheduling, quality rejects processed on the constraint, idle time from upstream starvation) before committing to elevation spending.
2. **Quantify the capacity gap** between current exploited constraint capacity and market demand for constraint output.
3. **Evaluate each elevation option using Throughput Accounting** ($\Delta T - \Delta OE$), not traditional unit-cost accounting, to avoid rejecting throughput-positive options that appear cost-unfavorable under absolute cost allocation.
4. **Select and combine options as appropriate** — overtime and outsourcing are not mutually exclusive and are frequently used together as an immediate bridge while a longer-term shift addition or capital investment is implemented.
5. **Monitor for constraint migration**: As elevation options close the capacity gap, continuously re-verify whether the original resource remains the constraint or whether the constraint has shifted elsewhere in the system (a new bottleneck, or the market itself).
6. **Return to Step 1 of the Five Focusing Steps** once the constraint has been elevated sufficiently that it is no longer the binding constraint, to identify and address the new constraint — avoiding inertia in continuing to manage a resource that is no longer the true bottleneck.

### Common Pitfalls

- **Applying overtime or shift additions to non-constraint resources**: Generates no system throughput improvement and only adds unnecessary operating expense.
- **Evaluating elevation options using traditional cost accounting**: Rejecting overtime or outsourcing based on inflated per-unit cost allocation, when the correct Throughput Accounting calculation would show a net throughput gain.
- **Over-elevating past market demand**: Adding shift capacity or outsourcing volume beyond what the market can absorb shifts the constraint to the market itself without generating additional throughput, while incurring unnecessary operating expense.
- **Failing to detect constraint migration after elevation**: Continuing to apply subordination and buffer management rules designed for the old constraint after elevation has shifted the true bottleneck elsewhere in the system — a manifestation of policy inertia the Five Focusing Steps' final step explicitly warns against.
- **Treating outsourcing purely as a cost-minimization exercise**: Outsourcing the highest-margin work rather than the lowest, when internal constraint capacity should be preserved for the product mix generating the greatest throughput per constraint-minute.

**Next Steps**

- The Five Focusing Steps: Identify, Exploit, Subordinate, Elevate, and Prevent Inertia
- Throughput Accounting fundamentals: Throughput, Investment, and Operating Expense (T, I, OE)
- Product mix optimization by throughput per constraint-minute
- Capital investment evaluation for permanent constraint elevation
- Constraint migration and re-running the Five Focusing Steps
- Avoiding policy inertia (the "sixth" implicit focusing step) after elevation