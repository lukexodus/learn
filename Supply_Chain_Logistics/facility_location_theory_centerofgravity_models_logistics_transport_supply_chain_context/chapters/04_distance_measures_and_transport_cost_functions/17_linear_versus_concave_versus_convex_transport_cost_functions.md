## Linear Versus Concave Versus Convex Transport Cost Functions

### Overview

A **transport cost function** maps the distance (or generalized separation) over which a shipment moves, and often also the shipment size, to the monetary cost of moving it. In facility location theory, the shape of this function determines where the optimal facility sits, whether facilities cluster or spread out, and whether a Center-of-Gravity (Weber-type) solution is optimal or merely a starting point.

Three shape classes dominate the theory:

- **Linear:** cost grows in direct proportion to distance.
- **Concave:** cost grows with distance at a decreasing rate (economies of distance, or "tapering" rates).
- **Convex:** cost grows with distance at an increasing rate (diseconomies of distance, such as congestion, penalty, or time-window effects).

The shape can be defined along two different axes, and the two must be kept apart:

1. **Distance axis:** cost as a function of haul distance $d$ for a fixed load, written $c(d)$.
2. **Volume axis:** cost as a function of shipment weight or quantity $q$ for a fixed distance, written $c(q)$.

**Key Points**

- Linear distance cost gives the classical Weber problem, which is convex and has a unique minimizer (with exceptions for collinear data).
- Concave distance cost makes the total-cost objective non-convex, favours extreme or "corner" solutions, and tends to make the optimum coincide with a demand or supply point.
- Convex distance cost penalizes long hauls, produces interior and more dispersed solutions, and pulls the optimum toward a balance of distances.
- Concavity along the volume axis (economies of scale in shipment size) drives consolidation, hub formation, and facility clustering.
- The shape is an empirical modelling choice. Real tariffs are often piecewise and mix shapes, so behaviour should be checked against the actual rate structure.

### Formal Definitions

Let $c:\mathbb{R}_{\ge 0}\to\mathbb{R}_{\ge 0}$ be a transport cost function of distance $d$, with $c(0)=0$ or $c(0)=F\ge 0$ (a fixed terminal cost).

**Linear (or affine):**

$$c(d)=F+t\,d,\qquad t>0$$

**Concave:** for all $d_1,d_2\ge 0$ and $\lambda\in[0,1]$,

$$c\big(\lambda d_1+(1-\lambda)d_2\big)\ \ge\ \lambda\,c(d_1)+(1-\lambda)\,c(d_2)$$

For differentiable $c$, this means $c''(d)\le 0$ (marginal cost per unit distance is non-increasing).

**Convex:** the inequality above is reversed, so $c''(d)\ge 0$ (marginal cost per unit distance is non-decreasing).

Linear functions are the boundary case that is both concave and convex. A function with a fixed charge $F>0$ at $d=0^+$ but zero cost at $d=0$ is discontinuous and is neither, which matters in practice for terminal handling charges.

### Common Parametric Forms

| Class | Form | Parameters | Notes |
| --- | --- | --- | --- |
| Linear | $c(d)=t\,d$ | $t$ | Classical Weber assumption |
| Affine | $c(d)=F+t\,d$ | $F,t$ | Fixed terminal cost plus linear haul |
| Concave power | $c(d)=a\,d^{\gamma},\ 0<\gamma<1$ | $a,\gamma$ | Smooth tapering rate |
| Concave logarithmic | $c(d)=a\ln(1+d/d_0)$ | $a,d_0$ | Rapid initial growth, then flattening |
| Concave piecewise-linear | tapering rate blocks | breakpoints, rates | Typical of real tariffs |
| Convex power | $c(d)=a\,d^{\gamma},\ \gamma>1$ | $a,\gamma$ | Smooth escalating cost |
| Convex quadratic | $c(d)=t\,d+\tfrac{1}{2}\kappa\,d^2$ | $t,\kappa$ | Congestion or fuel/time penalty |
| Convex piecewise-linear | escalating rate blocks | breakpoints, rates | Overtime, zone surcharges |

