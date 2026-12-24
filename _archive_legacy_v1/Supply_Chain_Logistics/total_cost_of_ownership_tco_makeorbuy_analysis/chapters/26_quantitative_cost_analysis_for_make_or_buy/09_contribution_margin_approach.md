## Contribution Margin Approach


### Overview

The Contribution Margin Approach provides an alternative quantitative lens for Make-or-Buy analysis, particularly suited to decisions involving activities that consume capacity otherwise usable for revenue-generating production. Where the preceding topics in this chapter build cost estimates from the ground up (Relevant Cost Analysis, Incremental Cost Comparison, Make/Buy Cost Build-Up, unified TCO), the Contribution Margin Approach reframes the decision around a different central question: given a constrained production resource, does making an item internally generate more total contribution margin across the organization's full product or service mix than buying it and redeploying that same constrained capacity to its next-best use?

This approach is most directly applicable in manufacturing and production contexts where a specific bottleneck resource (machine-hours, specialized labor, floor space) is shared across multiple products or services, making it less immediately applicable to purely digital service contexts, but its underlying logic — that capacity should be allocated to its highest-contribution use — remains a valuable complementary perspective even in software and service organizations facing genuine capacity constraints.

### Key Points

- **Contribution margin** is defined as revenue minus variable costs, representing the amount each unit of output contributes toward covering fixed costs and generating profit — it deliberately excludes fixed and allocated overhead costs, aligning naturally with the relevant-cost principles established earlier in this chapter.
- **The approach is most powerful when a genuine capacity constraint exists** — if internal capacity used to make a component or perform an activity could instead be redirected to produce additional units of a higher-margin product, the true cost of making the original item includes the forgone contribution margin of that alternative use, directly paralleling the Opportunity Cost of Capacity treatment covered earlier in this chapter.
- **Contribution margin per unit of the constraining resource**, not per unit of output, is the correct optimization metric when a genuine bottleneck exists — a product with a lower contribution margin per unit but a much faster production time (using less of the constrained resource per unit) can generate more total contribution margin than a higher-margin but resource-intensive alternative.
- **When no binding capacity constraint exists**, the contribution margin approach converges toward the standard relevant/incremental cost comparison already covered, since the opportunity cost term becomes zero or negligible, consistent with the unconstrained-resource case established in the Opportunity Cost topic.
- **The approach naturally integrates with, rather than replaces, the relevant cost framework** — variable costs used in the contribution margin calculation should still be filtered through the avoidable/unavoidable distinction established earlier in this chapter.

### The Contribution Margin Decision Model

For a make-or-buy decision involving a resource-constrained internal capacity:

$$\text{Make Decision Value} = CM_{\text{item}} - \left(\frac{CM_{\text{alt}}}{\text{Resource Units}_{\text{alt}}}\right) \times \text{Resource Units}_{\text{item}}$$

Where $CM_{\text{item}}$ is the contribution margin the organization would forgo by not producing the item internally (equivalently, the cost avoided by buying, adjusted for any margin the item itself generates if resold or embedded in a saleable product), and the second term represents the opportunity cost of the constrained resource units the item's internal production would consume, valued at the contribution margin per resource unit of the best alternative use.

More generally, when comparing whether to use scarce capacity to make an item internally versus freeing that capacity for its next-best alternative use:

$$\text{Contribution Margin per Unit of Constraint} = \frac{CM}{\text{Units of Constrained Resource Consumed}}$$

The alternative offering the highest contribution margin per unit of the binding constraint should be prioritized for that capacity, with the make-or-buy decision for any given item following directly from this ranking.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Contribution Margin per Unit of Constraint (svg_diagram)</text>
<line x1="90" y1="330" x2="90" y2="60" stroke="#333" stroke-width="2" />
<line x1="90" y1="330" x2="540" y2="330" stroke="#333" stroke-width="2" />
<text x="20" y="200" font-size="13" transform="rotate(-90 20,200)" text-anchor="middle">CM per Machine-Hour</text>
<text x="315" y="360" font-size="13" text-anchor="middle">Product / Activity Option</text>
<rect x="140" y="120" width="70" height="210" fill="#1a7f37" />
<text x="175" y="110" font-size="10" text-anchor="middle">Product A</text>
<text x="175" y="350" font-size="9" text-anchor="middle">Highest CM/hr</text>
<rect x="260" y="180" width="70" height="150" fill="#b8860b" />
<text x="295" y="170" font-size="10" text-anchor="middle">Product B</text>
<rect x="380" y="240" width="70" height="90" fill="#c0392b" />
<text x="415" y="230" font-size="10" text-anchor="middle">Internal "Make" Item</text>
<text x="415" y="350" font-size="9" text-anchor="middle">Lowest CM/hr</text>

