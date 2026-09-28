## Multi Product Make or Buy with Linear Programming


### Overview

Multi Product Make or Buy with Linear Programming provides the formal mathematical treatment of the constrained-resource portfolio problem introduced in the preceding topic, specifically for the case of an organization producing multiple distinct products or services, each with its own make-or-buy decision, all drawing on a common pool of shared production resources. While the preceding topic introduced the linear programming formulation and a simplified ranking heuristic for a single dominant constraint, this topic develops the full multi-constraint optimization in greater depth, including the simplex solution approach, binding-constraint identification, and the shadow price interpretation that connects the optimization's mathematical output back to actionable make-or-buy decisions across an entire product line.

This treatment is most directly applicable to manufacturing environments producing multiple distinct products, each of which could be made in-house or purchased from a supplier as a subcomponent or finished substitute, where several resources (machine-hours, skilled labor-hours, floor space) are simultaneously constrained across the full product line.

### Key Points

- **Multi-product linear programming extends the single-constraint ranking heuristic into a full simultaneous optimization** across every product and every binding constraint at once, since with multiple constraints, the highest-ranked product under one constraint's lens may not be part of the truly optimal solution once all constraints are considered jointly.
- **The simplex method** is the standard algorithmic approach for solving linear programming problems of this type, iteratively moving between feasible solution vertices to identify the optimal combination of make and buy decisions across the full product line.
- **Binding versus non-binding constraints** are identified at the optimal solution — a binding constraint is fully utilized (its slack is zero) at optimality, while a non-binding constraint has unused capacity remaining; only binding constraints carry a positive shadow price and therefore influence the make-or-buy decision at the margin.
- **Shadow prices from the optimal solution** indicate, for each binding constraint, how much total value would increase if one additional unit of that constrained resource were available — directly informing whether investing in additional capacity (e.g., hiring another specialist, adding a machine shift) for a specific constraint would be worthwhile relative to its cost.
- **Sensitivity ranges** around the optimal solution indicate how much the underlying value or resource-consumption coefficients could change before the optimal make-or-buy combination itself would shift, providing a formal analog to the scenario-based sensitivity analysis introduced earlier in this chapter.

### Formal Multi-Product Linear Programming Model

Extending the general formulation from the preceding topic to explicit multi-product, multi-constraint notation:

$$\text{Maximize} \quad Z = \sum_{i=1}^{n} v_i \cdot x_i$$



$$\text{Subject to:}$$



$$\sum_{i=1}^{n} a_{i1} \cdot x_i \leq b_1 \quad (\text{Constraint 1: e.g., machine-hours})$$



$$\sum_{i=1}^{n} a_{i2} \cdot x_i \leq b_2 \quad (\text{Constraint 2: e.g., skilled labor-hours})$$



$$\vdots$$



$$\sum_{i=1}^{n} a_{im} \cdot x_i \leq b_m \quad (\text{Constraint } m)$$



$$x_i \geq 0 \quad \text{for all } i$$

Where $x_i$ represents the quantity of product $i$ made internally, $v_i$ is the net value (contribution margin or cost saved relative to buying) per unit of product $i$ made internally, and $a_{ij}$ is the amount of constrained resource $j$ consumed per unit of product $i$ made. The dual (shadow price) formulation associated with this primal problem is:

$$\text{Minimize} \quad W = \sum_{j=1}^{m} b_j \cdot y_j$$



$$\text{Subject to:} \quad \sum_{j=1}^{m} a_{ij} \cdot y_j \geq v_i \quad \text{for all } i$$

Where $y_j$ represents the shadow price of constraint $j$. At the optimal solution, for any product $i$ actually made internally ($x_i > 0$), the corresponding dual constraint holds with equality — meaning the value generated per unit exactly equals the value of the constrained resources it consumes, evaluated at their shadow prices. For any product bought rather than made, the dual constraint holds as a strict inequality, indicating that resource's shadow-priced cost of making that product internally would exceed the value generated.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 420" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Multi-Constraint Feasible Region and Optimal Vertex (svg_diagram)</text>
<line x1="80" y1="360" x2="80" y2="60" stroke="#333" stroke-width="2" />
<line x1="80" y1="360" x2="540" y2="360" stroke="#333" stroke-width="2" />
<text x="20" y="210" font-size="13" transform="rotate(-90 20,210)" text-anchor="middle">Product B (units made)</text>
<text x="310" y="390" font-size="13" text-anchor="middle">Product A (units made)</text>