The exponent $\gamma$ is the **elasticity of cost with respect to distance**, $\varepsilon_c=d\,c'(d)/c(d)$. For the power forms, $\varepsilon_c=\gamma$ everywhere: $\gamma<1$ means cost rises less than proportionally with distance, and $\gamma>1$ means more than proportionally.

### Qualitative Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Transport Cost Shapes Versus Distance (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Transport Cost Shapes Versus Distance (svg_diagram)</text>
<line x1="70" y1="330" x2="600" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />
<text x="62" y="334" text-anchor="end" font-size="11" fill="currentColor">0</text>
<text x="70" y="346" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="600" y="346" text-anchor="middle" font-size="11" fill="currentColor">D</text>
<text x="335" y="372" text-anchor="middle" font-size="12" fill="currentColor">Distance d</text>
<text x="26" y="190" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 26 190)">Transport cost c(d)</text>
<line x1="70" y1="330" x2="600" y2="50" stroke="#2ca02c" stroke-width="2.5" />
<polyline fill="none" stroke="#1f77b4" stroke-width="2.5" points="70,330 123,210 176,152 229,118 282,96 335,82 388,72 441,64 494,58 547,54 600,50" />
<polyline fill="none" stroke="#d62728" stroke-width="2.5" points="70,330 123,325 176,316 229,303 282,286 335,266 388,242 441,214 494,181 547,144 600,50" />
<line x1="90" y1="68" x2="116" y2="68" stroke="#1f77b4" stroke-width="2.5" />
<text x="122" y="72" font-size="11" fill="currentColor">Concave (gamma = 0.5)</text>
<line x1="90" y1="88" x2="116" y2="88" stroke="#2ca02c" stroke-width="2.5" />
<text x="122" y="92" font-size="11" fill="currentColor">Linear</text>
<line x1="90" y1="108" x2="116" y2="108" stroke="#d62728" stroke-width="2.5" />
<text x="122" y="112" font-size="11" fill="currentColor">Convex (gamma = 2)</text>
</svg>

All three curves are scaled to reach the same cost at the maximum distance $D$, so the figure compares shape only. Below that point, the concave curve lies above the line and the convex curve lies below it.

### Distance-Axis Shapes

#### Linear Cost

With $c(d)=t\,d$, the cost of shipping weight $w$ over Euclidean distance $\|x-a_i\|$ is $t\,w\,\|x-a_i\|$. The single-facility minisum problem is

$$\min_{x\in\mathbb{R}^2}\ \sum_{i=1}^{n} w_i\,t_i\,\|x-a_i\|$$

(the Weber problem, with $t_i$ the rate for flow $i$).

- The objective is convex because each term is a norm, and a nonnegative weighted sum of convex functions is convex.
- The optimum is generally unique unless all demand points are collinear.
- It is solved by the Weiszfeld iteration, which is an inverse-distance-weighted center of gravity.
- The **majority (dominance) property** holds: if one demand point carries at least half of the total weight, the optimum is at that point.
- Under rectilinear distance, the problem separates by coordinate and the optimum is a weighted median in each coordinate, which lies at demand-point coordinates.

The Weiszfeld update is

$$x^{(k+1)}=\frac{\sum_i \dfrac{w_i}{\|x^{(k)}-a_i\|}\,a_i}{\sum_i \dfrac{w_i}{\|x^{(k)}-a_i\|}}$$

The iteration needs special handling if an iterate lands exactly on a demand point.

#### Concave Cost

With $c(d)=a\,d^{\gamma}$, $0<\gamma<1$, the problem becomes

$$\min_{x}\ \sum_i w_i\,a\,\|x-a_i\|^{\gamma}$$

