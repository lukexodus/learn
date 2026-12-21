## Bid-Rent Theory and Land Rent Gradients


### Purpose and Scope

Bid-rent theory explains how competition for scarce, accessible land sets **land rent** and sorts activities across space. Each potential land user (household, office, warehouse, farm) can state the **maximum rent per hectare it could pay at each location** while still earning a normal return. Land goes to the highest bidder, so the rent surface is the upper envelope of all users' bids. How fast rent declines with distance from the center is the **land rent gradient**.

The theory ties transport cost, land cost, and location choice into one framework. That makes it a natural companion to the Weber problem and center-of-gravity models, which treat transport cost but usually take land cost as given.

**Key Points**

- A bid-rent function gives the maximum rent per unit land a user can pay at a location while holding utility (households) or economic profit (firms) fixed.
- The rent gradient equals the transport (commuting or delivery) cost saved per unit of land per unit distance. For households this is the Alonso-Muth condition $\partial\Psi/\partial x=-t/q$.
- Because land consumption rises with distance, bid-rent curves are typically **convex**. Rent falls steeply near the center and flattens farther out.
- Users with steeper bid-rent curves outbid others near the center. The pattern of land uses and the city's edge follow from the upper envelope and from rent in the best alternative use.
- A facility that is a price taker for land optimally sits where the marginal land-rent saving equals the marginal transport cost.

### Prerequisites

Each prerequisite is given with a short refresher.

**Economic rent and opportunity cost.** The rent a parcel can command is what its user earns beyond the normal return to other inputs. In competitive land markets that surplus is bid away to the landowner.

**Budget constraint and utility.** A household has income $y$ and spends it on a composite good $z$ (price 1), land $q$ at rent $R$ per unit, and commuting. Utility $U(z,q)$ measures satisfaction, and an **indifference curve** is the set of $(z,q)$ giving the same utility.

**Von Thünen's isolated-state model.** Farmers on a uniform plain sell at one central market. A crop's bid rent is $Y(p-c-fd)$, a line falling with distance $d$ because freight cost rises. The highest bidder takes each parcel, which produces concentric zones. Bid-rent theory generalizes this idea beyond agriculture.

**Envelope theorem.** If $V(\theta)=\max_a g(a,\theta)$, then $V'(\theta)=\partial g/\partial\theta$ evaluated at the optimal $a^*$. Re-optimizing in response to a small parameter change has no first-order effect.

**Convex functions.** A function is convex if its slope never decreases. A curve that falls steeply and then flattens, like $(1-x/X)^k$ with $k>1$, is convex. The maximum of convex functions is convex.

**Weber problem and center of gravity.** The Weber problem chooses a site $s$ minimizing total weighted distance $\sum_i w_i\lVert s-a_i\rVert$. The center of gravity is the weighted mean of the demand points. Both treat transport cost as weight times distance.

### A Concrete Starting Point

A household earns $y=45$ (thousand CU per year) and works at the center. Commuting costs $t=1.0$ (thousand CU per km per year, round trip). Its preferences are $U=z^{0.7}q^{0.3}$, so it spends 70 percent of net income on the composite good and 30 percent on land. Suppose it wants a utility of 5.434. What is the most it would pay per hectare at each location?

At distance $x$, net income is $45-x$. The household spends $0.3(45-x)$ on land and $0.7(45-x)$ on the composite good. The land rent that delivers utility 5.434 turns out to be:

| Distance $x$ | Net income | Bid rent $R$ (per ha) | Lot size $q$ (ha) | Land spending $Rq$ | Composite $z$ | Utility |
| --- | --- | --- | --- | --- | --- | --- |
| 0 km | 45 | 150.0 | 0.090 | 13.5 | 31.5 | 5.434 |
| 10 km | 35 | 64.9 | 0.162 | 10.5 | 24.5 | 5.434 |
| 20 km | 25 | 21.1 | 0.355 | 7.5 | 17.5 | 5.434 |

Moving outward, the household loses net income to commuting, so it can spend less on land. To remain equally well off it must pay a much lower rent and consume a larger lot. The bid rent falls from 150 to 21 per hectare over 20 km, and it falls faster near the center than farther out.

### Formal Definition of Bid Rent

For a user of type $g$ with reference level $\bar u$ of utility (or $\bar\pi$ of profit), the **bid-rent function** is

