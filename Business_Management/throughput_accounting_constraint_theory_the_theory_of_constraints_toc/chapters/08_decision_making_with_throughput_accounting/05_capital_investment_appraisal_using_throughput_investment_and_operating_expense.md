## Capital Investment Appraisal using Throughput, Investment, and Operating Expense


### Overview

Capital investment appraisal under Throughput Accounting (TA) evaluates proposed investments — new equipment, additional capacity, automation, facility expansion — through their combined effect on the three core TA measures: Throughput ($T$), Investment ($I$), and Operating Expense ($OE$), and the resulting change in Net Profit ($NP$) and Return on Investment ($ROI$). This contrasts with traditional capital budgeting approaches that often evaluate an investment in isolation using metrics like payback period or unit cost reduction, without explicitly tracing the investment's effect on system-level throughput relative to the constraint.

### Core Definitions (Throughput Accounting)

- **Throughput (T)**: $T = \text{Sales Revenue} - \text{Totally Variable Cost (TVC)}$, summed across all products sold.
- **Investment (I)**: money tied up in the system — equipment, facilities, inventory, and other assets the organization owns or is committed to.
- **Operating Expense (OE)**: the periodic, largely fixed cost of converting Investment into Throughput — labor, overhead, maintenance, depreciation-related expense.
- **Net Profit (NP)**: $NP = T - OE$
- **Return on Investment (ROI)**: $ROI = NP / I$

**Key Points**

- A capital investment decision under TA is evaluated by its **net effect** on all three measures simultaneously: $\Delta NP = \Delta T - \Delta OE$, and $\Delta ROI$ depends on how $\Delta NP$ compares proportionally to $\Delta I$.
- This is a deliberate departure from evaluating an investment purely on local metrics such as "reduces cost per unit at this workstation" or "increases this machine's utilization" — a locally attractive investment can leave system-level $NP$ and $ROI$ unchanged or even worse off if it does not address the actual constraint.

### The Central Question: Does the Investment Elevate the Constraint?

**Key Points**

- The single most important question in TA-based investment appraisal is whether the proposed investment increases the capacity of the system's current **constraint** (bottleneck) resource. If it does, the investment has a direct path to increasing system Throughput, since the constraint is by definition the resource limiting total system output.
- If the investment adds capacity to a **non-constraint** resource, it does not increase system throughput at all — regardless of how much it improves that resource's own local efficiency, speed, or utilization — because the non-constraint resource was never the factor limiting output. Such an investment increases $I$ (and often $OE$, via added depreciation or maintenance) with no corresponding increase in $T$, which by definition **reduces** $ROI$.
- This is one of TOC's most consequential and counterintuitive investment-appraisal conclusions: a technically impressive, locally efficient investment can be a poor use of capital if it does not target the constraint, while a comparatively modest investment at the actual constraint can generate substantial $ROI$.

### Investment Appraisal Framework

**Step 1 — Identify the current system constraint.**

Determine which single resource currently limits system throughput relative to market demand.

**Step 2 — Determine whether the proposed investment increases constraint capacity.**

Trace the investment's effect through the process routing: does it add capacity at the constraint itself, or does it add capacity elsewhere?

**Step 3 — If the investment elevates the constraint, calculate incremental Throughput.**

$$\Delta T = \sum (\text{Price}_i - \text{TVC}_i) \times \Delta \text{Volume}_i$$

using the $T/CU$-ranked product mix to determine what additional volume the newly freed constraint capacity would actually be allocated to (see Product Mix Optimization under a Single Constraint).

**Step 4 — Calculate incremental Operating Expense.**

Include depreciation, additional maintenance, additional labor or training, and any other recurring costs directly attributable to operating the new investment.

**Step 5 — Calculate incremental Investment.**

The capital outlay itself, net of any offsetting reductions (e.g., disposal of replaced equipment).

**Step 6 — Compute $\Delta NP$ and $\Delta ROI$, and compare against the organization's hurdle rate or alternative uses of capital.**

$$\Delta NP = \Delta T - \Delta OE \qquad \Delta ROI = \frac{\Delta NP}{\Delta I}$$

### Worked Example — Investment That Elevates the Constraint

Assume:

- Current constraint capacity: 2,000 hours/period, fully utilized on a product mix generating an average $T/CU$ of $50/hour.
- Proposed investment: a new machine adding 300 hours/period of constraint capacity, cost $450,000, with incremental $OE$ (maintenance, added labor) of $40,000/period.
- The additional 300 hours would be allocated, per the current $T/CU$ ranking, to existing unmet demand at the same $50/hour average $T/CU$.

**Example**

- $\Delta T = 300 \text{ hours} \times \$50/\text{hour} = \$15{,}000$ per period.
- $\Delta OE = \$40{,}000$ per period.

Here, $\Delta NP = \$15{,}000 - \$40{,}000 = -\$25{,}000$ per period — **the investment reduces Net Profit** despite elevating the constraint, because the incremental Operating Expense exceeds the incremental Throughput generated. This illustrates that elevating the constraint is a *necessary* condition for an investment to increase $T$, but not a *sufficient* condition for it to increase $NP$ — the full $\Delta OE$ and $\Delta I$ must still be weighed against $\Delta T$.

### Worked Example — Investment That Does Not Target the Constraint

Assume a separate proposal: automating a non-constraint workstation to increase its local speed by 40%, cost $200,000, reducing that station's own labor cost (a component of $OE$) by $15,000/period, with no effect on the constraint's capacity or the product mix throughput.

