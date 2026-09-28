## Design to Cost and Design for Total Cost

### Overview

Design to Cost (DTC) and Design for Total Cost are related methodologies that treat life cycle cost as an explicit, binding design requirement rather than a metric measured only after a design is completed. Both approaches formalize the practice described more generally under design influence on life cycle cost: because design decisions determine the majority of downstream Operation and Maintenance cost, these methodologies push cost management earlier into the design process, setting cost targets that constrain design choices alongside functional and performance requirements.

### Design to Cost (DTC)

**Key Points**

- DTC sets a maximum allowable cost — often an acquisition cost ceiling, though it can also be a life cycle cost ceiling — as a fixed design requirement, equal in priority to functional and performance requirements.
- Cost is treated as an independent variable in the design process, not a dependent outcome: the design team designs *to* the cost target, adjusting scope, materials, or features as needed to remain within it, rather than designing a solution first and discovering its cost afterward.
- DTC originated in defense and aerospace acquisition programs (notably U.S. Department of Defense practice from the 1960s–1980s) where program cost overruns motivated treating cost as a firm constraint rather than an estimate to be reconciled after the fact [Unverified — specific historical origin details should be checked against acquisition-policy literature if precision is required].
- A DTC target is typically allocated top-down: a total program or system cost ceiling is broken down into sub-allocations for major components or subsystems, each of which becomes a design constraint for the team responsible for that component.

### Design for Total Cost

**Key Points**

- Design for Total Cost extends the same discipline from acquisition cost alone to the full life cycle cost — acquisition, implementation, operation, maintenance, and disposal combined.
- Where DTC often focuses on hitting an upfront price or budget ceiling, Design for Total Cost explicitly evaluates trade-offs between upfront cost and downstream operating/maintenance cost, since a design that minimizes acquisition cost in isolation frequently increases total life cycle cost.
- This distinction matters in practice because acquisition-cost-only targets can create a perverse incentive to under-invest in quality, maintainability, or efficiency in ways that shift cost into later, harder-to-attribute budget lines — the same dynamic described in design influence on life cycle cost, where lower-grade component selection reduces acquisition cost while increasing maintenance frequency.

```mermaid
flowchart TD
    A["Set Cost Target (svg_diagram)"] --> B{Design to Acquisition Cost Only?}
    B -->|Yes: DTC narrow form| C[Optimize for Upfront Price]
    B -->|No: Design for Total Cost| D[Optimize for Full Life Cycle Cost]
    C --> E[Risk: Cost Shifted to O&M Stage]
    D --> F[Balanced Trade-off: Acquisition vs O&M]
```

### Process Structure

A typical Design for Total Cost process follows these steps:

1. **Set the target**: establish a total life cycle cost ceiling or target, informed by budget constraints, competitive benchmarks, or affordability analysis.
2. **Allocate the target**: break the total target down into sub-targets across major cost categories (acquisition, implementation, O&M, disposal) and/or across major system components or modules.
3. **Design within constraints**: design teams generate candidate solutions for each component, evaluating each against both its functional requirements and its allocated cost sub-target.
4. **Trade-off analysis**: where a candidate design exceeds its target in one category (e.g., acquisition) but reduces cost elsewhere (e.g., O&M), evaluate the net life cycle cost effect rather than rejecting the design on the basis of the single category overrun.
5. **Track and reconcile**: monitor cumulative cost against the target throughout design, using a running life cycle cost estimate (often the same model developed for TCO/LCC analysis) rather than reconciling only at design completion.
6. **Iterate or descope**: where the target cannot be met without violating a hard functional requirement, escalate the trade-off explicitly (raise the target, relax the requirement, or accept the overrun) rather than allowing scope or cost to drift silently.

### Design to Cost vs. Cost Estimation

It is useful to distinguish DTC from ordinary cost estimation, since the two are often conflated:

| Aspect | Cost Estimation | Design to Cost |
| --- | --- | --- |
| Cost's role | Dependent variable — measured after design | Independent variable — fixed input constraining design |
| Timing | Typically follows or accompanies design | Precedes and actively shapes design |
| Design team incentive | Report cost accurately | Achieve functional requirements within the cost ceiling |
| Response to overrun | Document the overrun | Redesign, descope, or escalate before finalizing |

### Example: DMS Module Design

Applying Design for Total Cost to a document management system (DMS) workflow module for a local government unit:

- **Target setting**: the LGU's IT office sets a total 5-year life cycle cost ceiling for the workflow module, informed by the department's available multi-year budget appropriation.
- **Allocation**: the ceiling is split into sub-targets for licensing/acquisition, hosting/operating cost, and an assumed annual maintenance/support budget.
- **Trade-off**: the design team evaluates a hard-coded workflow implementation (lower implementation cost, but each future workflow change requires a costed development cycle) against a configurable state-machine implementation (higher implementation cost, but lower marginal cost per future workflow change).
- **Net life cycle evaluation**: using the running life cycle cost model, the team projects that the state-machine approach exceeds the implementation-stage sub-target but reduces the O&M-stage total sufficiently that overall 5-year life cycle cost is lower — leading to acceptance of the design despite the individual-category overrun.
- **Reconciliation**: because the trade-off was evaluated against total life cycle cost rather than the implementation sub-target alone, the design is approved without needing to escalate a budget exception, since the total ceiling is still met.

### Common Pitfalls

- **Optimizing the wrong ceiling**: applying DTC discipline to acquisition cost alone (without an explicit Design for Total Cost extension) can systematically shift cost into O&M, producing a design that meets its cost target on paper while increasing true total cost of ownership.
- **Static targets in a changing cost environment**: a cost ceiling set early and never revisited can become disconnected from actual cost drivers (e.g., cloud pricing changes, inflation in hardware costs) — allocations should be reconciled at defined checkpoints, echoing the stage-gate re-estimation practice used in general life cycle costing.
- **Allocation without ownership**: sub-allocating a total target across components without assigning clear accountability for each sub-target tends to produce diffusion of responsibility, where no single team feels ownership of the overall ceiling.
- **Ignoring non-monetized costs**: Design for Total Cost analysis can undercount costs that are real but harder to monetize precisely (e.g., end-user time cost, opportunity cost of delayed features) — these should be estimated and included explicitly rather than omitted because they are inconvenient to quantify.

**Next Steps**

- Value Engineering Methodology and Function Analysis
- Design Influence on Life Cycle Cost
- Cost Commitment and Cost Incurrence Curves
- Top-Down vs. Bottom-Up Cost Allocation Techniques
- Trade-off Analysis Between CapEx and OpEx in Design Alternatives
- Affordability Analysis and Budget-Constrained Design