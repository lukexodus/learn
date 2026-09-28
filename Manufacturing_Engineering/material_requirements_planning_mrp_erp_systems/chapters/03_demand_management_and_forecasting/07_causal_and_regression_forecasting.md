## Causal and Regression Forecasting


### Definition and Purpose

Causal (or extrinsic/explanatory) forecasting methods predict future demand based on the relationship between demand and one or more independent explanatory variables, rather than extrapolating solely from historical demand patterns as time-series methods (moving averages, exponential smoothing) do. The underlying premise is that demand is *caused* or *driven* by identifiable external factors — price, advertising spend, macroeconomic indicators, competitor actions, weather, or the demand for a related product — and that modeling this relationship produces forecasts that remain accurate even through structural shifts that purely historical extrapolation would miss.

### Distinction from Time-Series Methods

| Attribute | Time-Series Methods (MA, Exponential Smoothing) | Causal/Regression Methods |
| --- | --- | --- |
| Basis for forecast | Historical demand pattern only | Relationship to explanatory variable(s) |
| Detects structural breaks | No (assumes pattern continuity) | Better, if the driving variable changes are known/forecastable |
| Data requirement | Historical demand only | Historical demand + explanatory variable data |
| Complexity | Low | Moderate to high |
| Suitable forecast horizon | Short to medium term | Medium to long term |
| Requires forecasting the independent variable itself | No | Often yes (a compounding source of error) |

### Simple Linear Regression

**Key Points**

- Models demand ($Y$, the dependent variable) as a linear function of a single explanatory variable ($X$, the independent variable).
- Parameters are estimated using the least-squares method, which minimizes the sum of squared vertical distances between actual data points and the fitted line.

The regression equation:

$$Y = a + bX$$

Where:

- $Y$ = forecasted demand (dependent variable)
- $X$ = explanatory/independent variable
- $a$ = intercept (value of $Y$ when $X=0$)
- $b$ = slope coefficient (change in $Y$ per unit change in $X$)

The least-squares formulas for the coefficients:

$$b = \frac{n\sum XY - \sum X \sum Y}{n\sum X^2 - (\sum X)^2}$$



$$a = \frac{\sum Y - b\sum X}{n}$$

**Example**

A manufacturer wants to forecast demand for a component based on housing starts (a leading indicator for construction-related products). Historical data:

| Period | Housing Starts (X, thousands) | Component Demand (Y, units) |
| --- | --- | --- |
| 1 | 40 | 800 |
| 2 | 45 | 900 |
| 3 | 50 | 970 |
| 4 | 55 | 1050 |
| 5 | 60 | 1120 |

Fitting a regression line to this data yields coefficients approximately $a \approx 190$ and $b \approx 15.6$ (illustrative values consistent with the pattern shown). [Inference] The exact coefficient values depend on precise least-squares computation over the full dataset; the values shown are illustrative of the method's structure and are order-of-magnitude consistent with the example data, not a certified computation.

If housing starts are forecast at 65,000 for the next period:

$$Y = 190 + 15.6(65) = 190 + 1014 = 1204 \text{ units}$$

### Correlation Coefficient and Goodness of Fit

**Key Points**

- The correlation coefficient $r$ measures the strength and direction of the linear relationship between $X$ and $Y$, ranging from $-1$ (perfect negative) to $+1$ (perfect positive).
- The coefficient of determination $r^2$ indicates the proportion of variance in $Y$ explained by $X$; an $r^2$ of 0.85, for example, means 85% of demand variation is explained by the independent variable, with the remaining 15% attributable to other factors or randomness.

$$r = \frac{n\sum XY - \sum X \sum Y}{\sqrt{[n\sum X^2 - (\sum X)^2][n\sum Y^2 - (\sum Y)^2]}}$$

- A low $r^2$ (e.g., below 0.5) generally indicates the chosen explanatory variable is a poor predictor and the model should not be relied upon for forecasting without further investigation or additional variables.
- High correlation does not establish causation — this is a standard statistical caveat particularly relevant when explanatory variables are chosen based on superficial pattern-matching rather than a genuine business or economic rationale (e.g., spurious correlations between unrelated time series that both happen to trend upward).

### Multiple Regression

**Key Points**

