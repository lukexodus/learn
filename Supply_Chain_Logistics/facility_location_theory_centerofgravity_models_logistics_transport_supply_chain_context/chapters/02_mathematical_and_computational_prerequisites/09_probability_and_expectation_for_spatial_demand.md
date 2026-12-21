## Probability and Expectation for Spatial Demand


### Overview

Facility location models need a quantitative description of **where demand is, how much of it there is, and how uncertain it is**. Probability theory supplies that description. A customer's location becomes a random vector, demand volume becomes a random variable, and the quantities a model optimizes (transport cost, coverage, capacity risk) become expectations, variances, and quantiles of those random variables.

The **Center-of-Gravity (CoG) method** places a single facility at the demand-weighted mean of customer coordinates. This is exactly the expectation of the demand location under a probability distribution proportional to demand volume. Probability and expectation therefore explain three things:

- Why CoG is optimal for one distance measure and suboptimal for others.
- How to carry demand uncertainty into discrete optimization models.
- How demand aggregation and pooling change cost and risk.

This reference covers the following:

- Probability foundations.
- Spatial demand models (discrete, continuous, point-process, compound).
- CoG as an expectation, with the associated median and Weber-point results.
- Closed-form expected distances and continuous approximations.
- Estimation and sampling error.
- Aggregation, risk pooling, and chance constraints.
- Two-stage stochastic location, including expected value of perfect information and value of the stochastic solution.
- Probabilistic coverage and reliability models.
- Four worked numerical examples with code.

### Probability Foundations for Demand

Let $X\in\mathbb{R}^2$ denote the location of a randomly selected unit of demand (for example, a randomly chosen order or shipment), and let $D$ denote a demand quantity (orders, units, tonnes) over a period.

| Concept | Statement | Role in facility location |
| --- | --- | --- |
| Expectation | $\mathbb{E}[g(X)]=\sum_j p_j\,g(x_j)$ (discrete) or $\int g(x)f(x)\,dx$ (continuous) | Expected transport cost, expected distance |
| Linearity | $\mathbb{E}[aX+bY]=a\mathbb{E}[X]+b\mathbb{E}[Y]$, with no independence needed | Total expected cost is the sum of expected customer costs |
| Variance and covariance | $\text{Var}(X)=\mathbb{E}[X^2]-(\mathbb{E}[X])^2$; $\text{Cov}(X,Y)=\mathbb{E}[XY]-\mathbb{E}[X]\mathbb{E}[Y]$ | Spread of demand, spatial dispersion, pooling effect |
| Variance of a sum | $\text{Var}\!\left(\sum_j D_j\right)=\sum_j\text{Var}(D_j)+\sum_{j\ne k}\text{Cov}(D_j,D_k)$ | Risk pooling and safety stock |
| Law of total expectation | $\mathbb{E}[X]=\mathbb{E}\big[\mathbb{E}[X\mid K]\big]$ | Aggregating customers into clusters keeps the mean |
| Law of total variance | $\text{Var}(X)=\mathbb{E}[\text{Var}(X\mid K)]+\text{Var}(\mathbb{E}[X\mid K])$ | Variance lost by aggregation equals within-cluster variance |
| Jensen's inequality | $\varphi$ convex implies $\varphi(\mathbb{E}[Y])\le\mathbb{E}[\varphi(Y)]$ | Cost at mean demand underestimates expected cost |
| Law of large numbers | Sample means converge to expectations | Justifies estimating the CoG from observed orders |
| Central limit theorem | Normalized sums are approximately normal | Safety stock and service-level quantiles |

**Probability weights from demand volumes.** If customer $j$ is at $x_j$ with demand volume $w_j$ and total volume $W=\sum_j w_j$, define:

$$p_j=\frac{w_j}{W},\qquad \mathbb{P}(X=x_j)=p_j$$

Choosing a unit of demand at random, the probability that it comes from customer $j$ is proportional to that customer's volume. All expectations over $X$ are then demand-weighted averages.

### Spatial Demand Models

| Model | Description | Key quantities |
| --- | --- | --- |
| Discrete weighted points | Customers $j=1,\dots,n$ at $x_j$ with weights $w_j$ | $p_j=w_j/W$, moments by summation |
| Continuous density | Demand spread over region $R$ with density $f(x)$, $\int_R f=1$ | $\mathbb{E}[X]=\int_R x f(x)\,dx$ |
| Mixture / clustered | $f(x)=\sum_k\pi_k f_k(x)$ (e.g., Gaussian mixture for cities and suburbs) | Component means, total mean $\sum_k\pi_k\mu_k$ |
| Kernel density estimate | $\hat f(x)=\frac1n\sum_i K_h(x-x_i)$ from observed order locations | Bandwidth $h$ controls smoothing |
| Spatial Poisson process | Orders arrive with intensity $\lambda(x)$ per unit area per period | Count in region $A$ is Poisson with mean $\Lambda(A)=\int_A\lambda(x)\,dx$ |
| Cox (doubly stochastic) process | Intensity itself is random (weather, seasonality) | Counts are overdispersed: $\text{Var}(N)>\mathbb{E}[N]$ |
| Compound Poisson demand | Poisson number of orders, each with random size $Q$ | $\mathbb{E}[D]=\Lambda\,\mathbb{E}[Q]$, $\text{Var}(D)=\Lambda\,\mathbb{E}[Q^2]$ |
| Scenario set | Finite scenarios $\xi^s$ with probabilities $\pi_s$ | Input to stochastic programming |

#### Spatial Poisson Process

For a Poisson process with intensity $\lambda(x)$, the number of events in region $A$ satisfies:

$$N(A)\sim\text{Poisson}\big(\Lambda(A)\big),\qquad \Lambda(A)=\int_A\lambda(x)\,dx,\qquad \mathbb{P}(N(A)=0)=e^{-\Lambda(A)}$$

Counts in disjoint regions are independent. This is useful because catchment areas assigned to different facilities carry independent Poisson demand. Under a homogeneous process ($\lambda$ constant), the expected demand inside a coverage disk of radius $S$ is $\lambda\pi S^2$.

If the intensity is random (a Cox process, e.g., $\Lambda\sim$ Gamma), the counts follow a negative binomial distribution with variance larger than the mean. Real order data frequently show this overdispersion, so a Poisson assumption can understate risk [Inference: dataset-dependent; test the variance-to-mean ratio on actual data].

#### Compound Demand

For a Poisson number of orders $N$ with iid sizes $Q_i$, daily volume is $D=\sum_{i=1}^{N}Q_i$. The general identities are:

$$\mathbb{E}[D]=\mathbb{E}[N]\,\mathbb{E}[Q],\qquad \text{Var}(D)=\mathbb{E}[N]\,\text{Var}(Q)+\text{Var}(N)\,\mathbb{E}[Q]^2$$

For Poisson $N$ (where $\text{Var}(N)=\mathbb{E}[N]=\Lambda$), the variance simplifies to $\Lambda\,\mathbb{E}[Q^2]$.

#### Common Demand Distributions

| Distribution | Typical use | Caveat |
| --- | --- | --- |
| Poisson | Count of independent orders | Variance equals the mean; often too restrictive |
| Negative binomial | Overdispersed counts | Parameter estimation needs sufficient data |
| Normal | Aggregated demand over many customers (CLT) | Can assign probability to negative demand |
| Lognormal / Gamma | Positive skewed order sizes | Heavier tails affect high quantiles |
| Uniform over a region | Baseline for dispersed demand | Rarely realistic for population-driven demand |
| Gaussian mixture | Multiple demand centers | Component count must be selected |

### Center of Gravity as an Expectation

For demand points $x_j$ with weights $w_j$, the CoG (centroid) is:

$$\bar{x}=\frac{\sum_j w_j x_j}{\sum_j w_j}=\sum_j p_j x_j=\mathbb{E}[X]$$

It is the **mean** of the demand-location distribution.

#### Why the Mean Minimizes Squared Distance

For any candidate location $c$ and $\mu=\mathbb{E}[X]$, expand $\|X-c\|^2=\|(X-\mu)+(\mu-c)\|^2$. The cross term has expectation $2(\mu-c)^\top\mathbb{E}[X-\mu]=0$, so:

$$\mathbb{E}\|X-c\|^2=\underbrace{\mathbb{E}\|X-\mu\|^2}_{\text{tr}\,\Sigma}+\|\mu-c\|^2$$

where $\Sigma=\text{Cov}(X)$. This is the parallel-axis (bias-variance) identity. It shows three things:

- The minimizer is $c=\mu$.
- The minimum value equals the trace of the covariance matrix (the total spatial dispersion of demand).
- Moving the facility a distance $\delta$ from the CoG adds exactly $\delta^2$ to the expected squared distance, which is a quadratic penalty.

#### Other Distance Measures, Other Optimal Locations

Three standard single-facility objectives differ only in how distance enters the expectation. The Weber problem minimizes the weighted sum of Euclidean distances. The Weiszfeld algorithm is its standard iterative solver, and from a current estimate $c^{(t)}$ it computes:

$$c^{(t+1)}=\frac{\sum_j \dfrac{w_j\,x_j}{\|x_j-c^{(t)}\|}}{\sum_j \dfrac{w_j}{\|x_j-c^{(t)}\|}}$$

| Objective | Expected cost | Optimal location | Closed form? |
| --- | --- | --- | --- |
| Squared Euclidean | $\mathbb{E}\|X-c\|^2$ | Mean $\mathbb{E}[X]$ (CoG) | Yes |
| Rectilinear (Manhattan) | $\mathbb{E}\|X-c\|_1=\mathbb{E}|X_1-c_1|+\mathbb{E}|X_2-c_2|$ | Coordinate-wise weighted median | Yes |
| Euclidean (Weber) | $\mathbb{E}\|X-c\|$ | Geometric median | No, iterative (Weiszfeld) |
| Worst case | $\max_j\|x_j-c\|$ | Center of the minimum enclosing circle | Algorithmic |

For the rectilinear case, the one-dimensional objective $\mathbb{E}|X-c|$ is minimized at any median of $X$, defined by $\mathbb{P}(X\le c)\ge\tfrac12$ and $\mathbb{P}(X\ge c)\ge\tfrac12$. The CoG is therefore **not** the optimal location for Euclidean or rectilinear distance in general, and it is sensitive to outliers since the mean is not robust. Near the optimum, the Euclidean and rectilinear objectives are typically much flatter than the squared-distance objective, so modest placement error often costs little [Inference: depends on demand geometry].

#### Random Demand Weights

If the weights $W_j$ are random (volumes vary) and independent of the fixed locations $x_j$, linearity gives:

$$\mathbb{E}\Big[\sum_j W_j\|x_j-c\|^2\Big]=\sum_j\mathbb{E}[W_j]\,\|x_j-c\|^2$$

The CoG computed with **expected** weights, $\sum_j\mathbb{E}[W_j]x_j/\sum_j\mathbb{E}[W_j]$, therefore minimizes expected total squared cost exactly. It generally differs from the expected value of the *realized* CoG $\mathbb{E}\big[\sum_j W_jx_j/\sum_j W_j\big]$, because the expectation of a ratio is not the ratio of expectations. The cost-minimizing choice is the ratio of expectations.

### Expected Distance Under Standard Demand Densities

Closed forms provide benchmarks and sanity checks for models and simulations.

