## Target Costing and Kaizen Costing

### Overview

Target Costing and Kaizen Costing close this chapter by inverting the analytical direction used throughout the preceding cost-accounting methods. Where absorption costing, ABC, TDABC, and standard costing (Items "Absorption vs Variable Costing" through "Standard Costing and Variance Analysis") start from actual or estimated costs and build upward to a total, Target Costing starts from an externally determined acceptable price and works backward to determine what cost the organization must achieve — reversing the conventional cost-then-price sequence. Kaizen Costing then extends this forward across the product or system's lifecycle as a continuous cost-reduction discipline, directly relevant to sustaining a favorable TCO after initial deployment.

### Target Costing: Core Definition

**Target Costing**: A cost management methodology in which the allowable cost of a product or system is derived by starting from a market-determined or organizationally-required price/budget ceiling, then subtracting the required profit margin (or budget headroom), leaving the *target cost* that development and sourcing decisions must be designed to meet.

$$\text{Target Cost} = \text{Target Price (or Budget Ceiling)} - \text{Required Margin (or Budget Buffer)}$$

This is a direct reversal of the traditional cost-plus approach (also seen in the Cost-Plus transfer pricing method, Item "Transfer Pricing Fundamentals"), where cost is determined first and price/budget is derived by adding a markup.

|  | Traditional Cost-Plus Approach | Target Costing Approach |
| --- | --- | --- |
| Starting point | Estimate cost | Determine target price or budget ceiling |
| Direction of calculation | Cost → Price (add margin) | Price/Budget → Cost (subtract margin) |
| Design implication | Design proceeds independent of cost target; cost is discovered afterward | Design is constrained from the outset to meet the target cost |

### Why Target Costing Matters for TCO in Procurement Contexts

In a TCO or make-or-buy context, Target Costing reframes the decision-support question: rather than asking "what will this system cost us," the question becomes "given our budget ceiling or acceptable TCO threshold, what functional scope, architecture, or vendor terms can we afford" — directly connecting to the materiality-threshold concept introduced in Item "When TCO Analysis Is Worth the Effort," but applied prescriptively (setting the cost ceiling before the decision) rather than diagnostically (evaluating a cost after the fact).

**Application to a build decision**: If an organization has a firm multi-year TCO ceiling for a records management system (e.g., a legislatively fixed budget appropriation), Target Costing works backward from that ceiling to determine the maximum acceptable development effort, feature scope, and infrastructure specification — rather than designing an ideal system first and discovering it exceeds the available budget.

**Application to a buy decision**: A target TCO ceiling can be used directly in vendor negotiation, establishing the maximum acceptable total contract value (inclusive of licensing, implementation, and support) before evaluating which vendor's offering can be scoped to fit within it.

### Value Engineering as a Target Costing Tool

Achieving a target cost typically requires **value engineering** — systematically analyzing each cost-driving element of a system's design to determine whether it delivers value proportional to its cost, and modifying or eliminating elements that do not, without compromising essential functionality.

$$\text{Value} = \frac{\text{Function/Benefit Delivered}}{\text{Cost}}$$

Value engineering directly applies the relevance testing framework from Item "Relevant vs Irrelevant Costs" at the design stage: for each cost-driving design element, the question becomes whether its functional contribution justifies its cost relative to simpler or cheaper alternatives that deliver comparable value.

### Kaizen Costing: Core Definition

**Kaizen Costing**: A continuous cost-reduction methodology applied *after* a product or system has entered production or operation, in contrast to Target Costing's application *during* the design phase — pursuing incremental, ongoing cost reductions throughout the system's operational lifecycle rather than treating the cost structure as fixed once deployed.

$$\text{Kaizen Cost Reduction Target} = \text{Current Period Cost} \times \text{Continuous Improvement Rate}$$

Kaizen Costing typically sets small, incremental cost-reduction targets for each successive period (e.g., a modest percentage reduction target per quarter or year), relying on continuous process refinement rather than a single large redesign effort.

### Target Costing vs. Kaizen Costing: Lifecycle Positioning

