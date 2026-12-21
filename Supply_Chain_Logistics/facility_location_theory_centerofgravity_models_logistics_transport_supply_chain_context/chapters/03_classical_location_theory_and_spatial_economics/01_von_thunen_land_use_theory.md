## Von Thunen Land Use Theory


### Purpose and Scope

Von Thünen's model explains **why different activities occupy different distances from a central market**. Land close to the market is valuable because goods produced there are cheap to deliver. Each land use "bids" for land according to how much it earns after paying transport costs, and the highest bidder wins each parcel. The result is a pattern of concentric zones.

The model is the oldest formal treatment of location economics. Its logic carries into modern urban land-rent theory, logistics siting, and the transport-cost weighting used in center-of-gravity models.

**Key Points**

- Land rent is the *residual* left after production costs and transport costs are subtracted from revenue.
- Rent falls with distance from the market at a rate equal to the freight cost per hectare per unit distance.
- Competing land uses have different rent gradients. The upper envelope of their bid-rent curves determines which use occupies which ring.
- Uses with high intercepts and steep gradients (perishable, bulky, intensive) locate near the market.
- The model reduces to a transparent set of linear (or convex) functions, so it is easy to compute, test, and extend.

### Prerequisites

Each prerequisite is given with a short refresher.

**Opportunity cost and economic rent.** A parcel is worth, to a user, what that user can earn from it beyond the normal return to labor and capital. That excess is the **rent**. In the model, production cost $c$ is assumed to include the normal return to the farmer's own labor and capital.

**Linear functions.** A line $R(d)=A-Sd$ has an **intercept** $A$ (the value at $d=0$) and a **slope** $-S$. The line reaches zero at $d=A/S$.

**Upper envelope.** Given several lines, the upper envelope at each $d$ is the largest of the line values there. It is piecewise linear, with kinks where two lines cross.

**Transport cost proportional to distance and quantity.** Shipping $q$ units over $d$ km at a freight rate $f$ (cost per unit per km) costs $q\,f\,d$.

**Weber problem and center of gravity.** The **Weber problem** chooses a facility location $s$ that minimizes total weighted distance $\sum_i w_i\lVert s-a_i\rVert$ to fixed points $a_i$. The **center of gravity** is the weighted mean $\sum_i w_i a_i/\sum_i w_i$, which minimizes the weighted *squared*-distance version. Both treat transport cost as weight times distance, the same cost structure that drives Von Thünen's rent gradient.

### Historical Background

Johann Heinrich von Thünen (1783–1850) was a German landowner and economist who managed an estate at Tellow in Mecklenburg. His book *Der isolierte Staat* ("The Isolated State") appeared in parts: the first in 1826, the second in 1850, and a third, posthumous part in 1863. He built his model from careful accounts of his own estate's costs and yields. The work is also credited with early use of marginal analysis in economics.

### The Isolated State: Assumptions

| Assumption | Meaning | Role in the model |
| --- | --- | --- |
| Single central market town | All output is sold at one point | Defines distance $d$ |
| Isolated, no outside trade | No competing markets or imports | Prices are fixed from outside |
| Flat, featureless plain | No terrain differences | Distance is straight-line |
| Uniform soil and climate | Same yield potential everywhere | Rent differences come only from distance |
| Transport cost proportional to weight and distance | Cost $=q\,f\,d$ | Linear rent gradient |
| Transport possible in all directions equally | No roads or rivers | Rings are circles |
| Profit-maximizing farmers | They pick the use with the highest rent | Bid-rent competition |
| Prices and costs are given | No feedback from supply to price | Partial-equilibrium setting |

Most of the later literature relaxes one assumption at a time.

### A Single-Crop Starting Point

Consider one grain farmer. Per hectare: yield $Y=8$ t, market price $p=80$ CU/t, production cost $c=30$ CU/t, and freight rate $f=0.625$ CU per tonne-km.

At distance $d$ the farmer's net surplus per hectare is

$$R(d)=Y\,(p-c-f\,d)=8\,(50-0.625\,d)=400-5d$$

