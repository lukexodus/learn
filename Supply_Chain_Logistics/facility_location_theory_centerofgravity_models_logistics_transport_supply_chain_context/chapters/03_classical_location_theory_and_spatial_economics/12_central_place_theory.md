## Central Place Theory

### Overview

Central Place Theory (CPT) is a spatial-economic theory that explains the number, size, and spacing of settlements (or service facilities) as a function of the goods and services they provide to a surrounding market. It was formulated by the German geographer Walter Christaller in *Die zentralen Orte in Süddeutschland* (1933) and extended by the economist August Lösch in *Die räumliche Ordnung der Wirtschaft* (1940).

The theory treats a **central place** as a node that supplies **central goods and services** to a **complementary region** (its market area or hinterland). Its central result is that, on a homogeneous plain, competitive market areas tend toward a hexagonal tessellation. The resulting settlements form a nested hierarchy whose spacing, size, and count follow fixed geometric ratios.

For logistics and supply chain design, CPT provides three things:

- a demand-side rationale for facility spacing
- a hierarchical template for multi-echelon networks (central, regional, local)
- a geometric baseline against which real, distorted networks can be compared

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Central place | A node offering goods or services to a surrounding population |
| Central good/service | A good or service supplied from a central place and bought by dispersed consumers who travel to it |
| Complementary region | The market area served by a central place for a given good |
| Threshold | The minimum market size (population times purchasing power) needed for a good to be supplied profitably |
| Range | The maximum distance consumers will travel to obtain the good, beyond which demand falls to zero (outer range) |
| Order of a good | The rank of a good by its threshold and range. Higher-order goods have larger thresholds, larger ranges, and lower purchase frequency |
| Order of a center | The highest-order good the center supplies |
| Hierarchical inclusion | A center of order $j$ also supplies all goods of order below $j$ |
| K-value | The number of lowest-order-equivalent market areas contained in a market area one order higher |
| Centrality | The surplus of central functions a place holds relative to its own residents' needs |

Christaller used telephone connections as a proxy for centrality:

$$C_z = T_z - E_z\,\frac{T_g}{E_g}$$

Here $T_z$ and $E_z$ are the telephones and population of place $z$, and $T_g$ and $E_g$ are the totals for the whole region.

### Assumptions

CPT is derived on an idealized surface:

1. An **isotropic plain**: uniform terrain with transport possible in every direction at equal cost per unit distance.
2. **Uniform population density** and uniform purchasing power and tastes.
3. **Transport cost proportional to distance**, borne by the consumer (mill pricing).
4. **Rational consumers** who patronize the nearest center offering the desired good (single-purpose trips).
5. **Rational, profit-maximizing suppliers** with free entry. Excess profit is driven to zero.
6. **Complete service**: every consumer is served and no area is left without access to any good.

**Key Points**

- Every CPT result is conditional on these assumptions. Violations (rivers, uneven density, multi-purpose trips, online sales) deform or break the pattern.
- Because consumers choose the nearest center at equal prices, market areas are **Voronoi (Thiessen) cells** of the center locations. A triangular lattice of centers yields regular hexagonal cells.

### Spatial Demand: Range and Threshold

Because the consumer pays transport, the delivered price rises with distance $x$ from the center:

$$p(x) = p_0 + t\,x$$

where $p_0$ is the price at the center and $t$ is the transport rate per unit distance. Per-capita quantity demanded falls with distance as $q(x) = q\big(p_0 + t\,x\big)$. Rotating this curve about the center gives the **spatial demand cone**.

**Range.** The range $R$ is the distance at which demand falls to zero, where $p_{\max}$ is the price satisfying $q(p_{\max}) = 0$:

$$R = \frac{p_{\max} - p_0}{t}$$

**Total demand.** With uniform density $\rho$, total demand within radius $r$ is the volume of the cone:

$$Q(r) = 2\pi\rho \int_0^{r} x\, q(x)\, dx$$

**Threshold.** With unit cost $c$ and fixed cost $F$ per period, the threshold radius $r_{th}$ solves:

$$(p_0 - c)\, Q(r_{th}) = F$$

**Viability.** The good is offered from a central place only if $r_{th} \le R$. If the range is shorter than the threshold radius, no supplier can break even, and the good is not supplied locally.

**Free-entry equilibrium.** If $r_{th} < R$, early suppliers earn excess profit, new suppliers enter, and market areas shrink until they reach the threshold size. Market areas then cannot shrink further, and the plain is fully served.