<line x1="80" y1="100" x2="480" y2="360" stroke="#2c5f9e" stroke-width="2" />
<text x="460" y="330" font-size="10" fill="#2c5f9e">Machine-hours constraint</text>

<line x1="200" y1="60" x2="540" y2="300" stroke="#b8860b" stroke-width="2" />
<text x="500" y="270" font-size="10" fill="#b8860b">Labor-hours constraint</text>

<polygon points="80,360 80,100 260,190 400,360" fill="#e6ffe9" opacity="0.5" />

<circle cx="260" cy="190" r="7" fill="#c0392b" />
<text x="260" y="175" font-size="11" font-weight="bold" fill="#c0392b" text-anchor="middle">Optimal Solution</text>
<text x="260" y="215" font-size="9" text-anchor="middle">Both constraints binding here</text>

<text x="300" y="80" font-size="11" text-anchor="middle" font-style="italic">Feasible region (shaded); optimum occurs at a vertex</text>

</svg>

### Solution and Interpretation Process

1. **Formulate the complete model**, specifying $v_i$ for each candidate product's make option and $a_{ij}$ for each product-constraint pairing, gathered via the Make Cost Build-Up and Buy Cost Build-Up methodologies established earlier in this chapter.
2. **Solve using the simplex method** (typically via spreadsheet solver tools or dedicated optimization software rather than manual computation for any realistic number of products and constraints) to identify the optimal $x_i$ values.
3. **Identify binding constraints** at the optimal solution — those with zero slack — and extract their associated shadow prices $y_j$.
4. **Interpret products with $x_i = 0$** at the optimal solution as recommended for buy, and products with $x_i$ at their full potential production quantity as recommended for make, with any fractional or partial $x_i$ values (in the continuous relaxation) indicating a split make/buy allocation for that product's total volume, if operationally feasible.
5. **Use shadow prices to evaluate capacity expansion decisions** — if a binding constraint's shadow price exceeds the cost of acquiring one additional unit of that resource, expanding capacity for that specific constraint would increase total portfolio value and should be considered, connecting this analysis directly to the Step Cost Capacity Expansion topic covered earlier.
6. **Conduct sensitivity analysis on the optimal solution** — most standard solver outputs report allowable ranges for both the objective coefficients ($v_i$) and the constraint right-hand sides ($b_j$) within which the current optimal solution structure remains valid, providing a formal complement to the scenario-based sensitivity techniques introduced earlier in this chapter.

### Worked Numerical Example

A manufacturer produces three products, each of which could be made internally or purchased from a supplier as a substitute, sharing two constrained resources: 1,000 machine-hours and 800 skilled labor-hours per month.

| Product | Value if Made (per unit) | Machine-Hours per Unit | Labor-Hours per Unit |
| --- | --- | --- | --- |
| X | $50 | 2 | 1 |
| Y | $40 | 1 | 2 |
| Z | $30 | 1 | 1 |

$$\text{Maximize } Z = 50x + 40y + 30z$$



$$\text{Subject to: } 2x + y + z \leq 1{,}000 \text{ (machine-hours)}$$



$$x + 2y + z \leq 800 \text{ (labor-hours)}$$



$$x, y, z \geq 0$$

Solving this system (via simplex method or solver software) yields an optimal solution at, for example, $x = 400$, $y = 0$, $z = 200$ (illustrative optimal values for this formulation), consuming $2(400) + 0 + 200 = 1{,}000$ machine-hours (fully binding) and $400 + 0 + 200 = 600$ labor-hours (200 hours of slack, non-binding).

$$Z^* = 50(400) + 40(0) + 30(200) = \$20,000 + \$0 + \$6,000 = \$26,000$$

This result indicates Product Y should be entirely bought rather than made ($y=0$ at optimality, despite Y showing a standalone positive value of $40/unit if evaluated in isolation), since its resource consumption pattern is less efficient relative to the binding machine-hour constraint than Products X and Z. The machine-hours constraint's shadow price (derivable from the dual formulation) would indicate exactly how much additional total value an extra machine-hour of capacity would generate, directly informing whether investing in additional machine capacity is worthwhile.

### Worked Example: Government Document Management System

