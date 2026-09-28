## Correlation and Linear Regression

### Overview

Correlation and linear regression are statistical methods used to quantify and model relationships between continuous variables. Correlation measures the strength and direction of an association between two variables, while linear regression goes further by modeling the mathematical relationship between them, enabling prediction. Both techniques are foundational to quantitative biology, from analyzing physiological relationships to modeling ecological and evolutionary trends.

### Correlation

**Definition**

Correlation quantifies the strength and direction of a linear relationship between two continuous variables.

**Key Points**

- Correlation does not distinguish which variable, if either, causally influences the other — it is a symmetric measure of association (see: Correlation vs. Causation).
- Correlation analysis assumes a roughly **linear** relationship; two variables can be strongly related in a non-linear way while showing a weak or near-zero linear correlation coefficient.

### The Pearson Correlation Coefficient

The most commonly used correlation measure for continuous, approximately normally distributed data is the **Pearson correlation coefficient** ($r$).

$$r = \frac{\sum (x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum (x_i - \bar{x})^2 \sum (y_i - \bar{y})^2}}$$

**Key Points**

- $r$ ranges from $-1$ to $+1$.
- $r = +1$ indicates a perfect positive linear relationship (as $x$ increases, $y$ increases proportionally).
- $r = -1$ indicates a perfect negative linear relationship (as $x$ increases, $y$ decreases proportionally).
- $r = 0$ indicates no linear relationship (though a strong non-linear relationship could still exist).

### Interpreting Correlation Strength

| Range of $|r|$ | General Interpretation (context-dependent) |

|---|---|

| 0.00 – 0.19 | Very weak |

| 0.20 – 0.39 | Weak |

| 0.40 – 0.59 | Moderate |

| 0.60 – 0.79 | Strong |

| 0.80 – 1.00 | Very strong |

[Inference] These specific verbal descriptors for correlation strength are commonly used general conventions rather than a single universally standardized scale; the practically meaningful threshold for a "strong" correlation can vary considerably by biological subfield and the specific variables being studied.

### The Coefficient of Determination ($r^2$)

$$r^2 = (r)^2$$

**Key Points**

- $r^2$ (the square of the Pearson correlation coefficient) represents the proportion of variance in one variable that is statistically explained (or "accounted for") by its linear relationship with the other variable.
- $r^2$ ranges from 0 to 1, and is commonly expressed as a percentage (e.g., $r^2 = 0.64$ means 64% of the variance in $y$ is statistically explained by its linear relationship with $x$).

**Example:** If body mass and metabolic rate show a Pearson correlation of $r = 0.8$, then $r^2 = 0.64$, indicating that 64% of the variability in metabolic rate is statistically associated with body mass (via a linear relationship), with the remaining 36% attributable to other factors or unexplained variability.

### Testing the Significance of a Correlation

**Key Points**

- A calculated correlation coefficient from a sample can itself be tested for statistical significance — evaluating whether the observed correlation is likely to reflect a true (non-zero) relationship in the broader population, or could plausibly have arisen by chance alone (with a null hypothesis of $H_0: \rho = 0$, where $\rho$ is the true population correlation).
- As with other statistical tests, a very large sample size can produce a "statistically significant" correlation even when the correlation coefficient itself is small and of limited practical importance — statistical significance and the strength/importance of the correlation are distinct considerations.

### Linear Regression

**Definition**

Linear regression models the relationship between a continuous dependent (response) variable and one or more independent (predictor/explanatory) variables using a linear equation, enabling prediction of the dependent variable's value based on the independent variable(s).

**Simple Linear Regression Equation:**

$$y = \beta_0 + \beta_1 x + \varepsilon$$

where $y$ = dependent variable, $x$ = independent variable, $\beta_0$ = y-intercept, $\beta_1$ = slope, and $\varepsilon$ = random error term.

The fitted regression line (based on sample data) is typically written:

$$\hat{y} = b_0 + b_1 x$$

**Key Points**

- The **slope** ($b_1$) represents the predicted change in $y$ for each one-unit increase in $x$.
- The **y-intercept** ($b_0$) represents the predicted value of $y$ when $x = 0$ — though this value is only biologically meaningful if $x = 0$ falls within (or near) the range of actually observed data.
- Linear regression is typically fitted using the **method of least squares**, which finds the line that minimizes the sum of squared vertical distances between the observed data points and the fitted line (the residuals).

### Correlation vs. Regression: Key Distinction