- Each term $\|x-a_i\|^{\gamma}$ is concave in the distance, so the objective is generally **non-convex** and may have several local minima.
- The cost curve rises steeply near each demand point and flattens far away, so the objective has a sharp "cusp" at each $a_i$.
- Because moving a short distance away from a demand point is expensive per unit, while moving further costs relatively little more, **local minima tend to sit at the demand points themselves**.
- A known result in this setting is that, for a sufficiently concave and non-decreasing cost on a network, an optimal single-facility location can be found among the vertices (nodes) of the network, so only nodes need to be evaluated. This result applies to the minisum objective with concave cost functions on network edges; verify the exact conditions before relying on it.
- The practical consequence is that a Center-of-Gravity or Weiszfeld calculation is not reliable. A discrete search over candidate points is safer.

**Interpretation:** concave cost represents **economies of distance** (tapering rates), where terminal and handling costs are spread over longer hauls so each extra kilometre costs less. This produces a pull toward locating at, or very near, major sources and markets.

#### Convex Cost

With $c(d)=t\,d+\tfrac12\kappa d^2$ or $c(d)=a\,d^{\gamma}$ with $\gamma>1$,

$$\min_{x}\ \sum_i w_i\,a\,\|x-a_i\|^{\gamma},\qquad \gamma>1$$

- The objective is strictly convex for $\gamma>1$ when the points are not all identical, so the minimizer is unique and has no cusps.
- The optimum is an interior point and is not drawn to demand points.
- For $\gamma=2$ (squared Euclidean distance), the optimum is the exact weighted centroid:

$$x^*=\frac{\sum_i w_i\,a_i}{\sum_i w_i}$$

This is the **classical center of gravity** (gravity problem) in closed form, with no iteration.

- As $\gamma\to\infty$, the objective approaches a minimax (center) problem that minimizes the longest distance, so large $\gamma$ spreads facilities to protect remote customers.

**Interpretation:** convex cost represents **diseconomies of distance**, such as driver-hour limits and overtime, congestion, rising risk and damage exposure, perishability penalties, and time-definite service surcharges. It favours balanced, equity-oriented configurations.

#### Summary of Distance-Axis Effects

| Property | Concave | Linear | Convex |
| --- | --- | --- | --- |
| Objective curvature | Non-convex | Convex | Strictly convex ($\gamma>1$) |
| Local minima | Many, at demand points | Typically one | One |
| Typical optimum location | At or near a demand point | Weber point (median-like) | Interior, centroid-like |
| Solution method | Discrete or global search | Weiszfeld, convex solvers | Closed form or gradient |
| Treatment of far demand | Cheap to serve | Proportional | Heavily penalized |
| Effect on facility count | Fewer, concentrated | Intermediate | More, dispersed |

### Volume-Axis Shapes (Economies of Scale in Shipment Size)

Transport cost per shipment also depends on load $q$. Typical forms are:

- **Concave in volume:** $c(q)=a\,q^{\theta}$ with $0<\theta<1$, or a tapering tariff such as full-truckload versus less-than-truckload breaks. Larger consignments cost less per unit.
- **Linear in volume:** $c(q)=r\,q$, constant per-unit rate.
- **Convex in volume:** capacity-limited modes where extra units trigger a second vehicle or a premium (expedited or overflow capacity).

Concavity in volume is the reason for **consolidation**: shipping a combined flow on a shared leg is cheaper than shipping its components separately. This is the foundation of hub-and-spoke, cross-dock, and warehouse consolidation logic. In network design it yields concave-cost flow problems, which are NP-hard in general and often solved with heuristics or mixed-integer formulations with fixed charges.

```mermaid
flowchart TD
    A["Transport cost structure"] --> B["Distance axis c(d)"]
    A --> C["Volume axis c(q)"]
    B --> B1["Linear: Weber point"]
    B --> B2["Concave: node-biased optimum"]
    B --> B3["Convex: interior, dispersed"]
    C --> C1["Concave: consolidation, hubs"]
    C --> C2["Linear: no scale effect"]
    C --> C3["Convex: capacity premium, split shipments"]
```

### Worked Examples

#### Example 1: One-Dimensional Corridor with Three Demand Points

