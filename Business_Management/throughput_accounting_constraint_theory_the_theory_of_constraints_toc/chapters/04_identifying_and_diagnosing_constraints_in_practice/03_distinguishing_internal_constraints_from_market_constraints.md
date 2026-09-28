## Distinguishing Internal Constraints from Market Constraints

### Conceptual Foundation

Distinguishing internal constraints from market constraints is a critical diagnostic branch point in constraint identification, because the two constraint types require entirely different management responses despite both capping system Throughput. An internal constraint is a physical resource or policy within the organization's own operations that limits output below what the market would otherwise absorb; a market constraint exists when the organization's internal capacity exceeds what the market currently demands, meaning the limiting factor lies outside the organization's direct operational control. Misdiagnosing which type of constraint is present leads to systematically wrong actions — applying internal-constraint tactics (capacity elevation, exploitation of a physical resource) to a market-constrained system wastes capital, while applying market-constraint tactics (demand generation, pricing changes) to an internally constrained system fails to address the actual bottleneck.

**Key Points**

- An internal constraint exists when at least one internal resource's required capacity meets or exceeds its available capacity, given current market demand.
- A market constraint exists when every internal resource has capacity in excess of what current market demand requires, meaning the system could produce and sell more if only the market would absorb it.
- The distinction is not always binary or permanent — systems can shift between internal and market constraints over time as demand, capacity, or product mix change, requiring periodic re-diagnosis consistent with Step Five (Repeat).

### Diagnostic Test: Comparing Aggregate Capacity Against Aggregate Demand

The foundational diagnostic test compares, across every resource in the system, whether Required Time (driven by current demand) approaches or exceeds Available Time at any point:

$$\text{Internal Constraint Present} \iff \exists \, i : \text{Required Time}_i \geq \text{Available Time}_i$$



$$\text{Market Constraint Present} \iff \forall \, i : \text{Required Time}_i < \text{Available Time}_i$$

If no internal resource's required time approaches its available capacity — every resource shows meaningful slack relative to current demand — the system is not internally constrained; it can produce more than the market currently absorbs, making the market itself the limiting factor on Throughput.

**Example**

A furniture manufacturer's capacity analysis shows every work center operating at 55-70% of available capacity relative to current order volume. No internal resource is close to its capacity ceiling. Despite this apparent operational slack, monthly Throughput has plateaued because order volume itself has stopped growing — the constraint here is external: the market is not generating enough orders to consume the plant's available capacity, regardless of how efficiently internal operations run.

### Comparative Table: Internal Constraint versus Market Constraint

| Dimension | Internal Constraint | Market Constraint |
| --- | --- | --- |
| Diagnostic signal | At least one resource's required time approaches/exceeds available time | All resources show meaningful capacity slack relative to current demand |
| Primary limiting factor | A physical resource, labor pool, or internal policy | Insufficient customer orders/demand to consume available capacity |
| Exploitation focus | Maximize output of the specific constrained resource (idle-time elimination, T/CU ranking, quality relocation) | Maximize Throughput per unit of market opportunity (pricing, offer design, segment targeting) |
| Subordination focus | Pace non-constraint resources to the internal constraint's output rate | Align production planning and inventory positioning to support sales/marketing responsiveness |
| Elevation focus | Add capacity (equipment, labor, outsourcing) at the constrained resource | Grow the market itself (new segments, differentiated offers, demand generation) |
| Typical symptom | Persistent queues/WIP before a specific resource; expediting concentrated at one point | Low overall utilization across the board; sales/order backlog does not exist; finished goods inventory may accumulate |
| Risk of misdiagnosis | Investing in unnecessary internal capacity elevation while true constraint is market-side | Neglecting a genuine internal capacity shortfall while incorrectly pursuing demand-generation strategies |

### The "Mafia Offer" and Market Constraint Exploitation