| Demand distribution | Facility | Quantity | Value |
| --- | --- | --- | --- |
| Uniform on disk, radius $R$ | Center | $\mathbb{E}[D]$ | $\tfrac{2}{3}R$ |
| Uniform on disk, radius $R$ | Center | $\mathbb{E}[D^2]$ | $\tfrac12R^2$ |
| Uniform on square, side $a$ | Center | Euclidean $\mathbb{E}[D]$ | $\dfrac{\sqrt2+\ln(1+\sqrt2)}{6}\,a\approx0.3826\,a$ |
| Uniform on square, side $a$ | Center | Rectilinear $\mathbb{E}[D_1]$ | $\tfrac12a$ |
| Uniform on square, side $a$ | Center | $\mathbb{E}[D^2]$ | $\tfrac16a^2$ |
| Two independent uniform points in a square, side $a$ | n/a | Mean distance between them | $\dfrac{2+\sqrt2+5\ln(1+\sqrt2)}{15}\,a\approx0.5214\,a$ |
| Isotropic Gaussian, $\sigma$ per axis | At the mean | $\mathbb{E}[D]$ | $\sigma\sqrt{\pi/2}\approx1.2533\,\sigma$ |
| Isotropic Gaussian, $\sigma$ per axis | At the mean | $\mathbb{E}[D^2]$ | $2\sigma^2$ |

For the isotropic Gaussian, distance $D$ from the mean follows a Rayleigh distribution, so the coverage probability within radius $S$ is:

$$\mathbb{P}(D\le S)=1-\exp\!\left(-\frac{S^2}{2\sigma^2}\right)$$

Solving for the radius that covers a fraction $\alpha$ of demand gives $S_\alpha=\sigma\sqrt{-2\ln(1-\alpha)}$. For example, $S_{0.90}\approx2.146\,\sigma$ and $S_{0.95}\approx2.448\,\sigma$.

#### Continuous Approximations for Multiple Facilities

When many facilities serve a large region of area $A$ with approximately uniform demand, each facility serves a cell of area $A/k$, and the expected distance to the nearest facility scales as $\sqrt{A/k}$. With facility density $\lambda=k/A$, the expected nearest-facility distance is:

| Facility pattern | $\mathbb{E}[\text{distance to nearest facility}]$ | Remarks |
| --- | --- | --- |
| Random (Poisson) placement | $\dfrac{1}{2\sqrt\lambda}=0.5/\sqrt\lambda$ | Exact for an infinite plane |
| Square lattice | $\approx0.3826/\sqrt\lambda$ | Square cells of area $1/\lambda$ |
| Hexagonal lattice | $\approx0.3772/\sqrt\lambda$ | Best-known regular cell shape for this criterion |

The $1/\sqrt{k}$ scaling means that doubling the number of facilities reduces expected distance by a factor of about $1/\sqrt2\approx0.707$, which gives diminishing returns. Boundary effects and non-uniform demand reduce the accuracy of these formulas [Inference: approximation quality depends on region shape and demand heterogeneity].

A classical trade-off model combines fixed facility cost $f$ per facility, transport cost $\kappa$ per unit-distance, total volume $V$, and a distance coefficient $c$ (about $0.3826$ for square cells):

$$TC(k)=fk+\kappa\,V\,c\sqrt{A/k}\quad\Rightarrow\quad k^*=\left(\frac{\kappa\,V\,c\sqrt{A}}{2f}\right)^{2/3}$$

### Estimation and Sampling Uncertainty

In practice, $p_j$, $f(x)$, or $\lambda(x)$ are estimated from historical orders, so the CoG itself is a random estimator.

For $n$ independent order locations with unit weights, the sample mean $\bar{X}$ has:

$$\mathbb{E}[\bar X]=\mu,\qquad \text{Cov}(\bar X)=\frac{\Sigma}{n}$$

The standard error of each coordinate is $\sigma/\sqrt{n}$. For example, if east-west order locations have a standard deviation of $25$ km and $n=625$ orders are observed, the CoG's east-west standard error is $25/\sqrt{625}=1$ km. A 95% interval is approximately $\pm1.96$ km under the CLT. With volume weights, $\bar{x}=\sum_i w_ix_i/\sum_i w_i$ is a ratio estimator whose variance is usually approximated with the delta method or the bootstrap.

Practical estimation points:

- **Seasonality and trend:** use recent or seasonally adjusted data. A historical mean can describe a demand pattern that no longer exists.
- **Kernel bandwidth:** a small bandwidth overfits noise (many spurious peaks), while a large one oversmooths real clusters.
- **Sparse regions:** zero observed demand in a cell is not the same as zero true intensity.
- **Heavy tails:** a few very large customers dominate weighted means, so use robust estimators or analyze them separately.

### Aggregation and Conditional Expectation

Models often replace many demand points with cluster representatives. Let $K$ denote the cluster label of a randomly chosen demand unit.

- **Mean preservation:** replacing each cluster by its centroid with total weight keeps the overall CoG unchanged, since $\mathbb{E}[\mathbb{E}[X\mid K]]=\mathbb{E}[X]$.
- **Variance loss:** the aggregated model's dispersion is $\text{Var}(\mathbb{E}[X\mid K])$ only. The within-cluster term $\mathbb{E}[\text{Var}(X\mid K)]$ disappears, so aggregated models understate expected squared distance by exactly that term for any fixed $c$.
- **Distance bound:** if demand point $x$ is represented by $\tilde{x}$, the triangle inequality gives $\big|\|x-c\|-\|\tilde x-c\|\big|\le\|x-\tilde x\|$. The total expected-cost error of any location is therefore at most $\sum_j p_j\|x_j-\tilde x_j\|$ (the demand-weighted displacement).

