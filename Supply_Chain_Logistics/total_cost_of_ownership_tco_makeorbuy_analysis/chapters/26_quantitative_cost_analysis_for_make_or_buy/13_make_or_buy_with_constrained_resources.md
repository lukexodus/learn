## Make or Buy with Constrained Resources


### Overview

Make or Buy with Constrained Resources generalizes the single-constraint reasoning introduced in the Contribution Margin Approach into a comprehensive framework for the more realistic case where multiple activities compete simultaneously for one or more genuinely scarce internal resources. Where the Contribution Margin Approach addressed a single bottleneck resource shared across a small number of alternatives, this topic addresses the broader portfolio-level problem: when an organization faces several candidate make-or-buy decisions at once, all drawing on the same limited pool of specialized labor, equipment capacity, or facility space, the decisions cannot be evaluated independently of one another, since committing scarce capacity to one activity's "make" option necessarily forecloses using that same capacity for a different activity.

This topic closes out the chapter's quantitative techniques by shifting from single-decision analysis (the focus of every preceding topic in this chapter) to portfolio-level resource allocation across multiple simultaneous make-or-buy decisions, which is the realistic condition most organizations actually face when resource constraints bind across several activities at once.

### Key Points

- **Independent evaluation of each make-or-buy decision produces suboptimal results when a shared constraint exists** — evaluating Activity A's make-or-buy decision in isolation, then Activity B's in isolation, can lead to over-committing the shared constrained resource across both, when a joint evaluation would have revealed that the resource should be concentrated on whichever activity generates the greatest value per unit of the constraint.
- **Linear programming and constrained optimization** provide the formal mathematical framework for this class of problem, extending the shadow pricing concept introduced in the Opportunity Cost topic into a full multi-activity, multi-constraint optimization.
- **The "biggest bang for the buck" heuristic** — ranking all make candidates by value generated per unit of the binding constraint they consume, then allocating the constrained resource to the highest-ranked candidates until the constraint is exhausted — provides an accessible approximation of the formal optimization result for many practical cases, particularly with a single dominant constraint.
- **Multiple simultaneous constraints** (e.g., both specialized labor hours and facility space) require a full linear programming formulation rather than the simpler ranking heuristic, since an activity favorable under one constraint's ranking might be unfavorable once a second, independently binding constraint is also considered.
- **The portfolio-level constrained solution can recommend outsourcing an activity that would be individually favorable to make in isolation**, purely because a different activity generates more total value per unit of the same scarce resource — a conclusion that isolated, activity-by-activity analysis using the techniques from earlier in this chapter cannot surface.

### Formal Linear Programming Formulation

For a portfolio of $n$ candidate activities, each with a binary or continuous make-decision variable $x_i$ (representing the extent to which activity $i$ is made internally rather than bought), subject to $m$ shared resource constraints:

$$\text{Maximize} \quad Z = \sum_{i=1}^{n} v_i \cdot x_i$$



$$\text{Subject to:} \quad \sum_{i=1}^{n} a_{ij} \cdot x_i \leq b_j \quad \text{for each constraint } j = 1, \ldots, m$$



$$0 \leq x_i \leq 1 \quad \text{for each activity } i$$

Where $v_i$ represents the value (net cost savings or contribution generated) from making activity $i$ internally rather than buying it, $a_{ij}$ represents the amount of constrained resource $j$ that making activity $i$ internally would consume, and $b_j$ is the total available quantity of constrained resource $j$. The optimal solution identifies which combination of activities should be made internally, which should be bought, and (in the continuous relaxation) potentially which should be partially insourced up to the point the constraint allows, maximizing total portfolio value subject to all binding constraints simultaneously.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Portfolio Resource Allocation Under Constraint (svg_diagram)</text>
<line x1="80" y1="340" x2="80" y2="60" stroke="#333" stroke-width="2" />
<line x1="80" y1="340" x2="540" y2="340" stroke="#333" stroke-width="2" />
<text x="20" y="200" font-size="13" transform="rotate(-90 20,200)" text-anchor="middle">Cumulative Resource Used</text>
<text x="310" y="370" font-size="13" text-anchor="middle">Activities Ranked by Value per Unit of Constraint</text>

<line x1="80" y1="150" x2="540" y2="150" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<text x="540" y="140" font-size="10" fill="#c0392b" text-anchor="end">Total Available Resource (b)</text>