**Example**

- $\Delta T = \$0$ (the station was not the constraint; system throughput is unchanged).
- $\Delta OE = -\$15{,}000$ (a genuine reduction, assuming the labor is actually eliminated rather than redeployed).
- $\Delta NP = \$0 - (-\$15{,}000) = \$15{,}000$ per period — a positive but comparatively modest improvement, entirely from $OE$ reduction, with $I$ increased by $200,000 and no throughput gain at all.

Contrasting the two examples shows why TA appraisal requires the *full* $T$/$OE$/$I$ triangulation rather than judging an investment by any single metric (constraint-elevation status, cost savings, or capital outlay) in isolation — a constraint-elevating investment can still destroy profit if its $OE$ cost is too high, while a non-constraint investment can still be worthwhile if it is a sufficiently large genuine $OE$ reduction relative to its capital cost.

### Diagram: Investment Appraisal Decision Path

```mermaid
flowchart TD
    A["Proposed capital investment (svg_diagram)"] --> B{"Does it add capacity<br/>at the current constraint?"}
    B -->|No| C["ΔT = 0<br/>(non-constraint capacity gain<br/>has no throughput effect)"]
    C --> D{"Does it produce a genuine<br/>ΔOE reduction or other benefit?"}
    D -->|Yes| E["ΔNP = ΔT − ΔOE<br/>(evaluate against ΔI for ROI)"]
    D -->|No| F["Likely poor investment:<br/>ΔI increases with no ΔNP benefit"]
    B -->|Yes| G["Calculate ΔT using<br/>T/CU-ranked product mix<br/>for the freed capacity"]
    G --> H["Calculate ΔOE<br/>(depreciation, maintenance, labor)"]
    H --> I["ΔNP = ΔT − ΔOE"]
    I --> J{"ΔNP positive and<br/>ΔROI meets hurdle rate?"}
    J -->|Yes| K["Proceed with investment"]
    J -->|No| L["Reject or seek lower-cost<br/>alternative to elevate constraint"]
```

### Additional Considerations

**Key Points**

- **Investment options should be compared against each other, not evaluated in isolation.** Where multiple candidate investments could each elevate the constraint, TA appraisal ranks them by $\Delta ROI$ (or by $\Delta NP$ per dollar of $\Delta I$) to identify the best use of limited capital, consistent with TOC's broader emphasis on prioritizing scarce resources — here, investment capital itself — toward their highest-value use.
- **Non-capital alternatives should be considered before capital investment.** Because elevating the constraint is expensive and often slow (Step 4 of the Five Focusing Steps), TOC emphasizes first fully exploiting and subordinating around the existing constraint (Steps 2 and 3) — including offloading some constraint work via the make-versus-buy decision, eliminating waste at the constraint, or improving its scheduling — since these frequently increase effective constraint capacity at far lower $\Delta I$ than new equipment.
- **A successful constraint-elevating investment changes the constraint's location.** Once sufficient capacity is added, the constraint may shift to a different resource (a "moving" constraint); subsequent investment appraisal must re-identify the new constraint before evaluating further capacity investments, since capacity added to the *previous* constraint no longer has the same throughput-elevating effect once it is no longer the binding resource.
- **Depreciation and accounting treatment**: TA does not ignore depreciation — it is included in $OE$ — but does not allocate it per unit of output; this preserves the direct $\Delta T$ vs. $\Delta OE$ comparison without the unit-cost distortions that per-unit depreciation allocation can introduce into a traditional payback or unit-cost-reduction analysis. [Inference: treatment of depreciation as a period OE cost rather than a per-unit allocated cost is the standard TA convention described in the throughput accounting literature; specific accounting or tax treatment for external reporting purposes may still require traditional depreciation allocation, which is a separate concern from the internal decision-support calculation described here.]

### Interaction with the Five Focusing Steps

**Key Points**

- Capital investment appraisal is the canonical application of Step 4 ("Elevate the constraint") — it is the step TOC explicitly reserves for *after* the constraint has been fully exploited (Step 2) and the rest of the system subordinated to it (Step 3), reflecting the principle that capital should not be spent to add capacity until existing capacity is being used to its fullest practical extent.
- Once an investment elevates the constraint and the constraint's location changes, Step 5 ("Repeat the process, do not let inertia become the new constraint") is a direct signal that investment appraisal is an ongoing, cyclical process, not a one-time capital budgeting event — the appraisal framework must be reapplied against whatever resource is newly identified as the constraint.

### Conclusion

Capital investment appraisal under Throughput Accounting evaluates a proposed investment by its combined effect on system Throughput, Operating Expense, and Investment, with particular emphasis on whether the investment elevates the current system constraint — a necessary but not sufficient condition for the investment to increase Net Profit. This framework frequently diverges from traditional capital budgeting conclusions based on local efficiency, unit cost reduction, or payback period alone, since those methods do not explicitly trace an investment's effect through to system-level throughput relative to the constraint, and can favor locally impressive but system-irrelevant investments over comparatively modest ones that directly address the true bottleneck.

**Related Topics**

- The Five Focusing Steps: Identify, Exploit, Subordinate, Elevate, Repeat
- Product Mix Optimization under a Single Constraint
- Make versus Buy Decisions under Throughput Accounting
- Moving/Wandering Constraints and Re-evaluation Cadence
- Return on Investment (ROI) versus Traditional Payback Period Analysis
- Local Optimization versus Global (System) Optimization