$$\Psi_g(x;\bar u)=\text{the rent per unit land at which the user is exactly indifferent to living or operating at } x$$

The user pays less than $\Psi$ and earns surplus, or pays more and does worse than the reference level. A parcel at $x$ goes to the type with the highest $\Psi_g(x)$, and the market rent is

$$R(x)=\max\left\{\Psi_1(x),\dots,\Psi_G(x),R_a\right\}$$

where $R_a$ is the rent from the best alternative use (typically agriculture). Where $\Psi_g(x)$ exceeds all other bids, type $g$ occupies the land.

**Open and closed city.** In an **open-city** formulation, the reference utility $\bar u$ is exogenous (set by outside options) and population adjusts. In a **closed-city** formulation, population is fixed, so utility adjusts until the city's land use adds up to available land. The bid-rent shape is the same, but comparative statics differ.

### Household Bid Rent (Alonso Model)

**Setup.** A household maximizes $U(z,q)$ subject to $z+Rq+tx=y$. The bid rent solves

$$\Psi(x;u)=\max_{z,q}\;\frac{y-tx-z}{q}\quad\text{s.t. } U(z,q)=u$$

**Alonso-Muth condition.** By the envelope theorem,

$$\frac{\partial\Psi}{\partial x}=-\frac{t}{q^*(x)}$$

The rent gradient equals the commuting cost per kilometer divided by lot size, which is the commuting cost per unit of land. If $q$ rises with distance, the slope magnitude falls with distance, so the curve is convex.

**Closed form (Cobb-Douglas).** Let $U=z^{\alpha}q^{s}$ with $s=1-\alpha$ the land expenditure share. Then $z=\alpha(y-tx)$ and $Rq=s(y-tx)$, and the utility constraint gives

$$\Psi(x;u)=\left[\frac{\kappa\,(y-tx)}{u}\right]^{1/s},\qquad \kappa=\alpha^{\alpha}s^{s}$$

Writing $X=y/t$ (the distance at which commuting exhausts income) and $B=(\kappa y/u)^{1/s}$ (the rent at the center):

$$\Psi(x)=B\left(1-\frac{x}{X}\right)^{1/s}$$

Differentiating gives

$$\Psi'(x)=-\frac{\Psi(x)}{s\,(X-x)}$$

which matches $-t/q$ with $q=s\,t\,(X-x)/\Psi(x)$. For the household above, $\alpha=0.7$, $s=0.3$, $y=45$, $t=1$, $u=5.4336$ gives $B=150$ and $X=45$.

### Firm Bid Rent

A firm sells output at price $p$ at the center but pays an access or delivery cost $\tau$ per unit of output per kilometer, so its net price at distance $x$ is $p-\tau x$. In the long run, competition drives economic profit to zero. With Cobb-Douglas production $Q=A\,K^{1-s}L^{s}$ (land share $s$, capital price $r$), zero profit requires $p-\tau x$ to equal unit cost, giving

$$\Psi_F(x)=\left[\frac{A\,\kappa_F\,(p-\tau x)}{r^{1-s}}\right]^{1/s},\qquad \kappa_F=(1-s)^{1-s}s^{s}$$

This has exactly the same form as the household result: a power of a linear function of distance.

**Unified form.** For households and Cobb-Douglas firms,

$$\Psi(x)=B\left(1-\frac{x}{X}\right)^{1/s}$$

| Parameter | Meaning |
| --- | --- |
| $B$ | Bid rent at the center ($x=0$) |
| $X$ | Distance at which net income (or net price) is exhausted, so rent reaches zero |
| $s$ | Land's share of expenditure or cost |

**Reading $s$.** A small $s$ (land is a small part of cost, as for offices that build upward) gives a high exponent $1/s$. The curve is very high at the center and falls very steeply and convexly. A large $s$ (land-extensive uses such as storage yards) gives a flatter curve.

### Competition and Equilibrium Land-Use Pattern

**Sorting rule.** At a given rent level, the user with the **steeper** bid-rent curve (larger $t/q$ for households, larger marginal delivery cost per unit land for firms) outbids others closer to the center. Users with flatter curves are pushed outward.

**City edge.** The built-up city ends where the highest bid falls to the agricultural rent: $R(x_b)=R_a$.

**Rich or poor near the center?** For households, the sorting depends on how land demand and the cost of commuting respond to income. If the income elasticity of land demand exceeds the income elasticity of the marginal cost of commuting, higher-income households have flatter bid-rent curves and live farther out. Otherwise they locate nearer the center. Which case applies is an empirical matter.

