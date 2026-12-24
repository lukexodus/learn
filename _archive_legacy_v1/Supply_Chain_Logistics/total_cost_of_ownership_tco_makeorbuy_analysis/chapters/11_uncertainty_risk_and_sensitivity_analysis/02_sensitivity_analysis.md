## Sensitivity Analysis

### Definition and Purpose

Sensitivity analysis is a quantitative technique used to determine how variations in individual input variables of a Total Cost of Ownership (TCO) or Make-or-Buy model affect the final output — typically total cost, Net Present Value (NPV), or the buy/make decision threshold. It answers the question: "Which assumptions matter most, and how wrong can they be before the decision changes?"

Within TCO and Make-or-Buy contexts, sensitivity analysis is used to:

- Identify which cost drivers (labor rate, material price, volume, discount rate, useful life) have the greatest influence on the decision outcome
- Quantify the "breakeven point" at which a Make option becomes cheaper than a Buy option, or vice versa
- Prioritize data-gathering and forecasting effort toward high-impact variables rather than treating all inputs as equally uncertain
- Communicate decision robustness to stakeholders by showing how much a conclusion could change under plausible variation

### Key Points

- Sensitivity analysis is a **deterministic** technique: it varies one (or a small number) of inputs at a time while holding others constant, unlike Monte Carlo simulation, which varies many inputs simultaneously using probability distributions
- It does not assign probabilities to outcomes; it only shows the mechanical relationship between an input and the output
- It is typically the first step in an uncertainty analysis workflow, used to screen variables before more resource-intensive probabilistic modeling is applied to the highest-impact ones

### Core Methods

#### 1. One-at-a-Time (OAT) Sensitivity Analysis

Each input variable is varied individually across a defined range (commonly ±10%, ±20%, or a specified realistic minimum/maximum) while all other variables are held at their base-case value. The resulting change in the output metric (e.g., Total Cost, NPV) is recorded for each variable.

$$\Delta O_i = f(x_1, x_2, \ldots, x_i + \delta_i, \ldots, x_n) - f(x_1, x_2, \ldots, x_i, \ldots, x_n)$$

Where $O_i$ is the change in output attributable to varying input $x_i$ by $\delta_i$, with all other inputs fixed at their base values.

**Example**

A Make-or-Buy TCO model has a base-case cost of $500,000 for the Make option. OAT analysis tests:

| Variable | Base Value | Low (-20%) | High (+20%) | Resulting Cost Range |
| --- | --- | --- | --- | --- |
| Labor Rate | $45/hr | $36/hr | $54/hr | $460K – $540K |
| Material Cost | $120/unit | $96/unit | $144/unit | $480K – $520K |
| Annual Volume | 10,000 units | 8,000 units | 12,000 units | $470K – $530K |
| Discount Rate | 8% | 6.4% | 9.6% | $495K – $505K |

This immediately shows Labor Rate has the widest output swing ($80K range) and is therefore the highest-priority variable to validate or negotiate.

#### 2. Tornado Diagrams

A tornado diagram is the standard visualization for OAT results. Variables are ranked from the largest output swing (top) to the smallest (bottom), producing a chart that visually tapers like a tornado funnel.

(svg_diagram) Tornado Diagram — Impact of Input Variables on Total Cost

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="Arial, sans-serif">

<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Tornado Diagram (svg_diagram) — TCO Sensitivity</text>

<line x1="320" y1="40" x2="320" y2="270" stroke="#333" stroke-width="1" />

<text x="320" y="285" text-anchor="middle" font-size="11">Base Case: $500K</text>

<text x="90" y="65" text-anchor="end" font-size="11">Labor Rate</text>

<rect x="240" y="55" width="80" height="18" fill="`#4C78A8`" />

<rect x="320" y="55" width="80" height="18" fill="`#4C78A8`" />

<text x="90" y="105" text-anchor="end" font-size="11">Annual Volume</text>

<rect x="270" y="95" width="50" height="18" fill="`#72B7B2`" />

<rect x="320" y="95" width="50" height="18" fill="`#72B7B2`" />

<text x="90" y="145" text-anchor="end" font-size="11">Material Cost</text>

<rect x="280" y="135" width="40" height="18" fill="`#F58518`" />

<rect x="320" y="135" width="40" height="18" fill="`#F58518`" />

<text x="90" y="185" text-anchor="end" font-size="11">Discount Rate</text>

<rect x="310" y="175" width="10" height="18" fill="`#E45756`" />

<rect x="320" y="175" width="10" height="18" fill="`#E45756`" />

