## Break Even and Indifference Analysis

### Definition and Purpose

Break-even and indifference analysis identifies the specific value of an input variable — or, in comparative decisions, the specific decision parameter — at which two alternatives produce equal outcomes. In a Total Cost of Ownership (TCO) or make-or-buy context, this technique answers a precise question: *at what value of demand volume, labor rate, supplier price, or discount rate does the "Make" alternative cost exactly the same as the "Buy" alternative?* Below or above that threshold, one option strictly dominates the other.

The term **break-even analysis** traditionally refers to finding the point at which an activity's costs equal its revenues (i.e., where profit is zero). **Indifference analysis** is the closely related term used specifically in comparative cost decisions like make-or-buy: it identifies the point at which a decision-maker would be equally satisfied ("indifferent") between two competing alternatives because their total costs are equal. In TCO/make-or-buy work, "break-even" is frequently used loosely to mean the same thing as "indifference point," and both terms are treated as synonymous in this context.

### Core Formulation

For a make-or-buy decision, define:

- $C_{make}(x)$ = total cost of making, as a function of the variable of interest $x$ (e.g., annual volume)
- $C_{buy}(x)$ = total cost of buying, as a function of the same variable $x$

The **indifference point** $x^*$ is the value of $x$ that satisfies:

$$C_{make}(x^*) = C_{buy}(x^*)$$

For the classic case where $x$ is annual production volume, and costs are modeled with a fixed cost component and a variable (per-unit) cost component:

$$C_{make}(x) = F_{make} + v_{make} \cdot x$$



$$C_{buy}(x) = F_{buy} + v_{buy} \cdot x$$

where $F$ denotes fixed cost and $v$ denotes variable cost per unit. Setting the two equal and solving for $x^*$:

$$x^* = \frac{F_{make} - F_{buy}}{v_{buy} - v_{make}}$$

This is the classic **break-even volume**: the annual quantity at which making and buying cost the same. Below $x^*$, the alternative with the lower fixed cost (typically Buy, since outsourcing avoids capital investment) is cheaper. Above $x^*$, the alternative with the lower variable cost (typically Make, since in-house production often has lower marginal cost once fixed investment is sunk) becomes cheaper.

### Worked Example: Break-Even Volume for Make-or-Buy

Consider a component-sourcing decision with the following cost structure:

- **Make**: Fixed cost (tooling, equipment, setup) $F_{make} = \$180{,}000$/year; variable cost $v_{make} = \$16.00$/unit
- **Buy**: Fixed cost (supplier qualification, minimal) $F_{buy} = \$15{,}000$/year; variable cost $v_{buy} = \$21.00$/unit

Applying the formula:

$$x^* = \frac{180{,}000 - 15{,}000}{21.00 - 16.00} = \frac{165{,}000}{5.00} = 33{,}000 \text{ units/year}$$

**Interpretation**: At an annual volume of exactly 33,000 units, Make and Buy cost the same ($708,000/year, verified by substitution: $180{,}000 + 16 \times 33{,}000 = 708{,}000$ and $15{,}000 + 21 \times 33{,}000 = 708{,}000$). Below 33,000 units/year, Buy is cheaper because the fixed tooling investment is not justified. Above 33,000 units/year, Make is cheaper because the lower variable cost compounds over a larger base, eventually outweighing the fixed-cost disadvantage.

### Graphical Representation

The indifference point is the intersection of two linear cost lines plotted against volume.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Make vs. Buy Break-Even Chart (svg_diagram)</text>

<line x1="70" y1="330" x2="600" y2="330" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="330" x2="70" y2="50" stroke="#333" stroke-width="1.5" />
<text x="335" y="365" text-anchor="middle" font-size="12" fill="#333">Annual Volume (units)</text>
<text x="30" y="190" text-anchor="middle" font-size="12" fill="#333" transform="rotate(-90 30 190)">Total Cost ($)</text>