**Multiple crossings.** Curves in the family $B(1-x/X)^{1/s}$ can in principle cross more than once, so the envelope should be computed rather than assumed to follow a single crossing order. The script below does this numerically.

**Process:**

```mermaid
flowchart TD
    A["Define user: income or price, transport cost per km, land share"] --> B["Fix reference utility or zero-profit condition"]
    B --> C["Solve for maximum rent per hectare at each distance x"]
    C --> D["Bid-rent curve: B times (1 - x/X) to the power 1/s"]
    D --> E["Repeat for every competing user"]
    E --> F["Upper envelope: highest bidder takes each parcel"]
    F --> G["Boundaries where curves cross; city edge where rent equals agricultural rent"]
    G --> H["Compute gradients, area shares, and sensitivities"]
```

### Worked Example: Four Competing Uses

Illustrative parameters (not empirical estimates), with rents in thousand CU per hectare per year and distance in km:

| Use | $B$ (center rent) | $X$ (km) | $s$ (land share) | Exponent $1/s$ | Initial slope $-B/(sX)$ |
| --- | --- | --- | --- | --- | --- |
| Office | 1000 | 25 | 0.10 | 10 | -400.0 |
| Residential | 150 | 45 | 0.30 | 3.33 | -11.1 |
| Logistics and warehousing | 40 | 70 | 0.50 | 2 | -1.14 |
| Agriculture | flat rent 2 | - | - | - | 0 |

**Bid rents at selected distances:**

| $x$ (km) | Office | Residential | Logistics |
| --- | --- | --- | --- |
| 0 | 1000.00 | 150.00 | 40.00 |
| 2 | 434.39 | 128.91 | 37.75 |
| 5 | 107.37 | 101.29 | 34.49 |
| 10 | 6.05 | 64.90 | 29.39 |
| 20 | 0.00 | 21.14 | 20.41 |
| 30 | 0.00 | 3.85 | 13.06 |
| 50 | 0.00 | 0.00 | 3.27 |

**Resulting land-use pattern:**

| Zone | Use | Distance range | Share of city area |
| --- | --- | --- | --- |
| 1 | Office | 0 - 5.14 km | 0.89 % |
| 2 | Residential | 5.14 - 20.38 km | 13.16 % |
| 3 | Logistics | 20.38 - 54.35 km | 85.94 % |
| Beyond | Agriculture | over 54.35 km | - |

The office curve is enormous at the center but collapses within a few kilometers, because its low land share makes it very sensitive to access. Households outbid logistics until about 20 km, where the flatter logistics curve takes over. Logistics holds the outer land until its bid falls to the agricultural rent at 54.35 km.

