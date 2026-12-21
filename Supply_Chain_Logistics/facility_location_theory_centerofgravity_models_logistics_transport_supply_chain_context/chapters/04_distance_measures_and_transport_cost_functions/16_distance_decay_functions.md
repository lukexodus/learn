## Distance Decay Functions

### Overview

A **distance decay function** (also called a distance-decay kernel, impedance function, or friction-of-distance function) maps the separation between a demand point $i$ and a facility $j$ to a weight that expresses how strongly the demand is attracted to, served by, or able to access that facility. The weight is non-increasing in distance: the farther away the facility, the smaller the weight.

In facility location and logistics, decay functions connect three things:

- **Demand behaviour:** how likely customers are to patronize a facility as distance or travel time grows.
- **Service coverage:** whether and how well a facility serves a demand point (full, partial, or none).
- **Model mechanics:** the weights used in gravity models, market-share (Huff) models, accessibility indices, gradual-covering models, and kernel-weighted centers of gravity.

**Key Points**

- A decay function is a modelling assumption about behaviour or service quality. It is not a physical law, and its parameters must be calibrated or justified.
- The choice of form (step, linear, exponential, power, Gaussian, and so on) changes the tail behaviour, and tail behaviour often drives the optimal facility pattern.
- Decay functions are the demand-side counterpart of transport cost functions. A cost function says what it costs to move over distance $d$, and a decay function says how much demand or utility survives that distance.
- The measure of "distance" $d_{ij}$ can be Euclidean, rectilinear, network, travel time, or a generalized cost. The calibrated parameters are only valid for the measure used in calibration.

### Formal Definition and Properties

Let $d_{ij}\ge 0$ be the separation between demand node $i$ and facility $j$. A decay function is a map $f:\mathbb{R}_{\ge 0}\to\mathbb{R}_{\ge 0}$ that typically satisfies:

1. **Monotonicity:** $f'(d)\le 0$ for $d>0$ (non-increasing).
2. **Normalization (optional):** $f(0)=1$, so that $f(d)\in[0,1]$ can be read as a coverage fraction or probability weight.
3. **Vanishing tail:** $\lim_{d\to\infty} f(d)=0$, or $f(d)=0$ beyond a cutoff $D_{\max}$.
4. **Continuity (desirable):** needed for gradient-based or smooth optimization, but not for step functions.

Two diagnostics are useful for comparing functional forms.

The **elasticity of decay** measures the percentage change in weight per percentage change in distance:

$$\varepsilon_f(d)=\frac{d\,f'(d)}{f(d)}$$

The **half-distance** $d_{1/2}$ is the distance at which the weight falls to half its value at $d=0$, so that $f(d_{1/2})=\tfrac{1}{2}f(0)$.

Some location models use the opposite sign convention for obnoxious or hazardous facilities, where desirability increases with distance. This is a repulsion function, and it is simply an increasing function of $d$.

### Taxonomy of Functional Forms

#### Binary (Step) Function

$$f(d)=\begin{cases}1 & d\le D\\ 0 & d>D\end{cases}$$

This is the classical covering model. A demand point is either fully covered or not covered. It matches hard service standards such as "delivery within 24 hours" or "response within 8 minutes". Its drawbacks are that it ignores differences inside the radius and creates a cliff at $D$.

#### Linear Decay

$$f(d)=\max\left(0,\;1-\frac{d}{D}\right)$$

It is simple and transparent, and useful when no calibration data exist. It declines at a constant rate until it reaches zero at $D$.

#### Gradual (Piecewise-Linear) Cover

$$f(d)=\begin{cases}1 & d\le L\\ \dfrac{U-d}{U-L} & L<d<U\\ 0 & d\ge U\end{cases}$$

Full coverage applies up to an inner radius $L$, partial coverage between $L$ and $U$, and none beyond $U$. This form appears in gradual covering location problems and is easy to elicit from planners (a "fully satisfied" radius and a "no longer served" radius).

#### Negative Exponential

$$f(d)=e^{-\beta d},\qquad \beta>0$$

- The elasticity is $-\beta d$, which grows with distance.
- The half-distance is $d_{1/2}=\ln 2/\beta$.
- It is finite at $d=0$ and has a thin tail.
- It follows from entropy maximization with a total-cost constraint, and from logit choice with utility linear in distance.
- It is memoryless: $f(d+\Delta)/f(d)=e^{-\beta\Delta}$ for any $d$.

#### Inverse Power

$$f(d)=d^{-\beta},\qquad \beta>0$$

- The elasticity is the constant $-\beta$.
- It is scale invariant: $f(\lambda d)=\lambda^{-\beta}f(d)$.
- It has a fat tail, meaning long-distance interaction decays slowly.
- It is singular at $d=0$, so practical use requires a shifted or floored form such as $(d+\varepsilon)^{-\beta}$, $(1+d/d_0)^{-\beta}$, or $\max(d,d_0)^{-\beta}$.
- It follows from entropy maximization with a constraint on total log-distance, and from Newtonian-style gravity analogies.

#### Gaussian and Truncated Gaussian

$$f(d)=\exp\left(-\frac{d^2}{2\sigma^2}\right)$$

- It is flat near $d=0$ (a "shoulder"), so nearby facilities are treated as nearly equivalent.
- It then drops quickly, with half-distance $d_{1/2}=\sigma\sqrt{2\ln 2}\approx 1.177\sigma$.

A truncated, rescaled variant that reaches exactly zero at the catchment radius $d_0$ is widely used in floating catchment accessibility methods:

$$f(d)=\begin{cases}\dfrac{e^{-\frac{1}{2}(d/d_0)^2}-e^{-1/2}}{1-e^{-1/2}} & d\le d_0\\[2ex] 0 & d>d_0\end{cases}$$

#### Tanner (Power-Exponential) Form

$$f(d)=d^{-\alpha}e^{-\beta d}$$

It combines a power-law near field with an exponential far field. Sign and parameterization conventions differ between authors, so always check the definition used by a source. It still requires special handling at $d=0$ when $\alpha>0$.

#### Log-Logistic (Sigmoid)

$$f(d)=\frac{1}{1+(d/d_0)^{k}}$$

It has $f(0)=1$ and $f(d_0)=0.5$, so $d_0$ is the half-distance. The steepness parameter $k$ controls how sharp the transition is. For large $k$ it approaches a step function at $d_0$. For small $k$ it behaves like a fat-tailed power law at large $d$.

#### Comparison Summary

| Form | $f(d)$ | Parameters | Near-field | Tail | Typical use |
| --- | --- | --- | --- | --- | --- |
| Step | $\mathbb{1}[d\le D]$ | $D$ | Flat | Cutoff | Classical cover, service-level standards |
| Linear | $\max(0,1-d/D)$ | $D$ | Linear | Cutoff | Quick, uncalibrated screening |
| Gradual cover | piecewise linear | $L,U$ | Flat then linear | Cutoff | Planner-elicited partial coverage |
| Exponential | $e^{-\beta d}$ | $\beta$ | Finite, steep | Thin | Huff, gravity, logit |
| Power | $d^{-\beta}$ | $\beta$ | Singular | Fat | Long-range interaction, scale-free flows |
| Gaussian | $e^{-d^2/(2\sigma^2)}$ | $\sigma$ | Flat shoulder | Very thin | Accessibility catchments |
| Tanner | $d^{-\alpha}e^{-\beta d}$ | $\alpha,\beta$ | Singular if $\alpha>0$ | Thin | Empirical trip-length fitting |
| Log-logistic | $1/(1+(d/d_0)^k)$ | $d_0,k$ | Flat | Fat or sharp | Flexible fitting |

### Visual Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Distance Decay Curve Comparison (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Distance Decay Curve Comparison (svg_diagram)</text>
<line x1="70" y1="50" x2="600" y2="50" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="190" x2="600" y2="190" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="330" x2="600" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />
<text x="62" y="334" text-anchor="end" font-size="11" fill="currentColor">0</text>
<text x="62" y="194" text-anchor="end" font-size="11" fill="currentColor">0.5</text>
<text x="62" y="54" text-anchor="end" font-size="11" fill="currentColor">1.0</text>
<text x="70" y="346" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="176" y="346" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<text x="282" y="346" text-anchor="middle" font-size="11" fill="currentColor">4</text>
<text x="388" y="346" text-anchor="middle" font-size="11" fill="currentColor">6</text>
<text x="494" y="346" text-anchor="middle" font-size="11" fill="currentColor">8</text>
<text x="600" y="346" text-anchor="middle" font-size="11" fill="currentColor">10</text>
<text x="335" y="372" text-anchor="middle" font-size="12" fill="currentColor">Distance d (km)</text>
<text x="26" y="190" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 26 190)">Decay weight f(d)</text>
<polyline fill="none" stroke="#7f7f7f" stroke-width="2" stroke-dasharray="6 4" points="70,50 335,50 335,330 600,330" />
<polyline fill="none" stroke="#2ca02c" stroke-width="2" points="70,50 600,330" />
<polyline fill="none" stroke="#1f77b4" stroke-width="2.5" points="70,50 123,122.6 176,176.3 229,216.2 282,245.7 335,267.5 388,283.7 441,295.7 494,304.6 547,311.2 600,316.1" />
<polyline fill="none" stroke="#9467bd" stroke-width="2.5" points="70,50 123,58.6 176,82.9 229,118.7 282,160.2 335,201.8 388,239.1 441,269.5 494,292.1 547,307.7 600,317.7" />
<polyline fill="none" stroke="#d62728" stroke-width="2.5" points="70,50 123,231 176,276.1 229,295 282,305 335,311 388,314.9 441,317.6 494,319.6 547,321.1 600,322.3" />
<line x1="400" y1="68" x2="426" y2="68" stroke="#7f7f7f" stroke-width="2" stroke-dasharray="6 4" />
<text x="432" y="72" font-size="11" fill="currentColor">Step (D = 5 km)</text>
<line x1="400" y1="88" x2="426" y2="88" stroke="#2ca02c" stroke-width="2" />
<text x="432" y="92" font-size="11" fill="currentColor">Linear (D = 10 km)</text>
<line x1="400" y1="108" x2="426" y2="108" stroke="#1f77b4" stroke-width="2.5" />
<text x="432" y="112" font-size="11" fill="currentColor">Exponential (beta = 0.3)</text>
<line x1="400" y1="128" x2="426" y2="128" stroke="#9467bd" stroke-width="2.5" />
<text x="432" y="132" font-size="11" fill="currentColor">Gaussian (sigma = 4 km)</text>
<line x1="400" y1="148" x2="426" y2="148" stroke="#d62728" stroke-width="2.5" />
<text x="432" y="152" font-size="11" fill="currentColor">Shifted power (1+d)^-1.5</text>
</svg>