|  | Target Costing | Kaizen Costing |
| --- | --- | --- |
| Applicable lifecycle phase | Design and planning phase, before deployment | Operational phase, after deployment |
| Cost reduction approach | One-time, upfront: design to meet the target before build begins | Ongoing, incremental: continuously refine to reduce operating cost over time |
| Directly connects to | Value engineering during design | Continuous process improvement during operations |

### Illustrative Diagram: Target Costing to Kaizen Costing Lifecycle Flow (svg_diagram)

```mermaid
flowchart TD
    A[Determine Target Price or Budget Ceiling] --> B[Subtract Required Margin or Budget Buffer]
    B --> C[Target Cost Established]
    C --> D[Value Engineering: redesign elements not justifying their cost]
    D --> E{Design meets target cost?}
    E -->|No| D
    E -->|Yes| F[System Deployed / Enters Operation]
    F --> G[Kaizen Costing: continuous incremental cost-reduction cycle]
    G --> H[Set Small Period-over-Period Cost Reduction Target]
    H --> I[Implement Process Improvements]
    I --> J[Measure Actual Cost Reduction Achieved]
    J --> G
```

### Relevance to Ongoing TCO Management

Applying Target Costing at the design/procurement phase and Kaizen Costing across the operational phase creates a complete cost-discipline framework spanning a system's full lifecycle — directly reinforcing the TCO lifecycle concept introduced in Item "Core Terminology and Glossary":

1. **Design/Acquisition Phase**: Target Costing establishes the cost ceiling and drives design or vendor-scoping decisions to meet it, informed by TCO forecasts built using the cost-accounting methods covered throughout this chapter
2. **Operational Phase**: Kaizen Costing applies continuous, incremental targets to reduce actual operating costs below the levels initially forecasted, using standard costing and variance analysis (Item "Standard Costing and Variance Analysis") to measure progress against each period's reduction target
3. **Feedback to Future TCO Models**: Actual cost-reduction achievements under Kaizen Costing become historical data informing more accurate cost-driver assumptions (Item "Cost Drivers and Cost Objects") and escalation/deflation assumptions (Item "Cost Inflation, Escalation, and Deflation") in future TCO models for similar systems

**Example**

A local government sets a fixed 5-year TCO budget ceiling of $2,000,000 for a new document management platform, based on available capital appropriation. Applying Target Costing, the required margin/buffer for contingency is set at 10%, yielding a target cost of $1,800,000. This target cost is then used to constrain the procurement scope: value engineering during vendor evaluation might involve reducing the number of custom integrations initially requested, opting for a standard configuration where a custom one would exceed the target, or negotiating a phased implementation that defers certain lower-priority modules to a later budget cycle — all decisions driven by working backward from the $1,800,000 ceiling rather than designing an ideal system first and discovering its cost afterward.

Once deployed, Kaizen Costing takes over: the IT department sets a modest annual target (e.g., a small percentage reduction in per-document processing cost each year) achieved through incremental process improvements — refining document intake workflows, renegotiating minor support terms, or optimizing storage tiering — rather than through a single large redesign, gradually improving the system's actual TCO performance below its original forecast over the remaining budget cycle.

**Key Points**

- Target Costing reverses the conventional cost-then-price sequence, deriving an allowable cost by working backward from a target price or budget ceiling minus required margin, before design or procurement decisions are finalized
- Value engineering operationalizes Target Costing by testing whether each cost-driving design element delivers value proportional to its cost
- Kaizen Costing applies continuous, incremental cost-reduction targets during a system's operational phase, in contrast to Target Costing's one-time application during design
- Together, Target Costing and Kaizen Costing span a system's full lifecycle, directly complementing the TCO forecasting and variance-analysis methods covered earlier in this chapter

**Related Topics**

- Transfer Pricing Fundamentals
- Standard Costing and Variance Analysis
- Relevant vs Irrelevant Costs
- When TCO Analysis Is Worth the Effort
- Value Engineering Techniques in System Design
- Continuous Improvement Methodologies in IT Operations