**Linear demand special case.** For $q(x) = a - b(p_0 + t x)$:

$$R = \frac{a - b\,p_0}{b\,t}, \qquad Q(R) = \frac{\pi \rho\, b\, t}{3}\,R^3$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 300" width="460" height="300" role="img">
<title>Spatial Demand Cone Cross-Section (svg_diagram)</title>
<text x="230" y="16" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Spatial Demand Cone Cross-Section (svg_diagram)</text>
<polygon points="60,230 60,50 210,140 210,230" fill="#4a90d9" fill-opacity="0.2" stroke="none" />
<line x1="60" y1="30" x2="60" y2="230" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="230" x2="400" y2="230" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="50" x2="360" y2="230" stroke="#d9534f" stroke-width="3" />
<line x1="210" y1="140" x2="210" y2="230" stroke="currentColor" stroke-width="1.2" stroke-dasharray="5,4" />
<circle cx="360" cy="230" r="4" fill="#d9534f" />
<circle cx="210" cy="140" r="4" fill="#4a90d9" />
<text x="50" y="54" text-anchor="end" font-size="12" fill="currentColor">q(0)</text>
<text x="60" y="248" text-anchor="middle" font-size="12" fill="currentColor">x = 0</text>
<text x="210" y="248" text-anchor="middle" font-size="12" fill="currentColor">r_th</text>
<text x="360" y="248" text-anchor="middle" font-size="12" fill="currentColor">R (q = 0)</text>
<text x="135" y="205" text-anchor="middle" font-size="12" fill="currentColor">demand within r_th</text>
<text x="225" y="118" font-size="12" fill="currentColor">q(x) = a − b(p0 + t·x)</text>
<text x="230" y="276" text-anchor="middle" font-size="12" fill="currentColor">Distance from the central place, x</text>
<text x="22" y="130" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 22 130)">Quantity per person, q(x)</text>
</svg>

**Example**

A retailer faces per-capita demand $q = 12 - 0.1\,p$ purchases per year, a center price $p_0 = 20$, a transport rate $t = 5$ per km, and population density $\rho = 50$ persons per km². Its unit cost is $c = 16$ (margin 4) and its fixed cost is $F = 400{,}000$ per year.

```python
import math

a, b, p0, t = 12.0, 0.1, 20.0, 5.0
rho = 50.0            # persons per km^2
margin = 4.0          # profit per purchase (p0 - c)
fixed_cost = 400_000.0

R = (a - b * p0) / (b * t)   # range: distance where q(x) reaches zero

def demand_within(r):
    """rho * integral_0^r 2*pi*x*q(x) dx for linear demand (closed form)."""
    r = min(r, R)
    return rho * 2 * math.pi * ((a - b * p0) * r**2 / 2 - b * t * r**3 / 3)

threshold_q = fixed_cost / margin

lo, hi = 0.0, R
for _ in range(60):          # bisection for the threshold radius
    mid = (lo + hi) / 2
    if demand_within(mid) < threshold_q:
        lo = mid
    else:
        hi = mid
r_th = (lo + hi) / 2

area = math.pi * r_th ** 2
spacing = math.sqrt(2 * area / math.sqrt(3))

print(f"Range R (km): {R:.1f}")
print(f"Maximum total demand (purchases/yr): {demand_within(R):,.0f}")
print(f"Threshold demand (purchases/yr): {threshold_q:,.0f}")
print(f"Threshold radius (km): {r_th:.2f}")
print(f"Viable: {r_th <= R}")
print(f"Equal-area hexagonal center spacing (km): {spacing:.2f}")
```

**Output**

```text
Range R (km): 20.0
Maximum total demand (purchases/yr): 209,440
Threshold demand (purchases/yr): 100,000
Threshold radius (km): 9.70
Viable: True
Equal-area hexagonal center spacing (km): 18.47
```

The threshold radius (9.70 km) is below the range (20 km), so the good is viable. Free entry compresses market areas toward roughly 296 km². The final spacing is an approximation, because it equates the circular threshold area to a hexagon's area and ignores the small difference in demand distribution between a circle and a hexagon. Numeric output may differ in trailing digits across Python versions and platforms.

### Hexagonal Market Areas

Circular market areas cannot tile a plane. Circles either leave unserved gaps or must overlap, and consumers in an overlap are contested. Among the regular polygons that tile the plane (triangle, square, hexagon), the hexagon is the closest to a circle.