Place demand points on a line at positions $0$, $10$, and $30$ with weights $w=(40,40,20)$. Compare the optimal facility position $x\in[0,30]$ under the three cost shapes, using $c(d)=d^{\gamma}$.

**Linear ($\gamma=1$):** the objective is the weighted median problem. Cumulative weights are $40$ at $0$, $80$ at $10$ (out of $100$), so the median is at $x^*=10$. Total cost:

$$40(10)+40(0)+20(20)=800$$

**Convex ($\gamma=2$):** the optimum is the weighted mean:

$$x^*=\frac{40\cdot 0+40\cdot 10+20\cdot 30}{100}=10$$

Total cost: $40(100)+40(0)+20(400)=12{,}000$.

**Concave ($\gamma=0.5$):** evaluate candidate points. At $x=10$:

$$40\sqrt{10}+40\sqrt{0}+20\sqrt{20}=126.49+0+89.44=215.93$$

At $x=0$:

$$40\cdot 0+40\sqrt{10}+20\sqrt{30}=0+126.49+109.54=236.03$$

At $x=30$: $40\sqrt{30}+40\sqrt{20}+0=219.09+178.89=397.98$. The best is $x=10$, a demand point, as the concave theory predicts.

In this symmetric-weight example the three shapes agree. The next example shows them diverging.

#### Example 2: Shapes Diverge on a Line

Demand points at $0$ and $20$ with weights $(60,40)$, so the weight on the first is above one half.

**Linear:** the majority property places the optimum at $x^*=0$. Cost $=40(20)=800$.

**Convex ($\gamma=2$):** $x^*=(60\cdot0+40\cdot20)/100=8$. Cost $=60(64)+40(144)=3{,}840+5{,}760=9{,}600$.

**Concave ($\gamma=0.5$):** compare the two endpoints (candidate demand points). At $x=0$: $40\sqrt{20}=178.89$. At $x=20$: $60\sqrt{20}=268.33$. The optimum is $x^*=0$, the heavy node.

The convex solution moves into the interior toward the lighter node because the squared penalty makes it costly to leave the distant customer very far away. Linear and concave costs both stay at the heavy node.

#### Example 3: Piecewise Tapering Tariff

A carrier charges the following per tonne for a haul of distance $d$ km: $0.50 per km for the first 100 km, $0.35 per km for the next 200 km, and $0.20 per km beyond 300 km.

The marginal rate is non-increasing, so the cost function is concave piecewise linear:

$$c(d)=\begin{cases}0.50\,d & 0\le d\le100\\ 50+0.35(d-100) & 100<d\le300\\ 120+0.20(d-300) & d>300\end{cases}$$

Evaluating gives $c(100)=\$50$, $c(300)=\$120$, $c(500)=\$160$. The average cost per km falls from $0.50 at 100 km to $0.40 at 300 km to $0.32 at 500 km, which is the signature of economies of distance. A location model using this tariff should be solved over candidate nodes, since the objective inherits non-convexity.

#### Example 4: Escalating Rate Convex Tariff

A last-mile operator charges $1.00 per km up to 20 km, $1.60 per km from 20 to 40 km, and $2.50 per km beyond 40 km, reflecting driver overtime and failed-delivery risk.

$$c(d)=\begin{cases}1.00\,d & d\le 20\\ 20+1.60(d-20) & 20<d\le 40\\ 52+2.50(d-40) & d>40\end{cases}$$

The marginal rate is increasing, so $c$ is convex piecewise linear. The average cost rises from $1.00 per km at 20 km to $1.30 per km at 40 km. A model using this tariff is a convex program and can be solved by standard convex or linear programming after piecewise-linear reformulation.

### Effect on Center-of-Gravity Solutions

The center-of-gravity (centroid) method is the exact optimizer only for the quadratic ($\gamma=2$) case. For other shapes it is an approximation or an initial guess.

