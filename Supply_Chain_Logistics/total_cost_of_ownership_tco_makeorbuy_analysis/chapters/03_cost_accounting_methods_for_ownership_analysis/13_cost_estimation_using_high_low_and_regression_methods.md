## Cost Estimation Using High Low and Regression Methods

### Overview

This item returns to and fully develops the cost-separation techniques first introduced briefly in Item "Fixed, Variable, and Semi Variable Costs" for decomposing semi-variable costs into their fixed and variable components. Where that item introduced the High-Low Method and regression analysis at a conceptual level, this item provides the complete computational methodology, worked examples, and comparative accuracy analysis needed to apply these techniques directly to real cost data — a necessary practical skill for populating any TCO model with empirically grounded fixed/variable cost splits rather than assumed or vendor-stated figures.

### The Cost Estimation Problem

Many real-world costs are semi-variable (Item "Fixed, Variable, and Semi Variable Costs"), but historical cost data typically arrives as a series of total-cost observations at different activity levels, without an explicit breakdown into fixed and variable components. Cost estimation methods exist to statistically infer that breakdown from observed historical data.

$$\text{Total Cost} = a + bX$$

Where $a$ is the fixed component (the y-intercept), $b$ is the variable cost per unit of activity (the slope), and $X$ is the activity level.

### The High-Low Method

**Method**: Uses only the two most extreme observations in the dataset — the period with the highest activity level and the period with the lowest activity level — to estimate the variable cost rate, then derives the fixed cost component by substitution.

**Step 1 — Calculate the variable cost rate**:

$$b = \frac{\text{Cost at Highest Activity} - \text{Cost at Lowest Activity}}{\text{Highest Activity Level} - \text{Lowest Activity Level}}$$

**Step 2 — Calculate the fixed cost component** (using either the high or low point; both yield the same result):

$$a = \text{Cost at Highest Activity} - (b \times \text{Highest Activity Level})$$

### Worked Example: High-Low Method

An organization has six months of cloud hosting cost data at varying transaction volumes:

| Month | Transactions | Total Cost |
| --- | --- | --- |
| Jan | 40,000 | $4,800 |
| Feb | 55,000 | $5,700 |
| Mar | 38,000 | $4,650 |
| Apr | 62,000 | $6,100 |
| May | 45,000 | $5,000 |
| Jun | 58,000 | $5,900 |

**Highest activity**: April, 62,000 transactions, $6,100

**Lowest activity**: March, 38,000 transactions, $4,650

$$b = \frac{\$6{,}100 - \$4{,}650}{62{,}000 - 38{,}000} = \frac{\$1{,}450}{24{,}000} \approx \$0.0604 \text{ per transaction}$$



$$a = \$6{,}100 - (\$0.0604 \times 62{,}000) = \$6{,}100 - \$3{,}745 = \$2{,}355$$

**Resulting cost formula**: $\text{Total Cost} = \$2{,}355 + (\$0.0604 \times \text{Transactions})$

### Limitations of the High-Low Method

1. **Uses only 2 of 6 available data points**: Discards potentially useful information contained in the four middle observations
2. **Sensitive to outliers**: Because it relies entirely on the two extreme points, an unusual or non-representative observation at either extreme can distort the entire estimate
3. **Assumes strict linearity between only two points**: Does not validate whether the linear relationship actually holds across the full range, or whether a step-cost effect (Item "Step Costs and Capacity Thresholds") might be present between the extremes

### Regression Analysis (Least-Squares Method)

**Method**: Uses statistical linear regression across *all* available observations to estimate the fixed and variable components as the line that minimizes the sum of squared deviations between the fitted line and the actual data points.

$$b = \frac{n\sum(XY) - \sum X \sum Y}{n\sum(X^2) - (\sum X)^2}$$



$$a = \frac{\sum Y - b\sum X}{n}$$

Where $n$ is the number of observations, $X$ is the activity level, and $Y$ is the total cost for each observation.

### Worked Example: Regression Method (Same Dataset)

Using all six data points from the table above:

| Month | X (Transactions, thousands) | Y (Cost) | XY | X² |
| --- | --- | --- | --- | --- |
| Jan | 40 | 4,800 | 192,000 | 1,600 |
| Feb | 55 | 5,700 | 313,500 | 3,025 |
| Mar | 38 | 4,650 | 176,700 | 1,444 |
| Apr | 62 | 6,100 | 378,200 | 3,844 |
| May | 45 | 5,000 | 225,000 | 2,025 |
| Jun | 58 | 5,900 | 342,200 | 3,364 |
| **Sum** | 298 | 32,150 | 1,627,600 | 15,302 |

$$b = \frac{6(1{,}627{,}600) - (298)(32{,}150)}{6(15{,}302) - (298)^2} = \frac{9{,}765{,}600 - 9{,}580{,}700}{91{,}812 - 88{,}804} = \frac{184{,}900}{3{,}008} \approx 61.47$$

