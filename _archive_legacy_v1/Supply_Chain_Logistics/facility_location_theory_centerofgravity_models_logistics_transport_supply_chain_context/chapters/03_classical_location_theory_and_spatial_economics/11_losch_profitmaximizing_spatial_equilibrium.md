## Losch Profit-Maximizing Spatial Equilibrium

### Overview

August Lösch's *Die räumliche Ordnung der Wirtschaft* (1940; English edition *The Economics of Location*, 1954) derives a spatial economic landscape from profit maximization and free entry alone. Each producer is a local monopolist whose customers face a delivered price (mill price plus freight). Entry continues until no producer earns excess profit. Competition then compresses market areas until they tile the plane without gaps. Regular **hexagons** are the best polygonal approximation of the circular areas each producer would prefer.

Weber-type models and center-of-gravity models take the demand points as given and find the best site for one facility. Lösch reverses the question: given demand per unit area, freight rates, cost structure, and free entry, how many facilities exist, how far apart are they, and how large is each market area? The result is a benchmark for **facility density** and **service-area size**.

**Terminology used in this document:**

| Term | Meaning |
| --- | --- |
| Mill price $p$ | Price at the plant gate before freight |
| Delivered price $u$ | $u=p+tr$ for a customer at distance $r$, with freight rate $t$ per unit distance |
| Choke price $\bar p$ | Delivered price at which a customer's quantity demanded falls to zero |
| Demand cone | The three-dimensional solid obtained by rotating an individual demand curve around the plant. Its volume is the plant's total demand |
| Löschian number | An integer $K=i^2+ij+j^2$ giving the size of a market area in multiples of the smallest one |
| Weber problem | Find the point $x$ minimizing $\sum_i w_i\lVert x-p_i\rVert$ for fixed nodes $p_i$ with weights $w_i$ |
| Center of gravity | The weighted mean of demand coordinates, which minimizes weighted squared distances |

### Historical Context and Positioning

| Contribution | Core idea |
| --- | --- |
| Weber (1909) | Optimal site for one firm given fixed input and demand locations |
| Christaller (1933) | Supply-oriented central place hierarchy with fixed nesting factors $k=3,4,7$ |
| Hotelling (1929) | Spatial duopoly on a line with price and location choices |
| Lösch (1940) | Demand-based, profit-maximizing equilibrium. Every good gets its own hexagonal net, and the nets are superposed |
| Eaton and Lipsey (1976) | Showed the Löschian equilibrium is not unique and depends on assumptions about rival reactions |
| Salop (1979) | Circular-city model of monopolistic competition with free entry, a tractable relative of Lösch's argument |

**Assumptions of the basic model:**

1. A homogeneous, unbounded plain with uniform customer density $\rho$.
2. Identical customers with the same demand $q(u)$ and equal access in all directions.
3. Freight cost proportional to distance, with the same rate $t$ everywhere.
4. Identical plants with fixed cost $F$ and constant marginal cost $c$ (increasing returns at the plant level).
5. Free entry and exit. Each plant maximizes profit.
6. Customers buy from the supplier with the lowest delivered price.

### The Demand Cone

A plant at mill price $p$ sells to a customer at distance $r$ the quantity $q(p+tr)$. With circular market radius $R$:

$$Q(p)=\int_0^{R}2\pi\rho\,r\,q(p+tr)\,dr$$

Substituting $u=p+tr$ (so $r=(u-p)/t$) and letting $R$ extend to the choke radius $(\bar p-p)/t$:

$$Q(p)=\frac{2\pi\rho}{t^{2}}\int_p^{\bar p}(u-p)\,q(u)\,du$$

This is the volume of the cone. Raising the mill price has two effects. Each customer buys less, and the radius beyond which no one buys shrinks. The derived demand curve $Q(p)$ is therefore more elastic than individual demand.

**Linear demand.** For $q(u)=b(\bar p-u)$:

$$Q(p)=K(\bar p-p)^3,\qquad K=\frac{\pi\rho b}{3t^2}$$

The elasticity of this derived demand is:

$$\varepsilon_Q=\frac{3p}{\bar p-p}$$