| Cost shape | Is the weighted centroid optimal? | Better method |
| --- | --- | --- |
| Quadratic ($\gamma=2$) | Yes, exactly | Closed-form centroid |
| Linear ($\gamma=1$) | No; centroid is biased toward heavy and distant points | Weiszfeld iteration |
| Concave ($\gamma<1$) | No; may be far from any local minimum | Enumerate candidate nodes, global search |
| Convex ($1<\gamma<2$) | Approximate | Iteratively reweighted centroid |
| Convex ($\gamma>2$) | Approximate; closer to minimax behaviour | Gradient or convex solver |

A general iterative reweighting rule for $\min\sum_i w_i\|x-a_i\|^{\gamma}$ with $\gamma>1$ is

$$x^{(k+1)}=\frac{\sum_i w_i\,\|x^{(k)}-a_i\|^{\gamma-2}\,a_i}{\sum_i w_i\,\|x^{(k)}-a_i\|^{\gamma-2}}$$

For $\gamma=2$ the weights are constant and the update returns the centroid in one step. For $\gamma=1$ it reduces to the Weiszfeld update. For $\gamma<1$ the same formula is not guaranteed to converge to a global minimum, and weights blow up near demand points.

### Effect on Multi-Facility and Network Design

- **Concave volume cost** favours **fewer, larger facilities** and strong consolidation, because the cost of an additional facility's fixed charge outweighs the haul savings.
- **Concave distance cost** favours **long inbound hauls to a central point** followed by shorter outbound hauls, since long hauls are comparatively cheap.
- **Convex distance cost** favours **more facilities, closer to demand**, because long hauls become disproportionately costly.
- **Mixed structures** are common: inbound bulk movement is concave in volume and distance, while last-mile delivery is convex in distance. This is the economic rationale behind two-tier networks with regional hubs and local depots.

The classical **trade-off between inventory and transportation** illustrates the interaction. With concave transport cost, consolidation reduces transport spending but raises inventory through pooling distance, while convex last-mile cost reduces service-area radius and pushes toward more local stock points.

### Implementation

#### Solving the Single-Facility Problem under Different Shapes (Python)

```python
import numpy as np
from scipy.optimize import minimize

def total_cost(x, A, w, gamma):
    d = np.linalg.norm(A - x, axis=1)
    return float(np.sum(w * d ** gamma))

def generalized_weiszfeld(A, w, gamma, x0=None, max_iter=500, tol=1e-9, eps=1e-12):
    A = np.asarray(A, dtype=float)
    w = np.asarray(w, dtype=float)
    x = (w[:, None] * A).sum(axis=0) / w.sum() if x0 is None else np.asarray(x0, float)
    for _ in range(max_iter):
        d = np.maximum(np.linalg.norm(A - x, axis=1), eps)
        k = w * d ** (gamma - 2.0)
        x_new = (k[:, None] * A).sum(axis=0) / k.sum()
        if np.linalg.norm(x_new - x) < tol:
            return x_new
        x = x_new
    return x

def best_over_nodes_and_starts(A, w, gamma, n_starts=30, seed=0):
    rng = np.random.default_rng(seed)
    lo, hi = A.min(axis=0), A.max(axis=0)
    cands = [a for a in A]
    for _ in range(n_starts):
        x0 = rng.uniform(lo, hi)
        res = minimize(total_cost, x0, args=(A, w, gamma), method="Nelder-Mead")
        cands.append(res.x)
    return min(cands, key=lambda x: total_cost(x, A, w, gamma))

A = np.array([[0.0, 0.0], [10.0, 0.0], [0.0, 10.0]])
w = np.array([10.0, 20.0, 30.0])

for gamma in (0.5, 1.0, 2.0):
    if gamma >= 1.0:
        x = generalized_weiszfeld(A, w, gamma)
    else:
        x = best_over_nodes_and_starts(A, w, gamma)
    print(gamma, np.round(x, 3), round(total_cost(x, A, w, gamma), 3))
```

**Output**