| Aspect | Correlation | Linear Regression |
| --- | --- | --- |
| Purpose | Measures strength/direction of a linear association | Models the mathematical relationship for prediction |
| Variable roles | Symmetric — no distinction between independent/dependent variable | Asymmetric — designates one variable as dependent, one (or more) as independent/predictor |
| Output | A single coefficient ($r$), indicating strength/direction | An equation ($\hat{y} = b_0 + b_1x$) that can generate predictions |
| Directionality of prediction | Cannot predict one variable's value from the other | Can predict the dependent variable's value from a given independent variable value |

### Diagram: Correlation and Regression Relationship (svg_diagram)

```mermaid
flowchart TD
    A["Two Continuous Variables (svg_diagram)"] --> B["Scatter Plot
Visual inspection of relationship"]
    B --> C{"Linear relationship
apparent?"}
    C -->|Yes| D["Calculate Pearson r
Strength & direction of association"]
    D --> E["r² : proportion of variance
explained"]
    C -->|Yes, and prediction
is the goal| F["Fit Linear Regression
ŷ = b0 + b1x"]
    F --> G["Use equation to predict
y from new x values"]
```

### Assumptions of Linear Regression

| Assumption | Description |
| --- | --- |
| Linearity | The true relationship between $x$ and $y$ is approximately linear |
| Independence of residuals | Residuals (errors) should be independent of one another |
| Homoscedasticity | The variance of residuals should be roughly constant across all values of $x$ (not systematically larger or smaller at different points) |
| Normality of residuals | Residuals should be approximately normally distributed, particularly important for accurate significance testing and confidence intervals around the regression estimates |

**Key Points**

- Violations of these assumptions (e.g., a clearly non-linear pattern, or residual variance that increases with $x$) can be assessed visually using **residual plots**, and may require data transformation or an alternative (e.g., non-linear) modeling approach.

### Worked Example

**Scenario:** A researcher measures body length ($x$, cm) and mass ($y$, g) for 20 fish, obtaining a Pearson correlation of $r = 0.85$ and a fitted regression equation of $\hat{y} = -12.4 + 3.1x$.

| Interpretation | Value |
| --- | --- |
| Correlation strength | $r = 0.85$ — a strong positive linear relationship between length and mass |
| Variance explained | $r^2 = 0.7225$ — approximately 72% of the variability in mass is statistically explained by body length |
| Slope interpretation | For each 1 cm increase in body length, predicted mass increases by 3.1 g |
| Prediction example | For a fish of length 20 cm: $\hat{y} = -12.4 + 3.1(20) = 49.6$ g |

### Correlation and Causation Revisited

**Key Points**

- As with any observed association (see: Correlation vs. Causation), a strong and statistically significant correlation or regression relationship does not, by itself, establish that changes in $x$ *cause* changes in $y$ — a third confounding variable, reverse causation, or coincidence remain possible explanations unless ruled out through appropriate experimental design or additional supporting evidence.
- Regression can be used descriptively (to characterize and predict from an observed association) without necessarily implying, or requiring, a claim of direct causation.

### Extrapolation: A Key Limitation

**Key Points**

- Using a fitted regression equation to predict $y$ values for $x$ values **outside the range of the original observed data** (extrapolation) is generally unreliable, since there is no guarantee the same linear relationship continues to hold beyond the range of data actually collected.
- Predictions should generally be restricted to **interpolation** — predicting within the range of $x$ values that were actually observed in the original dataset.

**Example:** If body length data were only collected for fish ranging from 10–30 cm, using the regression equation to predict the mass of a fish with a body length of 80 cm would constitute an unreliable extrapolation, since the linear relationship observed within the 10–30 cm range may not hold at such a different scale.

### Multiple Regression (Brief Overview)

**Key Points**

- Multiple linear regression extends the simple linear regression model to include two or more independent/predictor variables simultaneously ($y = \beta_0 + \beta_1x_1 + \beta_2x_2 + \cdots + \varepsilon$), allowing researchers to statistically account for and examine the individual contribution of several predictors at once — commonly used in biology when an outcome is plausibly influenced by multiple interacting factors (e.g., modeling growth rate as a function of both temperature and nutrient availability simultaneously).

[Inference] The relative emphasis on manual calculation versus statistical software (e.g., R, Python, or specialized statistics packages) for fitting and interpreting regression models varies by course level and institutional context; conceptual understanding of the assumptions, interpretation, and limitations described here remains relevant regardless of the specific computational tool used.

**Next Steps**

- Hypothesis Testing and P Values
- Correlation vs. Causation
- Descriptive Statistics and Distributions
- Data Visualization and Graphing Techniques
- T Tests and Analysis of Variance
- Population Genetics and Allele Frequencies