[Inference] The ordering of uses is a consequence of the chosen parameters. With different land shares or access costs, industry could instead sit nearer the center, as in cities organized around ports and rail terminals.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 390" width="640" height="390" role="img">
<title>Bid-Rent Curves and Urban Land Use Zones (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Bid-Rent Curves and Urban Land Use Zones (svg_diagram)</text>
<line x1="70" y1="320" x2="620" y2="320" stroke="currentColor" stroke-width="1" opacity="0.6" />
<line x1="70" y1="320" x2="70" y2="40" stroke="currentColor" stroke-width="1" opacity="0.6" />
<text x="62" y="324" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">0</text>
<text x="62" y="257" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">40</text>
<text x="62" y="189" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">80</text>
<text x="62" y="122" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">120</text>
<text x="62" y="54" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">160</text>
<text x="70" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">0</text>
<text x="160" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">10</text>
<text x="250" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">20</text>
<text x="340" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">30</text>
<text x="430" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">40</text>
<text x="520" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">50</text>
<text x="610" y="334" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">60</text>
<polyline points="107.7,50 110.0,81.2 112.2,108.7 114.5,133.3 116.7,155.3 119.0,174.9 121.2,192.5 123.5,208.0 125.7,221.9 128.0,234.2 130.2,245.1 132.5,254.7 137.0,270.7 143.7,288.1 150.5,299.8 161.7,311.0 173.0,316.3 195.5,319.5" fill="none" stroke="#4472c4" stroke-width="2" />
<polyline points="70.0,66.9 83.5,93.9 97.0,118.9 110.5,141.8 124.0,162.9 137.5,182.2 151.0,199.7 164.5,215.6 178.0,230.0 191.5,242.9 205.0,254.5 218.5,264.8 232.0,273.9 245.5,281.9 259.0,288.9 272.5,294.9 286.0,300.0 299.5,304.4 313.0,308.1 326.5,311.1 340.0,313.5 353.5,315.4 367.0,316.9 380.5,318.0 394.0,318.8 407.5,319.4 421.0,319.7 448.0,320.0" fill="none" stroke="#2e9e5b" stroke-width="2" />
<polyline points="70.0,252.5 88.0,256.3 106.0,260.0 124.0,263.6 142.0,267.0 160.0,270.4 178.0,273.7 196.0,276.8 214.0,279.8 232.0,282.8 250.0,285.6 268.0,288.3 286.0,290.9 304.0,293.3 322.0,295.7 340.0,298.0 358.0,300.1 376.0,302.1 394.0,304.1 412.0,305.9 430.0,307.6 448.0,309.2 466.0,310.7 484.0,312.1 502.0,313.3 520.0,314.5 538.0,315.5 556.0,316.5 574.0,317.3 592.0,318.0 610.0,318.6" fill="none" stroke="#8a6d3b" stroke-width="2" />
<line x1="70" y1="316.6" x2="610" y2="316.6" stroke="#888888" stroke-width="1.5" stroke-dasharray="5 4" />
<polyline points="107.7,50.0 110.5,88.1 112.8,114.8 115.0,138.8 116.3,151.0 124.0,162.9 133.0,175.9 142.0,188.2 151.0,199.7 160.0,210.5 169.0,220.6 178.0,230.0 187.0,238.8 196.0,246.9 205.0,254.5 214.0,261.5 223.0,267.9 232.0,273.9 241.0,279.3 250.0,284.3 253.4,286.1 268.0,288.3 286.0,290.9 304.0,293.3 322.0,295.7 340.0,298.0 358.0,300.1 376.0,302.1 394.0,304.1 412.0,305.9 430.0,307.6 448.0,309.2 466.0,310.7 484.0,312.1 502.0,313.3 520.0,314.5 538.0,315.5 556.0,316.5 559.1,316.6 610.0,316.6" fill="none" stroke="#d62728" stroke-width="4" opacity="0.5" />
<line x1="116.3" y1="151" x2="116.3" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.6" />
<line x1="253.4" y1="286.1" x2="253.4" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.6" />
<line x1="559.1" y1="316.6" x2="559.1" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" opacity="0.6" />
<circle cx="132.8" cy="175.7" r="5" fill="#d62728" />
<text x="142" y="170" font-size="11" font-family="sans-serif" fill="currentColor">Facility optimum x* = 7.0 km</text>
<text x="120" y="60" font-size="11" font-family="sans-serif" fill="currentColor">Office (1000 at x = 0, off scale)</text>
<text x="120" y="306" font-size="10" font-family="sans-serif" fill="currentColor">5.1 km</text>
<text x="258" y="306" font-size="10" font-family="sans-serif" fill="currentColor">20.4 km</text>
<text x="556" y="306" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">54.3 km</text>
<text x="93" y="352" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Office</text>
<text x="185" y="352" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Residential</text>
<text x="406" y="352" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Logistics and warehousing</text>
<text x="585" y="352" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Agric.</text>
<text x="340" y="378" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Distance from center x (km)</text>
<text x="18" y="180" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 18 180)">Bid rent per hectare per year</text>
<line x1="380" y1="62" x2="404" y2="62" stroke="#4472c4" stroke-width="2" />
<text x="410" y="66" font-size="11" font-family="sans-serif" fill="currentColor">Office</text>
<line x1="380" y1="80" x2="404" y2="80" stroke="#2e9e5b" stroke-width="2" />
<text x="410" y="84" font-size="11" font-family="sans-serif" fill="currentColor">Residential</text>
<line x1="380" y1="98" x2="404" y2="98" stroke="#8a6d3b" stroke-width="2" />
<text x="410" y="102" font-size="11" font-family="sans-serif" fill="currentColor">Logistics and warehousing</text>
<line x1="380" y1="116" x2="404" y2="116" stroke="#888888" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="410" y="120" font-size="11" font-family="sans-serif" fill="currentColor">Agriculture (flat, R = 2)</text>
<line x1="380" y1="134" x2="404" y2="134" stroke="#d62728" stroke-width="4" opacity="0.5" />
<text x="410" y="138" font-size="11" font-family="sans-serif" fill="currentColor">Market rent (upper envelope)</text>
</svg>