<line x1="60" y1="40" x2="60" y2="270" stroke="#999" stroke-width="0.5" />
<line x1="580" y1="40" x2="580" y2="270" stroke="#999" stroke-width="0.5" />
<text x="60" y="255" text-anchor="middle" font-size="10">-20%</text>
<text x="580" y="255" text-anchor="middle" font-size="10">+20%</text>
</svg>

The variable with the widest bar (Labor Rate) is the dominant cost driver; variables with narrow bars (Discount Rate) can generally be estimated with less precision without materially affecting the decision.

#### 3. Spider (Sensitivity) Charts

A spider chart plots the percentage change in output against the percentage change in each input, with one line per variable. Steeper slopes indicate higher sensitivity ("elasticity") of the output to that input.

```mermaid
flowchart LR
    A[Base Case TCO Model] --> B[Select Input Variables]
    B --> C[Define Variation Range per Variable]
    C --> D[Vary One Input at a Time]
    D --> E[Recompute Output Metric]
    E --> F[Record Output Delta]
    F --> G{All Variables Tested?}
    G -- No --> D
    G -- Yes --> H[Rank by Output Swing]
    H --> I[Build Tornado / Spider Chart]
    I --> J[Prioritize High-Impact Variables]
```

#### 4. Breakeven / Crossover Analysis

Applied specifically in Make-or-Buy decisions, breakeven analysis identifies the value of a key variable (typically volume or unit cost) at which Total Cost of the Make option equals Total Cost of the Buy option.

$$TC_{make} = FC_{make} + (VC_{make} \times Q)$$



$$TC_{buy} = FC_{buy} + (VC_{buy} \times Q)$$

Setting $TC_{make} = TC_{buy}$ and solving for $Q$ gives the breakeven quantity:

$$Q^* = \frac{FC_{make} - FC_{buy}}{VC_{buy} - VC_{make}}$$

Where $FC$ is fixed cost, $VC$ is variable cost per unit, and $Q^*$ is the breakeven volume.

**Example**

- Make: Fixed cost $200,000 (tooling, equipment), Variable cost $30/unit
- Buy: Fixed cost $10,000 (setup/admin), Variable cost $45/unit

$$Q^* = \frac{200{,}000 - 10{,}000}{45 - 30} = \frac{190{,}000}{15} \approx 12{,}667 \text{ units}$$

Below ~12,667 units annually, Buy is cheaper; above that volume, Make becomes the lower-cost option. This threshold is the single most decision-relevant output of the entire TCO model, since actual forecast volume relative to $Q^*$ determines the recommendation.

#### 5. Two-Way (Bivariate) Sensitivity Analysis

Two variables are varied simultaneously across a grid (e.g., Volume × Labor Rate), producing a data table or heat map showing the output (or the Make/Buy decision) across combinations. This is useful when two variables are correlated or jointly critical, since OAT analysis cannot reveal interaction effects.

| Volume ↓ / Labor Rate → | $36/hr | $45/hr | $54/hr |
| --- | --- | --- | --- |
| 8,000 units | Buy | Buy | Buy |
| 10,000 units | Make | Buy | Buy |
| 12,000 units | Make | Make | Buy |
| 14,000 units | Make | Make | Make |

### Relationship to Other Uncertainty Techniques

- **Scenario Analysis**: Evaluates a small number of discrete, internally consistent combinations of inputs (e.g., Best Case, Base Case, Worst Case) rather than isolating one variable at a time
- **Monte Carlo Simulation**: Assigns probability distributions to each uncertain input and runs thousands of iterations to produce a probability distribution of outcomes; sensitivity analysis is often used beforehand to determine which variables are worth modeling probabilistically
- Sensitivity analysis is generally the least computationally intensive of the three and is typically performed first in a structured uncertainty analysis workflow

### Limitations

- OAT sensitivity analysis assumes independence between variables; in practice, cost drivers such as volume and unit price are often correlated, which OAT does not capture [Inference — the degree of correlation and its practical effect depends on the specific cost structure being modeled]
- It does not quantify likelihood, so a variable with a large output swing but very low probability of occurring may be over-prioritized relative to a variable with a smaller swing but high probability of significant deviation
- Results are sensitive to the chosen variation range (±10% vs. ±30%), so the range selected should be grounded in historical data or supplier quotes rather than arbitrary convention

### Related Topics

- Scenario Analysis (Best/Base/Worst Case modeling)
- Monte Carlo Simulation and Probabilistic Cost Modeling
- Breakeven Analysis in Capital Budgeting
- Net Present Value (NPV) and Discounted Cash Flow in TCO
- Risk Register and Qualitative Risk Assessment
- Decision Trees under Uncertainty