<text x="315" y="90" font-size="11" text-anchor="middle" font-style="italic">If the constrained resource is better used on Products A/B,</text>

<text x="315" y="105" font-size="11" text-anchor="middle" font-style="italic">buying the item and freeing capacity may raise total contribution</text>

</svg>

### Assessment Process

1. **Identify whether a genuine binding capacity constraint exists** — confirm that the resource in question (machine-hours, specialized labor, facility capacity) is actually fully utilized with valuable alternative uses competing for it, consistent with the constrained-versus-unconstrained distinction from the Opportunity Cost topic.
2. **If no binding constraint exists**, apply the standard relevant/incremental cost comparison already established in this chapter; the contribution margin approach adds no additional insight in this case.
3. **If a binding constraint exists**, calculate the contribution margin per unit of the constrained resource for every competing use, including the alternative use(s) that would be enabled if the item under consideration were bought rather than made internally.
4. **Rank all uses of the constrained resource** by contribution margin per unit of constraint, from highest to lowest.
5. **Determine the make-or-buy conclusion** by comparing the item's own contribution margin per unit of constraint (or the cost avoided by not making it, treated equivalently) against the contribution margin per unit of constraint of the best alternative use that buying would free the resource to pursue.
6. **Validate variable cost inputs** used in the contribution margin calculation against the relevant cost principles established earlier in this chapter, ensuring only genuinely avoidable variable costs are included.

### Worked Numerical Example

A manufacturing organization has a bottleneck machine with 2,000 available hours per month, currently used partly to produce a subcomponent internally that could alternatively be purchased from a supplier.

**Subcomponent (candidate for buy):**

- Machine time required: 0.5 hours per unit
- Currently produces 1,000 units/month, consuming 500 machine-hours
- Contribution this subcomponent enables in the final assembled product: $40/unit
- Contribution margin per machine-hour if made internally: $40 ÷ 0.5 = $80/machine-hour

**Alternative use of the same 500 machine-hours (a separate finished product currently constrained by capacity, with unmet market demand):**

- Machine time required: 1.0 hour per unit
- Contribution margin per unit: $100
- Contribution margin per machine-hour: $100 ÷ 1.0 = $100/machine-hour

Since the alternative product's contribution margin per machine-hour ($100) exceeds the subcomponent's ($80), the organization would generate more total contribution margin by buying the subcomponent externally (freeing 500 machine-hours) and redirecting that capacity to produce 500 additional units of the higher-margin alternative product, provided the external subcomponent's purchase price does not itself exceed $40/unit (which would eliminate its contribution to the final product entirely).

$$\text{Additional Contribution from Switching} = 500 \text{ hours} \times (\$100 - \$80) = \$10,000/\text{month}$$

This result holds even if the subcomponent could technically be made internally at a lower absolute cost than the external purchase price, since the decision hinges on the opportunity cost of the constrained machine-hours, not on the subcomponent's standalone cost comparison in isolation.

### Worked Example: Government Document Management System

The Contribution Margin Approach applies less directly to a public-sector document management platform than to a manufacturing context, since government service delivery does not typically generate a directly comparable per-unit "contribution margin" in the commercial sense. However, an adapted version of the underlying logic — reallocating a genuinely constrained resource to its highest-value use — remains applicable:

- **Constrained developer capacity across multiple LGU digital initiatives**: If the LGU's internal development team represents a genuinely constrained resource (fully committed, per the Opportunity Cost topic's constrained-resource case) shared across the document management platform's workflow engine and other departmental digital initiatives (e.g., a permitting system, a public works tracking tool), an adapted contribution margin logic would rank competing uses of developer-hours by their estimated public-value impact per hour (e.g., citizen-hours saved, compliance risk reduced, or a similar mission-relevant impact metric standing in for commercial contribution margin), rather than by financial contribution margin directly.
- **Server/data center capacity constraints**: If the LGU's on-premises data center has genuinely limited capacity shared across multiple systems, an analogous per-unit-of-constraint framework could compare the "value density" (mission impact per unit of server capacity consumed) of hosting the document management platform's storage internally versus reallocating that same capacity to another system with a higher impact-per-unit-of-capacity profile, with the document platform's storage being outsourced to commodity cloud infrastructure (per the Supply Market Analysis and Capacity topics) if it ranks lower in this adapted contribution ranking.
- **General applicability note**: For most of this platform's individual activities, the standard relevant cost, incremental comparison, and unified TCO frameworks established earlier in this chapter remain the primary applicable tools, since the platform does not typically operate under the kind of sharply binding, revenue-linked capacity constraint that makes the Contribution Margin Approach most powerful in its classic manufacturing formulation; the approach is included here primarily for completeness and for the (comparatively rarer) genuinely capacity-constrained public-sector scenarios where it does add value.

### Common Pitfalls

- **Applying the contribution margin approach when no genuine binding constraint exists**, adding unnecessary complexity without additional decision-relevant insight beyond what the standard relevant cost comparison already provides.
- **Ranking alternatives by contribution margin per unit of output rather than per unit of the constrained resource**, which can produce the wrong prioritization when different products or activities consume different amounts of the bottleneck resource per unit.
- **Using absolute cost comparison instead of opportunity-cost-adjusted contribution margin comparison** when a genuine constraint exists, missing the core insight this approach is specifically designed to surface.
- **Applying commercial contribution margin logic uncritically to public-sector or mission-driven contexts** without adapting the underlying value metric to something meaningful in that context (e.g., public value or mission impact rather than financial margin), since a literal revenue-minus-variable-cost calculation may not exist or may not capture the relevant tradeoff in non-commercial settings.

### Mermaid Diagram: Contribution Margin Decision Flow

```mermaid
flowchart TD
    A[Identify Candidate Make-or-Buy Item] --> B{Does a Genuine Binding Capacity Constraint Exist?}
    B -- No --> C[Apply Standard Relevant/Incremental Cost Comparison]
    B -- Yes --> D[Calculate Contribution Margin per Unit of Constraint for Item]
    D --> E[Identify Best Alternative Use of the Same Constrained Resource]
    E --> F[Calculate Contribution Margin per Unit of Constraint for Alternative]
    F --> G{Alternative's CM per Unit Exceeds Item's CM per Unit?}
    G -- Yes --> H[Favor Buy: Free Capacity for Higher-Value Alternative Use]
    G -- No --> I[Favor Make: Item's Use of Constrained Resource is Optimal]
```

### Conclusion

The Contribution Margin Approach offers a targeted refinement to Make-or-Buy analysis specifically for situations involving a genuinely binding capacity constraint, reframing the decision around contribution margin per unit of the constrained resource rather than absolute cost comparison alone. When no such constraint exists, this approach converges to the standard relevant and incremental cost methods already established in this chapter, making it a situational complement rather than a replacement for those foundational techniques. Most directly applicable in manufacturing and production contexts with clear bottleneck resources, the underlying logic — that scarce capacity should be allocated to its highest-value use — can be adapted, with appropriate substitution of a mission-relevant value metric for financial contribution margin, to genuinely capacity-constrained scenarios even in non-commercial or public-sector contexts.

**Related Topics**

- Opportunity Cost of Capacity and Resources (Prerequisite Concept)
- Relevant Cost Analysis for Make or Buy
- Capacity Utilization and Scale Considerations
- Theory of Constraints and Bottleneck Resource Optimization
- Applying Total Cost of Ownership to Make and Buy Alternatives
- Public Value Metrics as Contribution Margin Analogues in Government Contexts