Aggregation can also change which facility is nearest for a customer, an effect not captured by the mean-preservation result. Validate against disaggregated data when feasible.

### Demand Variability, Pooling, and Capacity Risk

#### Variance of Pooled Demand

Suppose $n$ regions have demands $D_i$ with common mean $\mu$, standard deviation $\sigma$, and pairwise correlation $\rho$. The standard deviation of the pooled demand is:

$$\sigma_{\text{pool}}=\sigma\sqrt{n+n(n-1)\rho}=\sigma\sqrt{n}\sqrt{1+(n-1)\rho}$$

The sum of individual standard deviations (what decentralized safety stock covers) is $n\sigma$, so the relative reduction from pooling is $\sqrt{\dfrac{1+(n-1)\rho}{n}}$ in standard deviation terms. For independent regions ($\rho=0$), pooled variability is $\sigma\sqrt{n}$, which is the origin of the **square-root law** for safety stock: safety stock at a stocking point is proportional to the standard deviation of demand it must cover, so consolidating $n$ independent equal regions needs about $1/\sqrt{n}$ of the decentralized stock.

**Example**

Four regions each have weekly demand with $\sigma=30$ and a service factor $z=1.645$ (about 95% cycle service under normality).

- Decentralized safety stock: $4\times1.645\times30=197.4$.
- Pooled, $\rho=0$: $\sigma_{\text{pool}}=30\sqrt4=60$, so safety stock $=1.645\times60=98.7$ (50.0% lower).
- Pooled, $\rho=0.5$: $\sigma_{\text{pool}}=30\sqrt{4+4\cdot3\cdot0.5}=30\sqrt{10}=94.87$, so safety stock $=156.1$ (about 20.9% lower).

Positive correlation erodes the benefit of consolidating facilities. This is a main reason a probabilistic model can favor fewer, larger facilities even when expected transport distance rises.

#### Chance-Constrained Capacity

A chance constraint requires capacity to be adequate with probability at least $\alpha$:

$$\mathbb{P}\Big(\sum_{j}D_jx_{ij}\le s_iy_i\Big)\ge\alpha$$

For independent normal demands $D_j\sim N(\mu_j,\sigma_j^2)$ and binary single-sourcing assignments $x_{ij}\in\{0,1\}$ (where $x_{ij}^2=x_{ij}$), the deterministic equivalent is:

$$\sum_j\mu_jx_{ij}+z_\alpha\sqrt{\sum_j\sigma_j^2x_{ij}}\le s_iy_i$$

where $z_\alpha$ is the standard normal quantile. This is a second-order cone constraint. It requires normality and independence assumptions, and a normal model can put mass on negative demand. Correlated demands add covariance terms, and non-normal demands need scenario-based or distributionally robust reformulations.

### Stochastic Location Models

#### Two-Stage Structure

Facility location is naturally two-stage:

1. **First stage (here-and-now):** choose open facilities $y\in\{0,1\}^{|I|}$ before demand is known.
2. **Second stage (recourse):** after demand scenario $\xi$ is realized, choose flows $q$ (and possibly outsourcing or backorders) to minimize cost given $y$.

$$\min_{y\in\{0,1\}^{|I|}}\ f^\top y+\mathbb{E}_\xi\big[Q(y,\xi)\big],\qquad Q(y,\xi)=\min_{q\ge0}\{\,c^\top q:\ Wq\ge\xi\text{-dependent demand},\ \text{capacity}\le s\circ y\,\}$$

For fixed $y$, $Q(y,\xi)$ is the optimal value of a linear program whose right-hand side depends on demand. It is **convex** in the demand vector, so Jensen's inequality gives:

$$Q\big(y,\mathbb{E}[\xi]\big)\le\mathbb{E}\big[Q(y,\xi)\big]$$

Planning with *average* demand therefore **underestimates** expected cost whenever recourse is nonlinear, for example when capacity limits trigger shortage penalties.

#### Value Measures

| Measure | Definition | Interpretation |
| --- | --- | --- |
| RP (recourse problem) | $\min_y\ f^\top y+\mathbb{E}[Q(y,\xi)]$ | Best expected cost with scenario-aware first-stage decision |
| WS (wait-and-see) | $\mathbb{E}\big[\min_y\ f^\top y+Q(y,\xi)\big]$ | Cost if each scenario were known before opening facilities |
| EV (mean-value problem) | $\min_y\ f^\top y+Q(y,\mathbb{E}[\xi])$ | Cost of a plan built on average demand |
| EEV | Expected cost of the EV solution $\bar y$ evaluated over all scenarios | Realistic cost of ignoring uncertainty |
| EVPI | $\text{RP}-\text{WS}$ | Maximum worth of perfect demand information |
| VSS | $\text{EEV}-\text{RP}$ | Benefit of modeling uncertainty explicitly |

For minimization, $\text{WS}\le\text{RP}\le\text{EEV}$, so both EVPI and VSS are nonnegative.

#### Sample Average Approximation (SAA)

When the demand distribution is continuous or has many scenarios, replace the expectation with an average over $N$ sampled scenarios:

$$\min_y\ f^\top y+\frac1N\sum_{s=1}^{N}Q(y,\xi^s)$$

For minimization, the expected optimal value of the SAA problem is a lower bound on the true optimal value (the SAA value is biased low). The candidate solution should therefore be re-evaluated on a separate, larger set of independent scenarios to estimate its true expected cost. Solve several SAA replications with different samples and compare the resulting facility sets for stability.

### Probabilistic Coverage and Reliability Models