For $\gamma=2$ the result is the exact centroid $(3.333,\,5.0)$, and for $\gamma=1$ the majority property applies because the node at $(0,10)$ carries half of the total weight ($30$ of $60$), so the optimum is that node, $(0,\,10)$. The Weiszfeld iteration converges toward that point slowly and may stop short of it within the tolerance. For $\gamma=0.5$ the search returns a demand point, here the heaviest one at $(0,\,10)$. Exact printed digits depend on solver settings and SciPy version.

The code uses a discrete-plus-multistart strategy for $\gamma<1$ because gradient and fixed-point methods can stall at cusps. For production-scale problems on a road network, enumerate candidate nodes using a shortest-path distance matrix instead of Euclidean norms.

#### Piecewise Tariff as a Reusable Function (Python)

```python
import numpy as np

def piecewise_cost(d, breaks, rates, fixed=0.0):
    """breaks: increasing cumulative distance thresholds, e.g. [100, 300]
       rates:  per-km rate for each block, len(rates) == len(breaks) + 1"""
    d = np.asarray(d, dtype=float)
    edges = np.concatenate(([0.0], breaks, [np.inf]))
    cost = np.full_like(d, fixed, dtype=float)
    for lo, hi, r in zip(edges[:-1], edges[1:], rates):
        cost += r * np.clip(np.minimum(d, hi) - lo, 0.0, None)
    return cost

def classify_shape(rates):
    r = np.asarray(rates, dtype=float)
    if np.all(np.diff(r) <= 0) and np.any(np.diff(r) < 0):
        return "concave"
    if np.all(np.diff(r) >= 0) and np.any(np.diff(r) > 0):
        return "convex"
    if np.allclose(r, r[0]):
        return "linear"
    return "mixed"

print(piecewise_cost([100, 300, 500], [100, 300], [0.50, 0.35, 0.20]))
print(classify_shape([0.50, 0.35, 0.20]), classify_shape([1.0, 1.6, 2.5]))
```

**Output**

```plaintext
[ 50. 120. 160.]
concave convex
```

The function reproduces the tapering-tariff worked example, with costs of $50, $120, and $160. The classifier checks the sequence of block rates and returns "mixed" for tariffs that rise and then fall.

### Calibration and Shape Testing

1. **Collect rate data:** carrier tariffs, historical freight invoices, or fleet operating-cost records by haul distance and load.
2. **Fit candidate forms:** estimate $c(d)=a\,d^{\gamma}$ by regressing $\ln c$ on $\ln d$. The slope is $\gamma$ (the distance elasticity of cost). Include fixed-cost terms separately, since a large fixed charge makes a log-log fit show an apparent concave shape even when the marginal rate is constant.
3. **Test the shape:** compare the fitted exponent to $1$ with a confidence interval, or fit a piecewise-linear spline and inspect the sign of rate changes.
4. **Separate axes:** estimate distance and volume effects jointly, for example $\ln c=\alpha+\gamma\ln d+\theta\ln q+\varepsilon$.
5. **Validate out of sample** and check that the fitted function extrapolates plausibly outside observed distances.

```mermaid
flowchart LR
    A["Freight invoices and tariffs"] --> B["Separate fixed and variable cost"]
    B --> C["Log-log regression for gamma and theta"]
    C --> D{"gamma vs 1 significant?"}
    D -->|"gamma < 1"| E["Concave: node-based search"]
    D -->|"gamma ~ 1"| F["Linear: Weiszfeld"]
    D -->|"gamma > 1"| G["Convex: gradient or closed form"]
    E --> H["Validate on hold-out lanes"]
    F --> H
    G --> H
```

### Practical Considerations and Pitfalls

