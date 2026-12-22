## Generalized Linear Models


### Overview

A **generalized linear model (GLM)** extends ordinary linear regression to response variables that are not normally distributed with constant variance. Examples are binary outcomes (infected or not), counts (colonies per plate, reads per gene), proportions (germinated seeds out of those sown), and positive skewed measurements (concentrations, durations). A GLM keeps the idea of a linear combination of predictors, but it relates that combination to the *mean* of the response through a **link function** and lets the variance depend on the mean through a chosen **probability distribution**.

The framework was formalized by Nelder and Wedderburn (1972). It unifies linear regression, logistic regression, probit analysis, Poisson regression, and gamma regression under a single theory of estimation and inference.

**Key Points**

- A GLM has three components: a **random component** (a distribution from the exponential dispersion family), a **systematic component** (the linear predictor $\eta=\mathbf{x}^T\boldsymbol\beta$), and a **link function** $g$ with $g(\mu)=\eta$.
- A GLM models the **mean** of the response on a transformed scale. This differs from transforming the response itself and then fitting a linear model, because the model describes $g(E[Y])$ and not $E[g(Y)]$.
- Parameters are estimated by **maximum likelihood**, computed with **iteratively reweighted least squares (IRLS)**.
- Common pairings are normal with identity link, binomial with logit link, Poisson with log link, and gamma with log link.
- Coefficients are interpreted on the link scale: additive effects for the identity link, ratios of means or rates for the log link, and odds ratios for the logit link.
- **Overdispersion** (variance larger than the model assumes) is common for counts and binomial data and inflates false positives. Remedies include quasi-likelihood, negative binomial models, and random effects.
- **Deviance** plays the role that the residual sum of squares plays in linear models, and differences in deviance give likelihood-ratio tests.
- GLMs assume **independent** observations. Clustered or repeated data need generalized linear mixed models (GLMMs) or generalized estimating equations (GEE).
- Diagnostics must be adapted to the family, because raw residual plots are often uninformative for binary and count data.

### Motivation: Limits of the Ordinary Linear Model

The ordinary linear model (a regression whose response is normally distributed with constant variance) is:

$$Y_i=\beta_0+\beta_1x_{i1}+\dots+\beta_px_{ip}+\varepsilon_i,\qquad \varepsilon_i\sim\mathrm{Normal}(0,\sigma^2)$$

Its assumptions fail for much biological data:

| Data type | Problem with a normal linear model |
| --- | --- |
| Binary (0/1) | Fitted values can fall outside $[0,1]$; the variance depends on the mean, $p(1-p)$; errors cannot be normal |
| Counts | Predictions can be negative; variance typically grows with the mean; many small integers |
| Proportions from $n$ trials | Variance depends on both $p$ and $n$; bounded at 0 and 1 |
| Positive continuous (concentration, duration, mass) | Predictions can be negative; spread often proportional to the mean (constant coefficient of variation) |

Transforming the response (log, square root, arcsine) was the traditional workaround. It has drawbacks: transformations may not stabilize variance and normalize errors simultaneously, results are on a transformed scale, back-transformation introduces bias, and a value of zero causes trouble for $\ln y$. A GLM addresses these problems directly by modeling the correct distribution and the mean-variance relationship.

### The Three Components

1. **Random component.** The responses $Y_1,\dots,Y_n$ are independent. Each $Y_i$ has a distribution from the exponential dispersion family with mean $\mu_i=E[Y_i]$.
2. **Systematic component.** The linear predictor is $\eta_i=\mathbf{x}_i^T\boldsymbol\beta=\beta_0+\beta_1x_{i1}+\dots+\beta_px_{ip}$.
3. **Link function.** A monotonic, differentiable function $g$ connects the two:

$$g(\mu_i)=\eta_i\qquad\Longleftrightarrow\qquad \mu_i=g^{-1}(\eta_i)$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b1b1b">Structure of a Generalized Linear Model (svg_diagram)</text>
<rect x="20" y="90" width="150" height="90" rx="8" fill="#cfe3f7" stroke="#333333" />
<text x="95" y="120" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b1b1b">Predictors</text>
<text x="95" y="142" text-anchor="middle" font-size="13" fill="#1b1b1b">x1, x2, ..., xp</text>
<text x="95" y="162" text-anchor="middle" font-size="12" fill="#1b1b1b">dose, sex, habitat</text>
<line x1="170" y1="135" x2="210" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arwGlm)" />
<rect x="212" y="90" width="170" height="90" rx="8" fill="#e2d6f3" stroke="#333333" />
<text x="297" y="120" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b1b1b">Linear predictor</text>
<text x="297" y="142" text-anchor="middle" font-size="13" fill="#1b1b1b">eta = b0 + b1 x1 + ...</text>
<text x="297" y="162" text-anchor="middle" font-size="12" fill="#1b1b1b">any real number</text>
<line x1="382" y1="135" x2="422" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arwGlm)" />
<text x="402" y="120" text-anchor="middle" font-size="11" fill="#1b1b1b">g^-1</text>
<rect x="424" y="90" width="150" height="90" rx="8" fill="#fbe3b9" stroke="#333333" />
<text x="499" y="120" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b1b1b">Mean response</text>
<text x="499" y="142" text-anchor="middle" font-size="13" fill="#1b1b1b">mu = g^-1(eta)</text>
<text x="499" y="162" text-anchor="middle" font-size="12" fill="#1b1b1b">in the valid range</text>
<line x1="574" y1="135" x2="614" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arwGlm)" />
<rect x="616" y="90" width="170" height="90" rx="8" fill="#cde8c4" stroke="#333333" />
<text x="701" y="120" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b1b1b">Observed data</text>
<text x="701" y="142" text-anchor="middle" font-size="13" fill="#1b1b1b">Y ~ F(mu, phi)</text>
<text x="701" y="162" text-anchor="middle" font-size="12" fill="#1b1b1b">Var(Y) = phi V(mu)</text>
<path d="M499,182 C499,235 297,235 297,184" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arwGlm)" />
<text x="398" y="252" text-anchor="middle" font-size="12" fill="#1b1b1b">link: g(mu) = eta</text>

