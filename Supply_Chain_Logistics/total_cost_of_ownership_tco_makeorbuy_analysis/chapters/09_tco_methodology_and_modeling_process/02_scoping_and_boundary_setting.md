## Scoping and Boundary Setting

### Overview

Scoping and boundary setting is the process of explicitly defining what is included and excluded from a TCO analysis — which costs, whose costs, which time period, and which organizational or system boundaries the model covers. It follows directly from Defining Decision Context and Objectives: once the decision the analysis serves is clear, scoping translates that decision context into concrete inclusion/exclusion rules that govern every subsequent modeling choice, including the cost category selection covered under Choosing Cost Categories and Model Granularity. Poorly defined scope is one of the most common sources of TCO analyses that cannot be fairly compared to each other, since two studies with different implicit boundaries can produce very different cost figures for reasons that have nothing to do with the actual economics of the alternatives being evaluated.

### Dimensions of Scope

A complete scope definition addresses several distinct boundary dimensions, each of which must be set explicitly rather than left implicit:

```mermaid
flowchart TD
    A["Scope and Boundary Definition (svg_diagram)"] --> B[Cost Boundary: Which Costs]
    A --> C[Organizational Boundary: Whose Costs]
    A --> D[Temporal Boundary: What Time Period]
    A --> E[System Boundary: What Counts as Part of the Asset]
    A --> F[Alternative Boundary: What Options Are Compared]
```

- **Cost boundary**: which cost categories and cost types are included — direct costs only, or also indirect and hidden costs; internal costs only, or also externalized costs borne by other parties.
- **Organizational boundary**: whose costs count — a single department's budget, the whole organization, or costs borne by external parties (citizens, partner agencies) that the organization does not directly pay but that are affected by the decision.
- **Temporal boundary**: the analysis period or study horizon — tied to the useful life determination covered under Economic Life vs. Physical Life vs. Technological Life, but also potentially constrained by a specific decision-relevant horizon (e.g., a budget cycle or contract term) shorter than the asset's full useful life.
- **System boundary**: what physically or logically counts as part of the asset or system being costed — for a software system, does the boundary include only the core application, or also the infrastructure it runs on, the integrations it depends on, and the end-user devices required to access it.
- **Alternative boundary**: which alternatives are included in the comparison, including whether the status-quo/"do nothing" baseline (as emphasized under Defining Decision Context and Objectives) is treated as in-scope.

**Key Points**

- Each boundary dimension should be set consistently across every alternative being compared — applying a narrower cost, organizational, or system boundary to one alternative than another systematically biases the comparison in favor of whichever alternative was scoped more narrowly, echoing the inconsistent-granularity pitfall discussed under Choosing Cost Categories and Model Granularity.
- Scope decisions should be documented explicitly in the analysis, not left implicit, since an undocumented scope boundary is a common source of later disputes about whether a comparison was "fair," particularly when the analysis is reviewed by stakeholders who were not involved in the original scoping decisions.

### Internal vs. Externalized Cost Boundaries

**Key Points**

- A narrow organizational boundary counts only costs the deciding organization directly pays; a broader boundary also counts costs shifted onto other parties — end users, partner organizations, or, in a public-sector context, citizens themselves (for example, the time cost citizens spend navigating a poorly designed government service, or the cost imposed on other government agencies that must integrate with a chosen system).
- Choosing a narrow organizational boundary is often reasonable and appropriate for a straightforward budget/procurement decision limited to the deciding organization's own funds, but it can produce a misleading picture of total societal or system-wide cost if an alternative achieves lower cost to the deciding organization specifically by shifting cost onto external parties — this connects to the whole life value and total value of ownership framing, where a broader value/cost boundary can reverse a narrower comparison's conclusion.
- Public-sector TCO analyses, including those for civic technology systems, should consider explicitly whether a citizen-facing cost or benefit dimension belongs within scope, given the public interest rationale for the decision, even if the primary organizational boundary remains the LGU's own budget.

### Temporal Boundary and Its Interaction with Useful Life

**Key Points**

- The temporal boundary (study period) should generally be informed by the useful life analysis covered under Economic Life vs. Physical Life vs. Technological Life — using the binding constraint (whichever of physical, economic, or technological life is shortest) as the default study period, unless the decision context specifically calls for a different horizon.
- Some decision contexts impose a temporal boundary shorter than the full useful life — for example, a multi-year budget appropriation cycle, a contract term, or a political/administrative planning horizon — in which case the analysis should explicitly note that costs beyond the study period (including any expected replacement or renewal costs) are out of scope, to avoid an unstated assumption that the analysis captures the asset's full life cycle when it does not.
- Where the temporal boundary is shorter than an asset's full useful life, residual value at the end of the study period (as discussed under Residual Value and Secondary Market Considerations) becomes a more consequential input, since it captures the value of the asset's remaining, out-of-scope useful life at the boundary point.