which is exactly three times the elasticity of individual demand, $p/(\bar p-p)$. The extra factor comes from the shrinking market radius.

### Profit-Maximizing Price of an Isolated Seller

With fixed cost $F$ and marginal cost $c$, profit is $\pi(p)=(p-c)Q(p)-F$. The first-order condition $Q+(p-c)Q'=0$ gives, for the cubic cone:

$$\bar p-p=3(p-c)\quad\Longrightarrow\quad p_m=\frac{\bar p+3c}{4}$$

This is lower than the ordinary linear-demand monopoly price $(\bar p+c)/2$, because derived demand is more elastic. At $p_m$ the plant's gross profit before fixed cost is:

$$(p_m-c)\,Q(p_m)=\frac{27K}{256}(\bar p-c)^4$$

A plant is viable only if $F$ does not exceed this gross profit. This is the **threshold**: the demand needed to cover fixed cost. The **range** is the maximum distance customers will travel (or pay freight), here $(\bar p-p)/t$.

### Free Entry, Tangency, and Zero Profit

If isolated sellers earn positive profit, entrants locate in the gaps. Market areas shrink until they touch and then until profit is zero. For a plant with a fixed market area, demand $Q(p;\text{area})$ replaces the full cone. The equilibrium for one good requires:

$$\frac{\partial\pi}{\partial p}=0\quad\text{(profit-maximizing price given the area)},\qquad \pi=0\quad\text{(no excess profit)}$$

These two conditions are equivalent to Chamberlinian tangency between the derived demand curve and the average cost curve $AC(Q)=c+F/Q$. To see this, note that zero profit means $p=AC=c+F/Q$, so $p-c=F/Q$. The first-order condition gives $Q'(p)=-Q/(p-c)$, so the slope of inverse demand is $D'(Q)=1/Q'(p)=-(p-c)/Q=-F/Q^2=AC'(Q)$. Price equals average cost, and the slopes match.

**Hexagonal geometry.** For regular hexagons with neighbor spacing $d$:

$$A=\frac{\sqrt3}{2}d^2,\qquad\text{apothem}=\frac d2,\qquad\text{circumradius}=\frac{d}{\sqrt3}$$

Complete coverage (no unserved corners) requires the customer cutoff radius to reach the hexagon's vertices: $d/\sqrt3\le(\bar p-p)/t$.

**Why hexagons.** Only triangles, squares, and hexagons tile the plane as regular polygons. Among them, the hexagon is closest to a circle, which minimizes the average distance to the center for a given area:

| Shape | Mean distance to center, as a multiple of $\sqrt{\text{area}}$ |
| --- | --- |
| Circle (not a tiling) | 0.3761 |
| Regular hexagon | 0.3772 |
| Square | 0.3826 |
| Equilateral triangle | 0.4036 |

```python
import numpy as np
from scipy.integrate import quad

def mean_dist(n):                      # regular n-gon with apothem 1, scaled by sqrt(area)
    A = n * np.tan(np.pi / n)
    v = quad(lambda ph: (1 / np.cos(ph))**3 / 3, 0, np.pi / n)[0]
    return 2 * n * v / A / np.sqrt(A)

print("circle  ", round((2/3) / np.sqrt(np.pi), 4))
for n, name in [(3, "triangle"), (4, "square"), (6, "hexagon")]:
    print(f"{name:<8}", round(mean_dist(n), 4))
```

```text
circle   0.3761
triangle 0.4036
square   0.3826
hexagon  0.3772
```

### Lösch's Equilibrium Conditions

The equilibrium is commonly summarized by five conditions:

1. Each plant's location and price are profit-maximizing.
2. Plants are numerous enough that all customers are served.
3. No plant earns excess profit (free entry).
4. Market areas are as small as the other conditions allow.
5. At a boundary, a customer is indifferent between neighboring suppliers.

### Worked Example: Cone, Monopoly Price, and Free-Entry Equilibrium