The curves show the key qualitative differences. The Gaussian keeps a shoulder near zero, the exponential falls steadily, the shifted power drops sharply near the origin and then has a long tail, and the step and linear forms are hard-cut.

### Parameter Interpretation

#### Elasticity

| Form | Elasticity $\varepsilon_f(d)$ |
| --- | --- |
| Exponential | $-\beta d$ |
| Power | $-\beta$ |
| Gaussian | $-d^2/\sigma^2$ |

For a power law, a 10% increase in distance always cuts the weight by a fixed proportion regardless of the starting distance. For an exponential, the proportional loss per additional kilometre is constant, so the loss per percent of distance grows with $d$.

#### Half-Distance

- Exponential: $d_{1/2}=\ln 2/\beta\approx 0.693/\beta$.
- Gaussian: $d_{1/2}=\sigma\sqrt{2\ln 2}\approx 1.177\sigma$.
- Log-logistic: $d_{1/2}=d_0$ by construction.

Half-distance is a convenient way to elicit parameters from stakeholders ("at what distance does half of the demand drop out?").

#### Link to Mean Trip Length

If the interaction weight is $e^{-\beta d}$ and opportunities are uniformly spread over a plane, the density of trip distances is proportional to $d\,e^{-\beta d}$. This is a Gamma(2, $\beta$) distribution with mean $2/\beta$, so a rough moment-matching calibration is $\beta\approx 2/\bar d$, where $\bar d$ is the observed mean trip distance. In one dimension (a corridor), the mean is $1/\beta$. These relations assume uniform opportunity density and ignore boundaries, so they are starting points rather than final estimates.

