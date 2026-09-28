## Tornado Diagrams

### Definition and Purpose

A tornado diagram is a horizontal bar chart used in sensitivity analysis to rank the input variables of a quantitative model — such as a Total Cost of Ownership (TCO) model — by the magnitude of impact each has on a target output (e.g., Net Present Value, total lifecycle cost, or make-or-buy cost differential). Bars are sorted from the largest impact at the top to the smallest at the bottom, producing a shape that tapers like a funnel or inverted tornado — hence the name.

In TCO and make-or-buy contexts, tornado diagrams answer a specific question: *which cost drivers, if mis-estimated, would most change the decision outcome?* This directs analyst attention and data-collection effort toward the few variables that matter most, rather than treating every input (labor rate, discount rate, maintenance frequency, freight cost, defect rate, etc.) as equally worthy of scrutiny.

### Underlying Method: One-at-a-Time (OAT) Sensitivity Analysis

Tornado diagrams are the visualization layer for **one-at-a-time (OAT) sensitivity analysis**. The procedure:

1. Build a baseline model with each input variable set to its most likely (base-case) value, producing a baseline output $O_{base}$.
2. For each input variable $x_i$, hold all other variables fixed at their base-case values and vary $x_i$ alone across a defined range — typically low and high bounds (e.g., 10th/90th percentile, ±20%, or a stated optimistic/pessimistic estimate).
3. Recompute the output at the low value ($O_{low,i}$) and high value ($O_{high,i}$) of $x_i$.
4. Compute the **swing** (range of output) attributable to that variable:

$$\text{Swing}_i = |O_{high,i} - O_{low,i}|$$

5. Rank all variables by swing magnitude, descending.
6. Plot each as a horizontal bar spanning from $O_{low,i}$ to $O_{high,i}$, centered conceptually on $O_{base}$, with the largest swing at the top.

Because only one variable moves at a time, this method assumes independence between inputs — an important limitation discussed below.

### Constructing a Tornado Diagram: Worked Example

Consider a make-or-buy TCO model comparing in-house manufacturing of a component against outsourcing, with the output metric being the 5-year TCO differential (Buy TCO − Make TCO, in $000s). Base case output: $450K in favor of buying.

Assume five uncertain inputs with low/high bounds:

| Variable | Low Estimate | High Estimate | TCO Differential @ Low | TCO Differential @ High | Swing |
| --- | --- | --- | --- | --- | --- |
| Direct labor rate | $28/hr | $42/hr | $520K | $310K | $210K |
| Supplier unit price | $18.50 | $24.00 | $610K | $260K | $350K |
| Annual demand volume | 40,000 units | 90,000 units | $300K | $640K | $340K |
| Freight & logistics cost | $1.10/unit | $2.30/unit | $500K | $380K | $120K |
| Discount rate | 6% | 12% | $470K | $430K | $40K |

Sorted by swing (descending): Supplier unit price ($350K) → Annual demand volume ($340K) → Direct labor rate ($210K) → Freight & logistics ($120K) → Discount rate ($40K).

This ranking tells the analyst that refining the supplier price quote and demand forecast will sharpen the make-or-buy decision far more than refining the discount rate assumption — a common finding, since discount rate uncertainty is often overstated relative to operational cost uncertainty in TCO models.

### Diagram Structure (svg_diagram)

<svg viewBox="0 0 760 380" xmlns="http://www.w3.org/2000/svg">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Tornado Diagram: TCO Differential Sensitivity (svg_diagram)</text>
<!-- baseline vertical line -->
<line x1="380" y1="50" x2="380" y2="330" stroke="#888" stroke-width="1.5" stroke-dasharray="4,3"/>
<text x="380" y="345" text-anchor="middle" font-size="11" fill="#555">Base Case: $450K</text>
<!-- axis -->
<line x1="60" y1="330" x2="700" y2="330" stroke="#333" stroke-width="1"/>
<text x="60" y="345" font-size="10" fill="#555">$260K</text>
<text x="700" y="345" text-anchor="end" font-size="10" fill="#555">$640K</text>
<!-- Bar 1: Supplier unit price (largest swing) -->

<text x="55" y="75" text-anchor="end" font-size="12" fill="`#1a1a1a`">Supplier unit price</text>

<rect x="120" y="62" width="260" height="26" fill="`#4a7ba6`"/>

<rect x="380" y="62" width="240" height="26" fill="`#c0504d`"/>

<!-- Bar 2: Annual demand volume -->

<text x="55" y="115" text-anchor="end" font-size="12" fill="`#1a1a1a`">Annual demand volume</text>

<rect x="140" y="102" width="240" height="26" fill="`#c0504d`"/>

<rect x="380" y="102" width="200" height="26" fill="`#4a7ba6`"/>

<!-- Bar 3: Direct labor rate -->