- **Fixed charges mimic concavity.** An affine function $F+td$ has declining average cost per kilometre even though its marginal cost is constant. Treat the fixed term explicitly.
- **Mode mix.** A route can be concave because of switching to a cheaper long-haul mode (rail, sea) at long distances, while each individual mode is roughly linear. The envelope of several linear functions that each apply over a range is concave if the cheapest mode at long distance has a lower variable rate and higher fixed cost.
- **Time-definite service.** Penalties for lateness introduce convexity in transit time even when freight rates are linear in distance.
- **Empty return effects.** Imbalanced flows create asymmetric cost, so a function of one-way distance may understate cost. Treat directionality explicitly.
- **Discontinuities.** Weight breaks, zone-based pricing, and per-shipment minimum charges create steps that are neither concave nor convex. Use mixed-integer formulations.
- **Distance measure.** Shape conclusions depend on whether $d$ is Euclidean, network, or time-based. A convex function of time can look different as a function of kilometres in congested networks.
- **Numerical issues.** For $\gamma<1$, derivative-based methods are undefined at demand points, and for $1<\gamma<2$ the reweighting formula needs a floor on $d$ to avoid dividing by zero.
- **Global optimality.** Convex and linear cases can be certified optimal by convexity. Concave cases cannot be certified by local search, so use enumeration, branch-and-bound, or multi-start with a documented number of restarts.
- **Behaviour may vary.** Real carrier pricing, congestion response, and rate negotiation differ by market and period. The shape classifications above describe model structure, not guaranteed market behaviour.

### Choosing a Shape for a Model

| Situation | Suggested shape | Rationale |
| --- | --- | --- |
| Quick screening, ample uncertainty | Linear | Simple, convex, well understood |
| Long-haul bulk freight with tapering tariffs | Concave (piecewise) | Matches published rate structure |
| Consolidation, hub and cross-dock design | Concave in volume, often with fixed charges | Captures economies of scale |
| Last-mile, urban delivery, driver-hour limits | Convex | Penalizes long routes and overtime |
| Closed-form planning with a centroid | Quadratic | Exact center of gravity |
| Equity or worst-case service guarantees | High-exponent convex or minimax | Protects the most remote customer |

```mermaid
flowchart TD
    A["Need a transport cost model"] --> B{"Tariff data available?"}
    B -->|No| C["Use linear for screening"]
    B -->|Yes| D{"Marginal rate trend by distance"}
    D -->|Falling| E["Concave piecewise"]
    D -->|Constant| F["Linear or affine"]
    D -->|Rising| G["Convex piecewise or quadratic"]
    E --> H["Candidate-node enumeration or MIP"]
    F --> I["Weiszfeld or LP"]
    G --> J["Convex optimization"]
```

### Limitations

- A single smooth function cannot represent the full complexity of real tariffs, which mix fixed, tapering, escalating, and stepped components.
- Distance-only functions ignore load factor, backhaul, congestion, and service-time variation.
- Most single-facility results assume a fixed demand pattern and no capacity limits. Multi-facility, capacitated, or stochastic versions can behave differently.
- Conclusions about where optima fall (node-biased, interior, dispersed) are structural tendencies and should be verified numerically on the actual instance.

**Conclusion**

The shape of the transport cost function determines both the difficulty and the character of the facility location problem. Linear cost yields the convex Weber problem solved by Weiszfeld iteration. Concave cost, reflecting economies of distance or volume, makes the problem non-convex, biases optima toward demand nodes, and drives consolidation and hub formation. Convex cost, reflecting congestion and time penalties, yields smooth interior solutions, with the classical center of gravity as the exact optimum in the quadratic case. Calibrating the shape from tariff data, separating fixed charges and volume effects, and choosing a solution method that matches the curvature are the key practical steps.

**Related Topics**

- Weber problem and the Weiszfeld algorithm
- Quadratic cost and the exact center-of-gravity (gravity problem) solution
- Minimax (center) problems and large-exponent cost limits
- Fixed-charge and concave-cost network flow problems
- Tapering rates, zone pricing, and carrier tariff structures
- Hub-and-spoke and consolidation network design
- Economies of scale in shipment size and full-truckload versus less-than-truckload rates
- Generalized cost and time-based transport cost functions
- Distance decay functions and demand response to cost
- Global and heuristic optimization for non-convex location problems