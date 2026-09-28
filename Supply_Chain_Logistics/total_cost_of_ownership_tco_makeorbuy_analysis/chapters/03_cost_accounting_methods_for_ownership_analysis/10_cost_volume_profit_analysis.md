## Cost Volume Profit Analysis


### Overview

Cost-Volume-Profit (CVP) analysis synthesizes the fixed/variable cost behavior distinctions established in Item "Fixed, Variable, and Semi Variable Costs" into a unified analytical framework for understanding how volume changes affect profitability, and — for TCO and make-or-buy purposes — for identifying the exact volume at which one option's cost structure becomes preferable to another's. CVP closes this chapter by providing the quantitative bridge between cost-behavior classification and decision-making at specific volume levels.

### Definitions

**Cost-Volume-Profit (CVP) Analysis**: A management accounting technique that examines the relationships between cost behavior (fixed and variable), sales/activity volume, and resulting profit or cost outcomes, used to understand how changes in volume affect financial results.

**Contribution Margin**: The amount remaining from revenue (or, in cost-comparison contexts, the cost differential) after variable costs are covered, available to contribute toward covering fixed costs.

$$\text{Contribution Margin per Unit} = \text{Price (or Cost Differential) per Unit} - \text{Variable Cost per Unit}$$

**Break-Even Point**: The volume level at which total revenue equals total cost (in a profitability context), or at which two options' total costs are equal (in a cost-comparison context) — the point of indifference between alternatives.

### CVP Formula Foundations

Building directly on the fixed/variable cost formulas established earlier:

$$\text{Total Cost} = \text{Fixed Cost} + (\text{Variable Cost per Unit} \times \text{Volume})$$



$$\text{Break-Even Volume} = \frac{\text{Fixed Cost}}{\text{Contribution Margin per Unit}}$$

### CVP Applied to Make-or-Buy Comparison (Cross-Over Analysis)

While CVP originates in profitability analysis, its most direct application to TCO and make-or-buy decisions is **cross-over analysis** (also called indifference-point analysis): identifying the volume at which two options with different cost structures (typically one higher-fixed/lower-variable, the other lower-fixed/higher-variable) produce equal total cost.

$$\text{Option A Total Cost} = FC_A + (VC_A \times Q)$$



$$\text{Option B Total Cost} = FC_B + (VC_B \times Q)$$

Setting the two equal and solving for $Q$ (the cross-over volume):

$$FC_A + (VC_A \times Q) = FC_B + (VC_B \times Q)$$



$$Q_{\text{cross-over}} = \frac{FC_B - FC_A}{VC_A - VC_B}$$

Below the cross-over volume, the option with lower fixed cost (typically the "buy"/variable-heavy option) is cheaper; above it, the option with lower variable cost (typically the "make"/fixed-heavy option) is cheaper.

### Worked Example: Make vs. Buy Cross-Over Analysis

An organization is deciding between building an in-house document processing capability (high fixed cost, low variable cost) and using a vendor's per-document pricing (no fixed cost, higher variable cost):

- **In-house (Option A)**: Fixed cost = $80,000/year (infrastructure and licensing); Variable cost = $0.10/document
- **Vendor (Option B)**: Fixed cost = $0; Variable cost = $0.50/document

$$Q_{\text{cross-over}} = \frac{\$0 - \$80{,}000}{\$0.10 - \$0.50} = \frac{-\$80{,}000}{-\$0.40} = 200{,}000 \text{ documents}$$

| Volume | In-House Total Cost | Vendor Total Cost | Cheaper Option |
| --- | --- | --- | --- |
| 100,000 documents | $80,000 + (0.10 × 100,000) = $90,000 | 0.50 × 100,000 = $50,000 | Vendor |
| 200,000 documents | $80,000 + (0.10 × 200,000) = $100,000 | 0.50 × 200,000 = $100,000 | Equal (cross-over) |
| 300,000 documents | $80,000 + (0.10 × 300,000) = $110,000 | 0.50 × 300,000 = $150,000 | In-House |

