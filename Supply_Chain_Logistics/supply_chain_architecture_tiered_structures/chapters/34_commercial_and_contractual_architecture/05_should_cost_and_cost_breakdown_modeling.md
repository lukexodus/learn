## Should Cost and Cost Breakdown Modeling


### Overview

Should Cost and Cost Breakdown Modeling are analytical techniques buyers use to independently estimate what a product *ought* to cost to produce, rather than relying solely on a supplier's quoted price as the basis for negotiation. Where a supplier's quotation reflects whatever price the supplier chooses to offer — shaped by market conditions, margin targets, and competitive pressure — a should-cost model reconstructs the underlying cost drivers (material, labor, overhead, process time, yield) from first principles, giving the buyer an independent, defensible reference point for evaluating whether a quoted price is reasonable, and specifically where within the cost structure any gap between quote and should-cost actually lives.

### Should-Cost Modeling

**Definition and Purpose**

A should-cost model is a bottom-up cost estimate built by the buyer (or a specialized cost-engineering function) using engineering knowledge of the manufacturing process, material specifications, expected cycle times, and typical labor/overhead rates for the relevant industry and geography — independent of, and prior to, seeing the supplier's actual quoted price. The purpose is not merely to negotiate a lower price, but to identify *where* a quote diverges from expected cost, which reveals whether the divergence reflects legitimate cost factors the model missed, supplier inefficiency, or simply margin.

**Construction Method**

```mermaid
flowchart TD
    A["Part drawing / specification"] --> B["Process routing determined:
which manufacturing steps are required"]
    B --> C["Material cost estimated:
volume/mass × material index price"]
    B --> D["Cycle time estimated per step
(machine time + labor time)"]
    D --> E["Labor cost: cycle time × labor rate
for the relevant geography"]
    D --> F["Machine/overhead cost:
cycle time × machine rate"]
    C --> G["Yield/scrap factor applied"]
    E --> G
    F --> G
    G --> H["Tooling/NRE amortization
added per unit"]
    H --> I["Should-Cost estimate
(material + labor + overhead + tooling)"]
    I --> J["Margin assumption applied
(industry-typical range)"]
    J --> K["Should-Price for comparison
against supplier quote"]
```

**Data Sources for Model Inputs**

- **Material cost**: derived from published commodity indices (see Index Linked Pricing) applied to the actual material volume/mass required by the design, including an allowance for scrap/yield loss.
- **Labor rates**: industry- and geography-specific benchmarked labor cost data, since identical process steps carry substantially different labor cost depending on manufacturing location.
- **Machine rates**: an hourly cost figure for the specific class of equipment required (a CNC machining center, an injection molding press of a given tonnage, a specific plating line), reflecting depreciation, energy, and maintenance allocated per operating hour.
- **Cycle time**: estimated from the part's geometry and the known throughput characteristics of the required process — often validated against time-and-motion studies or standard process planning software/databases specific to the manufacturing domain.
- **Yield/scrap rate**: an assumed or historically benchmarked percentage of material or in-process units lost to defects, applied to inflate raw material and processing cost per good unit produced.

### Cost Breakdown Modeling (Cost Breakdown Structure)

**Definition**

A Cost Breakdown Structure (CBS) decomposes a quoted or should-cost price into its constituent categories, typically:

| Category | Description |
| --- | --- |
| Direct material | Raw material and purchased components consumed in the part |
| Direct labor | Labor directly applied to producing the part |
| Manufacturing overhead | Machine time, facility, utilities, indirect labor allocated to the part |
| Tooling / Non-Recurring Engineering (NRE) | One-time costs (dies, molds, fixtures, process development) amortized across expected production volume |
| SG&A (Selling, General & Administrative) | Supplier's business overhead allocated per unit |
| Logistics/freight | Cost of transporting the part from the supplier to the buyer |
| Margin/profit | The supplier's target profit built into the quoted price |

**Distinguishing CBS from Should-Cost Modeling**