### System Boundary Definition

**Key Points**

- System boundary definition is particularly important, and particularly easy to get wrong, for IT and software systems, where a system rarely operates in isolation — it depends on underlying infrastructure, network connectivity, integrations with other systems, and the devices and training required for end users to actually use it.
- A narrowly drawn system boundary (e.g., only the software license cost) can dramatically understate true TCO by excluding infrastructure, integration, training, and support costs that are genuinely part of what it costs to operate the system — this is a common and consequential scoping error in software procurement comparisons, particularly when comparing a cloud-hosted option (where infrastructure cost is bundled into the subscription price and therefore visible) against an on-premise option (where infrastructure cost is a separate line item and easily overlooked if the system boundary is drawn too narrowly around the software alone).
- Defining the system boundary consistently across compared alternatives is essential precisely because different technical architectures (cloud vs. on-premise, custom-built vs. commercial-off-the-shelf) naturally package costs differently, and an inconsistent boundary can make cost structures that are substantively similar appear artificially different, or vice versa.

### A Practical Scoping Checklist

1. State explicitly which cost categories (per the taxonomy in Choosing Cost Categories and Model Granularity) are in scope and which are excluded, and why.
2. State explicitly whose costs are counted — the deciding organization only, or a broader set of stakeholders — and the rationale for that choice given the decision context.
3. State the temporal boundary (study period) and its relationship to the underlying asset's useful life, noting explicitly if the study period is shorter than full useful life and how residual value is being handled at that boundary.
4. State the system boundary — what is included as "part of" each alternative being compared (infrastructure, integrations, training, support) — and confirm this boundary is drawn consistently across all alternatives.
5. State which alternatives are in scope, explicitly confirming whether a status-quo/"do nothing" baseline is included.
6. Document all of the above in the analysis itself, so a later reviewer can assess whether the scope was appropriate to the decision context without needing to reconstruct unstated assumptions.

### Example: LGU Document Management System

Applying scoping and boundary setting to a comparison between continuing an existing document management system (DMS) and replacing it, for a local government unit:

- **Cost boundary**: the LGU decides to include direct financial costs (licensing, hosting, hardware, labor) and explicitly decides whether to attempt to quantify indirect costs such as citizen wait-time cost, documenting this choice rather than leaving it ambiguous.
- **Organizational boundary**: the primary analysis boundary is the LGU's own budget, but a supplementary note documents the citizen-facing service-quality dimension as a value consideration outside the strict cost boundary, consistent with the Whole Life Value framing where appropriate.
- **Temporal boundary**: the study period is set to five years, aligned with the shorter of the current system's remaining technological life (per Economic Life vs. Physical Life vs. Technological Life) and the LGU's multi-year capital planning cycle, with the boundary and its rationale stated explicitly.
- **System boundary**: for a fair comparison, both the "continue current system" and "replace with new system" alternatives are scoped to include not only software/licensing cost but also hosting infrastructure, integration with the LGU's other systems, staff training, and ongoing support — ensuring the comparison does not inadvertently favor one option merely because its infrastructure or integration costs are bundled less visibly into its pricing structure.
- **Alternative boundary**: continuing the current system (the status-quo baseline) is explicitly included as an alternative, incorporating its projected rising maintenance costs and approaching obsolescence risk, rather than comparing only the candidate replacement systems against each other.

### Practical Guidance

1. Set and document all five scope dimensions (cost, organizational, temporal, system, alternative boundaries) explicitly before beginning cost data collection, rather than allowing scope to emerge implicitly from whatever data happens to be readily available.
2. Apply the same boundary definitions consistently across every alternative being compared, since inconsistent scoping is one of the most common sources of biased or non-comparable TCO results.
3. Pay particular attention to system boundary consistency when comparing architecturally different alternatives (cloud vs. on-premise, custom vs. commercial-off-the-shelf), since these often package costs differently in ways that can distort a narrowly scoped comparison.
4. Explicitly address whether the study period matches the asset's full useful life or a shorter decision-relevant horizon, and handle residual value accordingly at whichever boundary is chosen.
5. Document scope decisions and their rationale within the analysis itself, supporting the auditability expectations discussed under Life Cycle Costing Standards and Guidelines.

**Next Steps**

- Defining Decision Context and Objectives
- Choosing Cost Categories and Model Granularity
- Economic Life vs. Physical Life vs. Technological Life
- Whole Life Value and Total Value of Ownership
- Residual Value and Secondary Market Considerations
- Life Cycle Costing Standards and Guidelines