This analysis directly informs the decision: if projected volume is reliably expected to exceed 200,000 documents/year, the in-house option becomes the lower-cost choice; below that threshold, the vendor option is cheaper. The cross-over point itself becomes a key input to the "When TCO Analysis Is Worth the Effort" framework (Item "When TCO Analysis Is Worth the Effort") — if actual projected volume sits close to the cross-over point, the decision is highly sensitive to volume forecasting accuracy and warrants deeper sensitivity analysis; if projected volume sits far from the cross-over point in either direction, the decision is comparatively robust to forecasting error.

### Illustrative Diagram: Cross-Over Analysis Chart (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Make-or-Buy Cross-Over Analysis (svg_diagram)</text>
<line x1="70" y1="360" x2="600" y2="360" stroke="#333" stroke-width="2" />
<line x1="70" y1="360" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="395" text-anchor="middle" font-size="13" fill="#333">Volume (Documents)</text>
<text x="30" y="205" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 30 205)">Total Cost</text>
<line x1="70" y1="280" x2="600" y2="130" stroke="#2563eb" stroke-width="3" />
<text x="605" y="134" font-size="11" fill="#2563eb">In-House (Option A)</text>
<line x1="70" y1="360" x2="600" y2="70" stroke="#dc2626" stroke-width="3" />
<text x="605" y="74" font-size="11" fill="#dc2626">Vendor (Option B)</text>
<circle cx="335" cy="205" r="6" fill="#16a34a" />
<text x="345" y="195" font-size="12" fill="#16a34a" font-weight="bold">Cross-Over: 200,000 docs</text>

<text x="150" y="340" font-size="11" fill="#666">Vendor cheaper below cross-over</text>

<text x="420" y="115" font-size="11" fill="#666">In-house cheaper above cross-over</text>

</svg>

### Assumptions and Limitations of CVP Analysis

CVP analysis relies on simplifying assumptions that TCO practitioners should recognize as limitations:

1. **Linearity assumption**: CVP assumes variable cost per unit and fixed cost remain constant across the entire volume range analyzed, ignoring step-cost effects (Item "Step Costs and Capacity Thresholds") that would introduce discontinuities in the actual cost curve
2. **Single cost driver assumption**: CVP typically models cost as a function of a single volume measure, which may oversimplify situations where multiple cost drivers apply (Item "Cost Drivers and Cost Objects")
3. **Static price/cost assumption**: Basic CVP does not incorporate escalation or inflation effects (Item "Cost Inflation, Escalation, and Deflation") across a multi-year horizon unless explicitly extended to do so
4. **Certainty assumption**: CVP as presented is deterministic; incorporating uncertainty around volume projections typically requires layering in sensitivity analysis or probabilistic modeling

### Illustrative Diagram: CVP Analysis in the TCO Decision Process (svg_diagram)

```mermaid
flowchart TD
    A[Two Options With Different Fixed/Variable Cost Structures] --> B[Identify Fixed and Variable Cost Components for Each]
    B --> C[Calculate Cross-Over Volume]
    C --> D{Where does projected volume fall relative to cross-over point?}
    D -->|Far below| E[Lower-fixed-cost option clearly preferred]
    D -->|Far above| F[Lower-variable-cost option clearly preferred]
    D -->|Close to cross-over point| G[Decision highly sensitive to volume forecast]
    G --> H[Conduct Sensitivity Analysis on Volume Assumption]
    E --> I[Proceed with Decision]
    F --> I
    H --> I
```

**Key Points**

- CVP analysis examines relationships between fixed costs, variable costs, and volume to understand cost or profit outcomes at different activity levels
- Cross-over (indifference-point) analysis identifies the specific volume at which two cost structures with different fixed/variable compositions produce equal total cost, directly informing make-or-buy decisions
- Decisions with projected volume near the cross-over point are highly sensitive to volume forecasting accuracy and warrant additional sensitivity analysis
- Basic CVP relies on linearity, single-driver, static-price, and certainty assumptions that should be recognized as simplifications when applied to real-world step-cost, multi-driver, or multi-year TCO contexts

**Related Topics**

- Fixed, Variable, and Semi Variable Costs
- Step Costs and Capacity Thresholds
- Sensitivity Analysis Techniques for Cost Models
- When TCO Analysis Is Worth the Effort
- Break-Even Analysis Using Fixed and Variable Cost Components
- Volume Forecasting Techniques for TCO Projection