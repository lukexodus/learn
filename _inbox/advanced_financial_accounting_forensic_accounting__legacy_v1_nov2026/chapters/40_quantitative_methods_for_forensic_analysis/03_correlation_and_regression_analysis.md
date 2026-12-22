## Correlation and Regression Analysis


### Overview and Forensic Relevance

Correlation measures the strength and direction of an association between two variables. Regression models one variable (the response) as a function of one or more others (the predictors). In forensic accounting, regression is used to build an **expectation** of what a financial figure should be given its economic drivers. The difference between the actual and expected figure, the **residual**, is a quantified, defensible measure of how anomalous a transaction, account, period, or entity is.

**Key Points**

- Correlation quantifies association. It does not establish causation or prove wrongdoing.
- Regression converts "this looks odd" into "this is $k$ standard errors away from what the business drivers predict."
- Residuals are the main forensic output: large, persistent, or directionally biased residuals warrant corroborating investigation.
- Every conclusion depends on model assumptions, so diagnostics and documentation are as important as the coefficients.
- Typical uses include substantive analytical procedures, discretionary accrual estimation, fraud-risk scoring, event studies, and damages quantification.

---

### Foundations of Association

#### Covariance

For paired observations $(x_i, y_i)$, $i = 1,\dots,n$, the sample covariance is:

$$s_{xy} = \frac{1}{n-1}\sum_{i=1}^{n}(x_i-\bar{x})(y_i-\bar{y})$$

Covariance is scale-dependent (its units are units of $x$ times units of $y$), so it cannot be compared across different pairs of variables.

#### Pearson Product-Moment Correlation

Pearson's $r$ standardizes covariance by the two standard deviations:

$$r = \frac{s_{xy}}{s_x s_y} = \frac{\sum (x_i-\bar{x})(y_i-\bar{y})}{\sqrt{\sum (x_i-\bar{x})^2\,\sum (y_i-\bar{y})^2}}, \quad -1 \le r \le 1$$

Properties:

- $r$ is unit-free and invariant to positive linear rescaling of either variable.
- $r$ measures **linear** association only. A perfect U-shaped relationship can yield $r \approx 0$.
- $r$ is sensitive to outliers and to restricted ranges.
- $r^2$ is the proportion of variance in one variable linearly explained by the other.

| Magnitude of r | Conventional label (rule of thumb, context dependent) |
| --- | --- |
| 0.00 to 0.19 | Very weak |
| 0.20 to 0.39 | Weak |
| 0.40 to 0.59 | Moderate |
| 0.60 to 0.79 | Strong |
| 0.80 to 1.00 | Very strong |

#### Significance Test and Confidence Interval

Under bivariate normality, to test $H_0: \rho = 0$:

$$t = \frac{r\sqrt{n-2}}{\sqrt{1-r^2}}, \quad df = n-2$$

Because the sampling distribution of $r$ is skewed, confidence intervals use the **Fisher $z$ transformation**:

$$z = \tfrac{1}{2}\ln\frac{1+r}{1-r} = \operatorname{arctanh}(r), \qquad SE_z = \frac{1}{\sqrt{n-3}}$$

Compute $z \pm z_{\alpha/2}\,SE_z$, then back-transform with $\tanh$.

**Example** (Fisher interval): $r = 0.80$, $n = 30$. Then $z = 1.0986$ and $SE_z = 1/\sqrt{27} = 0.1925$. The 95% interval on the $z$ scale is $1.0986 \pm 1.96(0.1925) = [0.7214,\ 1.4758]$. Back-transforming gives $\rho \in [0.618,\ 0.901]$.

#### Rank-Based and Alternative Coefficients

| Coefficient | Use case | Notes |
| --- | --- | --- |
| Spearman's $\rho_s$ | Monotonic (not necessarily linear) relationships, ordinal data, outlier-prone data | Pearson's $r$ computed on ranks. Without ties, $\rho_s = 1-\dfrac{6\sum d_i^2}{n(n^2-1)}$, where $d_i$ is the rank difference |
| Kendall's $\tau$ | Small samples, many ties, ordinal data | $\tau = \dfrac{C-D}{\binom{n}{2}}$, where $C$ and $D$ are concordant and discordant pairs |
| Point-biserial | One binary and one continuous variable | Equivalent to Pearson's $r$ with a 0/1 variable |
| Cramér's $V$ | Two nominal variables | Derived from the chi-square statistic |
| Partial correlation | Association after removing a third variable's influence | See formula below |

**Partial correlation** between $x$ and $y$ controlling for $z$:

$$r_{xy\cdot z} = \frac{r_{xy}-r_{xz}\,r_{yz}}{\sqrt{(1-r_{xz}^2)(1-r_{yz}^2)}}$$

This is useful when both revenue and receivables are driven by company size and you want their association net of size.