When a market constraint is correctly identified, TOC literature (particularly Goldratt's later work) proposes constructing a **"Mafia Offer"** — an offer so compelling in value to a specific market segment that competitors cannot easily match it without incurring losses, thereby growing the addressable market rather than competing solely on price within the existing market. This differs fundamentally from internal-constraint exploitation, which centers on physical resource management rather than value proposition design.

**Key Points**

- A Mafia Offer typically leverages the organization's existing spare internal capacity to deliver something the market genuinely values (faster delivery, greater customization, bundled services) that competitors, lacking similar spare capacity, cannot replicate without their own capacity investment.
- Because internal capacity is already available (that is precisely why the constraint is market-side, not internal), delivering a Mafia Offer often requires little or no additional capital investment — it primarily requires strategic and marketing effort, distinguishing this market-constraint elevation tactic from the capital-intensive elevation typically required for internal physical constraints.
- Constructing an effective Mafia Offer requires identifying what the target market segment genuinely values but currently cannot easily obtain — a market-research and value-proposition exercise distinct from the capacity-analysis techniques used for internal constraint diagnosis.

### Diagram: Diagnostic Branch Point Between Internal and Market Constraints

```mermaid
flowchart TD
    A[Compute Required Time vs Available Time for every internal resource] --> B{Does any resource's Required Time approach/exceed Available Time?}
    B -->|Yes| C[INTERNAL CONSTRAINT]
    C --> C1[Exploit: maximize output at that specific resource]
    C1 --> C2[Subordinate: pace other resources to it]
    C2 --> C3[Elevate: add capacity via investment, labor, or outsourcing]

    B -->|No - all resources show meaningful slack| D[MARKET CONSTRAINT]
    D --> D1[Exploit: maximize Throughput per unit of market opportunity - pricing, segment targeting]
    D1 --> D2[Subordinate: align production planning and inventory to support sales responsiveness]
    D2 --> D3[Elevate: grow the market - Mafia Offer, new segments, demand generation]
```

### Mixed and Transitional Cases

Real systems do not always present as cleanly internally constrained or market constrained; several intermediate patterns commonly arise:

- **Product-specific market constraint alongside a different product's internal constraint**: A multi-product operation may face a market constraint for Product A (demand-limited) while simultaneously facing an internal capacity constraint for Product B (capacity-limited) at a shared or product-specific resource, requiring differentiated exploitation strategies within the same facility.
- **Seasonal oscillation between constraint types**: A system may be internally constrained during peak demand periods and market constrained during off-peak periods, requiring management practices (staffing flexibility, buffer sizing) that accommodate the shift rather than assuming a single fixed constraint type year-round.
- **A constraint that appears market-limited but is actually a disguised policy constraint**: Low order volume might reflect not genuine market saturation but an internal policy (e.g., restrictive credit terms, slow quoting turnaround, limited sales territory coverage) that is suppressing demand the market would otherwise provide — in this case, the apparent "market constraint" is more accurately diagnosed as an internal policy constraint affecting the sales/order-generation process, requiring the diagnostic techniques applicable to policy constraints rather than either pure internal-capacity or pure external-market tactics. [Inference: distinguishing a genuine market constraint from a policy-suppressed demand signal requires investigating the specific cause of low order volume, and is not automatically resolved by capacity analysis alone.]

### Common Errors in Distinguishing the Two

**Key Points**

- **Assuming low utilization always means market constraint**: Low utilization at non-constraint resources is expected and correct even when an internal constraint exists elsewhere in the system (per subordination logic); low utilization must be checked across *all* resources, including the suspected constraint candidate, before concluding no internal constraint is present.
- **Pursuing capital-intensive internal elevation when the true constraint is market-side**: Investing in additional equipment or headcount without first verifying that internal capacity is genuinely insufficient relative to demand wastes capital that would be better directed toward demand-generation efforts.
- **Pursuing demand-generation efforts when an internal constraint already limits fulfillment**: Investing in marketing or sales expansion without first confirming sufficient internal capacity exists to fulfill the resulting additional demand risks generating orders the organization cannot deliver on time, damaging customer satisfaction and the necessary condition of market trust.
- **Treating a policy-suppressed demand signal as a genuine market constraint**: Concluding "the market simply doesn't want more" without investigating whether internal policies (pricing, terms, responsiveness) are artificially suppressing demand that would otherwise materialize.

### Boundary Conditions

- The internal-versus-market constraint distinction assumes demand data is reasonably reliable and reflects genuine market capacity to absorb output; in markets with significant price elasticity or where the organization has not yet tested alternative pricing or offer structures, apparent "market saturation" may not reflect the market's true absorptive capacity under a different value proposition. [Inference: the true ceiling of market demand is often not fully known until alternative offers or pricing have been tested, meaning an apparent market constraint diagnosis carries some inherent uncertainty until such testing occurs.]
- In organizations with highly seasonal or cyclical demand patterns, a single point-in-time capacity-versus-demand snapshot may misdiagnose the constraint type; analysis across a full demand cycle is typically necessary to determine whether the system is predominantly internally constrained, market constrained, or oscillates between the two.

### Related Topics

- Step One: Identifying the system constraint
- Capacity and Utilization Analysis Techniques
- Policy constraints versus physical constraints
- Step Two: Exploiting the constraint (market-constraint variant)
- Product mix optimization and Throughput per Constraint Unit (T/CU)
- The Cost World versus the Throughput World