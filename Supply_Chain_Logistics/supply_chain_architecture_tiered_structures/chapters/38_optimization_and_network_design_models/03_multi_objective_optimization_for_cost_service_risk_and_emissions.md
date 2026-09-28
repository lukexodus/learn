## Multi Objective Optimization for Cost, Service, Risk, and Emissions


### Overview

Multi-objective optimization addresses supply chain decisions where multiple, often conflicting, objectives (minimizing cost, maximizing service level, minimizing risk exposure, minimizing emissions) must be balanced simultaneously, rather than optimizing a single objective in isolation. Unlike single-objective Mixed-Integer Linear Programming, which produces one mathematically optimal solution, multi-objective optimization typically produces a set of solutions representing different trade-off positions, since improving one objective generally requires accepting a worse outcome on at least one other objective.

### Why Single-Objective Optimization Is Insufficient

A network design model that minimizes cost alone will systematically recommend network consolidation (fewer, larger, more centralized facilities), since consolidation generally reduces fixed cost per unit of capacity. This same consolidation, however, typically increases both risk (concentration in fewer nodes, as covered under network-level concentration and resilience metrics) and, depending on transportation distance changes, potentially emissions. A single-objective cost-minimizing model has no mechanism to recognize or communicate this trade-off; it will report the cost-optimal network as simply "optimal," obscuring the resilience and sustainability cost of that optimality.

### Formal Multi-Objective Structure

**General Formulation**

$$\text{Minimize } \big[ f_1(x), f_2(x), f_3(x), f_4(x) \big]$$

Where, for a typical supply chain network application:

- $f_1(x)$ = total cost (fixed + variable + transportation)
- $f_2(x)$ = service failure measure (e.g., expected stockout rate, or negative of fill rate)
- $f_3(x)$ = risk measure (e.g., network concentration/HHI, or expected disruption impact)
- $f_4(x)$ = total emissions (e.g., $\text{kg CO}_2\text{e}$ across the network)

Subject to the same underlying feasibility constraints (demand satisfaction, capacity limits) used in single-objective network design.

**Key Points**

- Because these four objectives are measured in fundamentally different units (currency, a probability or percentage, a risk index, a mass of emissions), they cannot simply be added together without a defined method for making them comparable, which is the central methodological challenge of multi-objective optimization
- Objectives frequently conflict directly (cost minimization favoring consolidation, resilience favoring distribution) but not always, some improvements (e.g., better demand forecasting reducing required safety stock) can improve cost, service, and emissions simultaneously, and identifying these "win-win" opportunities is a valuable output of multi-objective analysis in its own right

### Pareto Optimality and the Efficient Frontier

**Definition**

A solution is Pareto optimal (or "non-dominated") if no other feasible solution improves at least one objective without making at least one other objective worse. The set of all Pareto-optimal solutions forms the Pareto frontier (or efficient frontier), representing the full range of best-available trade-off combinations.

$$\text{Solution } x \text{ dominates solution } x' \text{ if } f_i(x) \leq f_i(x') \, \forall i \text{, with strict inequality for at least one } i$$

**Interpretation**

Rather than producing a single recommended network, multi-objective optimization applied to network design typically produces a curve or surface of Pareto-optimal solutions, each representing a different, equally "mathematically rational" trade-off point between cost, service, risk, and emissions. Selecting among them becomes a strategic and values-based decision for leadership, not a further mathematical optimization step.

**Example**

A network design study produces the following illustrative Pareto-optimal network configurations:

| Configuration | Annual Cost | Service Level | Concentration (HHI-equivalent) | Annual Emissions (tCO2e) |
| --- | --- | --- | --- | --- |
| A: Cost-Minimized | $42.0M | 94% | 3,400 (high) | 18,500 |
| B: Balanced | $44.8M | 96.5% | 2,100 (moderate) | 16,200 |
| C: Resilience/Emissions-Prioritized | $49.5M | 98% | 1,300 (low) | 13,800 |

No configuration in this table is strictly better than another across all four dimensions, Configuration A is cheapest but most concentrated and highest-emitting; Configuration C is most resilient and lowest-emitting but most expensive. All three are Pareto optimal: moving from C to A saves $7.5M annually but accepts materially higher concentration risk and emissions. The choice between them is a strategic judgment about how the organization weighs these trade-offs, not something the optimization model itself can resolve.

### Pareto Frontier Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Cost vs. Combined Risk/Emissions Trade-off (svg_diagram)</text>
<line x1="80" y1="330" x2="580" y2="330" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="330" stroke="#333" stroke-width="1.5" />
<text x="330" y="365" font-size="12" text-anchor="middle" fill="#333">Annual Cost ($M)</text>
<text x="35" y="195" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 35 195)">Risk + Emissions Index</text>
<path d="M 120 90 C 200 130, 320 220, 540 310" fill="none" stroke="#0066cc" stroke-width="2.5" fill-opacity="0" />
<text x="380" y="200" font-size="11" fill="#0066cc">Pareto Frontier</text>
<circle cx="540" cy="305" r="6" fill="#cc0000" />
<text x="540" y="325" font-size="11" text-anchor="middle" fill="#cc0000">A: Cost-Min</text>
<circle cx="300" cy="195" r="6" fill="#886600" />
<text x="300" y="180" font-size="11" text-anchor="middle" fill="#886600">B: Balanced</text>
<circle cx="140" cy="95" r="6" fill="#009933" />
<text x="140" y="80" font-size="11" text-anchor="middle" fill="#009933">C: Resilience-Priority</text>
<circle cx="380" cy="270" r="5" fill="#999" fill-opacity="0.5" />
<text x="440" y="270" font-size="10" fill="#999">Dominated (infeasible choice)</text>
</svg>