For a regular hexagon with circumradius (equal to side length) $R_h$ and neighbor-center spacing $d$:

$$A = \frac{3\sqrt{3}}{2}R_h^2 = \frac{\sqrt{3}}{2}\,d^2, \qquad d = 2a = \sqrt{3}\,R_h$$

where $a$ is the apothem.

Covering the plane with equal circles in the thinnest arrangement (hexagonal) gives a covering density of:

$$\frac{2\pi}{3\sqrt{3}} \approx 1.209$$

so about 21% of the area is served redundantly.

| Cell shape | Mean distance to center (unit area) | Perimeter (unit area) | Tiles the plane |
| --- | --- | --- | --- |
| Circle | 0.3761 | 3.545 | No |
| Regular hexagon | 0.3772 | 3.722 | Yes |
| Square | 0.3826 | 4.000 | Yes |
| Equilateral triangle | 0.4036 | 4.559 | Yes |

**Key Points**

- The hexagon's mean access distance is within about 0.3% of the circle's, the theoretical ideal. The square is about 1.7% worse and the triangle about 7.3% worse.
- The **honeycomb theorem** (Hales, 2001) states that the regular hexagonal tiling minimizes boundary length among equal-area cells.
- The hexagonal lattice is also the optimal facility arrangement for uniform demand in two classical location problems. For the p-center problem (minimize the maximum distance), it follows from Kershner's 1939 covering result. For the p-median problem (minimize total distance), it follows asymptotically from Fejes Tóth's moment theorem (1953). Both hold for large facility counts and ignore boundary effects.

### Christaller's Hierarchical System

Christaller proposed that higher-order centers' market areas contain whole numbers of lower-order market areas. The ratio $K$ depends on which organizing principle dominates. A lower-order center on a boundary or vertex is shared among adjacent higher-order market areas in equal fractions.

#### Marketing Principle (K = 3)

Lower-order centers sit at the six **vertices** of the higher-order hexagon, each shared among three higher-order areas. A higher-order market area therefore contains:

$$1 + 6 \times \tfrac{1}{3} = 3 \text{ lower-order areas}$$

Linear spacing scales by $\sqrt{3}$, and the lower-order lattice is rotated 30°. This principle supports the largest number of centers and keeps every consumer near a source of the lowest-order goods.

#### Transport Principle (K = 4)

Lower-order centers sit at the **midpoints of hexagon edges**, each shared between two higher-order areas:

$$1 + 6 \times \tfrac{1}{2} = 4$$

Spacing scales by 2 with no rotation. Every lower-order center lies on a straight route between two adjacent higher-order centers, so the principle yields the most economical road network.

#### Administrative Principle (K = 7)

The six surrounding lower-order centers lie **wholly inside** the higher-order hexagon, so no lower-order area is split:

$$1 + 6 \times 1 = 7$$

Spacing scales by $\sqrt{7}$ and the lattice rotates by $\arctan\!\big(\sqrt{3}/5\big) \approx 19.1°$. Political and administrative boundaries remain intact, because each lower-order area has exactly one superior.