### Rent Gradients: Measures and Properties

For the unified bid-rent form $\Psi(x)=B(1-x/X)^{1/s}$ there are three common ways to describe the gradient:

| Measure | Definition | Closed form |
| --- | --- | --- |
| Absolute gradient | $-d\Psi/dx$ | $\Psi/\big(s(X-x)\big)$ |
| Proportional (log) gradient | $-d\ln\Psi/dx$ | $1/\big(s(X-x)\big)$ |
| Elasticity of rent w.r.t. distance | $-x\,\Psi'/\Psi$ | $x/\big(s(X-x)\big)$ |

**Values for the household in the starting example** ($s=0.3$, $X=45$, $B=150$):

| $x$ (km) | Rent $\Psi$ | Absolute gradient | Log gradient (per km) | Lot size $q$ (ha) |
| --- | --- | --- | --- | --- |
| 0 | 150.00 | 11.11 | 0.0741 | 0.090 |
| 5.5 | 97.13 | 8.20 | 0.0844 | 0.122 |
| 10 | 64.90 | 6.18 | 0.0952 | 0.162 |
| 15 | 38.83 | 4.31 | 0.1111 | 0.232 |
| 20 | 21.14 | 2.82 | 0.1333 | 0.355 |

The absolute gradient falls with distance (convexity), while the *proportional* gradient rises, because rent shrinks faster in relative terms as net income approaches zero. A single constant exponential rate therefore describes only an average.

### Comparative Statics

Using the four-use example, with the household curve changed one parameter at a time (other bids unchanged):

| Scenario | Office zone | Residential zone | Logistics zone | Residential area share |
| --- | --- | --- | --- | --- |
| Base case | 0 - 5.14 km | 5.14 - 20.38 km | 20.38 - 54.35 km | 13.16 % |
| Commuting cost +20 % (so $X$ falls from 45 to 37.5) | 0 - 5.36 km | 5.36 - 15.89 km | 15.89 - 54.35 km | 7.57 % |
| Income +20 % at the same utility ($B$ rises by $1.2^{1/s}$, $X$ from 45 to 54) | 0 - 3.51 km | 3.51 - 33.53 km | 33.53 - 54.35 km | 37.65 % |

Higher commuting cost **rotates** the household bid-rent curve downward around its center value, so households retreat toward the center and logistics moves inward. Higher income lifts the whole curve and flattens the proportional gradient, so households outbid offices and logistics over a wider area. These results come from modeling the shift as a change in $B$ and $X$, and in a closed-city model the endogenous utility would modify them.

### Empirical Estimation of Gradients

A common specification is the **negative exponential**, $R(x)=R_0e^{-\gamma x}$, estimated by ordinary least squares in logs:

$$\ln R_i=a-\gamma x_i+\varepsilon_i$$

Here $\gamma$ is the proportional gradient: each extra kilometer lowers rent by about $1-e^{-\gamma}$. This form is also used for population density gradients. The Cobb-Douglas bid rent above is a power of a linear function rather than an exponential, so the log-linear fit approximates an average gradient.

**Illustration.** Synthetic rents were generated from the household bid-rent curve over 5.2 to 20.3 km (200 observations, multiplicative log-normal noise with standard deviation 0.15, random seed 42) and fitted by OLS in logs:

| Quantity | Value |
| --- | --- |
| Estimated $\hat\gamma$ | 0.0976 per km (about 9.3 % per km) |
| $R^2$ | 0.882 |
| Fitted rent at the center | 167.1 (true value 150) |
| Analytic log gradient at 5.2 km / 20.3 km | 0.0838 / 0.1350 |

The estimate falls inside the range of analytic local gradients, as expected for an average. Extrapolating the fitted line back to the center overshoots the true rent, because the true log-rent curve is concave in distance, so a straight line fitted to part of it lies above it outside the fitted range.

**Practical cautions.**

- Misspecified functional form biases both the level and the gradient.
- Omitted amenities, zoning, parcel size, and building height confound the distance effect.
- Straight-line distance may be a poor proxy for travel time or cost.
- Observations are spatially correlated, so standard errors from plain OLS can be too small.
- Cities with several employment centers violate the single-center assumption.

### Extensions

