## Palander Market Area Competition

### Overview

**Market area competition** analyzes how spatially separated sellers divide a geographic market when each quotes a **delivered price** equal to its mill price plus the cost of freight to the buyer. A customer buys from the seller whose delivered price is lowest, so each seller's **market area** is the set of locations where it wins. The borders between market areas are the **boundaries**, where two sellers' delivered prices are equal.

Tord Palander's *Beiträge zur Standortstheorie* (1935) is usually credited with generalizing cost-based location analysis to this competitive setting. The boundary geometry depends on mill prices, freight rates, and the shape of the freight function. The analysis reaches several practical conclusions:

- A cost or price advantage widens a seller's market area.
- Different freight rates distort the boundary shape.
- A seller can be priced out of its own home market.
- Where boundaries fall depends on the pricing policy, which is f.o.b. mill pricing, discriminatory delivered pricing, or something between.

Weber-type models and center-of-gravity models take demand as fixed and minimize cost. Market area competition makes the demand each facility serves depend on its own location, its prices, and its rivals' locations and prices. This is why it is a foundation of competitive location-allocation models.

**Terminology used in this document:**

| Term | Meaning |
| --- | --- |
| Mill price $m_i$ | Price at seller $i$'s gate (f.o.b. mill), before freight |
| Freight function $T_i(d)$ | Cost of moving one unit a distance $d$ from seller $i$. Often linear, $T_i(d)=t_i d$ |
| Delivered price $P_i(x)$ | $m_i+T_i(d_i(x))$, the price a customer at $x$ pays seller $i$ |
| Market boundary | The locus where two sellers' delivered prices are equal |
| Weber problem | Find the point $x$ minimizing $\sum_i w_i\lVert x-p_i\rVert$ for nodes $p_i$ with weights $w_i$ |
| Center of gravity | The weighted mean $\bar{x}=\sum_i w_i p_i/\sum_i w_i$, which minimizes weighted *squared* distances |

### Historical Context

| Contribution | Core idea |
| --- | --- |
| Launhardt (1882) | One-dimensional analysis of market limits between suppliers along a transport line, with cost-based boundaries |
| Weber (1909) | Cost-minimizing location for a single firm with fixed demand and input points |
| Hotelling (1929) | Two sellers on a line choose locations and prices. Under restrictive assumptions they cluster ("minimum differentiation") |
| Palander (1935) | Delimits market areas under cost and price differences, giving hyperbolic and circular boundaries in the plane |
| Hoover (1937) | Spatial price discrimination and concave, terminal-cost freight functions applied to competition |
| Lösch (1940) | Demand-cone derivation of hexagonal market areas under free entry |
| Smithies (1941) | Elastic demand limits the clustering tendency |
| Eaton and Lipsey (1975) | With three sellers on a line and inelastic demand, no pure-strategy location equilibrium exists |
| d'Aspremont, Gabszewicz, Thisse (1979) | With linear transport cost, close sellers have no pure-strategy price equilibrium. Quadratic costs give maximum differentiation |

### Delivered Price Framework

Under f.o.b. mill pricing, buyer location $x$ faces delivered price from seller $i$:

$$P_i(x)=m_i+T_i\big(\lVert x-s_i\rVert\big)$$

where $s_i$ is seller $i$'s location. The market area of seller $i$ is:

$$\mathcal{M}_i=\{x:\;P_i(x)\le P_j(x)\ \ \forall j\neq i\}$$

Because the sellers' functions differ only in additive and multiplicative parameters, the resulting partitions of the plane are **weighted Voronoi diagrams**. These are well studied in computational geometry:

| Parameter differences | Diagram type | Boundary shape |
| --- | --- | --- |
| Equal $m$ and equal $t$ | Ordinary Voronoi | Perpendicular bisector (straight line) |
| Different $m$, equal $t$ | Additively weighted (Apollonius) | Hyperbola branch |
| Equal $m$, different $t$ | Multiplicatively weighted | Apollonius circle |
| Different $m$ and different $t$ | Compoundly weighted | Cartesian oval |

A **net mill-back price** is what the seller keeps after paying freight: $m^{net}_i(x)=P_i(x)-T_i(d_i(x))$. It is constant under f.o.b. pricing and varies by location under delivered pricing.