| Distance | Revenue | Production cost | Transport | Rent (surplus) |
| --- | --- | --- | --- | --- |
| 0 km | 640 | 240 | 0 | 400 |
| 40 km | 640 | 240 | 200 | 200 |
| 80 km | 640 | 240 | 400 | 0 |

At 80 km the surplus disappears. Beyond that distance, growing grain for this market is unprofitable.

### The Bid-Rent Function

For a land use with yield $Y$, price $p$, cost $c$, and freight rate $f$:

$$R(d)=Y\,(p-c)-Y f\,d=A-Sd$$

- Intercept $A=Y(p-c)$: profit per hectare before any transport cost.
- Slope magnitude $S=Yf$: **freight cost per hectare per unit distance**, which equals quantity shipped per hectare times the freight rate.
- **Margin of cultivation** (the distance at which rent reaches zero): $d^{\max}=A/S=(p-c)/f$.

The maximum rent a farmer would pay for a parcel is $R(d)$. Paying more would make the use unprofitable, so $R(d)$ is called the **bid rent**.

### Competition among Land Uses

At each distance, land goes to the use with the highest bid rent, provided that rent is positive. For two uses $i$ and $j$ with $R_i=A_i-S_id$, $R_j=A_j-S_jd$, the boundary between them is where the bids are equal:

$$d_{ij}=\frac{A_i-A_j}{S_i-S_j}$$

**Ordering rule.** If use $i$ has a higher intercept *and* a steeper slope than use $j$ ($A_i>A_j$ and $S_i>S_j$), then $i$ occupies the land nearer the market and $j$ lies beyond $d_{ij}$. Intuitively, uses that earn a lot per hectare but cost a lot to ship (perishable, heavy, high-yield) outbid others near the market and lose out far away.

### Worked Example: Three Land Uses

Per-hectare parameters (illustrative units, not empirical estimates):

| Use | $Y$ | $p$ | $c$ | $f$ | Intercept $A=Y(p-c)$ | Slope $S=Yf$ | Zero-rent distance |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Vegetables | 20 | 100 | 60 | 1.0 | 800 | 20 | 40 km |
| Grain | 8 | 80 | 30 | 0.625 | 400 | 5 | 80 km |
| Livestock | 1 | 70 | 10 | 0.5 | 60 | 0.5 | 120 km |

Bid-rent curves: $R_V=800-20d$, $R_G=400-5d$, $R_L=60-0.5d$.

**Boundaries:**

$$d_{VG}=\frac{800-400}{20-5}=26.67\text{ km},\qquad d_{GL}=\frac{400-60}{5-0.5}=75.56\text{ km}$$

Rents at the boundaries are about 266.7 CU/ha (vegetables-grain) and 22.2 CU/ha (grain-livestock). Land beyond 120 km earns nothing and stays unused.

**Rings:**

| Ring | Land use | Distance range | Area share (circular plain, 120 km radius) | Average rent per hectare |
| --- | --- | --- | --- | --- |
| 1 | Vegetables | 0 - 26.67 km | 4.94 % | about 444.4 |
| 2 | Grain | 26.67 - 75.56 km | 34.71 % | about 125.0 |
| 3 | Livestock | 75.56 - 120 km | 60.36 % | about 10.3 |