| Principle | K | Linear scale | Rotation | Lower-order centers located | Optimizes |
| --- | --- | --- | --- | --- | --- |
| Marketing | 3 | $\sqrt{3} \approx 1.732$ | 30° | Vertices of higher hexagon | Number of centers; market coverage |
| Transport | 4 | 2 | 0° | Edge midpoints | Road network efficiency |
| Administrative | 7 | $\sqrt{7} \approx 2.646$ | ≈19.1° | Fully inside | Administrative control |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 420" width="460" height="420" role="img">
<title>K=3 Marketing Principle Hexagon Nesting (svg_diagram)</title>
<text x="230" y="26" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">K=3 Marketing Principle Hexagon Nesting (svg_diagram)</text>
<polygon points="285,178.2 230,146.5 175,178.2 175,241.8 230,273.5 285,241.8" fill="#4a90d9" fill-opacity="0.12" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="395,178.2 340,146.5 285,178.2 285,241.8 340,273.5 395,241.8" fill="#4a90d9" fill-opacity="0.12" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="340,83 285,51.2 230,83 230,146.5 285,178.2 340,146.5" fill="#4a90d9" fill-opacity="0.12" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="230,83 175,51.2 120,83 120,146.5 175,178.2 230,146.5" fill="#4a90d9" fill-opacity="0.12" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="175,178.2 120,146.5 65,178.2 65,241.8 120,273.5 175,241.8" fill="#4a90d9" fill-opacity="0.12" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="230,273.5 175,241.8 120,273.5 120,337 175,368.8 230,337" fill="#4a90d9" fill-opacity="0.12" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="340,273.5 285,241.8 230,273.5 230,337 285,368.8 340,337" fill="#4a90d9" fill-opacity="0.12" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="340,210 285,114.7 175,114.7 120,210 175,305.3 285,305.3" fill="none" stroke="#d9534f" stroke-width="3" />
<circle cx="230" cy="210" r="8" fill="#d9534f" />
<circle cx="340" cy="210" r="5" fill="#4a90d9" />
<circle cx="285" cy="114.7" r="5" fill="#4a90d9" />
<circle cx="175" cy="114.7" r="5" fill="#4a90d9" />
<circle cx="120" cy="210" r="5" fill="#4a90d9" />
<circle cx="175" cy="305.3" r="5" fill="#4a90d9" />
<circle cx="285" cy="305.3" r="5" fill="#4a90d9" />
<text x="20" y="392" font-size="12" fill="currentColor">Red hexagon: market area of one higher-order center (area = 3 cells)</text>
<text x="20" y="408" font-size="12" fill="currentColor">Blue hexagons: market areas of lower-order centers (rotated 30°)</text>
</svg>

#### Hierarchy Arithmetic

Number the orders $j = 1$ (highest, a single center) through $j = L$ (lowest). For a fixed $K$:

- Market area of an order-$j$ center: $A_j = K^{\,L-j}\,A_L$
- Spacing between same-order centers: $d_j = \sqrt{K}^{\,L-j}\, d_L$
- Count of centers of exactly order $j$: $n_1 = 1$ and $n_j = (K-1)K^{\,j-2}$ for $j \ge 2$
- Cumulative count of centers of order $j$ or higher: $N_j = K^{\,j-1}$
- Spacing and area of a lattice are related by $A = \frac{\sqrt{3}}{2}d^2$

| Order $j$ | K=3: exact / cumulative | K=4: exact / cumulative | K=7: exact / cumulative |
| --- | --- | --- | --- |
| 1 | 1 / 1 | 1 / 1 | 1 / 1 |
| 2 | 2 / 3 | 3 / 4 | 6 / 7 |
| 3 | 6 / 9 | 12 / 16 | 42 / 49 |
| 4 | 18 / 27 | 48 / 64 | 294 / 343 |

**Example**

A planner sets the lowest-order service area to 100 km² and applies the marketing principle ($K = 3$) across four orders.

```python
import math

def spacing_from_area(area):
    return math.sqrt(2 * area / math.sqrt(3))

base_area = 100.0
k = 3
for level in range(1, 5):  # level 1 = lowest order
    area = base_area * k ** (level - 1)
    print(f"Level {level}: area = {area:7.1f} km^2, spacing = {spacing_from_area(area):6.2f} km")
```

**Output**

```text
Level 1: area =   100.0 km^2, spacing =  10.75 km
Level 2: area =   300.0 km^2, spacing =  18.61 km
Level 3: area =   900.0 km^2, spacing =  32.24 km
Level 4: area =  2700.0 km^2, spacing =  55.84 km
```

Each level multiplies area by 3 and spacing by $\sqrt{3}$.

### Christaller's Southern Germany Study

Christaller applied the theory to southern Germany and classified places into seven orders, from the market hamlet (*Marktort*) up to the regional capital (*Landstadt*). The commonly cited intermediate orders are *Amtsort*, *Kreisstadt*, *Bezirksstadt*, *Gaustadt*, and *Provinzstadt*. Under the marketing principle, spacing between same-order centers grows by roughly $\sqrt{3}$ per order. Christaller argued that $K = 3$ dominated the region, with $K = 4$ and $K = 7$ appearing where traffic or administrative factors prevailed [Unverified: exact attributions and the specific spacing and population figures vary across published summaries].

### Lösch's Economic Landscape

Lösch rejected Christaller's rigid, hierarchical assumption. He derived market areas good by good from profit-maximizing producers and free entry (a Chamberlin-style tangency of the demand curve and average cost, which yields zero excess profit). His main departures from Christaller's system are:

1. **Each good has its own optimal hexagonal net**, sized by its threshold and cost conditions.
2. **Net sizes are not restricted to $K = 3, 4, 7$.** Admissible lattices are indexed by integer pairs $(i, j)$:

$$K = i^2 + ij + j^2$$

The values are the **Löschian numbers**: 1, 3, 4, 7, 9, 12, 13, 16, 19, 21, 25, and so on. The spacing multiple is $\sqrt{K}$ and the lattice orientation is $\operatorname{atan2}\!\big(\tfrac{\sqrt{3}}{2}j,\; i + \tfrac{j}{2}\big)$. Christaller's $K = 3, 4, 7$ are the three smallest Löschian numbers above 1.

3. **All nets share one common origin**, a metropolis. Rotating the nets about it creates **six city-rich and six city-poor sectors**.

4. **No strict hierarchical inclusion.** A center supplies the goods whose nets coincide there. Places with more coinciding nets host more functions, but centers of the same size need not offer identical goods, so the city-size distribution is closer to a continuum.

Lösch's own landscape drew on about 150 net sizes [Unverified: the exact number of nets is reported inconsistently].

```python
import math

def loschian_numbers(limit):
    values = set()
    for i in range(0, 20):
        for j in range(0, 20):
            k = i * i + i * j + j * j
            if 0 < k <= limit:
                values.add(k)
    return sorted(values)

def loschian_net(i, j):
    k = i * i + i * j + j * j
    angle = math.degrees(math.atan2(math.sqrt(3) * j / 2, i + j / 2))
    return k, math.sqrt(k), angle

print(loschian_numbers(60))
for i, j in [(1, 1), (2, 0), (2, 1), (3, 0), (2, 2), (3, 1)]:
    k, scale, angle = loschian_net(i, j)
    print(f"(i={i}, j={j})  K={k:2d}  spacing x{scale:.3f}  rotation {angle:5.2f} deg")
```

**Output**

```text
[1, 3, 4, 7, 9, 12, 13, 16, 19, 21, 25, 27, 28, 31, 36, 37, 39, 43, 48, 49, 52, 57]
(i=1, j=1)  K= 3  spacing x1.732  rotation 30.00 deg
(i=2, j=0)  K= 4  spacing x2.000  rotation  0.00 deg
(i=2, j=1)  K= 7  spacing x2.646  rotation 19.11 deg
(i=3, j=0)  K= 9  spacing x3.000  rotation  0.00 deg
(i=2, j=2)  K=12  spacing x3.464  rotation 30.00 deg
(i=3, j=1)  K=13  spacing x3.606  rotation 13.90 deg
```

The pairs $(i, j)$ and $(j, i)$ with $i \ne j$ give mirror-image lattices of the same size.

### Christaller versus Lösch

| Dimension | Christaller | Lösch |
| --- | --- | --- |
| Approach | Deductive, supply-and-administration driven | Deductive, profit-maximization and equilibrium driven |
| Allowed lattice sizes | $K = 3, 4, 7$ | All $K = i^2 + ij + j^2$ |
| Hierarchy | Strict; centers carry all lower-order goods | None required; centers specialize by net coincidence |
| Orientation | Fixed by principle | Rotated to produce city-rich and city-poor sectors |
| Market area per good | Same lattice for a whole order | Individual optimal lattice per good |
| Predicted city sizes | Discrete steps | Closer to continuous |

### Process Logic

```mermaid
flowchart TD
    A["Spatial demand cone: delivered price rises with distance"] --> B["Range R: distance where demand reaches zero"]
    A --> C["Threshold: minimum demand to cover fixed cost"]
    B --> D{"Range at least threshold radius?"}
    C --> D
    D -- No --> E["Good not offered: no central place"]
    D -- Yes --> F["Free entry until excess profit is zero"]
    F --> G["Circular market areas shrink toward threshold size"]
    G --> H["Hexagonal tessellation: no gaps, no overlaps"]
    H --> I["Nested hierarchy of centers"]
    I --> J["K=3 marketing principle"]
    I --> K["K=4 transport principle"]
    I --> L["K=7 administrative principle"]
```

### Empirical Evidence and Critique

**Supporting and extending work**

- Berry and Garrison (1958) examined retail and service functions in a US county and found evidence for thresholds and clusters of functions by center size, though the hierarchy appeared more like a continuum than discrete steps.
- Beckmann (1958) showed that a central-place hierarchy with constant K produces a rank-size-like city-size distribution.
- Skinner (1964–65) applied the hexagonal marketing-area logic to rural markets in China.
- Eaton and Lipsey (1982) gave a formal economic treatment with multipurpose shopping and agglomeration.
- Fujita, Krugman, and Venables (1999) and Hsu (2012) reformulated central-place patterns using modern spatial-economic models.