Since $X$ was expressed in thousands of transactions, this equals approximately $0.0615 per transaction.

$$a = \frac{32{,}150 - 61.47(298)}{6} = \frac{32{,}150 - 18{,}318}{6} = \frac{13{,}832}{6} \approx 2{,}305$$

**Resulting cost formula**: $\text{Total Cost} = \$2{,}305 + (\$0.0615 \times \text{Transactions})$

### Comparing the Two Estimates

| Method | Fixed Cost ($a$) | Variable Rate ($b$, per transaction) |
| --- | --- | --- |
| High-Low | $2,355 | $0.0604 |
| Regression | $2,305 | $0.0615 |

The two methods produce similar but not identical results in this example, since the dataset is reasonably linear and free of major outliers — but regression, using all six observations rather than two, is generally considered the more statistically reliable estimate, particularly when the dataset contains more variability or potential outlier observations.

### Assessing Regression Fit: R-Squared

A regression estimate's reliability can be partially assessed using the coefficient of determination ($R^2$), which measures the proportion of variance in total cost explained by the activity-level variable. A value closer to 1 indicates a stronger linear relationship between activity and cost; a low $R^2$ suggests that activity level alone may not adequately explain cost variation, indicating either a poor choice of cost driver (Item "Cost Drivers and Cost Objects") or the presence of significant additional cost drivers not captured in a simple one-variable model.

### Illustrative Diagram: High-Low vs. Regression Estimation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">High-Low vs. Regression Cost Estimation (svg_diagram)</text>
<line x1="70" y1="360" x2="600" y2="360" stroke="#333" stroke-width="2" />
<line x1="70" y1="360" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="395" text-anchor="middle" font-size="13" fill="#333">Transaction Volume</text>
<text x="30" y="205" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 30 205)">Total Cost</text>
<circle cx="150" cy="290" r="5" fill="#1a1a1a" />
<circle cx="220" cy="250" r="5" fill="#1a1a1a" />
<circle cx="130" cy="300" r="5" fill="#1a1a1a" />
<circle cx="280" cy="180" r="5" fill="#1a1a1a" />
<circle cx="180" cy="270" r="5" fill="#1a1a1a" />
<circle cx="250" cy="200" r="5" fill="#1a1a1a" />
<line x1="130" y1="300" x2="280" y2="180" stroke="#dc2626" stroke-width="2.5" stroke-dasharray="6,3" />
<text x="450" y="170" font-size="11" fill="#dc2626">High-Low Line (2 points only)</text>
<line x1="90" y1="310" x2="300" y2="165" stroke="#2563eb" stroke-width="2.5" />
<text x="450" y="195" font-size="11" fill="#2563eb">Regression Line (best fit, all points)</text>
</svg>

### When to Use Each Method

| Situation | Recommended Method |
| --- | --- |
| Only two data points available | High-Low (regression requires multiple observations) |
| Quick, rough estimate needed | High-Low, for simplicity |
| Sufficient historical data available (typically 6+ observations) | Regression, for statistical reliability |
| Suspected outliers in the extreme data points | Regression, since it is less sensitive to any single observation |
| Need to assess strength of the cost-driver relationship | Regression, since $R^2$ provides a fit-quality measure High-Low cannot |

### Relevance to TCO Modeling Practice

Both methods directly populate the fixed/variable cost formulas used throughout this curriculum's TCO forecasting (Item "Fixed, Variable, and Semi Variable Costs") and CVP cross-over analysis (Item "Cost Volume Profit Analysis"). Using empirically estimated fixed and variable components, rather than vendor-stated or assumed figures, improves the reliability of multi-year cost projections — particularly important given the assumption-sensitivity limitation identified in Item "Limitations and Common Misconceptions of TCO."

**Key Points**

- The High-Low Method estimates fixed and variable cost components using only the highest and lowest activity observations, offering simplicity at the cost of discarding most available data and sensitivity to outliers
- Regression analysis uses all available observations to produce a statistically robust least-squares estimate of fixed and variable components, generally preferred when sufficient data exists
- $R^2$ measures how well activity level explains cost variation in a regression estimate, with low values signaling a potentially inadequate cost driver or missing explanatory variables
- Empirically estimated cost formulas from either method feed directly into TCO forecasting and CVP cross-over analysis, improving reliability over assumed or vendor-stated cost splits

**Related Topics**

- Fixed, Variable, and Semi Variable Costs
- Cost Volume Profit Analysis
- Cost Drivers and Cost Objects
- Limitations and Common Misconceptions of TCO
- Sensitivity Analysis Techniques for Cost Models
- Multiple Regression Applications in Multi-Driver Cost Estimation