### Boundary Geometry

#### One-Dimensional Case

Place seller A at 0 and seller B at $L$ on a line, with linear freight rates $t_A,t_B$. The boundary $x^*$ (measured from A) solves $m_A+t_A x=m_B+t_B(L-x)$:

$$x^*=\frac{m_B-m_A+t_B L}{t_A+t_B}$$

With equal rates $t$, this reduces to:

$$x^*=\frac{L}{2}+\frac{m_B-m_A}{2t}$$

A price advantage of $\Delta m=m_B-m_A$ shifts the boundary $\Delta m/(2t)$ toward the higher-price seller. More generally, one unit of price advantage moves the boundary by $1/(t_A+t_B)$ distance units.

Because $T_A(x)$ is increasing and $T_B(L-x)$ is decreasing in $x$, the difference $P_A(x)-P_B(x)$ is strictly increasing between the sellers for any increasing freight functions, including concave ones. A single boundary therefore exists on the line between them.

**Elimination condition.** Seller B has no market at all if seller A's delivered price at B's own site does not exceed B's mill price:

$$m_A+T_A(L)\le m_B$$

For equal linear rates, this means $m_B-m_A\ge tL$: the price gap exceeds the freight between the sites.

#### Planar Case

Let A be at the origin and B at distance $L$ along the horizontal axis.

- **Equal freight rates, $m_A<m_B$.** The boundary satisfies $d_A-d_B=(m_B-m_A)/t$, a constant. This is one branch of a hyperbola with foci at A and B. The branch wraps around the *higher-price* seller B, so A's market area surrounds B's.
- **Equal mill prices, $t_A<t_B$.** The boundary satisfies $d_A/d_B=k$ with $k=t_B/t_A>1$. This is an Apollonius circle that encloses the higher-freight-rate seller B, with center and radius on the line through A and B:

$$x_c=\frac{k^2L}{k^2-1},\qquad r=\frac{kL}{k^2-1}$$