A CBS is typically obtained *from the supplier* (requested contractually, particularly under cost-plus or target-cost arrangements — see Contract Types — which generally require open-book costing as a condition of the pricing mechanism itself) and represents the supplier's own claimed cost structure. A should-cost model is the buyer's *independent* estimate, built without relying on the supplier's disclosed figures. The two are typically compared against each other: significant, unexplained divergence between a supplier-provided CBS and an independently built should-cost model is itself a signal warranting further investigation — either the buyer's model has missed a genuine cost factor, or the supplier's claimed breakdown does not accurately reflect actual cost.

### Application in Negotiation

**Key Points**

- Should-cost analysis is most valuable during initial sourcing and price negotiation, where it gives the buyer a defensible counter-position to a supplier's quote that goes beyond "your price seems high" to a specific claim about which cost element appears inflated relative to expectation.
- Cost breakdown transparency (open-book costing) is generally a prerequisite for target-cost and gain-share contract structures (see Contract Types), since sharing cost variance meaningfully requires both parties working from a mutually visible, agreed cost baseline rather than the buyer's should-cost estimate alone.
- Should-cost models are also used proactively during design stage (Design-to-Cost / Target Costing practices), informing engineering decisions about material choice, tolerance specification, or process selection before a supplier is even engaged, since design decisions made without cost visibility frequently lock in cost structure that later negotiation cannot meaningfully change.
- Divergence identified through cost breakdown comparison frequently isolates negotiation leverage to a specific, addressable factor — for example, revealing that a quote's apparent premium is concentrated in an inflated scrap-rate assumption rather than in material or labor cost, which redirects the negotiation toward a specific, verifiable process improvement rather than a general price reduction demand.

### Application Across Tiers

**Key Points**

- Should-cost modeling is typically applied at every tier boundary independently: an OEM applies should-cost analysis to its Tier 1 suppliers, and a well-run Tier 1 organization applies the same discipline to its own Tier 2 sourcing decisions, since the analytical technique does not depend on being the ultimate customer.
- Should-cost transparency can create tension when it reveals that a lower tier's margin is thin relative to the value it's capturing, versus when it reveals genuine cost inefficiency — distinguishing between the two requires the buyer to interpret the model's output carefully rather than treating any positive gap between quote and should-cost as unjustified margin.
- Multi-tier should-cost visibility (the buyer modeling not just its direct supplier's cost, but attempting to estimate the cost structure several tiers upstream for a critical raw material or subcomponent) is a more advanced practice, valuable specifically when a critical input's cost is opaque due to it passing through several intermediary tiers before reaching the buyer's direct supplier.

### Common Failure Modes

- **Should-cost model built on outdated or generic benchmark data**: labor rates, machine rates, or material indices not refreshed to reflect current market conditions, producing a should-cost figure that is systematically wrong in a direction the buyer may not recognize without periodic model validation.
- **Cycle time underestimated due to missing process nuance**: a should-cost model that does not account for a specific process constraint (a required cooling time, a mandatory in-process inspection step) that a supplier's actual process must include, making the should-cost estimate unrealistically low and undermining its credibility in negotiation.
- **Supplier-provided cost breakdown accepted without independent validation**: treating an open-book CBS as inherently accurate without cross-checking it against an independent should-cost estimate, defeating the purpose of having two independent perspectives to compare.
- **Should-cost used purely as a price-reduction tool without engineering follow-through**: identifying a cost driver (e.g., an overly tight tolerance driving unnecessary process cost) but only pursuing a price argument rather than pursuing the design change that would genuinely reduce cost for both parties.

### Related Topics

- Pricing Mechanisms and Index Linked Pricing
- Contract Types: Fixed Price, Cost Plus, Target Cost, and Gain Share
- Design-to-Cost and Target Costing methodologies
- Open-book costing requirements under target-cost agreements
- Value Engineering and Value Analysis (VE/VA) programs
- Total Cost of Ownership (TCO) analysis across tiers