The area of a ring is $\pi(d_{out}^2-d_{in}^2)$, so outer rings hold most of the land even though they earn the least per hectare. Total rent by ring (integrating $R(d)$ over the annulus) is roughly 99.3, 196.2, and 28.0 million CU respectively. The middle ring collects the most because it combines moderate rent with a large area.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 390" width="640" height="390" role="img">
<title>Bid-Rent Curves and Land Use Envelope (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Bid-Rent Curves and Land Use Envelope (svg_diagram)</text>
<line x1="70" y1="320" x2="610" y2="320" stroke="currentColor" stroke-width="1" opacity="0.6" />
<line x1="70" y1="320" x2="70" y2="40" stroke="currentColor" stroke-width="1" opacity="0.6" />
<text x="62" y="324" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">0</text>
<text x="62" y="256" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">200</text>
<text x="62" y="189" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">400</text>
<text x="62" y="121" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">600</text>
<text x="62" y="54" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">800</text>
<text x="70" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">0</text>
<text x="158" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">20</text>
<text x="246" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">40</text>
<text x="334" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">60</text>
<text x="422" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">80</text>
<text x="510" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">100</text>
<text x="598" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">120</text>
<line x1="70" y1="50" x2="246" y2="320" stroke="#2e9e5b" stroke-width="2" />
<line x1="70" y1="185" x2="422" y2="320" stroke="#e0a000" stroke-width="2" />
<line x1="70" y1="300" x2="598" y2="320" stroke="#8a6d3b" stroke-width="2" />
<polyline points="70,50 187.3,230 402.4,312.5 598,320" fill="none" stroke="#d62728" stroke-width="4" opacity="0.55" />
<line x1="187.3" y1="230" x2="187.3" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.6" />
<line x1="402.4" y1="312.5" x2="402.4" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.6" />
<circle cx="187.3" cy="230" r="4" fill="currentColor" />
<circle cx="402.4" cy="312.5" r="4" fill="currentColor" />
<text x="100" y="48" font-size="11" font-family="sans-serif" fill="currentColor">Vegetables R = 800 - 20d</text>
<text x="262" y="246" font-size="11" font-family="sans-serif" fill="currentColor">Grain R = 400 - 5d</text>
<text x="450" y="296" font-size="11" font-family="sans-serif" fill="currentColor">Livestock R = 60 - 0.5d</text>
<text x="192" y="306" font-size="10" font-family="sans-serif" fill="currentColor">26.7 km</text>
<text x="398" y="302" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">75.6 km</text>
<text x="129" y="354" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Vegetables</text>
<text x="295" y="354" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Grain</text>
<text x="500" y="354" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Livestock</text>
<text x="335" y="378" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Distance from market d (km)</text>
<text x="18" y="180" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 18 180)">Land rent R per hectare (CU)</text>
<line x1="400" y1="62" x2="430" y2="62" stroke="#d62728" stroke-width="4" opacity="0.55" />
<text x="436" y="66" font-size="11" font-family="sans-serif" fill="currentColor">Highest bid = land use</text>
</svg>
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Concentric Land-Use Rings (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Concentric Land-Use Rings (svg_diagram)</text>
<circle cx="190" cy="210" r="150" fill="#8a6d3b" fill-opacity="0.3" stroke="currentColor" stroke-width="1" />
<circle cx="190" cy="210" r="94.4" fill="#e0a000" fill-opacity="0.35" stroke="currentColor" stroke-width="1" />
<circle cx="190" cy="210" r="33.3" fill="#2e9e5b" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<circle cx="190" cy="210" r="4" fill="currentColor" />
<line x1="190" y1="210" x2="340" y2="210" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" opacity="0.7" />
<text x="223" y="204" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">26.7</text>
<text x="284" y="204" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">75.6</text>
<text x="334" y="204" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">120 km</text>
<text x="190" y="228" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Market</text>
<rect x="380" y="110" width="14" height="14" fill="#2e9e5b" fill-opacity="0.6" stroke="currentColor" />
<text x="402" y="122" font-size="12" font-family="sans-serif" fill="currentColor">Vegetables: 0 - 26.7 km</text>
<rect x="380" y="146" width="14" height="14" fill="#e0a000" fill-opacity="0.6" stroke="currentColor" />
<text x="402" y="158" font-size="12" font-family="sans-serif" fill="currentColor">Grain: 26.7 - 75.6 km</text>
<rect x="380" y="182" width="14" height="14" fill="#8a6d3b" fill-opacity="0.5" stroke="currentColor" />
<text x="402" y="194" font-size="12" font-family="sans-serif" fill="currentColor">Livestock: 75.6 - 120 km</text>
<text x="380" y="228" font-size="12" font-family="sans-serif" fill="currentColor">Beyond 120 km: unused (rent below zero)</text>
</svg>

### Von Thünen's Original Rings

Von Thünen's own sequence, built from the economics of his time, was:

| Ring | Land use | Reasoning |
| --- | --- | --- |
| 1 | Market gardening and dairying ("free" intensive production) | Perishable and costly to transport relative to value |
| 2 | Forestry (fuel wood and timber) | Heavy and bulky, and fuel was in constant demand |
| 3 | Intensive crop rotation without fallow | High yields and inputs near the market |
| 4 | Crop and pasture rotation (*Koppelwirtschaft*) | Less intensive than ring 3 |
| 5 | Three-field system with fallow | Lowest intensity of the cropping systems |
| 6 | Stock farming (livestock) | Animals walk to market, so freight is cheap |
| Beyond | Wilderness | No use yields positive rent |

Ring order can change when technology changes. Refrigeration and fast transport, for example, alter the slopes of the bid-rent lines.

### Intensity of Cultivation and Convex Bid Rent

So far each use has a fixed yield. In practice the farmer also chooses the **intensity** $i$ (labor and capital per hectare), with output $Y(i)$ rising at a decreasing rate. Profit per hectare is

$$\pi(i,d)=(p-fd)\,Y(i)-w\,i$$

where $w$ is the price of the intensity input. The first-order condition is $(p-fd)\,Y'(i)=w$. Since the effective price $p-fd$ falls as $d$ rises, $Y'(i)$ must rise, so $i$ falls: **farming becomes less intensive with distance**.

By the envelope theorem, the bid rent $R(d)=\max_i\pi(i,d)$ has slope

$$\frac{dR}{dd}=-f\,Y\big(i^*(d)\big)$$

So the rent gradient equals minus the freight rate times the *current* output per hectare. Because output per hectare falls with distance, the slope flattens and the bid-rent curve is **convex** rather than a straight line.

**Example.** Let $Y(i)=10\sqrt i$, $p=10$, $w=5$, $f=0.1$. Then $i^*=(p-fd)^2$, $Y^*=10(p-fd)$, and $R(d)=5(10-0.1d)^2$:

| $d$ (km) | Effective price $p-fd$ | Optimal intensity $i^*$ | Output $Y^*$ | Rent $R$ | Slope $-fY^*$ |
| --- | --- | --- | --- | --- | --- |
| 0 | 10 | 100 | 100 | 500 | -10 |
| 20 | 8 | 64 | 80 | 320 | -8 |
| 40 | 6 | 36 | 60 | 180 | -6 |
| 60 | 4 | 16 | 40 | 80 | -4 |
| 80 | 2 | 4 | 20 | 20 | -2 |

Intensity, output, and the rent slope all decline smoothly with distance, which the fixed-yield model cannot show.

### Comparative Statics

Changing a parameter shifts a bid-rent line and therefore moves the ring boundaries. Using the three-use example:

| Scenario | Vegetable-grain boundary | Grain-livestock boundary | Grain area share |
| --- | --- | --- | --- |
| Base case | 26.67 km | 75.56 km | 34.71 % |
| Grain price +10 % ($p$ from 80 to 88) | 22.40 km | 89.78 km | 52.49 % |
| Grain freight rate +20 % ($f$ from 0.625 to 0.75) | 28.57 km | 61.82 km | 20.87 % |

A higher grain price lifts the grain line, so grain pushes outward into livestock land and inward into vegetable land. A higher freight rate steepens the grain line, so grain loses ground at the outer edge. It also loses a little near the market, which lets vegetables expand slightly. Raising the vegetable price by 10 % (from 100 to 110) moves the vegetable-grain boundary from 26.67 km to 40.0 km. That is a large shift because the vegetable line has a large yield and therefore a large intercept sensitivity to price.

### Extensions

#### Nonlinear and Stepped Transport Costs

Real freight costs are rarely proportional to distance. A general transport cost per unit is $T(d)$. Typical shapes are:

- **Terminal costs**: a fixed loading and unloading cost $t_0$, so $T(d)=t_0+fd$. This lowers the intercept of every bid-rent line by $Y t_0$.
- **Tapering rates**: cost per km falls with distance ($T$ concave), which flattens bid-rent curves at long distances.
- **Stepped or mode-based costs**: different modes (truck, rail, barge) apply over different distance ranges.

The solution method is unchanged: compute $R_i(d)=Y_i\,(p_i-c_i-T_i(d))$ for each use and take the upper envelope. For nonlinear $T$ the crossings usually need to be found numerically.

#### Rivers, Canals, and Roads

If travel along a river costs a fraction $\rho<1$ of the overland rate, the cheapest route from a point $(x,y)$ (river along the x-axis, market at the origin, $x,y\ge0$ by symmetry) is to go overland to a river joining point $x'$ and then follow the river. Minimizing $f\sqrt{(x-x')^2+y^2}+f\rho\,x'$ gives