### Solution Methodologies

**Weighted Sum Method**

Combines multiple objectives into a single scalar objective using assigned weights:

$$Z = w_1 f_1(x) + w_2 f_2(x) + w_3 f_3(x) + w_4 f_4(x)$$

Requires normalizing each objective to a comparable scale first (since cost in dollars and emissions in tons cannot be weighted directly without normalization), then solving repeatedly across different weight combinations to trace out the Pareto frontier.

**Epsilon-Constraint Method**

Optimizes one primary objective (typically cost) while converting the other objectives into constraints with defined maximum thresholds:

$$\text{Minimize } f_1(x) \text{ subject to } f_2(x) \leq \epsilon_2, \; f_3(x) \leq \epsilon_3, \; f_4(x) \leq \epsilon_4$$

Varying the $\epsilon$ threshold values across multiple model runs traces out different points on the Pareto frontier. This method is often more intuitive for business stakeholders, since it translates naturally into statements like "minimize cost subject to emissions not exceeding X and service level being at least Y."

**Goal Programming**

Defines target/aspiration levels for each objective and minimizes the weighted deviation from those targets, useful when the organization has defined specific goals for each dimension (e.g., a corporate emissions reduction target) rather than seeking to fully optimize each dimension independently.

**Evolutionary/Metaheuristic Multi-Objective Methods**

For large or complex problems (particularly when objectives or constraints are nonlinear), metaheuristic algorithms such as NSGA-II (Non-dominated Sorting Genetic Algorithm) are commonly used to approximate the Pareto frontier without requiring the problem to be reformulated as a series of single-objective MILP runs, at the cost of no longer guaranteeing mathematically proven optimality.

**Key Points**

- The weighted sum method's main limitation is that it cannot identify solutions on non-convex regions of the true Pareto frontier regardless of how weights are varied, a known mathematical limitation rather than an implementation error, meaning epsilon-constraint or metaheuristic methods are frequently preferred when the underlying trade-off structure is suspected to be non-convex
- Epsilon-constraint and goal programming methods require the organization to have already done some strategic thinking about acceptable thresholds or targets, meaning the quality of the resulting Pareto solutions depends partly on how well-informed those thresholds are
- Metaheuristic methods (NSGA-II and similar) trade mathematical optimality guarantees for computational tractability on large or nonlinear problems, and results should be validated (e.g., via multiple independent runs, comparison against known benchmark solutions where available) rather than assumed to represent the true Pareto frontier without verification

### Multi-Objective Optimization Workflow (svg_diagram)

```mermaid
flowchart TD
    A["Define Objectives:
    Cost, Service, Risk, Emissions"] --> B["Select Method:
    Weighted Sum / Epsilon-Constraint /
    Goal Programming / NSGA-II"]
    B --> C["Generate Multiple
    Candidate Solutions"]
    C --> D["Identify Pareto-Optimal
    (Non-Dominated) Solutions"]
    D --> E["Present Pareto Frontier
    to Decision-Makers"]
    E --> F["Strategic Selection:
    Business Judgment on
    Trade-off Position"]
    F -.->|"Selected point becomes
    implemented network design"| G["Implementation"]
```

### Incorporating Risk and Emissions as Formal Objectives

**Risk Quantification for Optimization**

Converting qualitative risk concerns into a formal objective function requires a quantifiable risk proxy, common choices include network concentration (HHI, as covered under network-level metrics), expected disruption cost (probability-weighted impact across scenario simulations), or a resilience gap measure (TTR minus TTS aggregated across critical nodes). The choice of risk proxy materially affects which network configurations appear favorable, so proxy selection should be treated as a substantive strategic decision, not a technical afterthought.

**Emissions Quantification for Optimization**

Emissions objectives typically draw on the same Scope 1, 2, and 3 accounting framework used in sustainability reporting, applied specifically to the transportation and facility-operation activities being optimized (e.g., emissions per ton-mile by transportation mode, emissions per unit of facility throughput by energy source). Data quality for emissions inputs is frequently a limiting factor, since granular, lane-specific or mode-specific emission factors may not be available with the same precision as cost data.

**Key Points**

- Risk and emissions objectives are generally harder to quantify with the precision available for cost objectives, and multi-objective optimization results should be interpreted with appropriate humility about the precision of the risk and emissions inputs specifically, even where the cost inputs are relatively well-established
- Regulatory and reporting requirements (as covered under sustainability and social performance metrics) increasingly make emissions a mandatory consideration in network design rather than a purely voluntary objective, strengthening the case for formal inclusion in the optimization model rather than post-hoc qualitative assessment

### Common Pitfalls

- Presenting a single-objective cost-optimal network design as "the optimal network" without disclosing the risk and emissions trade-offs implicitly accepted by that recommendation
- Using the weighted sum method without recognizing its inability to discover solutions on non-convex portions of the true Pareto frontier, potentially missing genuinely superior trade-off options
- Assigning objective weights arbitrarily without genuine strategic input from leadership on how the organization actually values cost versus risk versus sustainability trade-offs
- Treating risk or emissions quantification inputs as precise as cost inputs, when they frequently rely on rougher proxies and estimates, and failing to communicate this differential confidence level to decision-makers

**Related Topics**

- Supply chain network design and facility location models
- Mixed-Integer Linear Programming methodology and solvers
- Network-level metrics: resilience, complexity, and concentration
- Sustainability and social performance metrics (Scope 1/2/3 emissions)
- Scenario planning and robust optimization under uncertainty
- NSGA-II and evolutionary multi-objective algorithms