<text x="55" y="155" text-anchor="end" font-size="12" fill="`#1a1a1a`">Direct labor rate</text>

<rect x="230" y="142" width="150" height="26" fill="`#4a7ba6`"/>

<rect x="380" y="142" width="90" height="26" fill="`#c0504d`"/>

<!-- Bar 4: Freight & logistics -->

<text x="55" y="195" text-anchor="end" font-size="12" fill="`#1a1a1a`">Freight & logistics cost</text>

<rect x="320" y="182" width="60" height="26" fill="`#4a7ba6`"/>

<rect x="380" y="182" width="40" height="26" fill="`#c0504d`"/>

<!-- Bar 5: Discount rate -->

<text x="55" y="235" text-anchor="end" font-size="12" fill="`#1a1a1a`">Discount rate</text>

<rect x="360" y="222" width="20" height="26" fill="`#4a7ba6`"/>

<rect x="380" y="222" width="20" height="26" fill="`#c0504d`"/>

<!-- legend -->
<rect x="500" y="270" width="14" height="14" fill="#4a7ba6"/>
<text x="520" y="281" font-size="11" fill="#333">Low-case value</text>
<rect x="500" y="292" width="14" height="14" fill="#c0504d"/>
<text x="520" y="303" font-size="11" fill="#333">High-case value</text>
</svg>

Each bar's left edge represents the output when that variable is set to its low estimate; the right edge represents the output at its high estimate. Bars are ordered top-to-bottom by descending width (swing), producing the characteristic taper.

### Relationship to Other Sensitivity Techniques

- **Data tables / one-way sensitivity tables**: A tornado diagram is essentially a visual summary of many one-way sensitivity tables stacked and sorted together.
- **Spider diagrams**: A spider (or "spider plot") shows the same OAT data but as line series across a percentage-change x-axis rather than absolute bars, allowing visual comparison of variable *elasticity* (slope) rather than just swing magnitude. Tornado diagrams emphasize ranking; spider diagrams emphasize rate of change.
- **Monte Carlo simulation**: Tornado diagrams are frequently generated as a companion output to Monte Carlo simulation, where the swing for each variable is computed from its correlation or regression coefficient against the output distribution rather than manual low/high substitution.
- **Break-even / threshold analysis**: Once a tornado diagram identifies the dominant variable(s), break-even analysis is typically applied next to those specific variables to find the exact value at which the make-or-buy decision flips.

### Strengths

- Communicates a large amount of sensitivity information in a single, intuitive visual, well suited for executive or steering-committee review of a make-or-buy business case.
- Directs limited due-diligence resources (supplier negotiations, demand forecasting, cost validation) toward the variables that actually move the decision.
- Requires no specialized statistical software — can be built in a spreadsheet using data tables and a horizontal bar (stacked bar) chart.

### Limitations

- **Independence assumption**: OAT analysis varies one input at a time, which understates risk when variables are correlated (e.g., higher demand volume often correlates with lower supplier unit price due to volume discounts). [Inference] Correlated variables can be partially addressed by defining scenario-based bounds that already embed the correlation, but the standard tornado method does not model correlation directly.
- **Range selection sensitivity**: The ranking of variables depends entirely on the chosen low/high bounds. Using inconsistent bases for ranges (e.g., ±10% for one variable, 10th/90th percentile for another) can produce a misleading ranking. Best practice is to use a consistent basis, such as the same percentile range or the same number of standard deviations, for every variable.
- **No interaction effects**: Because only one variable changes at a time, tornado diagrams cannot reveal interaction effects between variables. Two-way sensitivity tables or full Monte Carlo simulation are needed to capture those.
- **Static snapshot**: The diagram reflects sensitivity around a single base case; if the base case itself is disputed, the whole ranking may shift under a different baseline.

### Building a Tornado Diagram in a Spreadsheet: Practical Steps

1. Set up the TCO model with all inputs as named, clearly labeled cells feeding a single output cell.
2. Create a sensitivity input table listing each variable's low and high bound.
3. Use a two-variable data table (or a simple manual substitution loop) to recompute the output cell once for each variable's low value and once for its high value, holding all others at base case.
4. Compute swing as the absolute difference between high-case and low-case outputs.
5. Sort the variable list by swing, descending.
6. Build a stacked horizontal bar chart: one series representing "distance from base case to low value," another representing "distance from base case to high value," using the base case as the chart's zero-reference via an offset ("base") series.

### Related Topics

- Spider Diagrams and Elasticity Analysis
- Monte Carlo Simulation for TCO Modeling
- Break-Even and Threshold (Switching Value) Analysis
- Scenario Analysis (Best/Worst/Most-Likely Cases) in Make-or-Buy Decisions
- Correlation Modeling in Multi-Variable Risk Analysis
- Expected Value and Decision Tree Analysis for Sourcing Decisions