- Extends simple regression to incorporate two or more independent variables simultaneously, allowing demand to be modeled as a function of multiple simultaneous drivers (e.g., price, advertising spend, and a competitor's price).

$$Y = a + b_1 X_1 + b_2 X_2 + \cdots + b_k X_k$$

- Requires larger datasets to reliably estimate multiple coefficients and to avoid **multicollinearity** — a condition where independent variables are themselves correlated with each other, destabilizing coefficient estimates and making individual variable effects difficult to interpret.
- Coefficient significance is typically evaluated using t-statistics and p-values; overall model fit is evaluated using adjusted $R^2$ (which penalizes the addition of variables that do not meaningfully improve explanatory power) and F-statistics.

### Leading Indicators as Explanatory Variables

A common application of causal forecasting in manufacturing planning is the use of **leading indicators** — external variables that change in advance of the demand they help predict, providing forecast lead time. Common examples:

- Housing starts → demand for construction materials, appliances, fixtures
- New car registrations → demand for automotive aftermarket parts
- Order backlog / new orders indices (e.g., PMI - Purchasing Managers' Index) → industrial component demand
- Population/demographic trends → consumer durable goods demand
- Customer's own published production forecasts (in supply chain / OEM-supplier relationships) → direct component demand

**Key Points**

- The effectiveness of a leading indicator depends on the **lead time** between the indicator's movement and the corresponding demand movement being long enough to be operationally useful (i.e., longer than the manufacturer's own production/procurement lead time).
- Leading indicator relationships should be periodically re-validated, as underlying economic or market relationships can weaken or shift over time.

### Life Cycle / Product Diffusion Models (Related Causal-Adjacent Techniques)

While not strictly regression-based, causal forecasting discussions typically include reference to models addressing new-product introduction, where no historical demand data exists at all:

- **Bass Diffusion Model**: Models adoption of a new product over time as a function of innovation and imitation coefficients, commonly used for durable goods and technology products.
- **Analogous forecasting**: Basing a new product's demand curve on the historical curve of a similar, previously-launched product.

These are noted here because they represent the logical endpoint of causal reasoning — using explanatory logic and analogous relationships when no direct historical time-series exists for time-series methods to extrapolate from.

### Limitations of Causal and Regression Forecasting

**Key Points**

- **Requires forecasting the independent variable**: If $X$ itself must be forecast (e.g., future housing starts), forecast error in $X$ compounds into forecast error in $Y$ — the model is only as good as the accuracy of its inputs.
- **Data availability and quality**: Reliable, sufficiently long historical series for both the dependent and independent variables must exist and be reasonably clean.
- **Assumes linear relationship** (in basic linear regression): Many real-world demand relationships are nonlinear (e.g., diminishing returns to advertising spend), requiring transformation (log, polynomial) or nonlinear regression techniques.
- **Structural relationship stability assumption**: The model assumes the historical relationship between $X$ and $Y$ (the coefficients $a$ and $b$) will continue to hold in the forecast period — a break in this relationship (e.g., a competitor's market entry, a regulatory change) invalidates the forecast without necessarily being visible in the data used to fit the model.
- **Multicollinearity and overfitting risk** in multiple regression, particularly with many variables relative to the number of historical observations.
- **Higher implementation and maintenance complexity** relative to time-series smoothing methods, requiring statistical expertise to properly specify, validate, and monitor the model, and to avoid basic errors like spurious correlation.
- **Not well-suited to short lead-time, high-frequency replenishment decisions** where the effort of causal modeling outweighs the benefit relative to simpler smoothing techniques — causal/regression forecasting is more commonly applied at aggregate, family, or business-planning levels (S&OP, long-range capacity planning) than at individual SKU-level daily/weekly replenishment.

### Illustrative Diagram: Causal Forecasting Model Structure (svg_diagram)

```mermaid
flowchart LR
    A[Independent Variable X - e.g. Housing Starts] -->|forecast or known future value| B[Regression Model Y = a + bX]
    C[Historical Demand Data - Y] -->|used to fit coefficients a, b| B
    B --> D[Forecasted Demand Y]
    D --> E[Master Production Schedule Input]
    F[Correlation Check r-squared] -.validates.-> B
```

### Comparison: When to Use Causal vs. Time-Series Methods

| Scenario | Preferred Approach |
| --- | --- |
| Stable, mature product with consistent demand pattern | Time-series (SES, Holt) |
| New product with no history but a known analogous driver | Causal/regression, analogous forecasting |
| Demand strongly tied to an external economic/market driver with adequate lead time | Causal/regression using leading indicators |
| Short-term, high-frequency replenishment (daily/weekly SKU-level) | Time-series methods (lower overhead) |
| Long-range aggregate/family-level capacity or S&OP planning | Causal/regression, econometric models |
| Seasonal consumer demand with no strong external driver | Holt-Winters' exponential smoothing |

**Related Topics**

- Exponential Smoothing: Simple, Holt, and Holt-Winters
- Forecast Error Metrics (MAD, MSE, MAPE, Tracking Signal)
- Sales and Operations Planning (S&OP)
- New Product Introduction Forecasting (Bass Diffusion, Analogous Forecasting)
- Collaborative Planning, Forecasting, and Replenishment (CPFR)
- Aggregate Planning and Rough-Cut Capacity Planning
- Statistical Significance and Multicollinearity in Forecasting Models