#### Unit Dependence

Parameters depend on the unit of $d$. For an exponential, $\beta_{\text{per mile}}=1.609344\,\beta_{\text{per km}}$. Power-law exponents are unit-free, but the normalization constant is not.

### Theoretical Foundations

#### Entropy-Maximizing Derivation

Maximize the entropy of a flow matrix $T_{ij}$ subject to origin totals $O_i$ and destination totals $D_j$. If a total-cost constraint $\sum_{ij}T_{ij}c_{ij}=C$ is added, the solution is

$$T_{ij}=a_i\,b_j\,O_i\,D_j\,e^{-\beta c_{ij}}$$

where $\beta$ is the Lagrange multiplier of the cost constraint. If the constraint is instead on total log-cost, $\sum_{ij}T_{ij}\ln c_{ij}=C'$, the solution has the power form $c_{ij}^{-\beta}$. The functional form of decay is therefore tied to what is assumed about how the population budgets its travel cost.

#### Random Utility (Logit) Derivation

Suppose the utility of facility $j$ to customer $i$ is $U_{ij}=\ln S_j-\beta c_{ij}+\varepsilon_{ij}$ with independent Gumbel errors. The choice probability is

$$P_{ij}=\frac{S_j\,e^{-\beta c_{ij}}}{\sum_{k}S_k\,e^{-\beta c_{ik}}}$$

which is a Huff model with exponential decay. A log-distance utility, $-\beta\ln c_{ij}$, yields power decay.

### Role in Facility Location Models

#### Huff Market-Share Model

$$P_{ij}=\frac{S_j^{\alpha}\,f(d_{ij})}{\sum_{k\in J}S_k^{\alpha}\,f(d_{ik})},\qquad D_j=\sum_i w_i\,P_{ij}$$

$S_j$ is facility attractiveness (size, assortment, capacity), $\alpha$ is an attractiveness exponent, $w_i$ is the demand weight, and $D_j$ is the expected captured demand. The decay function controls how strongly proximity beats attractiveness. In a Huff-type formulation, an exponent near 2 is a commonly used initial value for power-form decay, but calibrated values vary widely by product category and region.

#### Gravity (Spatial Interaction) Model

$$T_{ij}=a_i\,O_i\,b_j\,D_j\,f(c_{ij}),\qquad a_i=\Big[\sum_j b_jD_jf(c_{ij})\Big]^{-1},\quad b_j=\Big[\sum_i a_iO_if(c_{ij})\Big]^{-1}$$

This is the doubly constrained form. The balancing factors $a_i,b_j$ are found by iterative proportional fitting.

#### Hansen Accessibility and Floating Catchments

$$A_i=\sum_j S_j\,f(d_{ij})$$

The two-step floating catchment area (2SFCA) method refines this by accounting for competition for supply:

$$R_j=\frac{S_j}{\sum_k P_k\,f(d_{kj})},\qquad A_i=\sum_j R_j\,f(d_{ij})$$

Here $P_k$ is the population at node $k$ and $R_j$ is the supply-to-demand ratio of facility $j$. Step, linear, Gaussian, and exponential kernels are all used for $f$.

#### Gradual Covering Location

Choose $p$ facilities to maximize the decay-weighted covered demand:

$$\max\ \sum_i\sum_j w_i\,f(d_{ij})\,y_{ij}$$

subject to

$$\sum_j y_{ij}\le 1\ \ \forall i,\qquad y_{ij}\le x_j\ \ \forall i,j,\qquad \sum_j x_j=p,\qquad x_j\in\{0,1\},\ y_{ij}\ge 0$$

Each demand node is assigned to its best open facility. Setting $f$ to a step function recovers the maximal covering location problem. Cooperative covering variants let multiple facilities jointly cover a node, for example through the coverage $1-\prod_{j\in X}\big(1-f(d_{ij})\big)$, which are discussed in the location science literature.

#### Profit-Style Objective Combining Decay and Transport Cost

For a firm that captures revenue $r$ per unit of served demand and pays a per-unit transport rate $t$ per km:

$$\max_{X}\ \sum_i w_i\,r\,f\big(d_i(X)\big)-\sum_i w_i\,t\,d_i(X)$$

where $d_i(X)$ is the distance from node $i$ to its serving facility under the location set $X$. The decay function governs the revenue side and the transport cost function governs the cost side.

#### Decay-Weighted Center of Gravity

The classical Weber problem minimizes $\sum_i w_i\|x-a_i\|$, and its Weiszfeld iteration is itself an inverse-distance-weighted center of gravity:

$$x^{(t+1)}=\frac{\sum_i \frac{w_i}{\|x^{(t)}-a_i\|}\,a_i}{\sum_i \frac{w_i}{\|x^{(t)}-a_i\|}}$$

If instead the objective is to maximize attraction, $\max_x\sum_i w_i\,f(\|x-a_i\|)$ with the Gaussian kernel $f(d)=\exp(-d^2/(2\sigma^2))$, setting the gradient to zero gives the fixed-point condition

$$x=\frac{\sum_i w_i\,f(\|x-a_i\|)\,a_i}{\sum_i w_i\,f(\|x-a_i\|)}$$

Iterating this condition is the mean-shift algorithm. It is a center of gravity whose weights are the original demand weights multiplied by the decay weights, so distant demand points are progressively down-weighted. The objective is generally non-concave and can have multiple local maxima, so multi-start runs are advisable.

### Worked Examples

#### Example: Evaluating Decay Forms at Selected Distances

Weights for the step ($D=5$), linear ($D=10$), exponential ($\beta=0.3$), pure power ($\beta=1.5$, $f(d)=d^{-1.5}$), and Gaussian ($\sigma=4$) forms:

| $d$ (km) | Step | Linear | Exponential | Pure power | Gaussian |
| --- | --- | --- | --- | --- | --- |
| 0.5 | 1 | 0.95 | 0.861 | 2.828 | 0.992 |
| 1 | 1 | 0.90 | 0.741 | 1.000 | 0.969 |
| 2 | 1 | 0.80 | 0.549 | 0.354 | 0.882 |
| 5 | 1 | 0.50 | 0.223 | 0.089 | 0.458 |
| 10 | 0 | 0.00 | 0.050 | 0.032 | 0.044 |

The pure power form exceeds 1 for $d<1$, which shows the singularity problem and why shifted or floored versions are used in practice. Half-distances are $\ln 2/0.3\approx 2.31$ km for the exponential and $1.177\times 4\approx 4.71$ km for the Gaussian.

#### Example: Huff Allocation under Exponential and Power Decay

A demand zone sees three facilities at distances 2, 4, and 6 km with sizes $S=(100,200,400)$ and $\alpha=1$.

**Power decay ($\beta=2$):** weights $S_jd_j^{-2}=(25,\ 12.5,\ 11.11)$, total $48.61$. Probabilities are $(0.514,\ 0.257,\ 0.229)$.

**Exponential decay ($\beta=0.3$):** decay factors $(0.5488,\ 0.3012,\ 0.1653)$, weighted values $(54.88,\ 60.24,\ 66.12)$, total $181.24$. Probabilities are $(0.303,\ 0.332,\ 0.365)$.

The steep power decay at these distances lets the nearest small facility dominate, while the gentler exponential lets the largest facility win despite being farthest. The choice of decay form can therefore reverse which site is optimal for a new entrant.

#### Example: One Decay-Weighted Center-of-Gravity Step

Demand points: $a_1=(0,0)$ with $w_1=10$, $a_2=(10,0)$ with $w_2=20$, and $a_3=(0,10)$ with $w_3=30$.

The plain center of gravity is $x=(20\cdot 10)/60=3.333$, $y=(30\cdot 10)/60=5$, so $x^{(0)}=(3.333,\,5)$.

Apply one mean-shift step with $\sigma=5$, so $f(d)=\exp(-d^2/50)$. Squared distances from $x^{(0)}$ are $36.11$, $69.44$, and $36.11$. The decay values are $0.4857$, $0.2494$, and $0.4857$, giving effective weights $(4.857,\ 4.987,\ 14.570)$ with total $24.414$. Then