**Limitations**

- The homogeneous plain rarely exists. Topography, rivers, and uneven density deform the hexagons into irregular Voronoi-like cells.
- Single-purpose, nearest-center shopping ignores multipurpose trips, comparison shopping, and agglomeration economies, which concentrate retail in larger centers than the model predicts.
- The theory is static and ignores car ownership, income growth, and information technology. [Inference] E-commerce and parcel logistics weaken the range constraint for many goods, since delivery cost per unit distance is far smaller than consumer travel cost.
- Observed hierarchies are often continuous rather than discrete, and the exact K-values are rarely found.

### Applications to Logistics, Transport, and Supply Chain

CPT's concepts map onto network design. [Inference] The following mappings are analogies suited to heuristic design, not formal equivalences.

| CPT concept | Logistics analog |
| --- | --- |
| Central place | Distribution center, depot, store, service hub |
| Threshold | Minimum volume that justifies a facility's fixed cost |
| Range | Maximum delivery radius, time window, or service distance |
| Hierarchical inclusion | Assortment cascade: a regional distribution center stocks everything a local depot stocks, plus slower-moving items |
| K-value | Fan-out of a multi-echelon network (how many local nodes per regional node) |
| Marketing principle (K=3) | Dense network maximizing customer proximity |
| Transport principle (K=4) | Network aligned to trunk corridors, with intermediate depots along line-haul routes |
| Administrative principle (K=7) | Territories with unique assignment (clean delivery zones, no shared nodes) |

**Practical workflow**

1. Estimate the demand density surface and spatial demand curve for each product tier.
2. Compute the threshold radius per tier from fixed and variable costs.
3. Check that the threshold radius does not exceed the range (service-time limit).
4. Choose a K-ratio matching the dominant objective (proximity, corridor efficiency, or territorial clarity).
5. Generate the ideal hexagonal lattice, then adjust it to real geography and demand.

**Relation to center-of-gravity models.** CPT partitions space into market areas. A center-of-gravity calculation then places a facility within each cell. For demand points with weights $w_i$ at coordinates $(x_i, y_i)$:

$$\bar{x} = \frac{\sum_i w_i x_i}{\sum_i w_i}, \qquad \bar{y} = \frac{\sum_i w_i y_i}{\sum_i w_i}$$

This point minimizes the weighted sum of **squared** Euclidean distances, $\sum_i w_i \lVert s - s_i \rVert^2$. Minimizing the weighted sum of plain distances (the Weber problem) needs an iterative method such as Weiszfeld's algorithm, but the two solutions coincide at the cell center under symmetric uniform demand. With nonuniform demand, centroids shift and the regular hexagons deform.

**Modern echo.** Hexagonal hierarchical spatial indexes, such as Uber's H3, use an aperture-7 scheme (each cell relates to about seven finer cells, with alternating orientation of roughly 19.1°), the same geometry as the K=7 principle. Child cells only approximately nest within parents, since hexagons cannot nest exactly.

**Conclusion**

Central Place Theory derives hexagonal market areas and nested facility hierarchies from three ingredients: spatial demand (range and threshold), free entry, and nearest-center consumer behavior. Christaller's K = 3, 4, 7 systems give fixed, hierarchical templates for marketing, transport, and administrative efficiency. Lösch's generalization gives a richer, non-hierarchical lattice family ($K = i^2 + ij + j^2$). The idealized geometry is rarely observed exactly, but it works as a benchmark for facility spacing, echelon fan-out, and service-area design in logistics networks.

**Related Topics**

- Weber's industrial location theory and the Weber problem (Weiszfeld algorithm)
- Von Thünen's land-use rings
- Hotelling's spatial competition and Huff gravity-based retail models
- Weighted center-of-gravity method for single-facility location
- p-median, p-center, and set-covering facility location models
- Voronoi/Thiessen tessellation and market-area delineation
- Rank-size rule and city-size distributions (Beckmann model)
- New Economic Geography (Fujita–Krugman–Venables)
- Multi-echelon distribution network design and hub-and-spoke systems
- Hexagonal hierarchical spatial indexing (H3) for delivery zoning