The classic multi-product manufacturing linear programming formulation applies only loosely to a government document management platform, since the LGU is not producing multiple physical products competing for machine-hours in the traditional sense. However, an adapted multi-activity formulation, paralleling the portfolio framework from the preceding topic, remains conceptually relevant:

- **Multiple candidate internal-development activities as "products"**: Treating each candidate internally-developed feature or module (the workflow engine, a citizen search enhancement, a compliance automation module) as an analogous "product" competing for the same constrained developer-hour and specialized-domain-knowledge "resources," a full linear programming formulation — rather than the simpler single-constraint ranking heuristic from the preceding topic — becomes relevant specifically once a second genuinely independent constraint (e.g., both developer-hours and separately-constrained legal/compliance review hours) binds simultaneously across these candidate activities, exactly the scenario the preceding topic flagged as requiring the fuller optimization treatment developed here.
- **Practical scope note**: Given the platform's relatively small number of genuinely differentiating, resource-competing internal development candidates (as established across the Strategic Fit chapter), a full simplex-based optimization is more methodologically thorough than practically necessary for an organization of this scale — the ranking heuristic from the preceding topic, combined with qualitative judgment, is likely sufficient in practice, with this formal linear programming treatment offered primarily for completeness and for larger organizations or product lines where the number of competing candidates and binding constraints genuinely warrants the additional mathematical rigor.

### Common Pitfalls

- **Applying full linear programming machinery when a single-constraint ranking heuristic would suffice**, introducing unnecessary complexity and specialized tooling requirements for problems that do not actually involve multiple simultaneously binding constraints.
- **Misinterpreting a shadow price of zero as meaning a constraint is unimportant**, when it actually indicates the constraint is non-binding at the current optimal solution (has slack) — a zero shadow price is a correct and meaningful result, not an error or an unimportant resource.
- **Failing to validate solver output against the original problem's real-world feasibility**, particularly regarding whether fractional or partial make/buy allocations are actually operationally achievable for the specific products or activities in question.
- **Treating the optimal solution as permanent** without periodically re-solving the model as underlying value coefficients, resource consumption rates, or available constraint capacities change, consistent with the periodic re-evaluation governance principle established under the Life Cycle topic earlier in this curriculum.

### Mermaid Diagram: Multi-Product Linear Programming Solution Process

```mermaid
flowchart TD
    A[Formulate Objective Function: Value per Unit Made for Each Product] --> B[Formulate Constraint Equations for Each Shared Resource]
    B --> C[Solve via Simplex Method or Solver Software]
    C --> D[Identify Optimal Make Quantities for Each Product]
    D --> E[Identify Binding vs Non-Binding Constraints]
    E --> F[Extract Shadow Prices for Binding Constraints]
    F --> G{Shadow Price Exceeds Cost of Additional Capacity?}
    G -- Yes --> H[Consider Capacity Expansion for That Constraint]
    G -- No --> I[Current Capacity Allocation is Cost-Optimal]
    D --> J[Products with Zero Optimal Make Quantity: Recommend Buy]
    H --> K[Conduct Sensitivity Analysis on Coefficients and Constraints]
    I --> K
    J --> K
```

### Conclusion

Multi Product Make or Buy with Linear Programming formalizes the multi-constraint portfolio allocation problem through the simplex method and dual/shadow-price framework, providing precise, mathematically rigorous answers to which products or activities should be made internally, which should be bought, and how much additional value a marginal unit of any binding constrained resource would generate. This level of formal optimization is most valuable when multiple resources bind simultaneously across a meaningful number of competing products or activities — for smaller-scale portfolios with a single dominant constraint, the simpler ranking heuristic introduced in the preceding topic typically provides comparable practical guidance with substantially less analytical overhead. As with every quantitative technique in this chapter, the resulting optimal allocation should be treated as a rigorous input to, rather than a complete substitute for, the qualitative Strategic Fit considerations established earlier in this curriculum.

**Related Topics**

- Make or Buy with Constrained Resources (Prerequisite Single-Constraint Framework)
- Contribution Margin Approach
- Opportunity Cost of Capacity and Resources (Shadow Pricing Foundations)
- Simplex Method and Linear Programming Solution Techniques
- Sensitivity Analysis for Make-or-Buy Cost Assumptions
- Applying Total Cost of Ownership to Make and Buy Alternatives