- **Polycentric cities.** With several centers $c_k$, the rent surface for a user type is the envelope over centers, $\max_k\Psi(\lVert x-c_k\rVert)$, creating secondary rent peaks around subcenters.
- **Network travel costs.** Replace distance with generalized travel cost or time, which may be nonlinear and direction-dependent (roads, transit lines).
- **Amenities and externalities.** Add location-specific terms to the bid rent, which shift the curve rather than just rotate it.
- **Housing production.** Allowing builders to substitute capital for land (taller buildings near the center) strengthens convexity of the rent and density gradients.
- **Land-use regulation.** Height limits and zoning cap bids at certain locations and displace uses from where their bid rent is highest.
- **Dynamics.** Durable buildings adjust slowly, so observed rents may reflect past conditions rather than the current equilibrium.

### Connection to Facility Location and Center-of-Gravity Models

Classical facility location treats land as free or priced uniformly. Bid-rent theory supplies the land-price surface, so a siting model can include it.

**Extended siting objective.** For a facility needing $L$ hectares, with demand points $a_i$ and weights $w_i$, and a market rent surface $R(s)$:

$$\min_s\;\sum_i w_i\lVert s-a_i\rVert+L\,R(s)$$

The first-order condition at an interior optimum is $\sum_i w_i u_i=-L\,\nabla R(s)$, where $u_i$ is the unit vector from $a_i$ to $s$. Marginal transport cost balances the marginal land saving. The pure Weber solution is the special case of a flat rent surface, and the center of gravity is the corresponding solution for the squared-distance variant.

**One-dimensional illustration.** A facility makes trips costing $Q\tau=30$ (thousand CU per km per year) to a market at the center and needs $L=4$ ha. It takes the four-use market rent surface as given (price taker). Total cost is $C(x)=Q\tau\,x+L\,R(x)$. Because $R$ is the upper envelope of convex curves, $C$ is convex and has a unique minimum:

| Option | Location | Annual cost (thousand CU) |
| --- | --- | --- |
| At the market center | 0 km | 4000.0 |
| Cost-minimizing site | 6.98 km | 551.5 |

At the optimum the market rent is 85.55 per hectare, and the rent slope satisfies $-R'(x^*)\approx7.5=Q\tau/L$. The facility sits where the land saved per extra kilometer just offsets the extra freight. Trip-intensive facilities with small footprints (large $Q\tau/L$) move toward the center, and land-extensive, low-trip facilities (small $Q\tau/L$) move outward.

**Capitalization.** When many facilities are free to choose locations, rent differences adjust until they offset transport cost differences. This is why rent gradients are often read as the market price of access.

**Caution.** This analysis treats the facility as small relative to the land market, and it ignores zoning, parcel availability, and assembly costs.

### Computational Implementation

The script computes bid rents, the land-use envelope and its boundaries (by root-finding), comparative statics, the Alonso-Muth check, a log-linear gradient estimate, and the facility siting optimum.

**Example**