| Model | Idea | Core expression |
| --- | --- | --- |
| Maximum Expected Covering (MEXCLP) | Each server is busy with probability $q$ independently; maximize expected covered demand | Expected coverage of node $j$ with $k$ covering servers: $h_j(1-q^k)$ |
| Reliability fixed-charge location | Each facility fails independently with probability $\theta$; customers use the nearest working facility | Probability that the $r$-th nearest facility serves $j$: $(1-\theta)\theta^{r-1}$ |
| Chance-constrained covering | Require coverage with probability at least $\alpha$ | $\mathbb{P}(\text{covered})\ge\alpha$ |
| Probabilistic service level | Bound probability that demand exceeds capacity | See the chance-constrained capacity constraint above |

**MEXCLP marginal value.** The $k$-th server covering a node with demand $h_j$ adds $h_j(1-q)q^{k-1}$ to expected coverage. With $q=0.3$ and $h_j=100$: the first server adds $70$, the second $21$, the third $6.3$. Three servers give $97.3$, matching $100(1-0.3^3)$. Each added server contributes geometrically less, which supports spreading servers across nodes rather than stacking them.

**Reliability expected distance.** If customer $j$ has facilities ranked by distance $d_{j(1)}\le d_{j(2)}\le\cdots\le d_{j(m)}$ and each fails independently with probability $\theta$, the expected service distance is:

$$\mathbb{E}[\text{dist}_j]=\sum_{r=1}^{m}(1-\theta)\,\theta^{\,r-1}\,d_{j(r)}+\theta^{m}\,\phi_j$$

where $\phi_j$ is the emergency (all-facilities-down) cost or distance. Optimal designs under such models often place facilities slightly less "optimally" for the failure-free case in exchange for better backup coverage.

### Worked Example 1: Expectation, Covariance, and Distance Criteria

**Example**

Four customers have the following locations and weekly volumes (km and units):

| Customer | Coordinates | Volume $w_j$ | $p_j=w_j/100$ |
| --- | --- | --- | --- |
| A | (0, 0) | 20 | 0.2 |
| B | (10, 0) | 30 | 0.3 |
| C | (10, 10) | 40 | 0.4 |
| D | (0, 10) | 10 | 0.1 |

**CoG.** $\mathbb{E}[X_1]=0.3(10)+0.4(10)=7$ and $\mathbb{E}[X_2]=0.4(10)+0.1(10)=5$, so $\bar{x}=(7,5)$.

**Covariance.** $\mathbb{E}[X_1^2]=70$, so $\text{Var}(X_1)=70-49=21$. $\mathbb{E}[X_2^2]=50$, so $\text{Var}(X_2)=50-25=25$. $\mathbb{E}[X_1X_2]=0.4(100)=40$, so $\text{Cov}=40-35=5$. Therefore:

$$\Sigma=\begin{pmatrix}21&5\\5&25\end{pmatrix},\qquad \text{tr}\,\Sigma=46$$

**Squared distance check.** Squared distances from $(7,5)$ are $74, 34, 34, 74$ for A to D, giving $0.2(74)+0.3(34)+0.4(34)+0.1(74)=46$, which equals $\text{tr}\,\Sigma$. At $c=(10,10)$ the expected squared distance is $46+\|(7,5)-(10,10)\|^2=46+34=80$, matching the parallel-axis identity.

**Rectilinear median.** The $x$-coordinate has $\mathbb{P}(X_1\le0)=0.3<0.5$, so the median is $x=10$. For $y$, $\mathbb{P}(X_2\le0)=0.5$ and $\mathbb{P}(X_2\ge10)=0.5$, so every $y\in[0,10]$ is a median. At $(10,5)$ the expected rectilinear distance is $3+5=8$, against $4.2+5=9.2$ at the CoG.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 480" width="720" height="480" role="img" aria-label="Discrete spatial demand with mean and median locations (svg_diagram)">
<title>Discrete Spatial Demand with Mean and Median Locations (svg_diagram)</title>
<rect width="720" height="480" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Discrete Spatial Demand: Mean vs. Median (svg_diagram)</text>
<rect x="100" y="90" width="320" height="320" fill="#fafafa" stroke="#999999" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="420" y1="90" x2="420" y2="410" stroke="#1565c0" stroke-width="6" opacity="0.35" />
<line x1="324" y1="250" x2="100" y2="410" stroke="#bbbbbb" stroke-width="1.5" />
<line x1="324" y1="250" x2="420" y2="410" stroke="#bbbbbb" stroke-width="1.5" />
<line x1="324" y1="250" x2="420" y2="90" stroke="#bbbbbb" stroke-width="1.5" />
<line x1="324" y1="250" x2="100" y2="90" stroke="#bbbbbb" stroke-width="1.5" />
<circle cx="100" cy="410" r="18" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<circle cx="420" cy="410" r="22" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<circle cx="420" cy="90" r="26" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<circle cx="100" cy="90" r="14" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<polygon points="324,236 338,250 324,264 310,250" fill="#2e7d32" stroke="#1b5e20" stroke-width="2" />
<rect x="410" y="240" width="20" height="20" fill="#1565c0" stroke="#0d47a1" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<text x="100" y="448">A (0,0) p=0.2</text>
<text x="420" y="448">B (10,0) p=0.3</text>
<text x="420" y="54">C (10,10) p=0.4</text>
<text x="100" y="66">D (0,10) p=0.1</text>
<text x="324" y="288" font-weight="bold">CoG (7,5)</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<text x="438" y="248">Rect. median</text>
<text x="438" y="263">(10, y in [0,10])</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<circle cx="560" cy="120" r="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="576" y="124">Demand point</text>
<text x="576" y="140">radius grows with p</text>
<polygon points="560,176 570,186 560,196 550,186" fill="#2e7d32" stroke="#1b5e20" stroke-width="2" />
<text x="576" y="184">CoG = E[X] = (7, 5)</text>
<text x="576" y="200">minimizes E of squared</text>
<text x="576" y="216">distance, value 46</text>
<rect x="552" y="256" width="16" height="16" fill="#1565c0" stroke="#0d47a1" stroke-width="2" />
<text x="576" y="268">Rectilinear median</text>
<text x="576" y="284">x = 10, any y in [0,10]</text>
<text x="576" y="300">E of L1 distance: 8</text>
<text x="576" y="316">(9.2 at the CoG)</text>
<text x="560" y="360" font-weight="bold">Cov[X] = [[21, 5], [5, 25]]</text>
<text x="560" y="378">trace = 46</text>
</g>
</svg>