$$x^{(1)}=\left(\frac{4.987\cdot 10}{24.414},\ \frac{14.570\cdot 10}{24.414}\right)\approx(2.04,\ 5.97)$$

The estimate moves toward the heavy node $a_3$ and away from the distant node $a_2$, which is the effect of decay weighting.

### Calibration

#### Data Sources

- Observed origin-destination flows (freight shipments, trips, patient visits).
- Customer-level surveys or loyalty-card data that give a trip-length distribution.
- Existing facility catchment data (customer addresses relative to stores or depots).
- Service-time records (delivery lead time, response time) for service-level decay.

#### Estimation Methods

1. **Moment matching:** choose $\beta$ so that the model mean trip length equals the observed mean.
2. **Log-linear regression:** for a production-constrained gravity model, $\ln T_{ij}=\ln a_iO_i+\ln D_j-\beta d_{ij}$ (exponential) or $-\beta\ln d_{ij}$ (power). Zero flows must be dropped, which biases results.
3. **Poisson pseudo-maximum likelihood (PPML):** fit flows with a Poisson GLM with a log link. It handles zero flows and is robust to heteroskedasticity, so it is generally preferred for gravity-type calibration.
4. **Constrained maximum likelihood** with balancing factors, which is the classical approach for doubly constrained models.
5. **Curve fitting** to a binned distance-decay curve (share of customers by distance band) with nonlinear least squares.

#### Validation Metrics

- Log-likelihood and AIC for comparing forms fitted to the same data.
- Common Part of Commuters: $\text{CPC}=\dfrac{2\sum_{ij}\min(T^{obs}_{ij},T^{pred}_{ij})}{\sum_{ij}T^{obs}_{ij}+\sum_{ij}T^{pred}_{ij}}$.
- Mean trip length and trip-length distribution agreement.
- Hold-out validation on facilities or periods not used for fitting.

```mermaid
flowchart LR
    A["Collect flows or catchment data"] --> B["Compute distance or cost matrix"]
    B --> C["Handle zero and intrazonal distances"]
    C --> D["Fit candidate forms by PPML"]
    D --> E["Compare AIC, CPC, trip length"]
    E --> F{"Acceptable fit?"}
    F -->|No| G["Segment by purpose or mode, refit"]
    G --> D
    F -->|Yes| H["Hold-out validation"]
    H --> I["Deploy in location model"]
```

### Implementation

#### Decay Function Library and Huff Model (Python)

```python
import numpy as np

# Weight functions ------------------------------------------------------
def step(d, D):
    return (np.asarray(d) <= D).astype(float)

def linear(d, D):
    return np.clip(1.0 - np.asarray(d) / D, 0.0, 1.0)

def gradual(d, L, U):
    return np.clip((U - np.asarray(d)) / (U - L), 0.0, 1.0)

def exponential(d, beta):
    return np.exp(-beta * np.asarray(d))

def shifted_power(d, beta, d0=1.0):
    return (1.0 + np.asarray(d) / d0) ** (-beta)

def gaussian(d, sigma):
    return np.exp(-np.asarray(d) ** 2 / (2.0 * sigma ** 2))

def gaussian_2sfca(d, d0):
    d = np.asarray(d, dtype=float)
    g = (np.exp(-0.5 * (d / d0) ** 2) - np.exp(-0.5)) / (1.0 - np.exp(-0.5))
    return np.where(d <= d0, g, 0.0)

# Log-decay versions for numerically stable choice probabilities ---------
def log_exponential(d, beta):
    return -beta * np.asarray(d)

def log_power(d, beta, eps=1e-9):
    return -beta * np.log(np.maximum(np.asarray(d), eps))

# Huff probabilities (softmax form avoids underflow) ---------------------
def huff(S, d, log_decay, alpha=1.0, **kw):
    z = alpha * np.log(np.asarray(S, dtype=float)) + log_decay(d, **kw)
    z = z - z.max()
    p = np.exp(z)
    return p / p.sum()

# Decay-weighted center of gravity (mean shift, Gaussian kernel) ---------
def kernel_center_of_gravity(A, w, sigma, x0, max_iter=100, tol=1e-9):
    A = np.asarray(A, dtype=float)
    w = np.asarray(w, dtype=float)
    x = np.asarray(x0, dtype=float)
    for _ in range(max_iter):
        d2 = ((A - x) ** 2).sum(axis=1)
        k = w * np.exp(-d2 / (2.0 * sigma ** 2))
        x_new = (k[:, None] * A).sum(axis=0) / k.sum()
        if np.linalg.norm(x_new - x) < tol:
            return x_new
        x = x_new
    return x

S = np.array([100.0, 200.0, 400.0])
d = np.array([2.0, 4.0, 6.0])
print(np.round(huff(S, d, log_power, beta=2.0), 4))
print(np.round(huff(S, d, log_exponential, beta=0.3), 4))
```