```python
import numpy as np
from scipy.optimize import brentq
from scipy.integrate import quad

def psi(x, B, X, s):
    """Bid rent per hectare: B * (1 - x/X)^(1/s) for x < X, else 0."""
    x = np.asarray(x, dtype=float)
    return np.where(x < X, B * np.clip(1 - x / X, 0.0, None) ** (1.0 / s), 0.0)

users = {
    "Office":      dict(B=1000.0, X=25.0, s=0.10),
    "Residential": dict(B=150.0,  X=45.0, s=0.30),
    "Logistics":   dict(B=40.0,   X=70.0, s=0.50),
}
R_AGR = 2.0   # flat agricultural rent per hectare

def envelope(users, r_agr=R_AGR, x_max=100.0, n=200001):
    """Land-use sequence and boundaries from the upper envelope of the bid-rent curves."""
    names = list(users) + ["Agriculture"]
    curves = [lambda x, u=u: psi(x, **u) for u in users.values()] + [lambda x: np.full_like(np.asarray(x, float), r_agr)]
    xs = np.linspace(0, x_max, n)
    vals = np.array([c(xs) for c in curves])
    best = vals.argmax(axis=0)
    out, start = [], 0.0
    for k in np.where(np.diff(best) != 0)[0]:
        i, j = best[k], best[k + 1]
        xb = brentq(lambda x: float(curves[i](x) - curves[j](x)), xs[k], xs[k + 1])
        out.append((names[i], start, xb)); start = xb
    out.append((names[best[-1]], start, np.inf))
    return out

def show(title, users):
    print(title)
    rings = envelope(users)
    r_city = rings[-2][2]
    for name, a, b in rings[:-1]:
        share = 100 * (b**2 - a**2) / r_city**2
        print(f"  {name:<11} {a:6.2f} - {b:6.2f} km   area share = {share:5.2f}%")
    print(f"  Agriculture beyond {r_city:.2f} km")

# 1. Bid rents at selected distances
print("Bid rent (thousand CU per hectare per year)")
print(f"  {'x (km)':<8}" + "".join(f"{n:>13}" for n in users))
for x in [0, 2, 5, 10, 20, 30, 50]:
    print(f"  {x:<8}" + "".join(f"{float(psi(x, **u)):13.2f}" for u in users.values()))

# 2. Land-use pattern and comparative statics for households
show("Base case", users)
u_t = {k: dict(v) for k, v in users.items()}; u_t["Residential"]["X"] = 45 / 1.2        # commuting cost +20%
show("Household commuting cost +20% (X shrinks)", u_t)
u_y = {k: dict(v) for k, v in users.items()}                                            # income +20%, same utility
u_y["Residential"]["B"] = 150 * 1.2 ** (1 / 0.3); u_y["Residential"]["X"] = 45 * 1.2
show("Household income +20% (B and X rise)", u_y)

# 3. Alonso-Muth condition: slope of bid rent = -t/q for the household, q = s*t*(X-x)/psi
res = users["Residential"]; t = 1.0
print("Alonso-Muth check (households)")
for x in [5.5, 10.0, 15.0, 20.0]:
    h = 1e-5
    slope = (float(psi(x + h, **res)) - float(psi(x - h, **res))) / (2 * h)
    q = res["s"] * t * (res["X"] - x) / float(psi(x, **res))
    print(f"  x = {x:5.1f}  lot size q = {q:6.3f} ha   dPsi/dx = {slope:8.3f}   -t/q = {-t / q:8.3f}")

# 4. Log-linear (exponential) gradient estimated from noisy synthetic rents
rng = np.random.default_rng(42)
x = rng.uniform(5.2, 20.3, 200)
rent = psi(x, **res) * np.exp(rng.normal(0, 0.15, 200))
slope, intercept = np.polyfit(x, np.log(rent), 1)
resid = np.log(rent) - (intercept + slope * x)
r2 = 1 - resid.var() / np.log(rent).var()
print("Log-linear fit ln R = a - gamma x")
print(f"  gamma_hat = {-slope:.4f} per km   R2 = {r2:.3f}   fitted center rent = {np.exp(intercept):.1f}")
print(f"  analytic log-gradient 1/(s(X-x)): {1/(res['s']*(res['X']-5.2)):.4f} at 5.2 km, {1/(res['s']*(res['X']-20.3)):.4f} at 20.3 km")

# 5. Price-taking facility: minimize transport + land cost  C(x) = Q*tau*x + L*R_env(x)
Q_TAU, L = 30.0, 4.0     # thousand CU per km per year; hectares
xs = np.linspace(0, 60, 600001)
r_env = np.maximum.reduce([psi(xs, **u) for u in users.values()] + [np.full_like(xs, R_AGR)])
C = Q_TAU * xs + L * r_env
k = C.argmin()
print("Facility siting with a land-rent surface")
print(f"  cost at market (x = 0):  {C[0]:8.1f}")
print(f"  optimal x* = {xs[k]:.2f} km, cost = {C[k]:.1f}, land rent there = {r_env[k]:.2f} per ha")
```

**Output**