Parameters (illustrative, not empirical): linear demand with $\bar p=20$ and $b=1$, customer density $\rho=1$ per km², freight $t=0.5$ per unit per km, marginal cost $c=4$. Fixed cost $F$ varies. The code computes demand over a hexagon by integrating over twelve symmetric right triangles, finds the profit-maximizing price for each hexagon size, and solves for the hexagon size at which profit is zero.

**Example**

```python
import numpy as np
from scipy.integrate import quad
from scipy.optimize import minimize_scalar, brentq

pbar, b, rho, t, c = 20.0, 1.0, 1.0, 0.5, 4.0     # choke price, slope, density, freight, unit cost

# closed-form demand cone and isolated-monopolist price
K = np.pi * rho * b / (3 * t**2)
p_m = (pbar + 3 * c) / 4
Q_m = K * (pbar - p_m) ** 3
gross = (p_m - c) * Q_m
print(f"cone constant K={K:.4f}  monopoly price={p_m:.2f}  quantity={Q_m:.1f}  "
      f"radius={(pbar - p_m) / t:.1f} km  gross profit={gross:.1f}")

def Q_hex(p, h):
    """Demand of a plant whose market area is a regular hexagon with apothem h."""
    Rm = (pbar - p) / t
    if Rm <= 0:
        return 0.0
    def inner(phi):
        R = min(h / np.cos(phi), Rm)
        return b * ((pbar - p) * R**2 / 2 - t * R**3 / 3)
    return 12 * rho * quad(inner, 0, np.pi / 6, limit=200)[0]

def best_price(h, F):
    r = minimize_scalar(lambda p: -((p - c) * Q_hex(p, h) - F),
                        bounds=(c + 1e-6, pbar - 1e-6), method="bounded",
                        options={"xatol": 1e-10})
    return r.x, -r.fun

def equilibrium(F):
    h = brentq(lambda h: best_price(h, F)[1], 0.5, 400.0, xtol=1e-9)   # zero-profit apothem
    p, _ = best_price(h, F)
    d = 2 * h                                   # distance between neighboring plants
    A = np.sqrt(3) / 2 * d**2                   # hexagon area
    Q = Q_hex(p, h)
    return p, d, A, Q, d / np.sqrt(3), (pbar - p) / t

print("   F      p*     d(km)  area(km2)    Q     vertex(km)  cutoff(km)  AC=p?")
for F in [2000, 5000, 10000, 15000, 20000]:
    p, d, A, Q, rv, rc = equilibrium(F)
    print(f"{F:6d} {p:7.2f} {d:7.2f} {A:9.1f} {Q:8.1f} {rv:9.2f} {rc:10.2f}   {abs(c + F / Q - p) < 1e-3}")
```

**Output**

```text
cone constant K=4.1888  monopoly price=8.00  quantity=7238.2  radius=24.0 km  gross profit=28952.9
   F      p*     d(km)  area(km2)    Q     vertex(km)  cutoff(km)  AC=p?
  2000   11.43    6.47      36.2    269.1      3.73      17.13   True
  5000   11.05   10.77     100.5    708.7      6.22      17.89   True
 10000   10.56   16.37     232.1   1523.6      9.45      18.87   True
 15000   10.11   21.54     401.8   2455.1     12.44      19.78   True
 20000    9.63   26.98     630.5   3551.0     15.58      20.74   True
```

**Interpretation.**

- An isolated seller would charge 8.00 and serve a 24 km radius, earning a gross profit of 28,953. For any $F$ below that value, the seller is viable and entry occurs.
- At the free-entry equilibrium the price *rises* above the isolated-monopoly price (10.11 versus 8.00 for $F=15{,}000$). Each plant's market area is truncated by neighbors, so each plant's derived demand is less elastic than the full cone. Price equals average cost, and the `AC=p?` column confirms the tangency.
- In every row the hexagon's vertex distance is below the customer cutoff distance, so all customers are served, as the coverage condition requires.
- Larger fixed costs support fewer, larger plants, and price falls because more output spreads the fixed cost.

### Comparative Statics

Re-running the same solver with one parameter changed and $F=15{,}000$:

| Change | Price $p^*$ | Spacing $d$ (km) | Area (km²) | Plants per 1,000 km² | Remark |
| --- | --- | --- | --- | --- | --- |
| Base ($t=0.5$, $\rho=1$) | 10.11 | 21.54 | 401.8 | 2.49 | Reference |
| Lower freight $t=0.25$ | 11.20 | 18.28 | 289.5 | 3.45 | More demand per location sustains more plants |
| Higher freight $t=1.0$ | none | none | none | none | Gross monopoly profit (about 7,238) is below $F$, so the good is not produced |
| Lower density $\rho=0.5$ | none | none | none | none | Gross monopoly profit (about 14,476) is below $F$ |
| Higher density $\rho=2$ | 10.80 | 13.69 | 162.3 | 6.16 | Denser demand supports smaller areas |

The viability thresholds in the "none" rows follow from the gross profit formula above. The direction of the freight effect depends on the demand specification. With the elastic demand used here, lower freight raises each location's purchases, so more plants survive. In unit-demand spatial models such as the Salop circle model, higher freight cost tends to support more firms, so the sign can reverse. [Model-dependent]

### Hexagonal Nets and Löschian Numbers

Each good has its own equilibrium area, because $F$, $c$, $t$, and the demand function differ. Lösch constructed a family of hexagonal nets in which every net's hexagons are an integer multiple of the smallest one:

$$K=i^2+ij+j^2,\qquad i,j\ge0\text{ integers, not both zero}$$

A net with parameter $K$ has market areas of $K\times A_1$, where $A_1$ is the smallest area, and neighboring centers are $\sqrt K\,d_1$ apart. The allowed values are the **Löschian numbers**:

```python
vals = sorted({i*i + i*j + j*j for i in range(12) for j in range(12)} - {0})
print(vals[:20])
print([round(v**0.5, 3) for v in vals[:12]])
```

```text
[1, 3, 4, 7, 9, 12, 13, 16, 19, 21, 25, 27, 28, 31, 36, 37, 39, 43, 48, 49]
[1.0, 1.732, 2.0, 2.646, 3.0, 3.464, 3.606, 4.0, 4.359, 4.583, 5.0, 5.196]
```

| $K$ | Example $(i,j)$ | Spacing multiple $\sqrt K$ | Orientation relative to base net |
| --- | --- | --- | --- |
| 1 | (1, 0) | 1.000 | Base |
| 3 | (1, 1) | 1.732 | Rotated 30° |
| 4 | (2, 0) | 2.000 | Same orientation |
| 7 | (2, 1) | 2.646 | Rotated by about 19.1° |
| 9 | (3, 0) | 3.000 | Same orientation |
| 12 | (2, 2) | 3.464 | Rotated 30° |