**Output**

```plaintext
[0.5143 0.2571 0.2286]
[0.3028 0.3324 0.3648]
```

The printed values match the Huff worked example. Exact formatting of printed arrays can vary with NumPy version and print options. If the starting point of the mean-shift iteration is very far from all demand points, the kernel sum can underflow to zero, so start from the plain center of gravity.

#### Calibration with PPML (Python)

```python
import numpy as np
import pandas as pd
import statsmodels.api as sm
import statsmodels.formula.api as smf

# df columns: origin (str), dest (str), flow (>=0), attract (>0), dist (>0)
def fit_decay(df):
    fam = sm.families.Poisson()

    m_exp = smf.glm("flow ~ C(origin) + np.log(attract) + dist",
                    data=df, family=fam).fit(cov_type="HC1")
    m_pow = smf.glm("flow ~ C(origin) + np.log(attract) + np.log(dist)",
                    data=df, family=fam).fit(cov_type="HC1")

    beta_exp = -m_exp.params["dist"]
    beta_pow = -m_pow.params["np.log(dist)"]
    return {
        "beta_exponential": beta_exp,
        "beta_power": beta_pow,
        "aic_exponential": m_exp.aic,
        "aic_power": m_pow.aic,
    }
```

The origin fixed effects `C(origin)` implement a production-constrained gravity model. Intrazonal pairs with $d=0$ must be replaced by a positive value before using the log-distance form. Parameter names and available `fit` options can differ between statsmodels versions, so verify against the installed release.

### Practical Considerations and Pitfalls

#### Zero and Intrazonal Distance

Power forms are undefined at $d=0$. Common remedies are a floor ($\max(d,d_0)$), a shift ($(1+d/d_0)^{-\beta}$), or an intrazonal estimate. One heuristic for a zone of area $A_i$ treated as a disk of radius $R=\sqrt{A_i/\pi}$ is $d_{ii}\approx\tfrac{2}{3}R$, the mean distance from a uniformly random point to the disk center. Other conventions (for example, a fraction of the distance to the nearest neighbouring zone) are also used, and the choice affects results when many trips are local.

#### Distance Measure

Network distance, travel time, and generalized cost (time plus monetary cost plus reliability penalty) generally explain behaviour better than Euclidean distance. Road-network circuity factors relative to straight-line distance are commonly reported in a range of roughly 1.2 to 1.4, but they vary by region and network. A decay function calibrated on one distance measure must not be applied to another without recalibration.

#### Choosing Between Exponential and Power Forms

Empirical studies often report exponential-type decay for short-range intra-urban trips and heavier-tailed (power or truncated power) decay for long-range or multi-scale movement, but this is context-dependent [Inference]. The best practice is to fit several candidates and compare them on held-out data rather than assume a form.

#### Heterogeneity

Parameters differ by trip purpose, customer segment, product category, mode, and urban density. Using one pooled $\beta$ can distort predicted catchments. Segmenting by class or letting $\beta$ vary spatially (for example, with geographically weighted regression) can improve fit.

#### Aggregation and Scale

Zone size and the modifiable areal unit problem change the observed decay curve. Coarse zones flatten the apparent near-field decay and distort intrazonal flows.

#### Edge Effects

Facilities and customers just outside the study boundary still interact with those inside. Ignoring them biases accessibility and market-share estimates near the boundary.

#### Selection Bias