<rect x="100" y="290" width="70" height="50" fill="#1a7f37" />
<text x="135" y="280" font-size="9" text-anchor="middle">Activity A</text>
<text x="135" y="360" font-size="8" text-anchor="middle">Highest value/unit</text>
<rect x="180" y="220" width="70" height="70" fill="#1a7f37" />
<text x="215" y="210" font-size="9" text-anchor="middle">Activity B</text>
<rect x="260" y="160" width="70" height="60" fill="#1a7f37" />
<text x="295" y="150" font-size="9" text-anchor="middle" fill="#1a7f37">Activity C</text>
<rect x="340" y="150" width="70" height="10" fill="#b8860b" />
<text x="375" y="145" font-size="8" text-anchor="middle">C partial</text>
<rect x="420" y="150" width="70" height="0" fill="#c0392b" opacity="0" />
<rect x="420" y="150" width="70" height="60" fill="#ffe6e6" stroke="#c0392b" stroke-dasharray="3,3" />
<text x="455" y="180" font-size="9" text-anchor="middle" fill="#c0392b">Activity D: Buy</text>
<text x="455" y="360" font-size="8" text-anchor="middle">Lowest value/unit</text>
</svg>

### The Ranking Heuristic for a Single Dominant Constraint

When only one resource constraint is genuinely binding, a simpler ranking approach approximates the full optimization result:

1. **Calculate the value-per-unit-of-constraint ratio** for each candidate activity's make option: $\frac{v_i}{a_i}$, where $a_i$ is the amount of the single binding constraint that making activity $i$ would consume.
2. **Rank all candidate activities** from highest to lowest ratio.
3. **Allocate the constrained resource sequentially** starting from the highest-ranked activity, continuing down the ranked list until the total available resource $b$ is exhausted.
4. **Activities falling below the point of resource exhaustion should be bought**, regardless of whether their individual, isolated make-or-buy analysis (using the standard techniques from earlier in this chapter) would have favored make in the absence of the shared constraint.
5. **Validate that only one constraint is genuinely binding** before relying on this simplified heuristic — if a second constraint could also bind depending on the allocation chosen, the full linear programming formulation is required to avoid a suboptimal or infeasible result.

### Worked Numerical Example

An organization has four candidate activities it could make internally, all competing for the same pool of 400 available specialized engineering hours per month (the single binding constraint), with the following make-vs-buy value profiles:

| Activity | Value of Making Internally (Monthly Savings) | Engineering Hours Required | Value per Hour |
| --- | --- | --- | --- |
| A | $24,000 | 200 | $120/hour |
| B | $18,000 | 150 | $120/hour |
| C | $16,000 | 200 | $80/hour |
| D | $9,000 | 100 | $90/hour |

Ranking by value per hour: A and B tie at $120/hour, D at $90/hour, C at $80/hour.

**Sequential allocation against the 400-hour constraint:**

- Activity A: 200 hours (cumulative: 200) — Make
- Activity B: 150 hours (cumulative: 350) — Make
- Remaining capacity: 50 hours
- Activity D requires 100 hours but only 50 remain — Activity D can only be partially made (50 hours worth, if divisible) or must be bought in full if the activity is not divisible
- Activity C requires 200 hours, none remain after A and B — Buy

If Activities C and D are not divisible (a common real-world constraint for many actual business activities, which cannot be "half made"), the optimal allocation given the 400-hour limit would be A and B fully made ($42,000 combined monthly value, consuming all 350... with 50 hours unused), since no combination of remaining activities (C or D alone, or partial combinations) fits within the remaining 50 hours without exceeding the constraint — illustrating that in the indivisible case, some idle constrained capacity may remain unused if no combination of remaining candidates fits efficiently, and Activities C and D would both be bought despite each showing a standalone positive value from making internally.

This result critically shows that Activity D, despite having a higher value-per-hour ratio ($90) than Activity C ($80), still cannot be accommodated once A and B have been allocated first — reinforcing that the ranking and sequential allocation must be followed rigorously rather than cherry-picking activities out of rank order.

### Worked Example: Government Document Management System

Applying constrained-resource portfolio analysis to a records/workflow platform's competing internal development priorities for a local government unit:

- **Constrained development team capacity**: If the LGU's specialized software development capacity (with detailed domain knowledge of LGU procedures, per the Innovation and Knowledge Retention topic) represents the single dominant shared constraint across several candidate make decisions — the differentiating workflow/approval routing engine, a citizen-facing search enhancement, and a separate departmental permitting system modernization — a portfolio-level ranking by value-per-developer-hour (using a mission-relevant value metric per the Contribution Margin Approach's public-sector adaptation) would determine which of these competing internal-development candidates should actually be made in-house within the team's finite capacity, and which — despite individually appearing favorable to make under isolated analysis — should instead be bought or deferred given higher-ranked competing priorities.
- **Compliance and legal review capacity**: If the LGU's legal/compliance staff represent a second, independently binding constraint (distinct from developer capacity) shared across the records-retention compliance mapping work and unrelated legal review obligations elsewhere in the LGU, a full multi-constraint formulation — rather than the simpler single-constraint ranking heuristic — would be required to correctly determine resource allocation, since an activity favorable under the developer-hours ranking might still be infeasible once the separately binding legal-review-hours constraint is also considered.
- **Server/data center physical capacity**: If on-premises server capacity is itself a constraint shared across the document management platform's storage needs and other unrelated LGU systems, a portfolio-level view would help determine whether the platform's storage should be prioritized for the limited on-premises capacity or migrated to commodity cloud storage (per the strong buy recommendation already established under Supply Market Analysis) specifically to free that constrained on-premises capacity for a different system with a higher value-per-unit-of-server-capacity ranking.

### Common Pitfalls

- **Evaluating each make-or-buy decision in complete isolation** when a genuinely shared constraint exists across multiple candidate activities, missing the portfolio-level reallocation opportunity that joint analysis would reveal.
- **Applying the simplified single-constraint ranking heuristic when multiple constraints are actually binding simultaneously**, potentially producing an infeasible or suboptimal allocation that a full linear programming formulation would have avoided.
- **Assuming activities are infinitely divisible when allocating a ranked, sequential resource**, when in practice many real business activities can only be made fully in-house or not at all, requiring more careful combinatorial consideration (or a formal integer programming approach) rather than simple sequential allocation down a ranked list.
- **Confusing organization-wide resource constraints with team-specific or activity-specific capacity limits** established elsewhere in this curriculum (e.g., the Capacity Utilization topic's activity-specific break-even volume) — the constrained-resource framework in this topic specifically addresses cross-activity competition for a single shared pool, a distinct problem from any individual activity's own standalone capacity economics.

### Mermaid Diagram: Constrained Resource Portfolio Allocation Process

```mermaid
flowchart TD
    A[Identify All Candidate Make-or-Buy Activities] --> B[Identify Shared Constrained Resources Across Activities]
    B --> C{Only One Resource Constraint Genuinely Binding?}
    C -- Yes --> D[Rank Activities by Value per Unit of Constraint]
    D --> E[Allocate Constrained Resource Sequentially by Rank]
    E --> F[Activities Below Exhaustion Point: Buy Despite Standalone Make Preference]
    C -- No --> G[Formulate Full Linear Programming Model with Multiple Constraints]
    G --> H[Solve for Optimal Portfolio Allocation]
    H --> F
    F --> I[Communicate Portfolio-Level Rationale for Any Reversed Individual Decisions]
```

### Conclusion

Make or Buy with Constrained Resources completes this chapter's quantitative toolkit by extending single-decision analysis into a portfolio-level framework for the realistic scenario where multiple candidate activities compete simultaneously for the same genuinely scarce internal resources. The ranking heuristic — allocating a single dominant constraint sequentially to the highest value-per-unit candidates — provides an accessible approximation of the formal linear programming solution for many practical cases, while genuinely multi-constrained scenarios require the full optimization formulation to avoid infeasible or suboptimal allocations. Critically, this portfolio-level analysis can recommend outsourcing an activity that would appear favorable to make when evaluated in isolation using any of the standalone techniques developed earlier in this chapter — a conclusion invisible to activity-by-activity analysis but essential whenever shared resource constraints genuinely bind across an organization's full make-or-buy decision portfolio.

**Related Topics**

- Contribution Margin Approach (Single-Constraint Foundational Concept)
- Opportunity Cost of Capacity and Resources (Shadow Pricing Foundations)
- Capacity Utilization and Scale Considerations
- Linear Programming and Constrained Optimization Techniques
- Break Even Volume and Indifference Point Analysis
- Portfolio-Level Sourcing Governance and Decision Coherence