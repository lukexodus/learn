## Learning Curve Effects on Make Cost

### Overview

The learning curve effect (also called the experience curve or Wright's Law) describes the empirically observed phenomenon where the labor cost or time required to produce a unit decreases by a consistent percentage each time cumulative production doubles. In a Make-or-Buy analysis, ignoring this effect systematically overstates the true long-run cost of the "Make" option, particularly for labor-intensive or newly established internal processes.

### Key Points

- Learning curve theory was first formalized by T.P. Wright in 1936, based on observations of labor-hours in aircraft manufacturing.
- The effect applies most strongly to direct labor and labor-driven overhead, not to raw material costs, which typically remain flat per unit.
- The curve is expressed as a percentage: an "80% learning curve" means the per-unit labor cost falls to 80% of its prior level every time cumulative output doubles.
- Failing to model learning effects causes a Make-or-Buy analysis to use an artificially high, constant unit cost for internal production, biasing the decision toward "Buy" even when "Make" would become cheaper at scale.
- The effect eventually flattens into a steady-state cost as processes mature; it is not indefinite.

### The Learning Curve Formula

The standard (Wright's) cumulative average-time model is:

$$Y_x = Y_1 \cdot x^{b}$$

Where:

- $Y_x$ = cumulative average cost (or time) per unit after producing $x$ units
- $Y_1$ = cost (or time) of the first unit
- $x$ = cumulative unit count
- $b$ = learning curve exponent, calculated as $b = \dfrac{\ln(r)}{\ln(2)}$, where $r$ is the learning rate (e.g., 0.80 for an 80% curve)

**Example**

For an 80% learning curve:

$$b = \frac{\ln(0.80)}{\ln(2)} = \frac{-0.2231}{0.6931} \approx -0.3219$$

If the first unit of an in-house-fabricated component takes $Y_1 = 100$ labor-hours, the cumulative average time after producing 8 units is:

$$Y_8 = 100 \cdot 8^{-0.3219} \approx 100 \cdot 0.512 \approx 51.2 \text{ hours}$$

This means the *average* labor-hours per unit across the first 8 units has dropped to roughly 51.2, not that the 8th unit alone takes 51.2 hours (that requires a separate marginal-unit calculation, shown below).

### Marginal (Unit) Cost vs. Cumulative Average Cost

Two distinct curves are used depending on what the analysis needs:

1. **Cumulative Average Model (Wright's Model)** — shown above; gives the average cost across all units produced so far. This is generally the more common model used in cost estimating and budgeting because it directly supports total cost projections.
2. **Unit (Marginal) Model (Crawford's Model)** — estimates the cost of the $x$-th unit specifically, using the same exponent $b$ but applied per-unit rather than cumulatively:

$$Y_x = Y_1 \cdot x^{b}$$

(same formula form, but $Y_x$ here represents the individual unit's cost, not the running average). Because the formula shape is identical but the interpretation differs, it is critical in a Make-or-Buy model to state explicitly which convention is being used, since the two models diverge meaningfully at low unit counts.

### Total Cumulative Cost

To get the total labor cost for $x$ units under the cumulative average model:

$$TC_x = Y_x \cdot x = Y_1 \cdot x^{1+b}$$

**Example**

Continuing the 80% curve example ($Y_1 = 100$ hours, $b \approx -0.3219$), total labor-hours for 8 units:

$$TC_8 = 100 \cdot 8^{1 - 0.3219} = 100 \cdot 8^{0.6781} \approx 100 \cdot 4.096 \approx 409.6 \text{ hours}$$

Multiplying by a fully-burdened labor rate (e.g., $35/hour) gives the total in-house labor cost for the batch: $409.6 \times 35 \approx \$14{,}336$.

### Common Learning Rates by Industry

| Industry / Process Type | Typical Learning Rate |
| --- | --- |
| Highly automated / capital-intensive | 90–95% (small effect) |
| Standard manufacturing assembly | 80–85% |
| Complex aerospace/electronics assembly | 70–80% |
| Highly manual, novel/first-time processes | 60–70% (strong effect) |

[Inference] These ranges are commonly cited industry rules of thumb rather than universal constants; the actual rate for any specific process should be derived from historical time-study or production data whenever available, since it varies by task complexity, workforce turnover, and degree of process standardization.

### Impact on the Make-or-Buy Decision

In a Make-or-Buy quantitative model, the "Make" unit cost is often mistakenly treated as static:

$$\text{Cost}_{\text{Make, naive}} = C_{\text{material}} + C_{\text{labor, first-unit}} + C_{\text{overhead}}$$

The learning-curve-adjusted version instead uses the cumulative average labor cost at the expected order volume:

$$\text{Cost}_{\text{Make, adjusted}}(x) = C_{\text{material}} + \left(Y_1 \cdot x^{b}\right) \cdot \text{Rate}_{\text{labor}} + C_{\text{overhead}}$$

This has two direct consequences for the analysis:

- **Break-even volume shifts downward.** Because per-unit labor cost declines with cumulative volume, the quantity at which "Make" becomes cheaper than "Buy" is lower than a static-cost model would suggest.
- **Order size and forecast horizon matter.** A Make-or-Buy decision evaluated at low initial volume (e.g., a pilot batch) may correctly favor "Buy," while the same decision evaluated against a multi-year cumulative forecast may favor "Make," since the labor cost curve continues to fall.

### Worked Comparative Example

Assume:

- Buy price: $150/unit (flat, includes supplier margin)
- Make: $C_{\text{material}} = \$60$/unit (flat), $Y_1 = 4$ labor-hours, labor rate = $40/hour, 80% learning curve ($b \approx -0.3219$), fixed setup/tooling overhead = $8,000 (one-time)

Cumulative average labor-hours at select volumes:

| Cumulative Units ($x$) | $Y_x$ (avg hrs/unit) | Labor Cost/Unit | Total Make Cost/Unit (incl. amortized $8,000 setup) | Buy Cost/Unit |
| --- | --- | --- | --- | --- |
| 1 | 4.00 | $160.00 | $8,220.00 | $150 |
| 10 | 1.91 | $76.40 | $1,136.40 | $150 |
| 50 | 1.19 | $47.60 | $267.60 | $150 |
| 100 | 0.94 | $37.60 | $177.60 | $150 |
| 200 | 0.74 | $29.60 | $137.60 | $150 |

At low cumulative volume, "Buy" is clearly favorable once setup cost is included. Between 100 and 200 cumulative units, the Make option crosses below the Buy price, driven almost entirely by the falling labor component. [Inference] The exact crossover point depends on precise curve-fitting and is sensitive to the accuracy of the assumed learning rate, so sensitivity analysis across plausible rates (e.g., 75–85%) is standard practice before finalizing a Make decision.

### Learning Curve Decay Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif">Unit Cost Decline vs. Cumulative Volume (svg_diagram)</text>
<line x1="60" y1="300" x2="600" y2="300" stroke="black" stroke-width="1.5" />
<line x1="60" y1="300" x2="60" y2="50" stroke="black" stroke-width="1.5" />
<text x="330" y="330" text-anchor="middle" font-size="12" font-family="sans-serif">Cumulative Units Produced</text>
<text x="25" y="175" text-anchor="middle" font-size="12" font-family="sans-serif" transform="rotate(-90 25,175)">Cost per Unit ($)</text>
<path d="M 60,80 Q 150,180 250,230 T 450,268 T 600,282" fill="none" stroke="#2166ac" stroke-width="2.5" />
<line x1="60" y1="150" x2="600" y2="150" stroke="#b2182b" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="580" y="145" text-anchor="end" font-size="11" fill="#b2182b" font-family="sans-serif">Buy Price ($150)</text>
<circle cx="60" cy="80" r="4" fill="#2166ac" />
<text x="65" y="75" font-size="10" font-family="sans-serif">Unit 1</text>
<circle cx="450" cy="268" r="4" fill="#2166ac" />
<text x="420" y="285" font-size="10" font-family="sans-serif">~Crossover</text>
<text x="150" y="60" font-size="11" fill="#2166ac" font-family="sans-serif">Make Cost/Unit (declining)</text>
</svg>

### Learning Curve Modeling Workflow

```mermaid
flowchart TD
    A[Collect first-unit or pilot-batch labor time] --> B[Determine applicable learning rate from historical data or industry benchmark]
    B --> C[Calculate exponent b = ln r / ln 2]
    C --> D[Project cumulative average cost at target volume]
    D --> E[Amortize one-time setup and tooling cost across volume]
    E --> F[Compare total Make cost per unit vs Buy price per unit]
    F --> G{Make cost below Buy price at forecast volume?}
    G -->|Yes| H[Favor Make, confirm with sensitivity analysis]
    G -->|No| I[Favor Buy, or reassess volume assumptions]
```

### Limitations and Caveats

- The learning curve models labor and labor-driven cost reduction; it does not account for material cost changes, which require separate volume-discount or commodity-price analysis.
- Curves eventually plateau; extrapolating a pure power-law curve indefinitely will understate long-run steady-state cost. [Inference] Many practitioners apply a floor or steady-state cost after a defined maturity volume, though the exact plateau point is process-specific and typically must be validated empirically rather than assumed.
- Workforce turnover, process changes, or automation investments can reset or alter the learning curve trajectory, meaning historical curve-fit parameters may not hold if the production method changes mid-lifecycle.
- The learning curve differs conceptually from economies of scale: the learning curve is driven by accumulated experience and process refinement, while economies of scale are driven by fixed-cost spreading and volume-based input pricing; a full Make-or-Buy model should account for both separately.

**Next Steps**

- Fixed vs. Variable Cost Decomposition in Make Cost Modeling
- Economies of Scale vs. Learning Curve Effects (Total Cost of Ownership)
- Sensitivity Analysis and Break-Even Volume Calculation in Make-or-Buy Decisions
- Amortization of Tooling and Setup Costs Over Production Volume
- Supplier Price Curve Analysis for the Buy Option