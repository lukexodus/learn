## Fixed, Variable, and Semi Variable Costs

### Overview

Cost behavior classification — how a cost responds to changes in activity level, volume, or usage — is foundational to constructing an accurate TCO model. Misclassifying cost behavior leads to systematic forecasting errors, particularly when comparing options with different scaling profiles (e.g., a fixed-fee license vs. a consumption-based cloud service).

### Fixed Costs

**Definition**: Costs that remain constant in total regardless of changes in activity level or usage volume, within a relevant range.

**Characteristics**:

- Total fixed cost does not change with volume; per-unit fixed cost decreases as volume increases
- Typically contractual or capacity-based (e.g., a flat annual license fee, a fixed server lease)
- Remain constant only within a "relevant range" — beyond a capacity threshold, a step change can occur (e.g., needing to lease a second server)

**Formula**:

$$\text{Total Fixed Cost} = C \quad \text{(constant, independent of volume } Q\text{)}$$



$$\text{Fixed Cost per Unit} = \frac{C}{Q}$$

**Typical Examples**:

- Annual software license fee (flat-rate, unlimited users)
- Facility lease payments
- Salaried staff dedicated to system administration
- Insurance premiums on owned equipment

### Variable Costs

**Definition**: Costs that change in direct proportion to activity level or usage volume.

**Characteristics**:

- Total variable cost scales linearly (or near-linearly) with volume; per-unit variable cost remains constant
- Common in consumption-based and usage-metered pricing models
- Directly tied to output, transactions, or resource consumption

**Formula**:

$$\text{Total Variable Cost} = v \times Q$$

Where $v$ is the variable cost per unit and $Q$ is the quantity/volume.

**Typical Examples**:

- Cloud compute billed per hour/vCPU consumed
- Per-transaction payment processing fees
- Raw materials consumed per unit produced
- API calls billed per request

### Semi-Variable (Mixed) Costs

**Definition**: Costs containing both a fixed component (incurred regardless of activity) and a variable component (scaling with activity).

**Characteristics**:

- Cannot be classified purely as fixed or variable; must be decomposed into both components for accurate modeling
- Common in tiered or hybrid pricing models
- Requires cost-separation techniques to isolate the fixed and variable portions

**Formula**:

$$\text{Total Semi-Variable Cost} = C + (v \times Q)$$

Where $C$ is the fixed component and $v \times Q$ is the variable component.

**Typical Examples**:

- Cloud service with a base subscription fee plus per-usage overage charges
- Utility bills with a fixed connection fee plus per-kWh consumption charge
- Support contracts with a base retainer plus per-incident billing beyond a threshold
- Software licenses with a base seat count included, plus per-additional-seat fees

### Cost Separation Techniques (for Semi-Variable Costs)

#### High-Low Method

Estimates the variable cost per unit using the highest and lowest activity levels observed:

$$v = \frac{\text{Cost at Highest Activity} - \text{Cost at Lowest Activity}}{\text{Highest Activity} - \text{Lowest Activity}}$$

Once $v$ is known, the fixed component $C$ is derived by substituting back into the semi-variable cost formula at either activity level.

#### Regression Analysis

Uses historical cost and activity data across multiple periods to statistically estimate $C$ (intercept) and $v$ (slope) via linear regression, generally more accurate than the high-low method since it uses all available data points rather than only two extremes.

### Comparative Summary Table

| Cost Type | Total Cost Behavior | Per-Unit Cost Behavior | Modeling Complexity |
| --- | --- | --- | --- |
| Fixed | Constant regardless of volume | Decreases as volume increases | Low — single value per period |
| Variable | Scales linearly with volume | Constant per unit | Low — single rate applied to volume |
| Semi-Variable | Partially constant, partially scaling | Decreases toward the variable rate as volume increases | Moderate — requires cost separation |

### Relevance to TCO Modeling

Correctly classifying cost behavior is essential when TCO models must forecast costs at different projected volumes (e.g., comparing a system's cost at current user count vs. projected 3-year growth). A cost misclassified as fixed when it is actually semi-variable will understate costs at higher volumes; a cost misclassified as variable when it is actually fixed will overstate costs at low volumes and understate the impact of committing to a large fixed capacity upfront.

### Illustrative Diagram: Cost Behavior Curves (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Cost Behavior vs. Activity Volume (svg_diagram)</text>
<line x1="70" y1="360" x2="600" y2="360" stroke="#333" stroke-width="2" />
<line x1="70" y1="360" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="395" text-anchor="middle" font-size="13" fill="#333">Activity Volume (Q)</text>
<text x="30" y="205" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 30 205)">Total Cost</text>
<line x1="70" y1="300" x2="600" y2="300" stroke="#2563eb" stroke-width="3" />
<text x="605" y="304" font-size="12" fill="#2563eb">Fixed</text>
<line x1="70" y1="355" x2="600" y2="70" stroke="#16a34a" stroke-width="3" />
<text x="605" y="74" font-size="12" fill="#16a34a">Variable</text>
<path d="M 70 320 L 600 145" stroke="#d97706" stroke-width="3" fill="none" />
<text x="605" y="149" font-size="12" fill="#d97706">Semi-Variable</text>
<line x1="70" y1="320" x2="70" y2="310" stroke="#d97706" stroke-width="3" />
<circle cx="70" cy="320" r="4" fill="#d97706" />
<text x="80" y="335" font-size="11" fill="#666">Fixed base (C)</text>
</svg>

**Example**

A cloud document-storage service charges a flat $50/month base fee (covering up to 100 GB) plus $0.02/GB for storage beyond that threshold. This is a semi-variable cost: the $50 base is the fixed component ($C$), and the per-GB overage charge is the variable component ($v \times Q$). At low usage (under 100 GB), the cost behaves as fixed; at high usage, the variable component dominates and must be forecast against projected data growth to produce an accurate multi-year TCO estimate.

**Key Points**

- Fixed costs stay constant in total but decrease per unit as volume rises
- Variable costs scale linearly in total but remain constant per unit
- Semi-variable costs combine both and require cost-separation techniques (high-low method, regression) to model accurately
- Misclassifying cost behavior is a common source of TCO forecasting error, especially at projected future volumes

**Related Topics**

- High-Low Method and Regression-Based Cost Estimation
- Step-Fixed (Stepped) Cost Behavior and Relevant Range
- Consumption-Based Pricing Models in Cloud TCO
- Break-Even Analysis Using Fixed and Variable Cost Components
- Cost Category Taxonomies for TCO
- Sensitivity Analysis Techniques for Cost Models