<text x="400" y="292" text-anchor="middle" font-size="13" fill="`#1b1b1b`">Examples: Poisson + log (counts), Binomial + logit (binary), Gamma + log (positive skewed)</text>

<text x="400" y="314" text-anchor="middle" font-size="12" fill="`#1b1b1b`">The distribution supplies the mean-variance relationship; the link supplies the scale on which effects are additive.</text>

</svg>

### The Exponential Dispersion Family

#### General Form

A distribution belongs to the exponential dispersion family if its density or mass function can be written as:

$$f(y;\theta,\phi)=\exp\left\{\frac{y\,\theta-b(\theta)}{a(\phi)}+c(y,\phi)\right\}$$

where $\theta$ is the **canonical (natural) parameter**, $\phi$ is the **dispersion parameter**, and $a$, $b$, $c$ are known functions. Usually $a(\phi)=\phi/w$ where $w$ is a known prior weight. Two identities follow from the properties of the score function:

$$E[Y]=\mu=b'(\theta),\qquad \operatorname{Var}(Y)=a(\phi)\,b''(\theta)=\phi\,V(\mu)$$

The **variance function** $V(\mu)$ expresses how the variance depends on the mean. This relationship is what distinguishes the families.

#### Derivation for the Poisson Distribution

For $Y\sim\mathrm{Poisson}(\mu)$:

$$f(y;\mu)=\frac{e^{-\mu}\mu^y}{y!}=\exp\{y\ln\mu-\mu-\ln y!\}$$

Matching terms gives $\theta=\ln\mu$, $b(\theta)=e^{\theta}$, $\phi=1$, and $c(y)=-\ln y!$. Therefore $b'(\theta)=e^\theta=\mu$ and $b''(\theta)=e^\theta=\mu$, so $V(\mu)=\mu$.

#### Common Families

| Family | Response | Variance function $V(\mu)$ | Dispersion $\phi$ | Canonical link | Link often used |
| --- | --- | --- | --- | --- | --- |
| Normal | Real line | $1$ | $\sigma^2$ | Identity | Identity |
| Binomial ($y/n$ proportion, $n$ trials) | $0,1/n,\dots,1$ | $\mu(1-\mu)$ (prior weight $n$) | $1$ | Logit | Logit, probit, cloglog |
| Poisson | $0,1,2,\dots$ | $\mu$ | $1$ | Log | Log |
| Gamma | $>0$ | $\mu^2$ | $1/\nu$ (shape $\nu$) | Inverse ($-1/\mu$) | Log |
| Inverse Gaussian | $>0$ | $\mu^3$ | $\phi$ | $1/\mu^2$ | Log |
| Negative binomial (fixed $\alpha$) | Counts | $\mu+\alpha\mu^2$ | $1$ | $\ln\frac{\mu}{\mu+1/\alpha}$ | Log |
| Tweedie ($1<p<2$) | $\ge0$, with exact zeros | $\mu^{p}$ | $\phi$ | Power | Log |

The negative binomial belongs to the exponential family only when its shape (dispersion) parameter is treated as known. Software typically estimates it by an additional step, so the overall model is not strictly a one-parameter GLM.

#### Canonical Links

The **canonical link** is the link for which $g(\mu)=\theta$, so $\eta=\theta$. It yields simpler estimating equations, guarantees that the observed and expected information matrices coincide, and ensures that sufficient statistics exist in the form $\mathbf{X}^T\mathbf{y}$. Canonical links are mathematically convenient but not mandatory; scientific plausibility should drive the choice.

### Link Functions

| Link | $g(\mu)$ | Inverse $g^{-1}(\eta)$ | Valid range of $\mu$ | Typical use |
| --- | --- | --- | --- | --- |
| Identity | $\mu$ | $\eta$ | Real line | Normal data; additive effects |
| Log | $\ln\mu$ | $e^\eta$ | $\mu>0$ | Counts, positive continuous data; multiplicative effects |
| Logit | $\ln\frac{\mu}{1-\mu}$ | $\frac{1}{1+e^{-\eta}}$ | $0<\mu<1$ | Binary and binomial data |
| Probit | $\Phi^{-1}(\mu)$ | $\Phi(\eta)$ | $0<\mu<1$ | Dose-response (tolerance distribution) |
| Complementary log-log | $\ln(-\ln(1-\mu))$ | $1-\exp(-e^{\eta})$ | $0<\mu<1$ | Presence-absence from Poisson counts; grouped survival |
| Inverse | $1/\mu$ | $1/\eta$ | $\mu>0$ | Gamma data (canonical, rarely used) |
| Square root | $\sqrt{\mu}$ | $\eta^2$ | $\mu\ge0$ | Occasionally for counts |

Practical notes:

- **Logit versus probit.** Both produce S-shaped curves that are nearly indistinguishable over the middle range. Logit coefficients are roughly 1.6 to 1.8 times probit coefficients. The logit link provides odds ratios, which is why it dominates in practice.
- **Complementary log-log** is asymmetric. If the number of organisms in a quadrat is Poisson with mean $\lambda$, the probability of *at least one* is $1-e^{-\lambda}$, and with $\ln\lambda=\eta$ this gives the cloglog link exactly. An offset of $\ln(\text{area})$ then adjusts for quadrat size.
- **Identity link** with a non-normal family can yield impossible fitted values (negative rates, probabilities above 1) and may fail to converge.

### Estimation

#### Maximum Likelihood

For independent observations, the log-likelihood is:

$$\ell(\boldsymbol\beta)=\sum_{i=1}^n\left[\frac{y_i\theta_i-b(\theta_i)}{a_i(\phi)}+c(y_i,\phi)\right]$$

The score equations (derivatives of $\ell$ set to zero) have the compact form:

$$\sum_{i=1}^n\frac{(y_i-\mu_i)\,x_{ij}}{\phi\,V(\mu_i)\,g'(\mu_i)}=0,\qquad j=0,\dots,p$$

(prior weights omitted for clarity). For a canonical link, $V(\mu)\,g'(\mu)=1$, so the equations reduce to $\mathbf{X}^T(\mathbf{y}-\boldsymbol\mu)=\mathbf{0}$. Consequently, residuals are orthogonal to every predictor, and in a model with an intercept the fitted values sum to the same total as the observations. For example, a Poisson log-link model reproduces the observed total count exactly.

#### Iteratively Reweighted Least Squares

The score equations are nonlinear in $\boldsymbol\beta$ and are solved by Fisher scoring, which can be written as a sequence of weighted least-squares fits. At each iteration compute the **working response** and **working weights**:

$$z_i=\eta_i+(y_i-\mu_i)\,g'(\mu_i),\qquad w_i=\frac{1}{V(\mu_i)\,g'(\mu_i)^2}$$

and update:

$$\boldsymbol\beta^{(t+1)}=\left(\mathbf{X}^T\mathbf{W}\mathbf{X}\right)^{-1}\mathbf{X}^T\mathbf{W}\mathbf{z}$$

where $\mathbf{W}=\operatorname{diag}(w_i)$, with $\eta_i$, $\mu_i$, and the weights evaluated at the current estimate. Iteration continues until the change in the coefficients or the deviance is below a tolerance. For the Poisson model with log link, $g'(\mu)=1/\mu$ and $V(\mu)=\mu$, so $w_i=\mu_i$ and $z_i=\eta_i+(y_i-\mu_i)/\mu_i$.

At convergence, the asymptotic covariance matrix of the estimator is:

$$\widehat{\operatorname{Var}}(\hat{\boldsymbol\beta})=\hat\phi\,\left(\mathbf{X}^T\hat{\mathbf{W}}\mathbf{X}\right)^{-1}$$

These results are large-sample approximations. With small samples, rare events, or extreme fitted values, they can be inaccurate.

**Convergence problems** arise from complete separation (see the discussion under binary data), highly collinear predictors, poor starting values, a mismatched link (such as the identity link on counts), or extreme predictor scales. Remedies include centering and scaling predictors, a different link, penalized estimation, or a simpler model.

#### Dispersion Estimation

When $\phi$ is unknown, the usual estimator is the Pearson-based one:

$$\hat\phi=\frac{1}{n-p'}\sum_{i=1}^n\frac{w_i\,(y_i-\hat\mu_i)^2}{V(\hat\mu_i)}$$

where $p'$ is the number of estimated regression parameters. For the normal family, $\hat\phi$ corresponds to the usual residual variance estimate. For binomial and Poisson models, $\phi=1$ is assumed unless overdispersion is modeled.

#### From-Scratch IRLS for Poisson Regression

```python
import numpy as np
import statsmodels.api as sm

# Counts per replicate: 5 control and 5 treated units
y = np.array([4, 6, 5, 7, 3, 10, 12, 9, 11, 8], dtype=float)
group = np.r_[np.zeros(5), np.ones(5)]                    # 0 = control, 1 = treated
X = np.column_stack([np.ones_like(group), group])

def irls_poisson(X, y, offset=None, tol=1e-10, max_iter=50):
    n, p = X.shape
    offset = np.zeros(n) if offset is None else offset
    beta = np.zeros(p)
    eta = np.log(y + 0.5)                                 # safe starting values
    for _ in range(max_iter):
        mu = np.exp(eta)
        W = mu                                            # w = 1 / (V(mu) g'(mu)^2) = mu
        z = (eta - offset) + (y - mu) / mu                # working response
        XtW = X.T * W
        beta_new = np.linalg.solve(XtW @ X, XtW @ z)
        eta = X @ beta_new + offset
        done = np.max(np.abs(beta_new - beta)) < tol
        beta = beta_new
        if done:
            break
    mu = np.exp(eta)
    cov = np.linalg.inv((X.T * mu) @ X)
    return beta, np.sqrt(np.diag(cov)), mu

beta, se, mu = irls_poisson(X, y)
print("IRLS coefficients:", np.round(beta, 4))
print("IRLS standard errors:", np.round(se, 4))

# Library fit for comparison
res = sm.GLM(y, X, family=sm.families.Poisson()).fit()
print("statsmodels coefficients:", np.round(res.params, 4))
print("rate ratio = %.3f, 95%% CI (%.3f, %.3f)" %
      (np.exp(res.params[1]), *np.exp(res.conf_int()[1])))
print("Wald z = %.2f, p = %.4f" % (res.tvalues[1], res.pvalues[1]))
print("null deviance = %.2f (df %d); residual deviance = %.2f (df %d)" %
      (res.null_deviance, res.df_model + res.df_resid, res.deviance, res.df_resid))
print("Pearson chi2 / df = %.3f" % (res.pearson_chi2 / res.df_resid))
```

**Output**



```
IRLS coefficients: [1.6094 0.6931]
IRLS standard errors: [0.2    0.2449]
statsmodels coefficients: [1.6094 0.6931]
rate ratio = 2.000, 95% CI (1.237, 3.232)
Wald z = 2.83, p = 0.0047
null deviance = 11.55 (df 9); residual deviance = 3.05 (df 8)
Pearson chi2 / df = 0.375
```

This example can be verified by hand. With one binary predictor, the maximum likelihood fitted means equal the group sample means (5 and 10). Hence $\hat\beta_0=\ln5=1.6094$ and $\hat\beta_1=\ln(10/5)=0.6931$, a rate ratio of 2. The standard errors are $\sqrt{1/25}=0.200$ and $\sqrt{1/25+1/50}=0.2449$ because the group count totals are 25 and 50. The deviance of 3.05 on 8 degrees of freedom and Pearson ratio of 0.375 indicate no sign of overdispersion in this small data set. Library defaults and printed decimals may differ slightly between versions.

### Inference and Model Assessment

#### Deviance

The **deviance** compares the fitted model to the **saturated model** (one parameter per observation, a perfect fit):

$$D=2\left[\ell(\text{saturated})-\ell(\hat{\boldsymbol\mu})\right]\phi$$

(scaled deviance is $D/\phi$). Family-specific forms:

| Family | Deviance |
| --- | --- |
| Normal | $\sum(y_i-\hat\mu_i)^2$ (the residual sum of squares) |
| Poisson | $2\sum\left[y_i\ln\frac{y_i}{\hat\mu_i}-(y_i-\hat\mu_i)\right]$ |
| Binomial (counts $y_i$ of $n_i$) | $2\sum\left[y_i\ln\frac{y_i}{\hat\mu_i}+(n_i-y_i)\ln\frac{n_i-y_i}{n_i-\hat\mu_i}\right]$ |
| Gamma | $2\sum\left[-\ln\frac{y_i}{\hat\mu_i}+\frac{y_i-\hat\mu_i}{\hat\mu_i}\right]$ |

The **null deviance** is the deviance of the intercept-only model. For ungrouped binary (Bernoulli) data, the residual deviance does not follow a chi-square distribution and cannot be used as a goodness-of-fit test, because the asymptotic approximation requires increasing information per observation.

#### Tests for Coefficients and Nested Models

| Test | Statistic | Notes |
| --- | --- | --- |
| Wald | $z=\hat\beta_j/\widehat{SE}(\hat\beta_j)$ | Fast; unreliable for large effects, small samples, or near separation (the Hauck–Donner effect) |
| Likelihood ratio (LRT) | $D_0-D_1\sim\chi^2_q$ when $\phi$ is known | Generally preferred; compares nested models differing by $q$ parameters |
| Score | Based on the gradient at the null model | Useful when fitting the larger model is costly |
| F-test | $F=\dfrac{(D_0-D_1)/q}{\hat\phi}\approx F_{q,\,n-p'}$ | Used when $\phi$ is estimated (gamma, quasi-families) |

In the Poisson example above, the likelihood-ratio statistic is $11.55-3.05=8.49$ on 1 degree of freedom ($p\approx0.0036$), in agreement with the Wald test ($p\approx0.0047$) but not identical to it.

#### Confidence Intervals

Wald intervals are $\hat\beta\pm z^*\,SE$. **Profile likelihood** intervals are usually more accurate in small samples and for skewed likelihoods. Intervals on a response scale should be constructed on the link scale and then back-transformed:

$$g^{-1}\!\left(\hat\eta\ \pm\ z^*\,SE(\hat\eta)\right)$$

For example, a 95% interval for a probability from a logistic model is computed on the log-odds scale and then passed through the inverse logit. This keeps the interval inside $(0,1)$.

#### Information Criteria and Selection

$$AIC=-2\ell(\hat{\boldsymbol\beta})+2k,\qquad BIC=-2\ell(\hat{\boldsymbol\beta})+k\ln n$$

where $k$ is the number of estimated parameters. Models can be compared by AIC only if they are fitted to the same data and the same response, and quasi-likelihood models have no true likelihood (a quasi-AIC variant exists). Penalized GLMs (lasso, ridge, elastic net) are used when predictors are numerous, as in genomics.

### Interpreting Coefficients

| Link | Effect of a one-unit increase in $x_j$ | Name of the exponentiated coefficient |
| --- | --- | --- |
| Identity | Mean changes by $\beta_j$ units | (additive difference) |
| Log | Mean is multiplied by $e^{\beta_j}$ | Rate ratio or mean ratio |
| Logit | Odds are multiplied by $e^{\beta_j}$ | Odds ratio |
| Probit | The latent z-score changes by $\beta_j$ | (none) |
| Cloglog | Hazard (rate of events) multiplied by $e^{\beta_j}$ under proportional hazards in grouped time-to-event data | Hazard ratio |

Important consequences:

- On the log-odds scale, the effect is linear. On the probability scale it depends on the baseline. For the logit link, $\dfrac{\partial p}{\partial x_j}=\beta_j\,p(1-p)$, which is largest, $\beta_j/4$, at $p=0.5$.
- **Odds ratios are not risk ratios.** They approximate risk ratios only when the outcome is rare.
- Interactions are multiplicative on the link scale. An interaction in a logit or log model can disappear or change sign on the response scale, and vice versa.
- Reporting **predicted values** (marginal means or standardized predictions) at meaningful covariate values with confidence intervals is often more transparent than reporting coefficients alone.

### Binary and Binomial Data

#### Logistic Regression

For a binary outcome with success probability $p_i$:

$$\ln\frac{p_i}{1-p_i}=\beta_0+\beta_1x_{i1}+\dots+\beta_px_{ip},\qquad p_i=\frac{1}{1+e^{-\eta_i}}$$

The family is Bernoulli (or binomial with $n_i=1$), $V(\mu)=\mu(1-\mu)$, and $\phi=1$. For grouped data with $y_i$ successes in $n_i$ trials, the same model applies with prior weight $n_i$ (in R, `cbind(successes, failures)` as the response).

**Example**

A bacterial infection study compares 40 control animals (24 infected) and 40 treated animals (12 infected).

```python
import numpy as np
import statsmodels.api as sm

y = np.r_[np.ones(24), np.zeros(16), np.ones(12), np.zeros(28)]   # 1 = infected
treated = np.r_[np.zeros(40), np.ones(40)]
X = sm.add_constant(treated)

fit = sm.GLM(y, X, family=sm.families.Binomial()).fit()
b, se = fit.params, fit.bse
lo, hi = np.exp(fit.conf_int()[1])

print("intercept = %.4f (SE %.4f)" % (b[0], se[0]))
print("treated   = %.4f (SE %.4f)" % (b[1], se[1]))
print("odds ratio = %.3f, 95%% CI (%.3f, %.3f)" % (np.exp(b[1]), lo, hi))
print("Wald p = %.4f" % fit.pvalues[1])
p_ctrl = 1 / (1 + np.exp(-b[0]))
p_trt = 1 / (1 + np.exp(-(b[0] + b[1])))
print("fitted risk: control %.3f, treated %.3f" % (p_ctrl, p_trt))
print("risk ratio = %.2f, risk difference = %.2f" % (p_trt / p_ctrl, p_trt - p_ctrl))
```

**Output**



```
intercept = 0.4055 (SE 0.3227)
treated   = -1.2528 (SE 0.4725)
odds ratio = 0.286, 95% CI (0.113, 0.721)
Wald p = 0.0080
fitted risk: control 0.600, treated 0.300
risk ratio = 0.50, risk difference = -0.30
```

With a single binary predictor the model reproduces the observed risks exactly (0.60 and 0.30). The odds ratio, $\dfrac{12/28}{24/16}=2/7=0.286$, is considerably further from 1 than the risk ratio of 0.50, illustrating that odds ratios exaggerate risk ratios when the outcome is common. Printed decimals may differ trivially across software versions.

#### Dose-Response Analysis

Toxicology and pharmacology use binomial models for the proportion responding at dose $x$. A probit model $\Phi^{-1}(p)=\beta_0+\beta_1\log_{10}x$ assumes tolerances are log-normally distributed across individuals. The **median effective dose** (LD50, EC50) is the dose with $p=0.5$, where $\eta=0$:

$$\log_{10}\text{LD}_{50}=-\frac{\beta_0}{\beta_1}$$

For example, $\hat\beta_0=-4$ and $\hat\beta_1=0.8$ (per unit of log dose) give a log-dose of $5$. Its standard error follows from the delta method:

$$\operatorname{Var}\!\left(-\frac{\hat\beta_0}{\hat\beta_1}\right)\approx\frac{1}{\hat\beta_1^2}\left[\operatorname{Var}(\hat\beta_0)+\left(\frac{\hat\beta_0}{\hat\beta_1}\right)^2\operatorname{Var}(\hat\beta_1)-2\,\frac{\hat\beta_0}{\hat\beta_1}\operatorname{Cov}(\hat\beta_0,\hat\beta_1)\right]$$

**Fieller's method** gives better intervals when $\hat\beta_1$ is imprecise.

```r
# R: probit dose-response, grouped binomial data
fit  <- glm(cbind(dead, alive) ~ log10(dose), family = binomial(link = "probit"), data = bioassay)
beta <- coef(fit)
ld50_log10 <- -beta[1] / beta[2]        # log10 dose at p = 0.5
10^ld50_log10                           # LD50 in dose units
```

No output is shown because it depends on the data supplied. The function `MASS::dose.p()` computes LD$p$ values with delta-method standard errors.

#### Complete and Quasi-Complete Separation

If a predictor (or combination) perfectly classifies the outcome, the maximum likelihood estimate does not exist: coefficients diverge toward $\pm\infty$ with enormous standard errors, and software may warn that fitted probabilities are 0 or 1. It occurs most with small samples, rare events, or many predictors. Remedies are **Firth's penalized likelihood** (bias-reduced, finite estimates), weakly informative Bayesian priors, exact logistic regression, collapsing sparse categories, or removing the offending predictor if justified by the science.

#### Overdispersion in Binomial Data

Variance larger than $n_i\hat p_i(1-\hat p_i)$ commonly arises from clustering (litter, plate, or pot effects) or unmeasured covariates. It is detectable only with grouped data (not Bernoulli data). Treat it with quasi-binomial inference, beta-binomial models, or a GLMM with a random effect for the cluster.

#### Assessing Logistic Models

- **Discrimination:** area under the ROC curve (AUC) measures how well the model ranks positives above negatives.
- **Calibration:** agreement between predicted and observed risk, assessed with calibration plots or smoothed curves. A well-discriminating model can be poorly calibrated.
- **Hosmer–Lemeshow test:** a common goodness-of-fit check, but it depends on the number of groups and has low power, so it should not be the only evidence.
- **Overfitting:** a rough heuristic is that at least about 10 events (the less frequent outcome) per estimated predictor are needed, but this guideline is debated and varies with context. Validate with cross-validation or bootstrapping.

### Count Data

#### Poisson Regression

For counts with mean $\mu_i$:

$$\ln\mu_i=\beta_0+\beta_1x_{i1}+\dots+\beta_px_{ip}$$

The Poisson distribution assumes $\operatorname{Var}(Y)=\mu$, which implicitly assumes events occur independently at a constant rate. Exponentiated coefficients are **rate ratios** (or mean ratios).

#### Offsets and Exposure

When counts are collected over different exposures (area sampled, time observed, library size, number of individuals at risk), the model should describe a *rate*. An **offset** is a term with a fixed coefficient of 1 added to the linear predictor:

$$\ln E[Y_i]=\ln t_i+\beta_0+\beta_1x_{i1}\qquad\Longleftrightarrow\qquad \ln\frac{E[Y_i]}{t_i}=\beta_0+\beta_1x_{i1}$$

Using $\ln t_i$ as an offset is not the same as using the rate $y_i/t_i$ as the response. The offset approach retains the count distribution and the information about precision carried by $t_i$. In R, use `offset(log(t))` in the formula or the `offset` argument.

#### Detecting Overdispersion

Biological counts are often **overdispersed** ($\operatorname{Var}(Y)>\mu$), caused by heterogeneity among units, aggregation (clumped distributions), unmodeled covariates, excess zeros, or positive correlation within clusters. Consequences: standard errors are too small, confidence intervals too narrow, and p-values too optimistic. Indicators:

- Pearson $\chi^2/\text{df}$ or residual deviance/df well above 1. A common rule of thumb flags values above roughly 1.5 to 2, but this is a heuristic and not a formal test.
- Formal tests: Cameron–Trivedi regression-based test, or simulation-based dispersion tests (for example the DHARMa package).
- Residual plots showing variance increasing faster than the mean.

Underdispersion ($\operatorname{Var}<\mu$) occurs less often (for example when events are regularly spaced) and makes inference conservative.

#### Remedies for Overdispersion

| Approach | Variance model | Characteristics |
| --- | --- | --- |
| Quasi-Poisson | $\operatorname{Var}(Y)=\phi\mu$ | Same point estimates as Poisson; standard errors multiplied by $\sqrt{\hat\phi}$; no true likelihood, so no AIC |
| Negative binomial (NB2) | $\operatorname{Var}(Y)=\mu+\alpha\mu^2$ | True likelihood, so AIC and LRT apply; variance grows faster than the mean |
| Poisson with random effect (GLMM) | Observation-level or cluster-level random effect | Handles clustering explicitly |
| Robust (sandwich) standard errors | Model-free variance estimate | Corrects standard errors but not the mean model |
| Zero-inflated or hurdle models | Mixture with an excess-zero component | For more zeros than the count distribution predicts |

The negative binomial arises as a gamma-Poisson mixture: if $Y\mid\lambda\sim\mathrm{Poisson}(\lambda)$ and $\lambda$ is gamma-distributed with mean $\mu$, then $Y$ is negative binomial with $\operatorname{Var}(Y)=\mu+\alpha\mu^2$.

**Zero inflation.** A zero-inflated model assumes a proportion $\pi$ of structural zeros (for example, a habitat where the species cannot occur) plus a count process:

$$P(Y=0)=\pi+(1-\pi)f(0),\qquad P(Y=y)=(1-\pi)f(y),\ y>0$$

A **hurdle** model instead treats all zeros as a single binary process and models positive counts with a zero-truncated distribution. Choosing between them should be motivated by biology; the data alone often cannot distinguish them. Excess zeros do not by themselves prove zero inflation, because overdispersed distributions such as the negative binomial also generate many zeros.

```python
import numpy as np
import statsmodels.api as sm

y = np.array([4, 6, 5, 7, 3, 10, 12, 9, 11, 8], dtype=float)
group = np.r_[np.zeros(5), np.ones(5)]
X = sm.add_constant(group)

# Quasi-Poisson: Poisson mean model, standard errors scaled by the Pearson dispersion
qp = sm.GLM(y, X, family=sm.families.Poisson()).fit(scale="X2")
print("quasi-Poisson SEs:", np.round(qp.bse, 4))

# Negative binomial with a fixed alpha (alpha would normally be estimated)
nb = sm.GLM(y, X, family=sm.families.NegativeBinomial(alpha=0.1)).fit()
print("NB (alpha = 0.1) coefficients:", np.round(nb.params, 3))
```

**Output**



```
quasi-Poisson SEs: [0.1225 0.15  ]
NB (alpha = 0.1) coefficients: [1.609 0.693]
```

The quasi-Poisson standard errors equal the Poisson ones times $\sqrt{0.375}=0.612$. Here the dispersion estimate is below 1, so the scaled errors are *smaller*; with only 10 observations the dispersion estimate itself is imprecise, so the example serves to show the mechanics and not to recommend this correction. Because the model has one binary predictor, the point estimates equal the group log-means for any fixed $\alpha$, and the negative binomial coefficients match the Poisson ones. To estimate $\alpha$ in practice, use `statsmodels.discrete.discrete_model.NegativeBinomial` (or `smf.negativebinomial`) in Python, or `MASS::glm.nb` or `glmmTMB` in R.

#### Count Models in Genomics

RNA-sequencing analysis fits a negative binomial GLM to every gene. For gene $i$ and sample $j$ with raw count $K_{ij}$:

$$K_{ij}\sim\mathrm{NB}(\mu_{ij},\alpha_i),\qquad \mu_{ij}=s_j\,q_{ij},\qquad \ln q_{ij}=\mathbf{x}_j^T\boldsymbol\beta_i$$

where $s_j$ is a size factor (library-size normalization), entered as an offset $\ln s_j$, and $\alpha_i$ is a gene-specific dispersion. Widely used packages (DESeq2, edgeR) share information across genes to stabilize the dispersion estimates. The coefficients on the log scale are log fold changes.

### Positive Continuous Data

#### Gamma Regression

The gamma family has $V(\mu)=\mu^2$, so the standard deviation is proportional to the mean and the **coefficient of variation is constant**: $CV=\sqrt{\phi}=1/\sqrt{\nu}$. It suits right-skewed positive data such as concentrations, reaction times, or body sizes. With the log link, $e^{\beta_j}$ is a multiplicative effect on the mean. The inverse-Gaussian family ($V=\mu^3$) is used for heavier-tailed data and first-passage times. The dispersion $\phi$ must be estimated, typically with the Pearson or a deviance-based estimator.

#### GLM Versus Log-Transformed Linear Model

| Feature | Linear model on $\ln y$ | Gamma GLM with log link |
| --- | --- | --- |
| Models | $E[\ln Y]$ (log of geometric mean, for log-normal data) | $\ln E[Y]$ (log of arithmetic mean) |
| Back-transformed prediction | Estimates the median or geometric mean; a retransformation correction is needed for the arithmetic mean | Estimates the arithmetic mean directly |
| Variance | Constant on log scale | $\operatorname{Var}(Y)=\phi\mu^2$ |
| Zero values | Problematic | Also not permitted (need $y>0$) |

The two approaches often give similar conclusions but answer slightly different questions, so the choice should follow the quantity of scientific interest.

#### Tweedie and Zero-Heavy Continuous Data

The **Tweedie** family with power $1<p<2$ (a compound Poisson-gamma) has $V(\mu)=\mu^p$ and a point mass at zero with a continuous positive part. It is used for biomass, rainfall, or catch weights where many observations are exactly zero. The power $p$ is usually estimated by profile likelihood.

### Proportions, Ordinal, and Categorical Responses

| Response | Suggested approach | Note |
| --- | --- | --- |
| Successes out of $n$ trials | Binomial GLM with logit, probit, or cloglog link | Use trial counts as weights; check overdispersion |
| Continuous proportions in $(0,1)$ (percent cover, fractions) | Beta regression, or a binomial GLM if counts underlie the proportions | Beta regression is closely related to GLMs but its estimated precision parameter puts it outside the standard one-parameter family framework |
| Proportions with exact 0s and 1s | Zero-one-inflated beta, or return to the underlying counts | Do not apply a logit to the raw proportion |
| Nominal categories (more than 2) | Multinomial logistic regression | Extends the logit to a set of categories |
| Ordered categories | Ordinal (proportional odds) regression | Assumes the same predictor effect across cut-points; check this assumption |
| Risk ratios for binary outcomes | Log-binomial model, or Poisson regression with robust variance (Zou, 2004) | Log-binomial can fail to converge near $p=1$ |
| Time to event | Piecewise exponential (Poisson) model with offset; Cox regression is not a GLM | Poisson regression on event counts with person-time offset |

### Predictors and Model Specification

- **Categorical predictors** are coded by indicator (dummy) variables. With treatment contrasts, each coefficient compares a level to the reference. Reporting estimated marginal means and pairwise contrasts, with multiplicity adjustment, answers the usual scientific questions.
- **Interactions** allow the effect of one predictor to depend on another. They are multiplicative on the link scale.
- **Nonlinear relationships** can be captured with polynomial terms, splines, or a generalized additive model (GAM) that replaces $\beta x$ with a smooth function $f(x)$ while keeping the link and family.
- **Centering and scaling** continuous predictors improves numerical stability and makes the intercept interpretable.
- **Multicollinearity** inflates the variances of coefficients. Variance inflation factors computed from the weighted design matrix can flag it.
- **Continuous predictors should not be dichotomized** without strong justification, because this discards information.

### Diagnostics

| Diagnostic | Purpose | Notes |
| --- | --- | --- |
| Pearson residuals $\dfrac{y_i-\hat\mu_i}{\sqrt{V(\hat\mu_i)}}$ | Detect misfit and nonconstant variance | Skewed for counts and binary data |
| Deviance residuals | Approximately normal for many families | Often preferred for plotting |
| Randomized quantile residuals (Dunn and Smyth) | Exactly normal if the model is correct, even for discrete data | Recommended for counts and binomial data |
| Simulation-based residuals (for example DHARMa) | Model-agnostic checks for dispersion, zero inflation, outliers, and uniformity | Applicable to GLMMs as well |
| Binned residual plots | Make binary-response residuals interpretable | Group by fitted value and average |
| Leverage and Cook's distance | Identify influential observations | Computed from the weighted hat matrix |
| Partial residual or component-plus-residual plots | Check linearity of a predictor on the link scale | Suggest splines or transformations |
| Residuals versus time, space, or group | Detect autocorrelation and clustering | Independence is an assumption |
| Calibration and discrimination (binary) | Assess predictive performance | Use independent or cross-validated data |

Linearity on the **link scale** is the key structural assumption. Plotting raw $y$ against $x$ for binary data (or smoothed logit-scale summaries) helps assess it.

### Dependence and Extensions

| Extension | Purpose | Typical biological use |
| --- | --- | --- |
| GLMM (generalized linear mixed model) | Adds random effects for clusters, subjects, or sites; coefficients have a cluster-specific interpretation | Repeated measures per animal, plants within pots, sites within regions, litters |
| GEE (generalized estimating equations) | Population-averaged effects with robust standard errors under a working correlation structure | Longitudinal or clustered data when marginal effects are of interest |
| GAM | Smooth nonlinear predictor effects | Environmental gradients, time trends |
| Zero-inflated and hurdle models | Excess zeros | Species counts with absences |
| Penalized GLM (lasso, ridge, elastic net) | Many predictors, regularization | Genomic prediction, high-dimensional screening |
| Bayesian GLM | Priors, full posterior uncertainty, stable estimates under sparse data | Small samples, hierarchical structures |
| Vector GLM | Multivariate or multi-category responses | Multinomial and ordinal outcomes |

Independence is a core assumption of the basic GLM. Fitting a GLM to measurements that are clustered, repeated on the same unit, or spatially or temporally correlated (**pseudoreplication**) understates uncertainty. Include the experimental unit as a random effect or analyze it with cluster-robust methods.

### Choosing a Model

```mermaid
flowchart TD
    A["What is the response variable?"] --> B{"Type of response"}
    B -- "Binary 0/1" --> C["Binomial family, logit link"]
    B -- "Successes out of n trials" --> D["Binomial family with trial counts, check overdispersion"]
    B -- "Counts" --> E{"Variance roughly equal to mean?"}
    E -- "Yes" --> F["Poisson, log link, offset for exposure"]
    E -- "No, variance larger" --> G["Negative binomial or quasi-Poisson, or add random effects"]
    G --> H{"Excess zeros beyond the model?"}
    H -- "Yes" --> I["Zero-inflated or hurdle model"]
    B -- "Positive continuous, skewed" --> J["Gamma family, log link"]
    B -- "Continuous with exact zeros" --> K["Tweedie family"]
    B -- "Continuous proportion in 0 to 1" --> L["Beta regression"]
    B -- "Unbounded, symmetric" --> M["Normal family, identity link"]
    B -- "Ordered or multi-category" --> N["Ordinal or multinomial model"]
    A --> O{"Observations clustered or repeated?"}
    O -- "Yes" --> P["GLMM or GEE; model the experimental unit"]
    O -- "No" --> Q["Standard GLM"]
```

### Practical Workflow

1. **Define the response** and its scale: binary, count, proportion, or positive continuous. Identify the experimental unit and any exposure or effort variable (offset).
2. **Choose the family and link** from the nature of the data and the question, not only from the distribution of the observed response.
3. **Explore** the data: plot the response against predictors, check for sparse categories and outliers.
4. **Fit** the model and confirm convergence.
5. **Check assumptions:** dispersion, residual patterns (use randomized quantile or simulation-based residuals for discrete data), influential points, linearity on the link scale, independence.
6. **Refine:** address overdispersion, add or transform terms, add random effects for clustering.
7. **Test hypotheses** with likelihood-ratio or F-tests; report effect sizes with confidence intervals.
8. **Present results** on an interpretable scale: rate ratios, odds ratios, or predicted means and probabilities with intervals.
9. **Validate** predictive models by cross-validation or an independent data set.

### Software

| Task | R | Python |
| --- | --- | --- |
| Basic GLM | `glm()` | `statsmodels` (`sm.GLM`, `smf.glm`) |
| Negative binomial | `MASS::glm.nb`, `glmmTMB` | `statsmodels` `NegativeBinomial` |
| Mixed models | `lme4::glmer`, `glmmTMB` | `statsmodels` (limited), `bambi`/`PyMC` (Bayesian) |
| GAMs | `mgcv::gam` | `pygam` |
| Penalized GLMs | `glmnet` | `scikit-learn` (`LogisticRegression`, `PoissonRegressor`, `GammaRegressor`) |
| Diagnostics | `DHARMa`, `car`, `performance` | `statsmodels` influence tools |
| Firth logistic regression | `logistf`, `brglm2` | Third-party packages |

A caution for Python users: `scikit-learn`'s `LogisticRegression` and GLM regressors apply regularization by default, so their coefficients differ from unpenalized maximum likelihood estimates unless the penalty is disabled.

### Biological Applications

| Field | Question | Typical GLM |
| --- | --- | --- |
| Epidemiology | Risk factors for disease | Logistic regression; Poisson with person-time offset |
| Genetics | Association of a variant with case status | Logistic regression with additive allele coding (0, 1, 2 copies) and covariates for ancestry |
| Genomics | Differential expression | Negative binomial GLM per gene with library-size offset |
| Ecology | Species abundance or presence along gradients | Poisson or negative binomial; binomial with logit or cloglog |
| Toxicology | Dose-response and LD50 | Binomial with probit or logit on log dose |
| Plant science | Germination or survival proportions | Binomial with a random effect for tray or pot |
| Parasitology | Parasite load per host | Negative binomial (aggregated distributions) |
| Physiology | Concentrations, reaction times | Gamma with log link |
| Microbiology | Colony counts across dilutions | Poisson or negative binomial with dilution offset |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using a normal linear model on counts or binary data | Impossible predictions; invalid variance assumptions | Choose an appropriate family and link |
| Ignoring overdispersion | Standard errors too small; false positives | Quasi-, negative binomial, or random-effect models |
| Treating technical replicates or clustered units as independent | Pseudoreplication | Model the experimental unit with random effects or robust errors |
| Interpreting odds ratios as risk ratios | Overstated effects for common outcomes | Report risks, risk ratios, or marginal effects |
| Adding 1 to counts and log-transforming | Arbitrary constant, distorted inference | Fit a count GLM with a log link |
| Using the deviance as a goodness-of-fit test for binary data | Invalid chi-square approximation | Use calibration measures or grouped data |
| Reading Wald p-values under separation or huge coefficients | Misleading (Hauck–Donner effect) | Likelihood-ratio tests, penalized estimation |
| Omitting an offset for unequal exposure | Biased effect estimates | Include $\ln(\text{exposure})$ as an offset |
| Back-transforming intervals incorrectly | Out-of-range or biased intervals | Build intervals on the link scale first |
| Extrapolating beyond the observed predictor range | Unreliable predictions | Restrict inference to the data range |
| Choosing the family from a histogram of the raw response | Wrong distributional assumption (the assumption concerns the conditional distribution) | Judge fit from residuals of the fitted model |
| Selecting zero-inflation models by default whenever zeros are numerous | Unnecessary complexity | Compare with negative binomial; check simulated zero counts |

### Review Questions

1. List the three components of a GLM, and identify them for a model that predicts the number of parasites per host from host body size.
2. Show that the Poisson distribution is in the exponential dispersion family, and identify $\theta$, $b(\theta)$, and $V(\mu)$.
3. Why does a canonical link make the score equations $\mathbf{X}^T(\mathbf{y}-\boldsymbol\mu)=\mathbf{0}$? What does this imply about the sum of fitted values in a Poisson model with an intercept?
4. Write the working response and working weight in IRLS for a Poisson model with log link.
5. A logistic regression gives a coefficient of $0.693$ for a treatment indicator. Interpret it as an odds ratio, and explain why the corresponding change in probability depends on the baseline probability.
6. A Poisson model has residual deviance 240 on 80 degrees of freedom. What does this suggest, and what are three ways of addressing it?
7. Distinguish an offset from using a rate as the response variable, and give a biological example where an offset is needed.
8. Compare a Gamma GLM with a log link to a linear model fitted to $\ln y$. What does each estimate?
9. Why can the residual deviance not be used to test goodness of fit for ungrouped binary data?
10. A researcher records 12 cell counts from each of 5 culture dishes and fits a Poisson GLM treating all 60 counts as independent. What is wrong, and how should it be analyzed?
11. For a probit dose-response model with $\hat\beta_0=-3$ and $\hat\beta_1=1.5$ per unit of log dose, compute the log-dose at which the response probability is 0.5.

**Conclusion**

Generalized linear models provide one coherent framework for analyzing the kinds of responses that dominate biology: presence or absence, counts, proportions, and positive skewed measurements. By separating the distribution (which sets the mean-variance relationship), the linear predictor (which carries the scientific hypothesis), and the link (which keeps predictions in a valid range), they replace ad hoc transformations with principled, interpretable models. Sound use depends on matching the family and link to the data-generating process, checking dispersion and residuals with tools suited to discrete data, accounting for non-independence with random effects or robust methods, and reporting effects on a scale readers can interpret, such as rate ratios, odds ratios, or predicted probabilities with confidence intervals.

**Related Topics**

- Maximum likelihood estimation and likelihood-ratio tests
- Linear regression and ANOVA as special cases of the general linear model
- Logistic regression and odds ratios
- Poisson and negative binomial regression for count data
- Overdispersion, zero inflation, and hurdle models
- Generalized linear mixed models and random effects
- Generalized estimating equations
- Generalized additive models
- Dose-response modeling and bioassay analysis
- Model selection, information criteria, and cross-validation
- Residual diagnostics and simulation-based model checking
- Bayesian regression for biological data
- Survival analysis and time-to-event models
- Differential expression analysis for sequencing data