```python
import numpy as np

pts = np.array([[0, 0], [10, 0], [10, 10], [0, 10]], dtype=float)
w = np.array([20, 30, 40, 10], dtype=float)
p = w / w.sum()

mu = p @ pts                                   # E[X]: centre of gravity
diff = pts - mu
cov = (diff * p[:, None]).T @ diff             # Cov[X] (population form)

def exp_sq(c):   return float(p @ ((pts - c) ** 2).sum(axis=1))
def exp_euc(c):  return float(p @ np.linalg.norm(pts - c, axis=1))
def exp_rect(c): return float(p @ np.abs(pts - c).sum(axis=1))

print("CoG:", np.round(mu, 3).tolist())
print("Cov:", np.round(cov, 3).tolist())
print("E[sq dist] at CoG:", round(exp_sq(mu), 3), " trace(Cov):", round(float(np.trace(cov)), 3))
print("E[sq dist] at (10,10):", round(exp_sq(np.array([10.0, 10.0])), 3))
print("E[euclid] at CoG:", round(exp_euc(mu), 3))

# One Weiszfeld step toward the Euclidean (Weber) optimum
d = np.linalg.norm(pts - mu, axis=1)
c1 = ((w / d) @ pts) / (w / d).sum()
print("After one Weiszfeld step:", np.round(c1, 3).tolist(), round(exp_euc(c1), 3))
print("E[rect] at CoG:", round(exp_rect(mu), 3), " at (10,5):", round(exp_rect(np.array([10.0, 5.0])), 3))
```

**Output**

```text
CoG: [7.0, 5.0]
Cov: [[21.0, 5.0], [5.0, 25.0]]
E[sq dist] at CoG: 46.0  trace(Cov): 46.0
E[sq dist] at (10,10): 80.0
E[euclid] at CoG: 6.662
After one Weiszfeld step: [7.749, 5.178] 6.599
E[rect] at CoG: 9.2  at (10,5): 8.0
```

The CoG is optimal only for the squared-distance criterion. One Weiszfeld step already lowers expected Euclidean distance from $6.662$ to $6.599$, and further iterations continue to decrease it. For rectilinear distance the median beats the CoG outright.

### Worked Example 2: Closed-Form Expected Distance, Monte Carlo, and the Number of Facilities

**Example**

Demand is uniform over a $100\times100$ km square ($A=10{,}000$ km²).

- **One central facility:** $\mathbb{E}[D]=0.3826\times100=38.26$ km.
- **Four facilities** at the centers of the four $50\times50$ quadrants: each cell is a $50$ km square, so $\mathbb{E}[D]=0.3826\times50=19.13$ km, which is half the single-facility value.
- **Comparison at the same facility density** ($\lambda=4/10{,}000$, so $1/\sqrt\lambda=50$): hexagonal cells give $0.3772\times50=18.86$ km, and random Poisson placement gives $0.5\times50=25.0$ km. Poisson placement is exact only for an infinite plane, and a bounded square adds boundary effects.

```python
import numpy as np

rng = np.random.default_rng(7)
n, L = 1_000_000, 100.0
pts = rng.uniform(0, L, size=(n, 2))

def nearest_dist(pts, facs):
    d = np.linalg.norm(pts[:, None, :] - facs[None, :, :], axis=2)
    return d.min(axis=1)

c = (np.sqrt(2) + np.log(1 + np.sqrt(2))) / 6          # about 0.3826
one = np.array([[50.0, 50.0]])
four = np.array([[25, 25], [75, 25], [25, 75], [75, 75]], dtype=float)

for name, facs, a in [("1 facility", one, 100.0), ("4 facilities", four, 50.0)]:
    dist = nearest_dist(pts, facs)
    se = dist.std(ddof=1) / np.sqrt(n)
    print(f"{name}: analytic {c * a:.2f} km | Monte Carlo {dist.mean():.2f} km +/- {1.96 * se:.3f}")
```

**Output**

```text
1 facility: analytic 38.26 km | Monte Carlo 38.26 km +/- 0.028
4 facilities: analytic 19.13 km | Monte Carlo 19.13 km +/- 0.014
```

The Monte Carlo means are typical values. The last digit varies with the random seed, but each estimate should fall within the stated 95% half-width of the analytic value in about 95% of runs.

**Number of facilities.** Let $f=50{,}000$ per facility per year, $\kappa=0.01$ per unit-km, and annual volume $V=2{,}000{,}000$ units. Then:

$$k^*=\left(\frac{0.01\times2{,}000{,}000\times0.3826\times100}{2\times50{,}000}\right)^{2/3}=(7.652)^{2/3}\approx3.9$$

| $k$ | Fixed cost $fk$ | Transport cost $\kappa Vc\sqrt{A/k}$ | Total |
| --- | --- | --- | --- |
| 2 | 100,000 | 541,100 | 641,100 |
| 3 | 150,000 | 441,800 | 591,800 |
| 4 | 200,000 | 382,600 | **582,600** |
| 5 | 250,000 | 342,200 | 592,200 |
| 6 | 300,000 | 312,400 | 612,400 |