#### Choosing a Correlation Measure

```mermaid
flowchart TD
    A["Two variables"] --> B{"Both continuous?"}
    B -- "Yes" --> C{"Linear, roughly normal, few outliers?"}
    C -- "Yes" --> D["Pearson r"]
    C -- "No" --> E{"Monotonic relationship?"}
    E -- "Yes" --> F["Spearman rho or Kendall tau"]
    E -- "No" --> G["Consider nonlinear model or mutual information"]
    B -- "No" --> H{"One binary, one continuous?"}
    H -- "Yes" --> I["Point-biserial correlation"]
    H -- "No" --> J{"Both ordinal?"}
    J -- "Yes" --> F
    J -- "No" --> K["Cramer's V or chi-square based measures"]
```

#### Correlation Pitfalls

- **Causation fallacy:** a high $r$ between two accounts may reflect a common driver (for example, firm size) or coincidence.
- **Spurious correlation in trending series:** two independent series that both trend upward (nominal revenue and nominal inventory) can show high $r$. Use growth rates, deflated values, or differenced data.
- **Anscombe's quartet:** four datasets can share the same mean, variance, $r \approx 0.816$, and regression line while having radically different shapes (curvature, an outlier, a leverage point). Always plot the data.
- **Simpson's paradox:** an aggregate correlation can reverse within subgroups, for example across business segments or branches.
- **Range restriction:** analyzing only a narrow band of transaction sizes attenuates $r$.
- **Multiple testing:** scanning hundreds of account pairs will produce "significant" correlations by chance. Apply Bonferroni, Holm, or false-discovery-rate controls.

---

### Simple Linear Regression

#### Model

$$y_i = \beta_0 + \beta_1 x_i + \varepsilon_i, \qquad \varepsilon_i \sim (0,\sigma^2)$$

#### Ordinary Least Squares (OLS) Estimators

OLS minimizes $\sum e_i^2$, where $e_i = y_i-\hat{y}_i$:

$$\hat{\beta}_1 = \frac{S_{xy}}{S_{xx}} = r\,\frac{s_y}{s_x}, \qquad \hat{\beta}_0 = \bar{y}-\hat{\beta}_1\bar{x}$$

with $S_{xy}=\sum (x_i-\bar{x})(y_i-\bar{y})$ and $S_{xx}=\sum (x_i-\bar{x})^2$.

#### Variance Decomposition and Fit

$$SST = SSR + SSE, \qquad R^2 = \frac{SSR}{SST} = 1-\frac{SSE}{SST}$$

In simple regression, $R^2 = r^2$. The residual standard error is $s = \sqrt{SSE/(n-2)}$.

#### Inference

$$SE(\hat{\beta}_1)=\frac{s}{\sqrt{S_{xx}}},\qquad SE(\hat{\beta}_0)=s\sqrt{\frac{1}{n}+\frac{\bar{x}^2}{S_{xx}}},\qquad t=\frac{\hat{\beta}_j}{SE(\hat{\beta}_j)},\ df=n-2$$

#### Prediction versus Confidence Intervals

For a new value $x_0$:

$$\hat{y}_0 \pm t_{\alpha/2,\,n-2}\; s\sqrt{1+\frac{1}{n}+\frac{(x_0-\bar{x})^2}{S_{xx}}}$$

This **prediction interval** is the forensic benchmark. It is the range within which a single new observation, such as next quarter's reported figure, should fall about $(1-\alpha)$ of the time. It is wider than the confidence interval for the mean response, which omits the leading "1" under the square root.

#### Gauss–Markov Assumptions

Under linearity in parameters, random sampling, no perfect multicollinearity, zero conditional mean of errors, and homoskedastic, uncorrelated errors, OLS is the Best Linear Unbiased Estimator (BLUE). Normal errors are additionally required for exact small-sample $t$ and $F$ inference.

---

### Worked Example: Revenue versus Operating Cash Flow

A company's six quarterly observations (stylized values in $ millions) are used to build an expectation of operating cash flow (OCF) from reported revenue. Real data would be noisier, and a real analysis would use many more observations.

**Example**

| Quarter | Revenue $x$ | OCF $y$ | $x-\bar{x}$ | $y-\bar{y}$ | Product | $(x-\bar{x})^2$ | $(y-\bar{y})^2$ |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Q1 | 10 | 6 | −5 | −4 | 20 | 25 | 16 |
| Q2 | 12 | 8 | −3 | −2 | 6 | 9 | 4 |
| Q3 | 14 | 9 | −1 | −1 | 1 | 1 | 1 |
| Q4 | 16 | 11 | 1 | 1 | 1 | 1 | 1 |
| Q5 | 18 | 12 | 3 | 2 | 6 | 9 | 4 |
| Q6 | 20 | 14 | 5 | 4 | 20 | 25 | 16 |
| **Sum** | 90 | 60 | 0 | 0 | **54** | **70** | **42** |