Parameters calibrated on an existing network reflect that network's facility pattern and congestion. Applying them to a very different configuration (for example, a new hub-and-spoke design) is an extrapolation.

#### Optimization Landscape

Objectives of the form $\sum_i w_i f(d_i(x))$ are generally non-concave and multimodal in continuous location problems. Use multi-start heuristics or global methods. Discrete formulations (gradual covering) are mixed-integer linear programs and are solved with standard solvers, though large instances may need decomposition or heuristics.

#### Numerical Stability

For exponential and Gaussian decay with large distances, work in log space and use log-sum-exp or softmax normalization. For large networks, truncate the distance matrix beyond the point where $f(d)$ is negligible and store it sparsely.

#### Repulsive Facilities

For obnoxious or hazardous facilities (landfills, hazardous-material depots), the relevant weight increases with distance. A standard approach is to maximize a decreasing function of proximity, for example $\max_x\min_i\|x-a_i\|$ (maxmin) or $\max_x\sum_i w_i\,(1-f(\|x-a_i\|))$.

### Selection Guide

```mermaid
flowchart TD
    A["Define purpose of decay"] --> B{"Binary service standard?"}
    B -->|Yes| C["Step function"]
    B -->|No| D{"Calibration data available?"}
    D -->|No| E["Linear, gradual cover, or Gaussian cutoff"]
    D -->|Yes| F{"Shape of observed decay"}
    F -->|Short range, thin tail| G["Negative exponential or Gaussian"]
    F -->|Long range, fat tail| H["Shifted power or Tanner form"]
    F -->|Flat near zero, sharp drop| I["Gaussian or log-logistic"]
    C --> K["Set D from service level"]
    G --> J["Calibrate with PPML and validate"]
    H --> J
    I --> J
    E --> J
```

### Applications in Logistics and Supply Chain

- **Distribution center siting with service levels:** a step or gradual decay on delivery lead time (for example next-day coverage radius) measures the fraction of demand served within the promised window.
- **Retail and e-commerce site selection:** Huff-style decay predicts captured demand for candidate stores, pickup points, or parcel lockers, where usage typically falls quickly with walking or driving distance.
- **Healthcare and humanitarian logistics:** floating-catchment accessibility with Gaussian or exponential kernels, and gradual covering for emergency response time.
- **Intermodal and port hinterlands:** shippers choose terminals by generalized cost, so logit decay on cost defines each terminal's catchment.
- **Supplier and sourcing models:** the probability of sourcing from a supplier can decay with distance or lead time to reflect responsiveness and risk.
- **Hybrid revenue and cost objectives:** decay governs revenue capture while the transport cost function governs shipping expense, and the optimal facility location balances the two.

### Limitations

- A single scalar distance cannot capture congestion, time-of-day variation, or reliability.
- Decay functions describe aggregate tendencies and not individual choices. Different people in one zone can have very different effective $\beta$.
- Calibrated parameters can be unstable across data periods, and behavioural change (for example, growth of home delivery) can shift decay over time.
- Competition, capacity limits, and price are not captured by distance alone, so decay is usually combined with attractiveness and capacity terms.

**Conclusion**

Distance decay functions translate separation into a weight on demand, utility, or coverage, and they sit at the center of covering, Huff, gravity, accessibility, and kernel-weighted center-of-gravity models. The main modelling decisions are the functional form (cutoff, exponential, power, Gaussian, or a hybrid), the distance or cost measure used, and the calibration method (PPML is a robust default). Because tail behaviour, near-zero handling, and unit conventions strongly affect the resulting location decisions, it is best practice to compare several forms against data and test the sensitivity of the optimal location pattern to the choice.

**Related Topics**

- Transport cost functions (linear, concave, step, and tapering rate structures)
- Euclidean, rectilinear, and network distance metrics and circuity factors
- The Weber problem and the Weiszfeld algorithm
- Maximal covering and gradual cooperative covering location models
- Huff and multinomial logit competitive facility location
- Two-step floating catchment area and enhanced variants
- Doubly constrained gravity models and iterative proportional fitting
- Intrazonal distance estimation and the modifiable areal unit problem
- Generalized cost and travel-time-based impedance
- Obnoxious facility location and repulsion functions