For $K=3$, each large hexagon contains one whole base cell at its center plus one third of each of six surrounding cells, giving $1+6/3=3$. The diagram shows that the large hexagon's vertices fall on base-net centers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 400" width="480" height="400" font-family="sans-serif" font-size="12">
<title>Loschian Net K=3 over the Base Net (svg_diagram)</title>
<text x="240" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Loschian Net K=3 over the Base Net (svg_diagram)</text>
<clipPath id="win"><rect x="30" y="40" width="420" height="290" /></clipPath>
<rect x="30" y="40" width="420" height="290" fill="none" stroke="currentColor" stroke-opacity="0.4" />
<g clip-path="url(#win)" fill="none" stroke="#1565c0" stroke-width="2">
<polygon points="200,-23 160,46 80,46 40,-23 80,-92 160,-92" />
<polygon points="440,-23 400,46 320,46 280,-23 320,-92 400,-92" />
<polygon points="80,46 40,116 -40,116 -80,46 -40,-23 40,-23" />
<polygon points="320,46 280,116 200,116 160,46 200,-23 280,-23" />
<polygon points="560,46 520,116 440,116 400,46 440,-23 520,-23" />
<polygon points="200,116 160,185 80,185 40,116 80,46 160,46" />
<polygon points="440,116 400,185 320,185 280,116 320,46 400,46" />
<polygon points="80,185 40,254 -40,254 -80,185 -40,116 40,116" />
<polygon points="320,185 280,254 200,254 160,185 200,116 280,116" />
<polygon points="560,185 520,254 440,254 400,185 440,116 520,116" />
<polygon points="200,254 160,324 80,324 40,254 80,185 160,185" />
<polygon points="440,254 400,324 320,324 280,254 320,185 400,185" />
<polygon points="80,324 40,393 -40,393 -80,324 -40,254 40,254" />
<polygon points="320,324 280,393 200,393 160,324 200,254 280,254" />
<polygon points="560,324 520,393 440,393 400,324 440,254 520,254" />
<polygon points="200,393 160,462 80,462 40,393 80,324 160,324" />
<polygon points="440,393 400,462 320,462 280,393 320,324 400,324" />
</g>
<g fill="currentColor" fill-opacity="0.55">
<circle cx="80" cy="46" r="3" />
<circle cx="160" cy="46" r="3" />
<circle cx="320" cy="46" r="3" />
<circle cx="400" cy="46" r="3" />
<circle cx="40" cy="116" r="3" />
<circle cx="200" cy="116" r="3" />
<circle cx="280" cy="116" r="3" />
<circle cx="440" cy="116" r="3" />
<circle cx="80" cy="185" r="3" />
<circle cx="160" cy="185" r="3" />
<circle cx="320" cy="185" r="3" />
<circle cx="400" cy="185" r="3" />
<circle cx="40" cy="254" r="3" />
<circle cx="200" cy="254" r="3" />
<circle cx="280" cy="254" r="3" />
<circle cx="440" cy="254" r="3" />
<circle cx="80" cy="324" r="3" />
<circle cx="160" cy="324" r="3" />
<circle cx="320" cy="324" r="3" />
<circle cx="400" cy="324" r="3" />
</g>
<g fill="#c62828">
<circle cx="240" cy="46" r="6" />
<circle cx="120" cy="116" r="6" />
<circle cx="360" cy="116" r="6" />
<circle cx="240" cy="185" r="6" />
<circle cx="120" cy="254" r="6" />
<circle cx="360" cy="254" r="6" />
<circle cx="240" cy="324" r="6" />
</g>
<circle cx="45" cy="354" r="6" fill="#c62828" />
<text x="58" y="358" fill="currentColor">K=3 net centers: market area = 3 base areas</text>
<circle cx="45" cy="378" r="3" fill="currentColor" fill-opacity="0.55" />
<text x="58" y="382" fill="currentColor">Base net centers; K=3 hexagon vertices fall on them</text>
</svg>

**Superposition.** Lösch rotated and overlaid the nets for all goods around a single central metropolis so that as many production centers as possible coincide. The resulting landscape has six sectors rich in centers alternating with six sectors poor in centers. Coinciding centers are cities that produce many goods, which lowers transport and coordination costs.

```mermaid
flowchart TD
    A["Individual demand q(u)<br/>at delivered price u = p + t r"] --> B["Demand cone: rotate q around the plant<br/>Q(p) = integral of 2 pi rho r q(p + t r) dr"]
    B --> C["Isolated seller sets p to maximize<br/>profit (p - c) Q(p) - F"]
    C --> D{"Profit above zero?"}
    D -- "Yes" --> E["Entrants appear in the gaps;<br/>market areas shrink"]
    E --> F["Neighbors touch: boundaries straighten,<br/>shape tends to a hexagon"]
    F --> D
    D -- "No: profit is zero, tangency holds" --> G["Equilibrium for one good:<br/>price p*, spacing d*, hexagon area A*"]
    G --> H["Repeat per good: different F, t, demand<br/>gives areas A_K = K x A_1"]
    H --> I["Superpose K-nets (K = i^2 + ij + j^2)<br/>around a common center"]
    I --> J["Landscape: 6 city-rich and 6 city-poor sectors"]
```

### Comparison with Christaller's Central Place Theory

| Feature | Christaller | Lösch |
| --- | --- | --- |
| Starting point | Supply side: central places provide goods to surrounding areas | Demand side: profit-maximizing producers and free entry |
| Nesting | Rigid hierarchy with fixed $k=3$ (marketing), $4$ (transport), $7$ (administrative) | Flexible: any Löschian $K$, with a separate net per good |
| Hierarchy of centers | Higher-order places offer all lower-order goods | No strict requirement. Centers coincide only where nets overlap |
| Market area derivation | Postulated range and threshold | Derived from the demand cone and zero-profit condition |
| Landscape | Uniform pattern of nested hexagons | Sectors rich and poor in centers |