$$x'=x-\frac{y\,\rho}{\sqrt{1-\rho^2}}\quad(\text{if }x'>0;\text{ otherwise go straight to the market})$$

and an **effective distance** $d_{eff}=\sqrt{(x-x')^2+y^2}+\rho\,x'$. Land-use rings are then drawn in terms of $d_{eff}$ instead of straight-line distance. They stretch into elongated lobes along the river. This works as written if the river discount applies equally to all goods, which keeps each use's bid-rent line unchanged as a function of $d_{eff}$.

#### Multiple Markets

With two markets of net prices $p_1$ and $p_2$, a farmer sells where the net price is higher: $p_1-fd_1$ versus $p_2-fd_2$. The boundary between the two market areas satisfies

$$d_1-d_2=\frac{p_1-p_2}{f}$$

When $p_1=p_2$ this is the perpendicular bisector of the line joining the markets. When prices differ, it is one branch of a hyperbola, bent around the lower-priced market.

#### Heterogeneous Land and Rent Capitalization

Allowing yields $Y(x,y)$ to vary with soil quality adds a second source of rent, so rings are distorted toward better soils. Land value (the price of land rather than its annual rent) is the capitalized stream of expected rents.

#### Urban Bid-Rent Models

The Alonso-Muth-Mills family of models transfers the same logic to cities. Households and firms trade off land consumption against commuting or delivery costs to the central business district, so bid rent falls with distance from the center. Different user types have different gradients, and their upper envelope sets the urban land-use pattern. Variants of the Von Thünen idea also appear in land-use and deforestation modeling.

### Connection to Facility Location and Center-of-Gravity Models

| Aspect | Von Thünen model | Weber problem | Center of gravity |
| --- | --- | --- | --- |
| Fixed element | Market location | Demand/supply points and their weights | Demand points and weights |
| Chosen element | Land use at each location | Facility location | Facility location |
| Cost driver | Quantity per hectare times freight rate times distance | Weight times distance | Weight times squared distance (minimized by the weighted mean) |
| Key output | Rent gradient and rings | Cost-minimizing site | Closed-form site |
| Role of land price | Determined by competition | Usually ignored | Usually ignored |

The "weights" in location models are the same kind of quantity as Von Thünen's per-hectare freight $Y f$: a flow multiplied by a rate. A high weight means the location is more sensitive to distance, exactly as a steep bid-rent line means a use is more sensitive to distance from the market.

**Adding land rent to a siting problem.** A facility needing land area $L$ pays rent that varies with position through a bid-rent surface $R(\lVert s-m\rVert)$ around a center $m$. A combined model is

$$\min_s\;\sum_i w_i\lVert s-a_i\rVert+L\,R\big(\lVert s-m\rVert\big)$$

At an interior optimum the marginal increase in transport cost from moving the site equals the marginal saving in land rent. If rent falls steeply away from the center, cheap land pulls the optimum outward from the pure Weber or center-of-gravity location. If rent is flat, the optimum coincides with the Weber optimum.

#### Illustration: Stylized Logistics Land Uses

[Inference] The bid-rent logic carries over to logistics real estate, where uses that make many trips per hectare pay most to be near the customer market. The numbers below are illustrative, not empirical. Bid rent per hectare per year, in thousands of CU, with $R=\pi_0-q\tau d$, where $q$ is trips per hectare (thousands per year) and $\tau$ the cost per trip-km:

| Use | Surplus $\pi_0$ | $q$ | $\tau$ | Gradient $q\tau$ | Zero-rent distance |
| --- | --- | --- | --- | --- | --- |
| Last-mile fulfillment | 600 | 20 | 1.5 | 30 | 20 km |
| Regional distribution center | 250 | 5 | 1.0 | 5 | 50 km |
| Outdoor storage and truck parking | 60 | 1 | 0.5 | 0.5 | 120 km |

Boundaries: fulfillment gives way to distribution centers at $d=(600-250)/(30-5)=14.0$ km (rent 180), and distribution centers give way to outdoor storage at $d=(250-60)/(5-0.5)=42.2$ km (rent about 38.9). [Inference] This ordering is consistent with the common observation that high-frequency urban logistics operations sit near dense demand while land-extensive operations locate at the periphery, although real patterns also depend on zoning, road networks, and land availability.

### Computational Implementation

The script computes the ring structure as the upper envelope of the bid-rent lines, reruns it for the comparative-statics scenarios, and evaluates the river extension.

**Example**

```python
import copy
import numpy as np

crops = {
    "Vegetables": dict(Y=20, p=100, c=60, f=1.0),
    "Grain":      dict(Y=8,  p=80,  c=30, f=0.625),
    "Livestock":  dict(Y=1,  p=70,  c=10, f=0.5),
}

def bid_rent(d, Y, p, c, f):
    return Y * (p - c - f * d)

def line_params(Y, p, c, f):
    """Intercept A = Y(p - c) and slope S = Y f of the bid-rent line R(d) = A - S d."""
    return Y * (p - c), Y * f

def envelope(crops):
    """Ring boundaries: upper envelope of the bid-rent lines, truncated where rent hits zero."""
    lines = {n: line_params(**v) for n, v in crops.items()}
    d, current = 0.0, max(lines, key=lambda n: lines[n][0])
    rings = []
    while True:
        A, S = lines[current]
        d_zero = A / S
        cands = [((A - An) / (S - Sn), n) for n, (An, Sn) in lines.items()
                 if Sn < S and (A - An) / (S - Sn) > d]
        if cands and min(cands)[0] < d_zero:
            d_next, nxt = min(cands)
            rings.append((current, d, d_next))
            d, current = d_next, nxt
        else:
            rings.append((current, d, d_zero))
            return rings

def report(title, crops):
    rings = envelope(crops)
    total = np.pi * rings[-1][2] ** 2
    print(title)
    for name, a, b in rings:
        share = 100 * np.pi * (b**2 - a**2) / total
        print(f"  {name:<11} {a:6.2f} - {b:6.2f} km   area share = {share:5.2f}%")

report("Base case", crops)

c_grain_price = copy.deepcopy(crops); c_grain_price["Grain"]["p"] = 88      # +10% price
report("Grain price +10%", c_grain_price)

c_grain_freight = copy.deepcopy(crops); c_grain_freight["Grain"]["f"] = 0.75  # +20% freight rate
report("Grain freight rate +20%", c_grain_freight)

# River extension: travel along the river costs a fraction rho of the overland rate
def effective_distance(x, y, rho=0.4):
    x, y = abs(x), abs(y)
    x_join = x - y * rho / np.sqrt(1 - rho**2)      # best point at which to join the river
    if x_join <= 0:
        return float(np.hypot(x, y))                # go straight to the market
    return float(np.hypot(x - x_join, y) + rho * x_join)

def best_use(d):
    rents = {n: bid_rent(d, **v) for n, v in crops.items()}
    n = max(rents, key=rents.get)
    return n if rents[n] > 0 else "Unused"

print("River extension (river along the x-axis, rho = 0.4)")
for x, y in [(60, 0), (100, 0), (0, 60), (100, 30), (150, 0)]:
    d0, de = float(np.hypot(x, y)), effective_distance(x, y)
    print(f"  ({x:>3},{y:>3})  no river: d = {d0:6.1f} -> {best_use(d0):<10}  river: d_eff = {de:5.1f} -> {best_use(de)}")
```

**Output**



```
Base case
  Vegetables    0.00 -  26.67 km   area share =  4.94%
  Grain        26.67 -  75.56 km   area share = 34.71%
  Livestock    75.56 - 120.00 km   area share = 60.36%
Grain price +10%
  Vegetables    0.00 -  22.40 km   area share =  3.48%
  Grain        22.40 -  89.78 km   area share = 52.49%
  Livestock    89.78 - 120.00 km   area share = 44.03%
Grain freight rate +20%
  Vegetables    0.00 -  28.57 km   area share =  5.67%
  Grain        28.57 -  61.82 km   area share = 20.87%
  Livestock    61.82 - 120.00 km   area share = 73.46%
River extension (river along the x-axis, rho = 0.4)
  ( 60,  0)  no river: d =   60.0 -> Grain       river: d_eff =  24.0 -> Vegetables
  (100,  0)  no river: d =  100.0 -> Livestock   river: d_eff =  40.0 -> Grain
  (  0, 60)  no river: d =   60.0 -> Grain       river: d_eff =  60.0 -> Grain
  (100, 30)  no river: d = 104.4 -> Livestock   river: d_eff =  67.5 -> Grain
  (150,  0)  no river: d = 150.0 -> Unused       river: d_eff =  60.0 -> Grain
```

Behavior and last-digit values may vary with library versions and platforms.

**Reading the results.**

- The envelope routine reproduces the hand-calculated boundaries (26.67 km and 75.56 km).
- The river lowers effective distance for points along or near it, so a point on the river 100 km out behaves like a point 40 km out on open plain. The unused land at 150 km becomes productive.
- A point at (0, 60) is unchanged, because it is better to go straight to the market than to detour to the river.

**Conclusion**

Von Thünen's model shows that location values arise from transport costs. Each land use has a bid-rent line whose intercept is profit before transport and whose slope is the freight cost per hectare. Competition selects the highest bid at each distance, producing rings whose boundaries are the crossing points of those lines. The same cost structure (flow times rate times distance) underlies the Weber problem and the center-of-gravity model. Extending those models with a land-rent surface connects the two traditions.

### Limitations and Critiques

- The assumptions (a single market, uniform plain, proportional transport costs) rarely hold exactly. Roads, terrain, multiple towns, and soil differences distort the rings.
- Prices are taken as given, but in reality supply decisions feed back into price.
- The model is static. It does not describe how land use changes as technology, prices, or infrastructure evolve.
- Modern transport and preservation technologies reduce the relative weight of freight costs, flattening gradients for many goods. This weakens the classical agricultural ring pattern, although the logic still applies to other cost gradients.
- Agglomeration economies, zoning, and land-use regulation create rent patterns that a pure transport-cost gradient cannot explain.

### Checkpoints

1. **A grain farm yields 8 t/ha, price 80, cost 30, freight 0.625 per t-km. What is the rent at 40 km, and where does rent reach zero?**

   $R(40)=8(80-30-0.625\times40)=200$ CU/ha. Rent is zero at $d=(p-c)/f=80$ km.
2. **Two uses have bid-rent lines $R_1=900-30d$ and $R_2=300-5d$. Where is the boundary, and which use is nearer the market?**

   $d_{12}=(900-300)/(30-5)=24$ km. Use 1 has the higher intercept and steeper slope, so it occupies the land within 24 km.
3. **Why does the rent gradient equal the freight cost per hectare?**

   Moving one km farther from the market adds one km of freight on every unit shipped from the hectare, so the surplus falls by $Yf$ per km. With variable intensity, the same result holds with $Y$ replaced by the optimal output at that distance.
4. **If the freight rate of one use rises, what happens to its ring?**

   Its bid-rent line steepens, and its outer boundary moves toward the market. Its inner boundary typically also moves outward from the market, so its ring shrinks overall, as in the grain freight scenario above.

**Related Topics**

- Weber's industrial location theory (least-cost location and the location triangle)
- Alonso-Muth-Mills urban bid-rent and residential location models
- Christaller's central place theory and Lösch's market-area theory
- Hotelling's spatial competition and market-area boundaries
- Land-rent-augmented facility location models (transport cost plus land cost)
- Weighted Voronoi diagrams and multi-market boundaries
- Transport cost functions: terminal costs, tapering rates, intermodal networks
- Land-use change modeling and spatial equilibrium analysis