- **Both differ.** The boundary $m_A+t_Ad_A=m_B+t_Bd_B$ is a Cartesian oval.
- **Concave or terminal-cost freight functions.** The boundary no longer belongs to the conic family and is typically computed numerically.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 370" width="760" height="370" font-family="sans-serif" font-size="12">
<title>Palander Boundary Geometry (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Palander Boundary Geometry (svg_diagram)</text>
<rect x="20" y="50" width="300" height="260" fill="none" stroke="currentColor" stroke-width="1" stroke-opacity="0.4" />
<polygon points="148,80 140.2,100 133,120 126.5,140 121.8,160 120,180 121.8,200 126.5,220 133,240 140.2,260 148,280 300,280 300,80" fill="#c62828" fill-opacity="0.15" />
<polyline fill="none" stroke="#c62828" stroke-width="3" points="148,80 140.2,100 133,120 126.5,140 121.8,160 120,180 121.8,200 126.5,220 133,240 140.2,260 148,280" />
<circle cx="50" cy="180" r="5" fill="#1565c0" />
<circle cx="150" cy="180" r="5" fill="#c62828" />
<text x="42" y="200" fill="currentColor">A</text>
<text x="154" y="200" fill="currentColor">B</text>
<text x="60" y="110" fill="#1565c0">A serves</text>
<text x="205" y="110" fill="#c62828">B serves</text>
<text x="170" y="332" text-anchor="middle" fill="currentColor">Hyperbola branch: equal rates, d_A - d_B = 40 km</text>
<rect x="380" y="50" width="360" height="260" fill="none" stroke="currentColor" stroke-width="1" stroke-opacity="0.4" />
<circle cx="580" cy="180" r="120" fill="#c62828" fill-opacity="0.15" stroke="#c62828" stroke-width="3" />
<circle cx="400" cy="180" r="5" fill="#1565c0" />
<circle cx="500" cy="180" r="5" fill="#c62828" />
<text x="392" y="200" fill="currentColor">A</text>
<text x="504" y="200" fill="currentColor">B</text>
<text x="420" y="110" fill="#1565c0">A serves outside circle</text>
<text x="560" y="130" fill="#c62828">B serves inside</text>
<text x="560" y="332" text-anchor="middle" fill="currentColor">Apollonius circle: equal mill prices, rate ratio t_B / t_A = 1.5</text>
<text x="560" y="350" text-anchor="middle" fill="currentColor">(A-B spacing 100 km; circle center 180 km, radius 120 km from A)</text>
</svg>

### Worked Example: Boundary Calculations

Sellers A and B are 200 km apart on a line. Mill prices are $100 and $110. Freight is 0.2 per km for both. Values are illustrative, not empirical.

**Example**

```python
mA, mB, L = 100.0, 110.0, 200.0
tA = tB = 0.2

x_star = lambda mA, mB, tA, tB, L: (mB - mA + tB*L) / (tA + tB)

print("Equal-rate boundary (km from A):", x_star(mA, mB, tA, tB, L))
print("With t_B = 0.3:                 ", round(x_star(mA, mB, tA, 0.3, L), 2))
print("B eliminated if mill price = 145:", mA + tA*L <= 145.0)
print("B eliminated if mill price = 110:", mA + tA*L <= 110.0)

# Apollonius circle: equal mill prices, A-B spacing 100 km, t_B/t_A = 1.5
Lab, k = 100.0, 1.5
xc, r = k**2*Lab/(k**2 - 1), k*Lab/(k**2 - 1)
print("Circle center:", xc, " radius:", r, " axis crossings:", xc - r, xc + r)
```

**Output**

```text
Equal-rate boundary (km from A): 125.0
With t_B = 0.3:                  140.0
B eliminated if mill price = 145: True
B eliminated if mill price = 110: False
Circle center: 180.0  radius: 120.0  axis crossings: 60.0 300.0
```

**Interpretation.**

- A's $10 price advantage moves the boundary 25 km beyond the midpoint (100 km), to 125 km. B's rate increase to 0.3 gives A an even larger area (140 km).
- If B's mill price rises to 145, A can undercut it even at B's own gate (100 + 0.2 × 200 = 140), so B serves nothing.
- On the axis through both sellers, the circular boundary meets the line at 60 km (between A and B, where $d_A/d_B=60/40=1.5$) and at 300 km (beyond B, where $d_A/d_B=300/200=1.5$). A serves everything outside the circle.

### Worked Example: Tapering Rates and Terminal Costs

Seller A is at 0 and seller B at 300 km. Mill prices are 100 and 103. A has a terminal cost of 10, a rate of 0.2 per km for the first 50 km, and 0.03 per km beyond. B has a terminal cost of 5 and a linear rate of 0.2 per km. A second case replaces A's freight with a non-tapering version, $10+0.2d$.

**Example**

```python
from scipy.optimize import brentq

Lc, mA, mB = 300.0, 100.0, 103.0
TA_taper = lambda d: 10 + 0.2*min(d, 50) + 0.03*max(d - 50, 0)
TA_lin   = lambda d: 10 + 0.2*d
TB       = lambda d: 5 + 0.2*d

bnd = lambda TA: brentq(lambda x: mA + TA(x) - (mB + TB(Lc - x)), 1e-6, Lc - 1e-6)
print("Boundary, A tapered:", round(bnd(TA_taper), 2))
print("Boundary, A linear: ", round(bnd(TA_lin), 2))
```

**Output**

```text
Boundary, A tapered: 215.22
Boundary, A linear:  145.0
```

**Interpretation.** A's low long-haul rate extends its market area from 145 km to about 215 km, which is well beyond the midpoint. Terminal costs matter too: a seller pays no freight at its own gate, so the terminal cost creates a small zone of advantage right at each seller's site.

### Pricing Policies and Competition

| Policy | Delivered price | Boundary determined by | Remarks |
| --- | --- | --- | --- |
| F.o.b. mill | $m_i+T_i(d)$ | Equal delivered prices | Customer bears freight. Boundary shape follows the cost and price differences above |
| Uniform delivered | Same $p$ everywhere | Seller commits to a fixed price, so boundaries come from where it chooses to sell | Near customers effectively subsidize far ones |
| Zone pricing | One price per zone | Zone borders and rivals' prices | Step approximation of uniform delivered |
| Basing point | $p_b+T(d_b\to x)$ | Designated reference points | Can embed phantom freight or freight absorption. Has drawn antitrust scrutiny in some jurisdictions |
| Discriminatory delivered (spatial price discrimination) | Set separately per location | Delivered *marginal cost* comparison | Described below |

**Discriminatory pricing with Bertrand competition.** Suppose each seller can set a price for each customer location, buyers purchase one unit, reservation prices are high, and marginal costs $c_A,c_B$ and linear freight $t$ apply. At location $x$, the lower-delivered-cost seller wins and charges just under the rival's delivered cost:

$$P^*(x)\approx\max\big(c_A+t\,d_A(x),\;c_B+t\,d_B(x)\big)$$

The boundary is where delivered *costs* are equal, and the winner's margin equals the delivered-cost gap.

**Example**

```python
import numpy as np

cA, cB, t, L = 20.0, 30.0, 0.1, 200.0
xs = np.linspace(0, L, 200001)
dA = cA + t*xs                 # A's delivered cost at x
dB = cB + t*(L - xs)           # B's delivered cost at x
a_wins = dA <= dB
price = np.where(a_wins, dB, dA)           # winner charges the rival's delivered cost

profit_A = np.trapezoid(np.where(a_wins, price - dA, 0.0), xs)   # np.trapz on older NumPy
profit_B = np.trapezoid(np.where(~a_wins, price - dB, 0.0), xs)
print("Boundary (km from A):", round(float(xs[a_wins].max()), 2))
print("Profit A:", round(float(profit_A), 1), " Profit B:", round(float(profit_B), 1))
```

**Output**

```text
Boundary (km from A): 150.0
Profit A: 2250.0  Profit B: 250.0
```

**Interpretation.** A has a $10 lower unit cost, so its market area extends to 150 km (customer density is one per km). A's margin falls linearly from 30 at its gate to 0 at the boundary. B, despite a higher cost, earns a positive margin on customers close to it, where its freight advantage offsets A's cost advantage. In this setting competition is essentially a contest of delivered costs, not of mill prices.

### Planar Competition with Several Suppliers

Three suppliers serve a 100 km × 100 km region with uniform demand. Mill prices differ, and supplier C has a higher freight rate.

**Example**

```python
import numpy as np

S = np.array([[20, 20], [80, 30], [50, 85]], float)   # supplier coordinates (km)
m = np.array([100.0, 104.0, 98.0])                    # mill prices
t = np.array([0.20, 0.20, 0.26])                      # freight rate per km

g = np.arange(0.5, 100, 1.0)                          # 1 km cells, uniform demand
X, Y = np.meshgrid(g, g)

def delivered(m, t):
    return np.stack([m[i] + t[i]*np.hypot(X - S[i, 0], Y - S[i, 1]) for i in range(3)])

def report(label, m, t):
    P = delivered(m, t)
    win = P.argmin(axis=0)
    shares = [round(float((win == i).mean()), 3) for i in range(3)]
    print(f"{label:<14} shares={shares}  mean delivered price={P.min(axis=0).mean():.2f}")

report("base", m, t)
report("A price -2", m - np.array([2.0, 0, 0]), t)
near = np.stack([np.hypot(X - S[i, 0], Y - S[i, 1]) for i in range(3)]).argmin(axis=0)
print("nearest-only   shares=", [round(float((near == i).mean()), 3) for i in range(3)])
```

**Output**

```text
base           shares=[0.344, 0.212, 0.444]  mean delivered price=105.78
A price -2     shares=[0.407, 0.185, 0.408]  mean delivered price=105.03
nearest-only   shares= [0.287, 0.314, 0.399]
```

**Interpretation.**

- Assigning every customer to the *nearest* supplier gives different shares from the delivered-price rule. Supplier B is nearest to 31.4% of the area but wins only 21.2% because of its higher mill price.
- A $2 price cut by A raises its area share from 34.4% to 40.7% and lowers the average delivered price from 105.78 to 105.03. Customers benefit from competition, and shares are sensitive to small price changes.
- Results are specific to the illustrative parameters.

### Locational Interdependence

Where a seller locates depends on where rivals locate, and vice versa. The literature shows that outcomes depend on assumptions:

| Setting | Typical finding |
| --- | --- |
| Fixed prices, inelastic demand, two sellers on a line | Tendency to cluster near the center (Hotelling) |
| Price competition, linear transport cost, close locations | No pure-strategy price equilibrium (d'Aspremont, Gabszewicz, Thisse) |
| Price competition, quadratic transport cost | Sellers move apart (maximum differentiation) |
| Elastic demand | Weakens the incentive to cluster (Smithies) |
| Three sellers on a line, inelastic demand | No pure-strategy location equilibrium (Eaton and Lipsey) |
| Free entry with many sellers | Market areas approach Lösch-type hexagonal patterns in an unbounded plane |
| Discriminatory delivered pricing | Locations and prices interact. Results vary with demand and cost assumptions |

### Competitive Entry and the Center of Gravity

A Weber or center-of-gravity model fixes demand weights $w_i$. In a competitive setting, a new facility at $x$ with mill price $m_e$ and freight $T_e$ captures customer $i$ only if it beats the best rival delivered price $\bar P_i$:

$$m_e+T_e\big(\lVert x-p_i\rVert\big)\le\bar P_i$$

For linear freight this is a disk around each customer:

$$\lVert x-p_i\rVert\le r_i=\frac{\bar P_i-m_e}{t_e}$$

This is the same logic as a critical isodapane: a customer is capturable if the facility lies within a limiting distance. The entrant's problem becomes a **maximal covering location problem with customer-specific radii**:

$$\max_x\;\sum_i q_i\,\big[\bar P_i\text{ or }m_e\text{ margin}\big]\;\mathbf{1}\big[\lVert x-p_i\rVert\le r_i\big]$$

With f.o.b. pricing the margin per unit is $m_e-c_e$. The objective is a step function, so it is discontinuous and nonconvex. Gradient methods such as Weiszfeld iteration do not apply directly, and grid search, covering formulations, or mixed-integer models are used.

**Example**

```python
import numpy as np

cust = np.array([[10,15],[25,60],[40,40],[55,15],[70,70],
                 [85,40],[90,85],[60,50],[30,85],[15,35]], float)
q    = np.array([30,20,50,40,35,45,25,60,15,25], float)
riv  = np.array([[20,20],[80,60]], float)
m_r, t_r = np.array([100.0, 102.0]), 0.20            # rival mill prices and freight
m_e, t_e, c_e = 97.0, 0.20, 80.0                      # entrant price, freight, unit cost

Pr = np.min([m_r[k] + t_r*np.hypot(*(cust - riv[k]).T) for k in range(2)], axis=0)

def captured(x):
    win = (m_e + t_e*np.hypot(*(cust - x).T)) <= Pr
    return q[win].sum()

def weiszfeld(P, w, it=500):
    x = (w[:, None]*P).sum(0) / w.sum()
    for _ in range(it):
        d = np.maximum(np.hypot(*(P - x).T), 1e-12)
        x = ((w/d)[:, None]*P).sum(0) / (w/d).sum()
    return x

cen = (q[:, None]*cust).sum(0) / q.sum()
wb  = weiszfeld(cust, q)
g = np.arange(0, 100.5, 0.5)
vals = np.array([[captured(np.array([x, y])) for x in g] for y in g])
mx = vals.max()

print("Total demand:", q.sum(), " margin per unit:", m_e - c_e)
print("Centroid", np.round(cen, 2), "captures", captured(cen), "profit", captured(cen)*(m_e - c_e))
print("Weber   ", np.round(wb, 2),  "captures", captured(wb),  "profit", captured(wb)*(m_e - c_e))
print("Grid max captures", mx, "at", int((vals == mx).sum()), "of", vals.size, "sites",
      f"({100*(vals == mx).mean():.2f}%)")
```

**Output**

```text
Total demand: 345.0  margin per unit: 17.0
Centroid [52.03 45.72] captures 265.0 profit 4505.0
Weber    [58.49 48.98] captures 290.0 profit 4930.0
Grid max captures 290.0 at 2877 of 40401 sites (7.12%)
```

**Interpretation.**

- The centroid loses three customers (at (10, 15), (90, 85), and (15, 35)) because the entrant's delivered price there exceeds the best rival's, capturing 265 of 345 units.
- The Weber point captures 290, equal to the grid maximum. The maximum plateau covers about 7.1% of candidate sites, so ties are common. A tie-breaking rule, such as lowest total freight, is needed to select among them.
- Results depend on rivals' prices. If a rival cuts its price, every capture radius $r_i$ shrinks, and the best site can change abruptly.

### Applications in Logistics and Supply Chain

| Application | Market area logic |
| --- | --- |
| Distribution center territories | Assign customers to the DC with the lowest delivered cost, not necessarily the nearest. Rate tapering favors longer-haul service from low-cost origins |
| Cost-to-serve analysis | Boundary curves show where a supplier's delivered cost exceeds a rival's and where it cannot compete profitably |
| Freight absorption decisions | A shipper absorbs part of freight to compete in a rival's territory, which lowers its net mill-back price |
| Network redesign under tariffs or duties | A tariff acts as a step change in $m$ or $T$, shifting boundaries between domestic and imported supply |
| Carrier or port competition | Hinterland boundaries between ports follow equal generalized delivered cost, including inland haulage, handling, and time |
| E-commerce and shipping policy | Free-shipping thresholds and uniform delivered pricing flatten the freight gradient seen by the customer |
| Competitive site selection | Entry siting is a covering problem with capture radii set by rivals' delivered prices |

Generalized delivered cost for logistics can add inventory carrying cost, reliability costs, and handling:

$$G_i(x)=m_i+F_i+g_i(d)+\frac{\iota\,v}{365}\cdot\frac{d}{s}+\rho_i(d)$$

where $F_i$ is a terminal cost, $g_i$ is concave line-haul cost, $\iota$ is the annual inventory carrying rate, $v$ is goods value, $s$ is speed in distance per day, and $\rho_i$ is a reliability cost. In this form, boundaries shift toward faster or more reliable suppliers for high-value goods.

### Limitations

- **Deterministic choice:** Customers are assumed to pick the lowest delivered price. Real choices also depend on service, relationships, and uncertainty. Probabilistic gravity models (such as the Huff model) are an alternative.
- **Single product and perfect information:** Multi-product bundles, contracts, and search costs are ignored.
- **Capacity:** Suppliers are assumed able to serve any customer who selects them. Capacity limits change both boundaries and prices.
- **Static prices:** Boundaries here hold prices fixed. In practice rivals respond, so equilibrium analysis is needed.
- **Rates versus costs:** Observed freight rates include pricing power. Concavity in rates need not reflect concavity in costs.
- **Behavior disclaimer:** Numerical results above depend on the illustrative parameters and may vary with library versions.

**Key Points**

- Palander-type analysis defines market areas by equal delivered prices: mill price plus freight.
- With linear freight, boundaries are straight lines (equal parameters), hyperbola branches (different mill prices), Apollonius circles (different rates), or Cartesian ovals (both differ). The higher-price or higher-rate seller is enclosed.
- One unit of price advantage moves a one-dimensional boundary by $1/(t_A+t_B)$. A seller is eliminated when its rival can undercut it at its own site.
- Tapering and terminal-cost freight functions extend the market areas of sellers with low long-haul rates.
- Under discriminatory delivered pricing with Bertrand competition, boundaries follow delivered *costs*, and margins equal delivered-cost gaps.
- In competitive location models, demand captured depends on the site through capture radii, making the objective a discontinuous covering problem. The centroid may lose customers that a better-placed site wins.

**Related Topics**

- Launhardt and Weber Locational Analysis
- Hotelling Spatial Competition and Minimum Differentiation
- Lösch Market Areas and Hexagonal Networks
- Spatial Price Discrimination and Freight Absorption
- Basing-Point Pricing Systems
- Weighted Voronoi and Apollonius Diagrams
- Maximal Covering and Competitive Facility Location
- Huff Gravity Model and Probabilistic Market Share
- Reilly's Law of Retail Gravitation
- Port Hinterland Competition and Generalized Delivered Cost