Means: $\bar{x}=15$, $\bar{y}=10$. Then $S_{xy}=54$, $S_{xx}=70$, $S_{yy}=42$.

$$r=\frac{54}{\sqrt{70\times 42}}=\frac{54}{54.2218}=0.9959$$



$$\hat{\beta}_1=\frac{54}{70}=0.7714,\qquad \hat{\beta}_0=10-0.7714(15)=-1.5714$$

Fitted values and residuals:

| Quarter | $y$ | $\hat{y}$ | Residual $e$ |
| --- | --- | --- | --- |
| Q1 | 6 | 6.143 | −0.143 |
| Q2 | 8 | 7.686 | 0.314 |
| Q3 | 9 | 9.229 | −0.229 |
| Q4 | 11 | 10.771 | 0.229 |
| Q5 | 12 | 12.314 | −0.314 |
| Q6 | 14 | 13.857 | 0.143 |

**Output** (hand-calculated)

- $SSE = 0.3429$, $SSR = 41.6571$, $R^2 = 0.9918$
- $s = \sqrt{0.3429/4} = 0.2928$
- $SE(\hat{\beta}_1)=0.2928/\sqrt{70}=0.0350$, $t = 22.05$ on 4 df, and the 95% CI for $\beta_1$ is $[0.674,\ 0.869]$
- Test of $r$: $t = 0.9959\sqrt{4}/\sqrt{1-0.9918} = 22.05$ (identical to the slope test, as expected in simple regression)

**Forensic application:** a new quarter reports revenue of $17 million but OCF of only $6 million.

- Expected OCF: $\hat{y}_0 = -1.5714 + 0.7714(17) = 11.543$
- 95% prediction interval: $11.543 \pm 2.776\times 0.2928\times\sqrt{1+\tfrac{1}{6}+\tfrac{4}{70}} = 11.543 \pm 0.899$, or $[10.644,\ 12.442]$
- Residual: $6 - 11.543 = -5.543$, a prediction-standardized residual of about $-5.543/0.3239 = -17.1$