```
Bid rent (thousand CU per hectare per year)
  x (km)         Office  Residential    Logistics
  0             1000.00       150.00        40.00
  2              434.39       128.91        37.75
  5              107.37       101.29        34.49
  10               6.05        64.90        29.39
  20               0.00        21.14        20.41
  30               0.00         3.85        13.06
  50               0.00         0.00         3.27
Base case
  Office        0.00 -   5.14 km   area share =  0.89%
  Residential   5.14 -  20.38 km   area share = 13.16%
  Logistics    20.38 -  54.35 km   area share = 85.94%
  Agriculture beyond 54.35 km
Household commuting cost +20% (X shrinks)
  Office        0.00 -   5.36 km   area share =  0.97%
  Residential   5.36 -  15.89 km   area share =  7.57%
  Logistics    15.89 -  54.35 km   area share = 91.46%
  Agriculture beyond 54.35 km
Household income +20% (B and X rise)
  Office        0.00 -   3.51 km   area share =  0.42%
  Residential   3.51 -  33.53 km   area share = 37.65%
  Logistics    33.53 -  54.35 km   area share = 61.93%
  Agriculture beyond 54.35 km
Alonso-Muth check (households)
  x =   5.5  lot size q =  0.122 ha   dPsi/dx =   -8.197   -t/q =   -8.197
  x =  10.0  lot size q =  0.162 ha   dPsi/dx =   -6.181   -t/q =   -6.181
  x =  15.0  lot size q =  0.232 ha   dPsi/dx =   -4.314   -t/q =   -4.314
  x =  20.0  lot size q =  0.355 ha   dPsi/dx =   -2.819   -t/q =   -2.819
Log-linear fit ln R = a - gamma x
  gamma_hat = 0.0976 per km   R2 = 0.882   fitted center rent = 167.1
  analytic log-gradient 1/(s(X-x)): 0.0838 at 5.2 km, 0.1350 at 20.3 km
Facility siting with a land-rent surface
  cost at market (x = 0):    3999.9
  optimal x* = 6.98 km, cost = 551.5, land rent there = 85.55 per ha
```

Behavior and last-digit values may vary with library versions, grid resolution, and platform.

**Reading the results.**

- The numerical slope of the bid-rent curve matches $-t/q$ at every tested distance, confirming the Alonso-Muth relation for the closed-form household curve.
- Boundaries come from root-finding on the envelope, so they are not tied to a grid step.
- The facility's optimal location lies inside the residential zone of the market rent surface. This is not a coincidence of the numbers: the cost-minimizing condition $-L\,R'(x^*)=Q\tau$ picks the point where the market gradient equals 7.5 per hectare per kilometer.

**Conclusion**

Bid-rent theory converts the question "who gets which land?" into a comparison of rent-paying capacities across distance. Each user's bid-rent curve reflects how much accessibility is worth to it: income net of commuting for households, and net price net of access costs for firms. The rent gradient is the price of accessibility per unit of land, and it is typically steep and convex near the center. The upper envelope of bids determines land-use zones, the city's edge, and the land-price surface that facility location models must account for.

### Limitations and Critiques

- The monocentric, featureless-plain setting ignores the polycentric structure of most metropolitan areas and the uneven shape of transport networks.
- Closed-form results depend on Cobb-Douglas functional forms, and other forms change curvature and sorting patterns.
- The model is static and assumes land markets clear instantly, while buildings are durable and zoning is often binding.
- Households differ in tastes, family structure, and amenity preferences that distance-based bids omit.
- Estimated gradients can mix the effects of distance with those of amenities, lot size, and building characteristics.
- The price-taker treatment of a facility ignores its own effect on local land prices and the cost of assembling parcels.

### Checkpoints

1. **For the household with $B=150$, $X=45$, $s=0.3$, $t=1$, what is the bid rent and the lot size at 15 km?**

   $\Psi(15)=150(1-15/45)^{1/0.3}\approx38.83$ per hectare. The lot size is $q=s\,t\,(X-x)/\Psi=0.3\times30/38.83\approx0.232$ ha.
2. **Why does the household bid-rent curve flatten with distance?**

   The gradient is $-t/q$. Lot size $q$ rises with distance as rent falls, so commuting cost per unit of land falls and the slope magnitude shrinks.
3. **A facility has $Q\tau=30$ and needs $L=4$ ha. What rent slope must prevail at its optimal site?**

   $-R'(x^*)=Q\tau/L=7.5$ per hectare per kilometer.
4. **What does a smaller land share $s$ do to a bid-rent curve?**

   The exponent $1/s$ grows, so the curve is higher and steeper near the center and falls off sharply. This is why low-land-share uses such as offices concentrate at the center.

**Related Topics**

- Alonso-Muth-Mills monocentric city model, closed-city equilibrium, and population density gradients
- Hedonic price models and empirical land value estimation
- Polycentric urban models and rent surfaces over transport networks
- Housing supply, building height, and land-use regulation
- Weber problem with land-cost and rent terms
- Location-allocation models with facility-specific fixed and land costs
- Spatial equilibrium and agglomeration economies
- Optimization of siting problems with nonconvex cost surfaces