<line x1="70" y1="300" x2="600" y2="90" stroke="#c0504d" stroke-width="2.5" />
<text x="605" y="90" font-size="11" fill="#c0504d">Buy: F=$15K, v=$21/unit</text>

<line x1="70" y1="250" x2="600" y2="100" stroke="#4a7ba6" stroke-width="2.5" />
<text x="605" y="102" font-size="11" fill="#4a7ba6">Make: F=$180K, v=$16/unit</text>

<circle cx="290" cy="163" r="5" fill="#2e7d32" />
<line x1="290" y1="163" x2="290" y2="330" stroke="#2e7d32" stroke-width="1" stroke-dasharray="4,3" />
<line x1="70" y1="163" x2="290" y2="163" stroke="#2e7d32" stroke-width="1" stroke-dasharray="4,3" />
<text x="290" y="345" text-anchor="middle" font-size="11" fill="#2e7d32">x* = 33,000 units</text>
<text x="80" y="158" font-size="11" fill="#2e7d32">$708K</text>


<text x="150" y="290" font-size="11" fill="#555" font-style="italic">Buy region</text>

<text x="450" y="130" font-size="11" fill="#555" font-style="italic">Make region</text>

</svg>

To the left of the intersection, the Buy line (red) lies below the Make line (blue), so Buy is cheaper. To the right, Make becomes cheaper. The crossover point is the indifference volume.

### Generalized Indifference Analysis: Solving for Any Variable

The same technique extends to any input variable, not just volume. To find the indifference point for a different variable — say, supplier unit price $p$ at a fixed known volume $x_0$ — hold volume constant and solve for the price at which total costs equalize:

$$F_{make} + v_{make} \cdot x_0 = F_{buy} + p \cdot x_0$$



$$p^* = \frac{F_{make} + v_{make} \cdot x_0 - F_{buy}}{x_0}$$

**Example**: At a fixed annual volume of 50,000 units, using the same fixed/variable costs above:

$$p^* = \frac{180{,}000 + 16 \times 50{,}000 - 15{,}000}{50{,}000} = \frac{980{,}000}{50{,}000} = \$19.60/\text{unit}$$

**Interpretation**: At 50,000 units/year, if the supplier's quoted price is below $19.60/unit, Buy is cheaper; above $19.60/unit, Make is cheaper. This form of indifference analysis is particularly useful in supplier negotiations, since it produces a specific target price threshold rather than a general cost comparison.

This same substitution-and-solve approach applies to any single variable of interest — labor rate, discount rate (for NPV-based TCO comparisons), maintenance cost per unit, or freight rate — by holding all other variables at their base-case values and solving the equality condition for the variable in question.

### Relationship to Other Sensitivity Techniques

- **Tornado diagrams**: Identify which variables have the largest impact on the decision; break-even/indifference analysis is then typically applied to those same high-impact variables to find their precise threshold values.
- **Scenario analysis**: Scenario analysis asks "what happens under these coherent sets of assumptions?" while indifference analysis asks "at what single value does the decision flip?" The two are often combined — indifference analysis is applied within a specific scenario to determine, for instance, the demand-volume threshold under a "recession" scenario's other assumptions.
- **Margin of safety assessment**: Once $x^*$ is known, the distance between the base-case value of the variable and $x^*$ indicates how much cushion the decision has. A base case far from $x^*$ signals a robust decision; a base case close to $x^*$ signals a fragile one warranting closer monitoring or hedging.

### Nonlinear and NPV-Based Indifference Points

The linear fixed-cost/variable-cost formulation above is the simplest case. In more realistic TCO models — where costs include time-value-of-money discounting, escalation rates, or nonlinear cost curves (e.g., volume-tiered supplier pricing, learning-curve effects on in-house labor) — the cost functions $C_{make}(x)$ and $C_{buy}(x)$ are not simple straight lines, and no closed-form algebraic solution for $x^*$ generally exists.

In these cases, the indifference point is found using:

- **Goal-seek / solver methods**: Iteratively adjusting the variable of interest in a spreadsheet model until $NPV_{make} - NPV_{buy} = 0$ (or, equivalently, until the TCO differential equals zero), using a numerical root-finding tool such as Excel's Goal Seek or Solver add-in.
- **Graphical interpolation**: Computing the total cost or NPV differential at several discrete values of the variable and interpolating the value at which the differential crosses zero.

[Inference] For most practical TCO models with smooth, monotonic cost functions, a numerical solver will converge reliably to a single indifference point, though highly nonlinear or non-monotonic cost structures (e.g., stepped volume-discount tiers) can produce multiple crossover points, requiring the analyst to check the full range rather than assuming a single answer.

### Break-Even Analysis Process Flow

```mermaid
flowchart TD
    A["Define cost functions
    C_make(x) and C_buy(x)"] --> B{"Are cost functions
    linear in x?"}
    B -->|Yes| C["Solve algebraically:
    set C_make(x) = C_buy(x)
    and solve for x*"]
    B -->|No| D["Use numerical solver
    (Goal Seek / Solver)
    to find x* where
    cost differential = 0"]
    C --> E["Compare base-case value
    of x to x*"]
    D --> E
    E --> F{"Base case far
    from x*?"}
    F -->|Yes| G["Robust decision:
    low sensitivity to
    this variable"]
    F -->|No| H["Fragile decision:
    monitor variable closely
    or hedge exposure"]
```

### Applications in Make-or-Buy Decisions

- **Volume-based indifference**: The most common application — determining the production volume threshold that justifies capital investment in in-house capability.
- **Price-based indifference**: Determining the maximum acceptable supplier price (or minimum acceptable in-house cost reduction) for the decision to favor Buy or Make, respectively — directly usable as a negotiation anchor.
- **Time-horizon indifference**: Determining the number of years over which fixed in-house investment must be amortized before it becomes cheaper than continuing to buy, useful when the planning horizon itself is uncertain.
- **Capacity utilization indifference**: In multi-product facilities, determining the utilization rate at which allocated fixed overhead makes in-house production cost-competitive with outsourcing.

### Strengths

- Produces a single, concrete, decision-relevant number (a threshold volume, price, or rate) rather than an abstract sensitivity ranking, making it directly actionable in negotiations and capital-investment approvals.
- Computationally simple for linear cost structures — closed-form solution requires no simulation or iterative solving.
- Provides a natural way to communicate margin of safety: "current demand is 65,000 units against a break-even of 33,000 units" is an intuitive way to express decision robustness to non-technical stakeholders.

### Limitations

- **Single-variable focus**: Standard indifference analysis, like tornado diagrams, typically varies one variable while holding others constant, so it does not capture correlated multi-variable shifts (scenario analysis is better suited for that).
- **Linearity assumption**: The simple closed-form solution assumes constant per-unit variable costs and fixed costs that do not change with volume; real cost structures often include volume-discount tiers, capacity constraints, or learning-curve effects that invalidate the linear formula and require numerical methods instead.
- **Static point-in-time**: The indifference point is calculated from a specific set of assumptions about all other variables; if those other assumptions shift, the indifference threshold itself shifts and must be recalculated.
- **Behavior may vary with model structure**: The specific numerical break-even point is entirely dependent on how fixed and variable costs are categorized in the underlying TCO model; miscategorizing a semi-variable cost as purely fixed or purely variable will shift $x^*$, so cost categorization should be reviewed before relying on the result.

### Related Topics

- Tornado Diagrams and One-at-a-Time Sensitivity Ranking
- Scenario Analysis for Correlated Input Variables
- Net Present Value (NPV) and Discounted Cash Flow TCO Models
- Volume-Tiered Pricing and Nonlinear Cost Curves
- Capital Investment Payback Period Analysis
- Monte Carlo Simulation for Full-Distribution Risk Assessment