The observed OCF lies far below the interval, which is consistent with revenue that is not converting to cash (premature recognition, fictitious sales, or channel stuffing). It is a **lead for investigation**, not proof. Legitimate explanations include a large customer's delayed payment, a change in credit terms, or a one-off working capital build.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="Regression of operating cash flow on revenue (svg_diagram)">
<title>Regression of Operating Cash Flow on Revenue (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Regression of Operating Cash Flow on Revenue (svg_diagram)</text>
<line x1="70" y1="330" x2="600" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />
<g font-size="12" fill="currentColor" text-anchor="middle">
<line x1="145.7" y1="330" x2="145.7" y2="335" stroke="currentColor" /><text x="145.7" y="350">10</text>
<line x1="221.4" y1="330" x2="221.4" y2="335" stroke="currentColor" /><text x="221.4" y="350">12</text>
<line x1="297.1" y1="330" x2="297.1" y2="335" stroke="currentColor" /><text x="297.1" y="350">14</text>
<line x1="372.9" y1="330" x2="372.9" y2="335" stroke="currentColor" /><text x="372.9" y="350">16</text>
<line x1="448.6" y1="330" x2="448.6" y2="335" stroke="currentColor" /><text x="448.6" y="350">18</text>
<line x1="524.3" y1="330" x2="524.3" y2="335" stroke="currentColor" /><text x="524.3" y="350">20</text>
</g>
<g font-size="12" fill="currentColor" text-anchor="end">
<line x1="65" y1="283.3" x2="70" y2="283.3" stroke="currentColor" /><text x="60" y="287">6</text>
<line x1="65" y1="236.7" x2="70" y2="236.7" stroke="currentColor" /><text x="60" y="240">8</text>
<line x1="65" y1="190" x2="70" y2="190" stroke="currentColor" /><text x="60" y="194">10</text>
<line x1="65" y1="143.3" x2="70" y2="143.3" stroke="currentColor" /><text x="60" y="147">12</text>
<line x1="65" y1="96.7" x2="70" y2="96.7" stroke="currentColor" /><text x="60" y="100">14</text>
</g>
<text x="335" y="378" text-anchor="middle" font-size="13" fill="currentColor">Reported revenue (USD millions)</text>
<text x="20" y="190" text-anchor="middle" font-size="13" fill="currentColor" transform="rotate(-90 20 190)">Operating cash flow (USD millions)</text>
<line x1="70" y1="316" x2="600" y2="64" stroke="#e08a1e" stroke-width="2" />
<g fill="#2b7bba">
<circle cx="145.7" cy="283.3" r="5" />
<circle cx="221.4" cy="236.7" r="5" />
<circle cx="297.1" cy="213.3" r="5" />
<circle cx="372.9" cy="166.7" r="5" />
<circle cx="448.6" cy="143.3" r="5" />
<circle cx="524.3" cy="96.7" r="5" />
</g>
<line x1="410.7" y1="133" x2="410.7" y2="175" stroke="#2e9e5b" stroke-width="3" />
<line x1="402" y1="133" x2="419" y2="133" stroke="#2e9e5b" stroke-width="3" />
<line x1="402" y1="175" x2="419" y2="175" stroke="#2e9e5b" stroke-width="3" />
<line x1="410.7" y1="175" x2="410.7" y2="277" stroke="#d9534f" stroke-width="2" stroke-dasharray="5,4" />
<circle cx="410.7" cy="283.3" r="6.5" fill="#d9534f" />
<text x="424" y="287" font-size="12" fill="currentColor">Flagged quarter: revenue 17, OCF 6</text>
<text x="398" y="122" text-anchor="end" font-size="12" fill="currentColor">95% prediction interval</text>
<text x="398" y="137" text-anchor="end" font-size="12" fill="currentColor">at x = 17: 10.64 to 12.44</text>
<line x1="85" y1="62" x2="110" y2="62" stroke="#e08a1e" stroke-width="2" />
<text x="116" y="66" font-size="12" fill="currentColor">Fitted: OCF = -1.571 + 0.7714 x</text>
<circle cx="97" cy="82" r="5" fill="#2b7bba" />
<text x="116" y="86" font-size="12" fill="currentColor">Historical quarters (R² = 0.9918)</text>
</svg>

---

### Multiple Linear Regression

#### Model and Matrix Solution

$$y_i=\beta_0+\beta_1x_{i1}+\cdots+\beta_kx_{ik}+\varepsilon_i \quad\Longleftrightarrow\quad \mathbf{y}=\mathbf{X}\boldsymbol{\beta}+\boldsymbol{\varepsilon}$$



$$\hat{\boldsymbol{\beta}}=(\mathbf{X}^\top\mathbf{X})^{-1}\mathbf{X}^\top\mathbf{y},\qquad \widehat{\operatorname{Var}}(\hat{\boldsymbol{\beta}})=s^2(\mathbf{X}^\top\mathbf{X})^{-1},\qquad s^2=\frac{SSE}{n-k-1}$$

Each coefficient $\beta_j$ is the expected change in $y$ for a one-unit change in $x_j$, **holding the other predictors constant**.

#### Model-Level Statistics

$$\bar{R}^2=1-(1-R^2)\frac{n-1}{n-k-1},\qquad F=\frac{SSR/k}{SSE/(n-k-1)}$$

Adjusted $\bar{R}^2$ penalizes unnecessary predictors, while $R^2$ never decreases when a variable is added. The $F$-test evaluates $H_0:\beta_1=\dots=\beta_k=0$. Nested models can be compared with a partial $F$-test.

#### Model-Building Techniques

- **Dummy (indicator) variables:** encode categories such as region, vendor class, or "fraud period = 1." The coefficient is the average shift relative to the baseline category.
- **Interactions:** $x_1 \times x_2$ lets the effect of one driver depend on another.
- **Logarithmic transformations:** $\ln y = \beta_0 + \beta_1 \ln x$ yields elasticities and often stabilizes variance in size-driven financial data.
- **Deflating by scale:** dividing variables by lagged total assets (as in accrual models) reduces heteroskedasticity driven by firm size.
- **Polynomial and spline terms:** capture curvature, such as diminishing returns.
- **Fixed effects:** entity (vendor, branch, firm) or time dummies absorb unobserved constant heterogeneity in panel data.

**Example** (hypothetical): a model of monthly fleet fuel expense on miles driven, number of vehicles, and a seasonal dummy gives $\hat{\beta}_{miles}=0.42$ dollars per mile. A branch whose fuel claims exceed the prediction interval by a wide, persistent margin, with no increase in miles, becomes a candidate for fuel-card misuse testing.

---

### Assumptions and Diagnostics

| Assumption / problem | Symptom | Diagnostic | Remedy |
| --- | --- | --- | --- |
| Linearity / specification | Curved pattern in residual vs. fitted plot | Residual plots, Ramsey RESET | Transform variables, add polynomial or spline terms |
| Homoskedasticity | Funnel-shaped residuals; variance grows with size | Breusch–Pagan, White test | Log or deflate, WLS, heteroskedasticity-robust (HC) standard errors |
| Independence of errors | Serial correlation (common in time series) | Durbin–Watson, Breusch–Godfrey, Ljung–Box | Newey–West standard errors, lagged terms, seasonal dummies, differencing |
| Normality of errors | Skewed or heavy-tailed residuals | Q–Q plot, Jarque–Bera, Shapiro–Wilk | Matters mainly for small samples. Use bootstrap or robust inference |
| Multicollinearity | Large standard errors, unstable or sign-flipping coefficients | Variance inflation factor (VIF), condition number | Drop or combine predictors, ridge regression |
| Outliers and influence | A few points dominate the fit | Studentized residuals, leverage, Cook's $D$, DFFITS | Investigate, use robust regression, report with and without |
| Endogeneity / omitted variables | Biased coefficients | Theory, Hausman test | Add controls, fixed effects, instrumental variables |
| Non-stationarity (time series) | Spurious high $R^2$, very low Durbin–Watson | Unit-root tests (ADF) | Difference the series, test for cointegration |

Key diagnostic quantities:

$$VIF_j=\frac{1}{1-R_j^2}\quad(\text{common rule of thumb: values above 5 to 10 merit attention})$$



$$DW=\frac{\sum_{t=2}^{n}(e_t-e_{t-1})^2}{\sum_{t=1}^{n}e_t^2}\approx 2(1-\hat{\rho}),\quad \text{near 2 indicates little first-order autocorrelation}$$

The hat matrix $\mathbf{H}=\mathbf{X}(\mathbf{X}^\top\mathbf{X})^{-1}\mathbf{X}^\top$ has diagonal elements $h_{ii}$ (**leverage**). A common flag is $h_{ii} > 2(k+1)/n$. The internally standardized residual and Cook's distance are:

$$r_i=\frac{e_i}{s\sqrt{1-h_{ii}}},\qquad D_i=\frac{e_i^2}{(k+1)s^2}\cdot\frac{h_{ii}}{(1-h_{ii})^2}$$

Heteroskedasticity-consistent (White) covariance:

$$\widehat{\operatorname{Var}}(\hat{\boldsymbol{\beta}})=(\mathbf{X}^\top\mathbf{X})^{-1}\mathbf{X}^\top\operatorname{diag}(e_i^2)\mathbf{X}(\mathbf{X}^\top\mathbf{X})^{-1}$$

**Forensic caution on outliers:** in fraud work, outliers are often the signal. Deleting them to "improve fit" can erase the evidence. Prefer robust estimation of the normal relationship, then examine the points it rejects. Also beware of **masking**: several similar fraudulent observations can inflate the estimated variance and make each look normal. Studentized deleted residuals and robust regression mitigate this.

---

### Robust and Extended Methods

- **Robust standard errors (HC0–HC3, clustered, Newey–West):** correct inference without changing coefficients.
- **M-estimators (for example, Huber):** down-weight large residuals so a handful of manipulated entries do not distort the benchmark relationship.
- **Quantile regression:** models conditional quantiles (for example, the 90th percentile of expenses), useful for tail behavior.
- **Logistic regression:** for a binary response such as fraud versus no fraud, $\ln\dfrac{p}{1-p}=\beta_0+\beta_1x_1+\cdots+\beta_kx_k$. Coefficients are log-odds, and $e^{\beta_j}$ is an odds ratio.
- **Regularization (ridge, lasso, elastic net):** stabilizes models with many correlated predictors and supports variable selection.
- **Panel regression:** combines cross-section and time dimensions, with fixed or random effects.
- **Weighted least squares (WLS):** weights observations by inverse error variance when variance scales with size.

---

### Forensic Applications

#### Regression-Based Substantive Analytical Procedures

Auditing standards (for example, ISA 520 and PCAOB AS 2305) recognize analytical procedures as evidence-gathering tools. Regression provides a statistically grounded **expectation** with a measurable precision. The workflow is to model recorded balances on independent drivers, derive a prediction interval, and investigate differences that exceed a pre-set threshold tied to materiality.

| Relationship | Expected pattern | Potential red flag |
| --- | --- | --- |
| Revenue vs. operating cash flow | Stable positive relationship | Revenue grows while OCF is flat or falling (premature or fictitious revenue) |
| Revenue vs. accounts receivable | Receivables scale with sales | Receivables grow faster than sales (channel stuffing, uncollectible sales) |
| Sales volume vs. cost of goods sold or inventory | Cost tracks volume | Margin or inventory drift with no operational explanation |
| Payroll expense vs. headcount × wage rate | Tight fit | Excess payroll consistent with ghost employees |
| Utilities or fuel vs. production or miles | Proportional | Inflated or fictitious expenses |
| Reported revenue vs. non-financial drivers (units shipped, store area, energy use, web traffic) | Correlated | Financial figures decoupled from physical activity |
| Allowance for doubtful accounts vs. aged receivables | Proportional | Reserve manipulation ("cookie-jar" reserves) |

#### Accrual Models and Earnings Management

**Total accruals** are the portion of earnings not backed by cash. They are measured either as $TA = NI - CFO$ (cash-flow approach) or from balance sheet changes. Accrual models decompose them into a "normal" (non-discretionary) part explained by business fundamentals and a residual **discretionary accrual** component that may signal earnings management. Measurement choice matters, because balance-sheet-derived accruals can contain errors from mergers and discontinued operations (Hribar and Collins, 2002).

The **Jones (1991) model**, estimated cross-sectionally by industry and year:

$$\frac{TA_{it}}{A_{i,t-1}}=\alpha_1\frac{1}{A_{i,t-1}}+\alpha_2\frac{\Delta REV_{it}}{A_{i,t-1}}+\alpha_3\frac{PPE_{it}}{A_{i,t-1}}+\varepsilon_{it}$$

where $A$ is total assets, $\Delta REV$ is the change in revenue, and $PPE$ is gross property, plant, and equipment. The fitted value is non-discretionary accruals ($NDA$), and the residual is discretionary accruals:

$$DA_{it}=\frac{TA_{it}}{A_{i,t-1}}-NDA_{it}$$

Variants:

- **Modified Jones (Dechow, Sloan, and Sweeney, 1995):** in the test period, replace $\Delta REV$ with $\Delta REV-\Delta REC$ (change in receivables), assuming credit sales are a likely manipulation channel.
- **Performance-matched / Kothari et al. (2005):** adds return on assets (ROA) as a regressor, or matches on ROA, to control for performance-related bias in discretionary accruals.
- **Dechow–Dichev accrual quality:** $\Delta WC_t=\phi_0+\phi_1CFO_{t-1}+\phi_2CFO_t+\phi_3CFO_{t+1}+\varepsilon_t$, where the standard deviation of residuals measures how poorly accruals map to cash realizations.

Limitations: discretionary accruals are an estimated residual that carries model misspecification noise, so power to detect modest manipulation is limited, and results can be sensitive to sample selection and model choice.

#### Fraud Prediction Models

**Logistic or probit regression** can estimate the probability of manipulation from financial ratios. The Beneish M-score is a probit model estimated on a matched sample of manipulators and non-manipulators:

$$M=-4.84+0.920\,DSRI+0.528\,GMI+0.404\,AQI+0.892\,SGI+0.115\,DEPI-0.172\,SGAI+4.679\,TATA-0.327\,LVGI$$

The components are days' sales in receivables, gross margin, asset quality, sales growth, depreciation, SG&A, total accruals to total assets, and leverage indices. Higher $M$ indicates higher manipulation risk. Cutoffs in common use (for example, $-1.78$, or a more conservative $-2.22$) depend on the model version and the desired trade-off between false positives and false negatives.

Practical issues: manipulation is rare, so class imbalance and choice-based sampling bias coefficient and probability calibration. Evaluate out of sample (ROC/AUC, precision at a fixed review budget) and weigh the very different costs of false positives and false negatives.

#### Event Studies and Damages Quantification

An **event study** measures the stock price reaction to an announcement (a restatement disclosure, for example) using the **market model**, estimated over a clean pre-event window:

$$R_{it}=\alpha_i+\beta_iR_{mt}+\varepsilon_{it}$$



$$AR_{it}=R_{it}-(\hat{\alpha}_i+\hat{\beta}_iR_{mt}),\qquad CAR=\sum_{t\in\text{event window}}AR_{it},\qquad t_{CAR}\approx\frac{CAR}{\hat{\sigma}\sqrt{L}}$$

where $L$ is the number of days in the event window and $\hat{\sigma}$ is the residual standard deviation from the estimation window. This approximation ignores forecast-error variance, so more refined test statistics exist.

For **lost profits and but-for analysis**, two common regression designs are:

1. **Benchmark / forecast method:** estimate sales or margin as a function of drivers (market demand, price, seasonality) on an unaffected period, then forecast the damage period. Damages are the sum of the predicted minus actual values.
2. **Dummy-variable method:** estimate across all periods with an indicator $D_t$ for the wrongful-conduct period, $y_t=\beta_0+\beta_1x_t+\delta D_t+\varepsilon_t$. Then $\hat{\delta}$ estimates the per-period impact, with its confidence interval conveying uncertainty.

#### Data Authenticity Screening

Genuine data typically show natural noise. Series with unusually tight fits, implausibly smooth growth, or unexpectedly low residual variance relative to peers may indicate fabrication or heavy smoothing [Inference]. Comparing the variance of residuals and the correlation structure of a suspect entity against its peer group is a screening idea, not a standalone proof.

---

### Forensic Regression Workflow

```mermaid
flowchart TD
    A["Define forensic question and hypothesis"] --> B["Select variables: financial and non-financial drivers"]
    B --> C["Data acquisition, validation, and cleansing"]
    C --> D["Exploratory analysis: scatterplots and correlation matrix"]
    D --> E["Specify model: simple, multiple, or logistic"]
    E --> F["Estimate model using OLS or robust methods"]
    F --> G{"Diagnostics pass?"}
    G -- "No" --> H["Transform, add variables, use robust SEs, or change model"]
    H --> F
    G -- "Yes" --> I["Compute expected values and residuals"]
    I --> J["Rank anomalies by studentized residual"]
    J --> K["Corroborate: documents, interviews, substantive testing"]
    K --> L["Document, report, and defend methodology"]
```

---

### Implementation in Python

Library function names, default arguments, and output formats can vary by version. Verify against the documentation for the installed release.

```python
import numpy as np
import pandas as pd
import statsmodels.api as sm
from scipy import stats
from statsmodels.stats.diagnostic import het_breuschpagan, het_white, linear_reset
from statsmodels.stats.stattools import durbin_watson, jarque_bera
from statsmodels.stats.outliers_influence import variance_inflation_factor

# ---------------------------------------------------------------
# 1. Correlation measures
# ---------------------------------------------------------------
x = np.array([10, 12, 14, 16, 18, 20], dtype=float)   # revenue
y = np.array([6, 8, 9, 11, 12, 14], dtype=float)      # operating cash flow

r, p_r = stats.pearsonr(x, y)
rho, p_rho = stats.spearmanr(x, y)
tau, p_tau = stats.kendalltau(x, y)

def pearson_ci(r, n, alpha=0.05):
    """Fisher z confidence interval for a Pearson correlation."""
    z = np.arctanh(r)
    se = 1.0 / np.sqrt(n - 3)
    zc = stats.norm.ppf(1 - alpha / 2)
    return np.tanh(z - zc * se), np.tanh(z + zc * se)

# ---------------------------------------------------------------
# 2. Simple OLS and prediction interval for a new observation
# ---------------------------------------------------------------
X = sm.add_constant(x)
fit = sm.OLS(y, X).fit()
print(fit.summary())

x_new = sm.add_constant(np.array([17.0]), has_constant="add")
pred = fit.get_prediction(x_new).summary_frame(alpha=0.05)
# obs_ci_lower / obs_ci_upper are the prediction interval bounds
print(pred[["mean", "obs_ci_lower", "obs_ci_upper"]])

# ---------------------------------------------------------------
# 3. Diagnostics
# ---------------------------------------------------------------
def ols_diagnostics(fit):
    exog = fit.model.exog
    n, k = exog.shape                       # k includes the intercept
    resid = fit.resid
    infl = fit.get_influence()
    report = {
        "breusch_pagan_p": het_breuschpagan(resid, exog)[1],
        "white_p": het_white(resid, exog)[1],
        "durbin_watson": durbin_watson(resid),
        "jarque_bera_p": jarque_bera(resid)[1],
        "reset_p": float(linear_reset(fit, power=2, use_f=True).pvalue),
        "max_cooks_d": infl.cooks_distance[0].max(),
        "n_high_leverage": int((infl.hat_matrix_diag > 2 * k / n).sum()),
        "n_abs_studentized_gt_3": int(
            (np.abs(infl.resid_studentized_external) > 3).sum()
        ),
    }
    if k > 2:
        report["vif"] = {i: variance_inflation_factor(exog, i) for i in range(1, k)}
    return report

# Heteroskedasticity-robust inference (coefficients unchanged, SEs adjusted)
robust_fit = fit.get_robustcov_results(cov_type="HC3")

# Robust regression that down-weights large residuals
huber_fit = sm.RLM(y, X, M=sm.robust.norms.HuberT()).fit()

# ---------------------------------------------------------------
# 4. Jones-type discretionary accruals, estimated by industry-year
# ---------------------------------------------------------------
def jones_discretionary_accruals(df, modified=False, min_obs=10):
    """
    Required columns per firm-year: industry, year, ta (total accruals),
    assets_lag, d_rev (change in revenue), d_rec (change in receivables), ppe.
    Parameters are estimated on the original Jones specification (no intercept);
    the modified version adjusts revenue growth by receivables growth when
    computing the non-discretionary component.
    """
    out = []
    for (ind, yr), g in df.groupby(["industry", "year"]):
        if len(g) < min_obs:
            continue
        a = g["assets_lag"]
        yv = g["ta"] / a
        Xj = pd.DataFrame({
            "inv_a": 1.0 / a,
            "d_rev": g["d_rev"] / a,
            "ppe": g["ppe"] / a,
        }, index=g.index)
        m = sm.OLS(yv, Xj).fit()
        a1, a2, a3 = m.params
        if modified:
            nda = a1 * Xj["inv_a"] + a2 * (g["d_rev"] - g["d_rec"]) / a + a3 * Xj["ppe"]
        else:
            nda = m.fittedvalues
        res = g.copy()
        res["nda"] = nda
        res["da"] = yv - nda               # discretionary accruals (residual)
        out.append(res)
    return pd.concat(out)

# ---------------------------------------------------------------
# 5. Market-model event study (cumulative abnormal return)
# ---------------------------------------------------------------
def market_model_car(stock_ret, mkt_ret, est_mask, event_mask):
    m = sm.OLS(stock_ret[est_mask], sm.add_constant(mkt_ret[est_mask])).fit()
    alpha, beta = m.params
    sigma = np.sqrt(m.scale)
    ar = stock_ret[event_mask] - (alpha + beta * mkt_ret[event_mask])
    car = ar.sum()
    t_stat = car / (sigma * np.sqrt(event_mask.sum()))
    return ar, car, t_stat

# ---------------------------------------------------------------
# 6. Logistic fraud-risk model
# ---------------------------------------------------------------
# df has a binary column "fraud" and predictor columns (ratios)
# predictors = ["dsri", "gmi", "aqi", "sgi", "depi", "sgai", "tata", "lvgi"]
# logit = sm.Logit(df["fraud"], sm.add_constant(df[predictors])).fit(disp=0)
# Evaluate out of sample (ROC/AUC, precision at fixed review capacity).
```

**Output** (what to inspect rather than fixed values, since numbers depend on the data):

- Pearson, Spearman, and Kendall coefficients with $p$-values. For the six-point example, the rank coefficients equal 1.0 because both series are strictly increasing, while Pearson's $r$ is 0.9959.
- The regression summary: coefficients, standard errors, $t$, $F$, $R^2$, adjusted $R^2$.
- Prediction-interval bounds for any new observation.
- Diagnostic $p$-values and influence counts, to be reviewed before trusting residual-based flags.

---

### Interpreting and Reporting Results

- **Report effect size and uncertainty,** not only $p$-values: coefficient with confidence interval, $R^2$, residual standard error, and prediction interval.
- **State all assumptions and diagnostics performed,** together with sensitivity checks (alternative specifications, with and without influential points, robust versus OLS errors).
- **Separate statistical anomaly from conclusion of wrongdoing.** A residual identifies where to look, and corroboration comes from documents, third-party confirmations, interviews, and substantive testing.
- **Control the false-positive burden.** When screening many accounts, vendors, or entities, adjust thresholds for multiple comparisons and prioritize by materiality and risk.
- **Expert testimony:** methods presented in litigation are typically scrutinized under admissibility standards such as *Daubert* (or its jurisdictional equivalents), which focus on testability, peer review, known error rates, and general acceptance. Reproducible code, documented data lineage, and pre-specified methodology strengthen defensibility. The *Reference Manual on Scientific Evidence* contains a reference guide on multiple regression that courts and experts commonly consult.

---

### Common Errors and Limitations

| Error | Consequence | Mitigation |
| --- | --- | --- |
| Treating correlation as causation | Misattributed fraud mechanism | Use domain logic, controls, and corroborating evidence |
| Extrapolating beyond the data range | Unreliable expectations | Restrict inference to the observed range of drivers |
| Ignoring heteroskedasticity | Invalid standard errors and over-flagging of large entities | Deflate, use WLS or robust SEs |
| Regressing non-stationary series on each other | Spurious relationships | Difference or test for cointegration |
| Using in-sample fit only | Overfitting | Hold-out validation, cross-validation |
| Deleting outliers without investigation | Loss of the very evidence sought | Examine, then report with and without |
| Omitting key drivers | Biased residuals, false anomalies | Include business-relevant controls and fixed effects |
| Data snooping and multiple testing | Spurious "findings" | Pre-specify hypotheses, adjust $p$-values |
| Small samples | Wide intervals, fragile estimates | Pool peers, increase periodicity, use exact or bootstrap methods |

**Conclusion**

Correlation analysis screens for relationships, and regression turns those relationships into quantified expectations with defined uncertainty. In forensic accounting, the practical value lies in the residuals: they prioritize investigative effort, support accrual and fraud-risk models, underpin event-study and damages calculations, and give analytical procedures a statistical basis. The method is only as reliable as its specification, its diagnostics, and the discipline with which statistical flags are corroborated by independent evidence.

**Related Topics**

- Logistic regression and probit models for fraud classification
- Time-series analysis: stationarity, ARIMA, seasonal decomposition, and cointegration
- Panel data methods: fixed effects, random effects, and clustered inference
- Instrumental variables and endogeneity in accounting research
- Analytical procedures under auditing standards (ISA 520, PCAOB AS 2305)
- Digital analysis and anomaly detection (outlier detection, clustering, machine learning classifiers)
- Hypothesis testing, multiple-comparison control, and sampling in forensic engagements
- Event study methodology and damages economics
- Expert witness reporting and admissibility standards for statistical evidence