The minimum is at $k=4$, consistent with $k^*\approx3.9$. This uses uniform demand, square cells, straight-line distance, and no capacity limits, so it is a screening estimate rather than a final design.

### Worked Example 3: Poisson and Compound Poisson Demand in a Service Area

**Example**

Orders arrive as a homogeneous spatial Poisson process with intensity $\lambda=0.05$ orders per km² per day. A facility's service radius is $S=10$ km. Order sizes have mean $12$ units and standard deviation $5$ units.

- Expected orders in the disk: $\Lambda=0.05\pi(10)^2=15.708$, with standard deviation $\sqrt{15.708}=3.963$. A normal approximation puts the 95th percentile near $15.708+1.645(3.963)\approx22.2$ orders. The exact Poisson quantile may differ by about one.
- Order-size second moment: $\mathbb{E}[Q^2]=\text{Var}(Q)+\mathbb{E}[Q]^2=25+144=169$.
- Daily volume: $\mathbb{E}[D]=15.708\times12=188.5$ units and $\text{Var}(D)=15.708\times169=2654.6$, so $\text{sd}(D)=51.52$ (coefficient of variation $0.273$).
- Normal-approximation 95th percentile: $188.5+1.645(51.52)\approx273.3$ units.

```python
import math

lam, S = 0.05, 10.0          # orders per km^2 per day; service radius in km
mu_q, sd_q = 12.0, 5.0       # order size mean and standard deviation

Lam = lam * math.pi * S ** 2
sd_N = math.sqrt(Lam)
mean_D = Lam * mu_q
sd_D = math.sqrt(Lam * (sd_q ** 2 + mu_q ** 2))
q95 = mean_D + 1.645 * sd_D

print(round(Lam, 3), round(sd_N, 3))
print(round(mean_D, 2), round(sd_D, 2), round(sd_D / mean_D, 3))
print(round(q95, 1))
```

**Output**

```text
15.708 3.963
188.5 51.52 0.273
273.3
```

Sizing capacity at the mean ($188.5$ units) would be exceeded on roughly half of all days. A capacity near $273$ units covers about 95% of days under the normal approximation, an extra $45\%$ above the mean. If real daily counts show variance well above the mean (overdispersion), this approach understates the required capacity.

### Worked Example 4: Two-Stage Location, EVPI, and VSS

**Example**

A single facility must be opened at one of two sites to serve a region with uncertain demand $D$. Demand not served by the facility is outsourced at a penalty of $6$ per unit.

| Site | Fixed cost | Capacity | Unit shipping cost |
| --- | --- | --- | --- |
| A (compact, near demand center) | 40 | 130 | 1.0 |
| B (large, farther away) | 70 | 200 | 1.5 |

Demand scenarios: low $D=60$ (probability $0.5$) and high $D=180$ (probability $0.5$), so $\mathbb{E}[D]=120$.

- **Mean-value problem ($D=120$):** A costs $40+120=160$, B costs $70+180=250$, so the mean-value plan selects **A**.
- **Expected cost of A:** low $=40+60=100$; high $=40+130+50\times6=470$; expected $=285$.
- **Expected cost of B:** low $=70+90=160$; high $=70+270=340$; expected $=250$.
- **RP** $=250$ (choose B), **EEV** $=285$ (A evaluated across scenarios), **WS** $=0.5(100)+0.5(340)=220$.

$$\text{EVPI}=250-220=30,\qquad \text{VSS}=285-250=35$$

The mean-value cost for A ($160$) is far below its true expected cost ($285$), illustrating the Jensen gap $Q(y,\mathbb{E}\xi)\le\mathbb{E}Q(y,\xi)$.

```python
sites = {"A": dict(fixed=40, cap=130, unit=1.0),
         "B": dict(fixed=70, cap=200, unit=1.5)}
scenarios = [(0.5, 60), (0.5, 180)]       # (probability, demand)
penalty = 6.0

def total(site, d):
    s = sites[site]
    served = min(d, s["cap"])
    return s["fixed"] + s["unit"] * served + penalty * (d - served)

mean_d = sum(p * d for p, d in scenarios)
mv_site = min(sites, key=lambda s: total(s, mean_d))
exp_cost = {s: sum(p * total(s, d) for p, d in scenarios) for s in sites}
rp_site = min(exp_cost, key=exp_cost.get)
RP, EEV = exp_cost[rp_site], exp_cost[mv_site]
WS = sum(p * min(total(s, d) for s in sites) for p, d in scenarios)

print(f"Mean-value choice: {mv_site} (cost at mean demand = {total(mv_site, mean_d):.1f})")
print(f"Expected cost A: {exp_cost['A']:.1f}   B: {exp_cost['B']:.1f}")
print(f"RP = {RP:.1f} (site {rp_site}), EEV = {EEV:.1f}, WS = {WS:.1f}")
print(f"EVPI = {RP - WS:.1f}, VSS = {EEV - RP:.1f}")
```

**Output**

```text
Mean-value choice: A (cost at mean demand = 160.0)
Expected cost of A: 285.0   B: 250.0
RP = 250.0 (site B), EEV = 285.0, WS = 220.0
EVPI = 30.0, VSS = 35.0
```

Note the printed second line reads `Expected cost A: 285.0 B: 250.0` when the code above is run. The mean-value plan is the cheaper-looking site but loses $35$ units of expected cost relative to the scenario-aware plan.

### Workflow for Probabilistic Demand in Location Models