Christaller's $k=3$, $4$, $7$ correspond to the $K=3$, $4$, $7$ nets within Lösch's family.

### Implications for Facility Location and Center-of-Gravity Models

| Use | How the Löschian result helps |
| --- | --- |
| Network density benchmark | Number of facilities for a region of area $S$ is about $S/A^*$. With $A^*=401.8$ km², a 10,000 km² region supports about 25 plants |
| Expected delivery distance | For uniform demand in a hexagon, the mean distance to the plant is about $0.377\sqrt{A}$. For $A=401.8$ km² this is about 7.6 km |
| Within-cell siting | For uniform density the hexagon center is the symmetric optimum. For nonuniform demand, use a Weber or center-of-gravity solution within each cell, then reassign customers and iterate (location-allocation heuristics such as Cooper's alternating method) |
| Multi-tier networks | Use $K$-nets to nest local depots (small $K$) and regional hubs (larger $K$), with spacing multiples $\sqrt K$ |
| Viability screening | Compare fixed cost $F$ against gross profit at the isolated-seller price to test whether a service is viable at a given density |
| Sensitivity of network size | Parameters $F$, $t$, $\rho$ shift plant density in the directions shown in the comparative statics table |

In a Weber model the demand weights $w_i$ are fixed. Here the effective demand weights depend on where neighbors are. Combining the two gives competitive location-allocation models, where each facility's captured demand depends on rivals' delivered prices.

### Limitations

- **Non-uniqueness and conjectures:** Eaton and Lipsey (1976) showed the Löschian equilibrium need not be unique and depends on assumptions about how rivals respond to price and boundary changes. The fixed-hexagon treatment above holds boundaries fixed and ignores boundary shifts caused by price changes.
- **Homogeneous plain:** Real demand density, terrain, and road networks distort hexagons. Network distances with rectilinear or radial roads change the best shape.
- **Identical plants and customers:** Heterogeneous costs, capacities, and customers break the regular pattern.
- **Uniform pricing and linear freight:** Spatial price discrimination, concave freight rates, and terminal costs change market areas.
- **No agglomeration economies:** The model has no benefits from clustering beyond coincidence of nets, and no congestion costs.
- **Static:** No dynamics, sunk costs, or path dependence.
- **Illustrative numbers:** The numerical results above depend on the illustrative parameters and may vary with library versions.

**Key Points**

- Lösch derives spatial structure from profit maximization and free entry. Each plant faces a demand cone, whose volume is its total demand at a given mill price.
- For linear demand the cone is cubic, $Q=K(\bar p-p)^3$, with elasticity three times that of individual demand. An isolated seller prices at $p_m=(\bar p+3c)/4$.
- Free entry drives profit to zero. Price equals average cost, and the derived demand curve is tangent to the average cost curve. The market area is the smallest compatible with nonnegative profit.
- Regular hexagons are the best tiling shape, with mean distance 0.377 times the square root of area, versus 0.383 for squares and 0.404 for triangles.
- Different goods have different hexagon sizes, $K=i^2+ij+j^2$ times the smallest area. Superposing the nets yields six city-rich and six city-poor sectors.
- The result is a benchmark for facility counts and service-area size. Equilibrium is sensitive to assumptions about rival conduct.

**Related Topics**

- Christaller Central Place Theory and Nesting Factors
- Hotelling Spatial Competition and Minimum Differentiation
- Salop Circular-City Model and Monopolistic Competition
- Threshold and Range in Retail and Service Location
- Spatial Price Discrimination and Delivered Pricing
- Competitive Location-Allocation and Cooper's Alternating Heuristic
- Voronoi Tessellations and Market Area Delineation
- Non-Uniqueness of Spatial Equilibrium and Conjectural Variations
- Multi-Tier Distribution Network Design
- Hexagonal Grid Systems in Spatial Analysis