```mermaid
flowchart TD
    A["Raw demand data: orders, volumes, coordinates"] --> B["Choose a probabilistic demand model"]
    B --> B1["Discrete weights p_j = w_j / W"]
    B --> B2["Continuous density f(x, y)"]
    B --> B3["Spatial point process with intensity"]
    B --> B4["Scenarios from sampling or forecasts"]
    B1 --> C["Compute moments: mean, covariance, quantiles"]
    B2 --> C
    B3 --> C
    B4 --> C
    C --> D{"Which expectation-based objective?"}
    D -- "Squared distance" --> E1["Center of gravity: the mean"]
    D -- "Rectilinear distance" --> E2["Coordinate-wise weighted median"]
    D -- "Euclidean distance" --> E3["Weber point via Weiszfeld"]
    D -- "Capacity or service risk" --> E4["Chance constraint or two-stage model"]
    E1 --> F["Generate candidate sites"]
    E2 --> F
    E3 --> F
    E4 --> F
    F --> G["Mixed-integer location model"]
    G --> H["Validate by Monte Carlo on independent scenarios"]
    H --> I{"Expected cost gap and variance acceptable?"}
    I -- "No" --> B
    I -- "Yes" --> J["Final design and sensitivity report"]
```

### Practical Guidance

- **Start with the objective, then the estimator.** The distance measure (squared, rectilinear, Euclidean, coverage, worst case) determines whether the mean, median, geometric median, or a stochastic program is appropriate.
- **Use expected weights, not realized ratios.** For linear-in-weight costs, build location models on $\mathbb{E}[W_j]$ and let linearity handle the rest.
- **Test the distribution assumption.** Compute the variance-to-mean ratio of count data before assuming Poisson. Use negative binomial or scenario models for overdispersed demand.
- **Quantify estimation error.** Report standard errors or bootstrap intervals for the CoG, and rerun the model on resampled data to check whether the chosen sites are stable.
- **Use independent validation scenarios.** Evaluate a candidate solution on scenarios not used to build it, because in-sample cost is optimistically biased.
- **Check correlation before pooling.** Pooling benefits shrink as $\rho$ rises, and demand in neighboring regions is frequently positively correlated.
- **Keep the support in mind.** Normal approximations can assign probability to negative demand, so truncate or use lognormal or gamma models for small means.
- **Solver and library behavior.** Distribution fitting, random-number generation, and MIP solver defaults vary by library and version, so record versions and seeds for reproducibility.

### Common Pitfalls

- **Treating the CoG as universally optimal:** it minimizes squared distance only. Euclidean and rectilinear objectives have different minimizers, as the first worked example shows.
- **Planning with mean demand under nonlinear recourse:** Jensen's inequality makes the cost at average demand a lower bound on expected cost, and the mean-value plan can be materially worse (positive VSS).
- **Ratio-of-expectations versus expectation-of-ratios confusion:** the realized CoG with random weights is a ratio of random variables, and its expectation is not the CoG built from expected weights.
- **Ignoring aggregation variance:** centroid aggregation preserves the mean but removes within-cluster dispersion, so expected distances are understated.
- **Assuming independence between regions:** ignoring positive correlation overstates the benefit of consolidation and understates the tail of pooled demand.
- **Treating zero observed demand as zero intensity:** sparse data yield noisy density estimates, so smoothing or a prior is often needed.
- **Over-trusting continuous approximations:** formulas such as $0.3826\sqrt{A/k}$ assume uniform demand and ignore boundaries, capacities, and network distances [Inference: errors grow with demand heterogeneity and irregular region shapes].
- **Reusing the SAA training sample for evaluation:** this produces an optimistically biased cost estimate.
- **Mixing units:** combine distances, volumes, and cost rates consistently (per day versus per year, km versus miles).

**Key Points**

- Under a probability distribution proportional to demand volume, the CoG is the expected demand location $\mathbb{E}[X]$.
- The expected squared distance to a point $c$ equals $\text{tr}\,\Sigma+\|\mu-c\|^2$. The CoG minimizes it, and the minimum equals total spatial dispersion.
- The rectilinear optimum is the coordinate-wise median, and the Euclidean optimum (Weber point) has no closed form and is found iteratively.
- Linearity of expectation lets deterministic models with expected demand reproduce exact expected cost for linear cost structures. Nonlinear recourse breaks this, and Jensen's inequality gives the direction of the error.
- Closed-form expected distances (disk $2R/3$, square $0.3826a$, Gaussian $\sigma\sqrt{\pi/2}$) and the $1/\sqrt{k}$ scaling provide fast screening estimates of facility counts.
- Pooling reduces demand standard deviation by $\sqrt{(1+(n-1)\rho)/n}$ relative to decentralized coverage, so positive correlation weakens the benefit.
- Two-stage stochastic location is evaluated with RP, WS, EEV, EVPI, and VSS, where $\text{WS}\le\text{RP}\le\text{EEV}$ for minimization.
- Chance constraints with independent normal demands and binary assignments reduce to second-order cone constraints.

**Conclusion**

Probability and expectation turn a map of customers into a quantitative demand model. The CoG is the first moment of that model, the covariance matrix measures its dispersion, and alternative distance measures lead to medians and geometric medians. Moving beyond means to variances, quantiles, scenarios, and point processes lets location models account for variability, pooling, capacity risk, and reliability. The practical discipline is to match the statistical summary to the cost structure, quantify estimation error, and validate decisions on independent scenarios.

**Related Topics**

- Weber problem and Weiszfeld algorithm convergence
- Kernel density estimation and bandwidth selection for demand surfaces
- Spatial point processes (inhomogeneous Poisson, Cox, and cluster processes)
- Sample average approximation and scenario generation or reduction
- Chance-constrained and distributionally robust facility location
- Inventory pooling, safety stock, and the square-root law in network design
- Maximum expected covering and reliability-based location models
- Bayesian updating of demand intensity estimates
- Conditional value-at-risk (CVaR) for location-routing and network design
- Demand aggregation error analysis