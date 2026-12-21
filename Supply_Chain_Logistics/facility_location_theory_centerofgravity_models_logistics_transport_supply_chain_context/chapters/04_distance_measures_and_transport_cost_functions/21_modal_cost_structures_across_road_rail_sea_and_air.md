## Modal Cost Structures Across Road Rail Sea and Air


### Purpose and Scope

The **Center-of-Gravity (CoG) model** places a facility at the point $x$ that minimizes total weighted transport cost:

$$\min_{x}\ \sum_{i=1}^{n} w_i\, r_i\, d_i(x)$$

Here $w_i$ is the volume (tonnes) moving between the facility and node $i$, $r_i$ is the transport rate per tonne-distance unit, and $d_i(x)$ is the distance between $x$ and node $i$. Two assumptions are built in: cost is proportional to distance, and each lane has one constant rate.

Real freight systems break both assumptions. Each transport mode (road, rail, sea, air) has a distinct mix of fixed and variable costs, different speeds, different terminal requirements, and different pricing conventions. Choosing the cheapest mode at each distance turns the cost curve into a **concave, piecewise-linear function** of distance, not a straight line.

This topic documents the cost structure of each mode and the formal cost model that combines them. It also covers the breakeven distances and value-density thresholds that determine mode dominance, and what all of this means for CoG-type location models.

**Disclaimer:** All numeric parameters in this document are illustrative orders of magnitude chosen for teaching. Actual costs vary by region, carrier, commodity, year, fuel price, trade imbalance, and market conditions.

---

### Anatomy of Transport Cost

Transport cost for any mode decomposes into the following categories.

| Category | Description | Behavior with distance | Typical examples |
| --- | --- | --- | --- |
| Fixed (per shipment) | Incurred once per shipment regardless of distance | Constant | Terminal handling, documentation, booking, lift-on/lift-off, customs, first/last-mile pickup and delivery |
| Distance-variable (line-haul) | Scales with kilometres moved | Linear | Fuel, tires, maintenance, track/road wear, variable crew pay |
| Time-variable | Scales with elapsed time rather than distance | Linear in time | Driver wages, vessel daily hire, equipment depreciation, insurance |
| Capacity and utilization | Cost spread over actual load carried | Depends on load factor and empty running | Empty backhauls, partially filled vessels, belly-cargo space |
| Network and infrastructure | Access to the way, terminals and networks | Mostly fixed to the carrier, passed through as tariffs | Track access charges, port dues, canal tolls, airport landing fees |
| Inventory-in-transit | Capital tied up in goods while moving | Linear in transit time | Carrying cost of cargo value |
| Externalities and regulation | Costs imposed by policy | Often linear in distance | Carbon pricing, fuel levies, road tolls |

```mermaid
flowchart TD
    TLC["Total Logistics Cost per tonne"] --> TC["Transport charges"]
    TLC --> TIME["Time-related costs"]
    TLC --> EXT["Externality and regulatory costs"]
    TC --> FIX["Fixed per shipment: terminals, handling, documents, first and last mile"]
    TC --> VAR["Distance-variable: fuel, labor, maintenance, equipment wear"]
    TIME --> INV["In-transit inventory carrying cost"]
    TIME --> SS["Safety stock driven by transit-time variability"]
    EXT --> CO2["Carbon pricing and fuel levies"]
    EXT --> TOLL["Tolls, track access, canal and port dues"]
```

---

### General Modal Cost Model

For mode $m$ and geodesic (straight-line) distance $d$, the **door-to-door freight cost per tonne** is an affine function:

$$F_m(d) = a_m + c_m\,\kappa_m\, d$$

- $a_m$: fixed cost per tonne (terminals, handling, documents, first and last mile), in USD/t
- $c_m$: line-haul cost per tonne-km, in USD/t-km
- $\kappa_m \ge 1$: **circuity factor**, the ratio of network distance to geodesic distance for that mode

**Transit time** is also affine in distance:

$$t_m(d) = t_{0,m} + \frac{\kappa_m\, d}{s_m}$$

where $t_{0,m}$ is fixed time (handling, dwell, pickup, delivery) and $s_m$ is the effective line-haul speed.

**In-transit inventory carrying cost** per tonne is $h\cdot t_m(d)$, where $h$ is the carrying cost per tonne-hour:

$$h = \frac{V\, i}{8760}$$

Here $V$ is cargo value (USD/t) and $i$ is the annual inventory carrying rate. The constant 8760 is the number of hours in a year.

The **Total Logistics Cost** (freight plus time cost) is:

$$TLC_m(d) = \underbrace{\left(a_m + h\,t_{0,m}\right)}_{A_m} + \underbrace{\left(c_m + \frac{h}{s_m}\right)\kappa_m}_{B_m}\, d = A_m + B_m\, d$$

Each mode is therefore a straight line with intercept $A_m$ and slope $B_m$. The cost-minimizing mode at any distance forms the **lower envelope** of these lines.

#### Vehicle-Level Derivation of the Line-Haul Rate

The per-tonne-km line-haul cost can be built from vehicle economics:

$$c_m = \frac{k_m + \tau_m / s_m}{Q_m\,\lambda_m\,\phi_m}$$

- $k_m$: distance-based cost per vehicle-km (fuel, tires, maintenance)
- $\tau_m$: time-based cost per vehicle-hour (driver, depreciation, insurance)
- $Q_m$: nominal payload (tonnes)
- $\lambda_m$: load factor when loaded (fraction of payload capacity used)
- $\phi_m$: share of vehicle-km that are loaded (the remainder is empty repositioning)

The product $\lambda_m\phi_m$ is a key cost driver. Imbalanced trade lanes (empty return legs) raise the effective rate on the loaded direction.

---

### Mode-by-Mode Cost Structures

#### Road (Trucking)

**Structure: low fixed cost, high variable cost.**

- **Infrastructure:** The road network is publicly provided. Carriers pay indirectly through fuel taxes, tolls, and vehicle fees, so the carrier's own fixed costs are small.
- **Cost drivers:** Driver wages and benefits, fuel, tires, repair and maintenance, vehicle depreciation or lease, insurance, tolls, permits, and overhead. These split into distance-based ($k$) and time-based ($\tau$) components.
- **Terminal needs:** Minimal. Door-to-door service has no transshipment, so $a_m$ is the lowest of all modes.
- **Shipment size:** A truck carries roughly 20–25 tonnes, so unit costs show limited economies of scale.
- **Regulation:** Driver hours-of-service rules cap daily productive time (for example, a federal limit of 11 driving hours in a 14-hour window in the United States, and 9 hours daily driving, extendable to 10 twice weekly, in the EU). This limits $s_m$ on long hauls, because rest periods add elapsed time.
- **Rate structures:** Full-truckload (FTL) is priced per kilometre or per load. Less-than-truckload (LTL) uses tariffs by weight class and distance band with a minimum charge:

$$R_{LTL} = \max\left(R_{\min},\ w\cdot r(d)\right)$$

**Illustrative derivation:** With $k=0.60$ USD/km, $\tau=40$ USD/h, $s=65$ km/h, $Q=24$ t, $\lambda=0.85$ and $\phi=0.85$:

$$c_{road} = \frac{0.60 + 40/65}{24\times 0.85\times 0.85} = \frac{1.215}{17.34} \approx 0.070\ \text{USD/t-km}$$

**Location implication:** Road offers the greatest flexibility for locating a facility, because almost any site is reachable. It dominates short and medium hauls and is the default for outbound distribution to dispersed customers.

#### Rail

**Structure: high fixed cost, low variable cost, strong economies of density.**

- **Infrastructure:** Track, signaling, yards, and terminals are enormous fixed assets. In some systems (for example, North American Class I railways) the operator owns the track and bundles its cost into rates. In others (for example, much of Europe) operators pay **track access charges** to an infrastructure manager.
- **Cost drivers:** Locomotives and wagons (capital or lease), crews, traction energy (diesel or electric), yard switching, maintenance of way, and terminal operations.
- **Terminal requirement:** Rail is terminal-to-terminal. Door-to-door service needs **drayage** (a truck move) at both ends, plus lift-on/lift-off or rail-yard handling:

$$a_{rail} \approx 2\,(D_{dray}) + 2\,\tau_{lift}$$

- **Service types:**
  - *Unit trains* (a single commodity from one origin to one destination, such as coal or grain) have the lowest cost per tonne.
  - *Intermodal* trains carry containers or trailers.
  - *Manifest/carload* service is slowest and costliest, because of yard classification.
- **Economies of density and scale:** Spreading fixed infrastructure and crew cost over more tonnes and longer trains lowers the per-tonne-km rate.
- **Speed and reliability:** Effective speed $s_m$ is well below the line-haul speed because of dwell in yards, scheduled slots, and interchange between railways. Gauge changes or border handovers add fixed time $t_{0,m}$.

**Location implication:** A site with a rail siding or adjacent intermodal terminal avoids part of the drayage cost, lowering $a_{rail}$ for that site and widening the distance range where rail wins.

#### Sea (Maritime Shipping)

**Structure: highest fixed and terminal cost, lowest variable cost per tonne-km.**

- **Cost components of a voyage:**
  - *Capital costs*: vessel purchase or charter hire.
  - *Operating costs (OPEX)*: crew, maintenance, insurance.
  - *Voyage costs*: bunker fuel, port dues, canal tolls.
  - *Cargo handling costs*: terminal handling charges (THC) at origin and destination ports.
- **Economies of scale:** Large container ships (on the order of 20,000+ TEU) and bulk carriers (hundreds of thousands of deadweight tonnes) spread capital and crew over huge payloads, driving $c_m$ very low. The constraint is port and canal depth and handling capacity.
- **Fuel-speed relationship:** A common engineering approximation is that daily fuel consumption scales with the cube of speed:

$$f_{day} = k_f\,v^3 \quad\Rightarrow\quad \text{fuel per nautical mile} \propto v^2$$

This is why **slow steaming** cuts fuel cost sharply but raises transit time and inventory cost.

- **Cost-minimizing vessel speed:** For a voyage of $D$ nautical miles at speed $v$ knots, with daily fixed cost $K$ (capital and OPEX) and fuel price $p$:

$$C_{voy}(v) = \frac{D}{24\,v}K + p\,k_f\,\frac{v^2 D}{24}$$

Setting the derivative with respect to $v$ to zero gives:

$$v^* = \left(\frac{K}{2\,p\,k_f}\right)^{1/3}$$

*Illustrative numbers:* $K=40{,}000$ USD/day, $p=600$ USD/t, $k_f=150/24^3\approx 0.01085$ t/day/knot³ give $v^*\approx 14.5$ knots. Including the carrying cost of cargo, or the fleet-level cost of tying up more vessels for the same capacity, shifts the optimum upward.

- **Pricing conventions:**
  - Liner container rates are quoted per TEU or FEU, with surcharges such as bunker adjustment, currency adjustment, congestion, and peak-season.
  - Breakbulk and some liner cargo is charged by **weight or measurement (W/M)**, whichever yields more revenue per freight tonne.
  - Bulk cargo is chartered on spot or time-charter markets, with high rate volatility.
- **Distance and routing:** Sea distance depends on routes constrained by straits, canals, and ice. Disruptions (for example, Red Sea diversions around the Cape of Good Hope, or drought-related draft limits at the Panama Canal) can add thousands of nautical miles or cut canal capacity. $\kappa_{sea}$ is therefore highly route-specific and can change abruptly.
- **Regulatory costs:** Sulfur-fuel limits (the IMO 0.5% global cap since 2020) and carbon pricing (the EU Emissions Trading System has covered shipping on a phased basis since 2024, together with the FuelEU Maritime regulation from 2025) add cost components that vary with distance and fuel use.

**Location implication:** Sea shipping only reaches port nodes, so it requires pre- and on-carriage by road or rail. This favors facility locations at or near ports for import-dependent or export-oriented supply chains.

#### Air

**Structure: low fixed infrastructure cost to the shipper, but the highest variable cost per tonne-km; strongly time-driven.**

- **Cost drivers:** Aircraft ownership or lease, fuel (a large share of operating cost), crew, maintenance, airport landing and handling fees, air navigation charges, security screening, and ground handling at both ends.
- **Capacity types:**
  - *Dedicated freighters* have large payloads (roughly 100+ tonnes for the largest widebody freighters).
  - *Belly cargo* in passenger aircraft offers variable, lower-cost capacity that depends on passenger schedules and bag loads.
- **Chargeable weight:** Air carriers charge on the greater of actual and volumetric weight. A common IATA convention converts volume at 6,000 cm³ per kg:

$$W_c = \max\left(W_{actual},\ \frac{L\times W\times H}{6000}\right)$$

with dimensions in centimetres and weight in kilograms. Low-density cargo therefore costs disproportionately more.

- **Surcharges:** Fuel and security surcharges are passed through and vary over time.
- **Network structure:** Air networks are hub-and-spoke. Cost depends on routing through hubs, transfer time, and directional imbalance (empty or underfilled return legs).
- **Terminal requirement:** Airports are limited in number. First/last-mile road legs to and from airports are usually required, so $a_{air}$ is high even though the shipper pays no infrastructure cost directly.

**Location implication:** Air serves very high value-density goods and time-critical flows. A facility serving such flows benefits from airport proximity, where $a_{air}$ is lowest and cutoffs are latest.

---

### Comparative Profile of the Four Modes

The values below are **indicative orders of magnitude** and not benchmarks for any specific lane.

| Attribute | Road | Rail | Sea | Air |
| --- | --- | --- | --- | --- |
| Typical unit capacity | 20–25 t per truck | 1,000–10,000+ t per train | 10,000–200,000+ t per vessel | 40–130+ t per freighter |
| Fixed cost (terminals, first/last mile) | Lowest | Moderate–high | High | Highest |
| Variable cost (USD/t-km, line-haul) | 0.05–0.15 | 0.01–0.04 | 0.002–0.015 | 0.30–1.50 |
| Effective speed (km/h, door-to-door) | Medium | Low–medium | Low | Highest |
| Fixed transit time | Lowest | Medium | Highest | Low–medium |
| Network flexibility | Highest | Medium (fixed lines) | Low (ports only) | Low (airports only) |
| Capital intensity of carrier | Low | Very high | Very high | High |
| Economies of scale | Weak | Strong | Very strong | Moderate |
| Indicative CO₂ intensity (g/t-km) | 60–150 | 10–40 | 5–25 | 500–1,200 |
| Typical cargo | General freight, retail, perishables | Bulk, intermodal containers, heavy goods | Containers, bulk, oil, ore | Electronics, pharma, urgent spares |

---

### Breakeven Distances and the Lower Envelope

Two modes $i$ and $j$ are cost-equal where $A_i + B_i d = A_j + B_j d$. If mode $j$ has the higher intercept ($A_j > A_i$) and the lower slope ($B_j < B_i$), mode $j$ overtakes mode $i$ beyond the **breakeven distance**:

$$d^*_{ij} = \frac{A_j - A_i}{B_i - B_j}$$

If one mode has both the higher intercept and the higher slope, it is **dominated** and never optimal on freight and time cost alone.

The **optimal cost function** is the lower envelope:

$$f(d) = \min_{m}\ \left(A_m + B_m\, d\right)$$

The minimum of affine functions is **concave**. This yields the classical **tapering principle**: total transport cost rises with distance at a decreasing rate, and the average cost per tonne-km, $f(d)/d$, falls as distance grows because fixed terminal costs are spread over more kilometres and cheaper high-fixed-cost modes take over.

Rules of thumb often cited for road–rail intermodal breakeven range from a few hundred kilometres to around 1,000 km, depending on region, terminal quality and service frequency [Inference]. The worked example below shows how the number emerges from parameters.

---

### Worked Example

**Setup.** Compare the four modes for a general-merchandise cargo with value $V=20{,}000$ USD/t and annual carrying rate $i=25\%$. The carrying cost is:

$$h = \frac{20000\times 0.25}{8760} \approx 0.5708\ \text{USD per tonne-hour}$$

**Illustrative parameters** (circuity $\kappa_m=1$ for all modes):

| Mode | $a_m$ (USD/t) | $c_m$ (USD/t-km) | $s_m$ (km/h) | $t_{0,m}$ (h) | $A_m$ (USD/t) | $B_m$ (USD/t-km) |
| --- | --- | --- | --- | --- | --- | --- |
| Road | 5 | 0.070 | 55 | 6 | 8.42 | 0.0804 |
| Rail | 22 | 0.030 | 25 | 24 | 35.70 | 0.0528 |
| Sea | 45 | 0.008 | 25 | 96 | 99.79 | 0.0308 |
| Air | 120 | 0.550 | 600 | 36 | 140.55 | 0.5510 |

**Breakeven distances:**

$$d^*_{road,rail} = \frac{35.70 - 8.42}{0.0804 - 0.0528} \approx 990\ \text{km}$$



$$d^*_{rail,sea} = \frac{99.79 - 35.70}{0.0528 - 0.0308} \approx 2{,}913\ \text{km}$$

Direct road-to-sea breakeven is about 1,844 km, but rail overtakes road first (at about 990 km), so the road-to-sea switch is never the binding one. The lower envelope is: **road below about 990 km, rail from about 990 to 2,913 km, sea beyond about 2,913 km.** Air is dominated on freight plus carrying cost at this value density.

**Output (total logistics cost, USD per tonne):**

| Distance (km) | Road | Rail | Sea | Air | Best mode |
| --- | --- | --- | --- | --- | --- |
| 300 | 32.5 | 51.5 | 109.0 | 305.8 | Road |
| 800 | 72.7 | 78.0 | 124.5 | 581.3 | Road |
| 1,500 | 129.0 | 114.9 | 146.0 | 967.0 | Rail |
| 3,000 | 249.6 | 194.2 | 192.3 | 1,793.4 | Sea |
| 6,000 | 490.7 | 352.7 | 284.8 | 3,446.3 | Sea |

(svg_diagram) below plots these lines. The air line leaves the chart at about 834 km because the vertical axis is clipped at 600 USD/t.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 425" width="720" height="425" role="img" aria-label="Total logistics cost versus distance for road, rail, sea and air">
<rect x="0" y="0" width="720" height="425" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Total Logistics Cost vs Distance by Mode (svg_diagram)</text>
<g stroke="#e0e0e0" stroke-width="1">
<line x1="60" y1="236.7" x2="640" y2="236.7" />
<line x1="60" y1="143.3" x2="640" y2="143.3" />
<line x1="60" y1="50" x2="640" y2="50" />
</g>
<g stroke="#333333" stroke-width="1.5">
<line x1="60" y1="330" x2="640" y2="330" />
<line x1="60" y1="50" x2="60" y2="330" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">
<text x="60" y="348" text-anchor="middle">0</text>
<text x="156.7" y="348" text-anchor="middle">1,000</text>
<text x="253.3" y="348" text-anchor="middle">2,000</text>
<text x="350" y="348" text-anchor="middle">3,000</text>
<text x="446.7" y="348" text-anchor="middle">4,000</text>
<text x="543.3" y="348" text-anchor="middle">5,000</text>
<text x="640" y="348" text-anchor="middle">6,000</text>
<text x="54" y="334" text-anchor="end">0</text>
<text x="54" y="240" text-anchor="end">200</text>
<text x="54" y="147" text-anchor="end">400</text>
<text x="54" y="54" text-anchor="end">600</text>
</g>
<text x="350" y="370" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Distance (km)</text>
<text transform="translate(16,190) rotate(-90)" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Total cost (USD per tonne)</text>
<line x1="60" y1="326.1" x2="640" y2="101" stroke="#d62728" stroke-width="2.5" />
<line x1="60" y1="313.3" x2="640" y2="165.4" stroke="#1f77b4" stroke-width="2.5" />
<line x1="60" y1="283.4" x2="640" y2="197.1" stroke="#2ca02c" stroke-width="2.5" />
<line x1="60" y1="264.4" x2="140.6" y2="50" stroke="#9467bd" stroke-width="2.5" />
<g font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold">
<text x="646" y="105" fill="#d62728">Road</text>
<text x="646" y="169" fill="#1f77b4">Rail</text>
<text x="646" y="201" fill="#2ca02c">Sea</text>
</g>
<text x="148" y="62" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#9467bd">Air exits chart at about 834 km</text>
<line x1="155.7" y1="288.9" x2="190" y2="126" stroke="#777777" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="155.7" cy="288.9" r="5" fill="#ffffff" stroke="#111111" stroke-width="1.5" />
<text x="192" y="122" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Road to Rail breakeven, about 990 km</text>
<line x1="341.6" y1="241.5" x2="365" y2="292" stroke="#777777" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="341.6" cy="241.5" r="5" fill="#ffffff" stroke="#111111" stroke-width="1.5" />
<text x="367" y="296" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Rail to Sea breakeven, about 2,913 km</text>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">
<line x1="70" y1="392" x2="94" y2="392" stroke="#d62728" stroke-width="3" />
<text x="100" y="396">Road</text>
<line x1="180" y1="392" x2="204" y2="392" stroke="#1f77b4" stroke-width="3" />
<text x="210" y="396">Rail</text>
<line x1="290" y1="392" x2="314" y2="392" stroke="#2ca02c" stroke-width="3" />
<text x="320" y="396">Sea</text>
<line x1="390" y1="392" x2="414" y2="392" stroke="#9467bd" stroke-width="3" />
<text x="420" y="396">Air</text>
</g>
<text x="360" y="416" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#555555">Illustrative parameters: value 20,000 USD/t, carrying rate 25% per year; cost axis clipped at 600 USD/t</text>
</svg>

---

### Value Density and the Air-versus-Sea Threshold

Air is dominated in the example above because the cargo value is modest. Air becomes optimal when the carrying cost saved by faster transit exceeds the extra freight charge.

For two modes $\text{air}$ and $\text{sea}$ over distance $d$, with freight-only cost $F_m(d)=a_m+c_m d$ and transit time $t_m(d)$, the indifference carrying cost per tonne-hour is:

$$h^* = \frac{F_{air}(d) - F_{sea}(d)}{t_{sea}(d) - t_{air}(d)}$$

and the **critical cargo value** is:

$$V^* = \frac{8760\,h^*}{i}$$

**Example (10,000 km, $i=25\%$):**

- Sea: $F_{sea}=45+0.008\times 10000=125$ USD/t, and $t_{sea}=96+10000/25=496$ h
- Air: $F_{air}=120+0.55\times 10000=5620$ USD/t, and $t_{air}=36+10000/600\approx 52.7$ h

$$h^* = \frac{5620-125}{496-52.7}\approx 12.39\ \text{USD/t-h}\ \Rightarrow\ V^*\approx 434{,}000\ \text{USD/t}$$

| Cargo value (USD/t) | Sea total (USD/t) | Air total (USD/t) | Cheaper mode |
| --- | --- | --- | --- |
| 20,000 | 408.1 | 5,650.1 | Sea |
| 100,000 | 1,540.5 | 5,770.3 | Sea |
| 434,300 | 6,272.6 | 6,272.8 | Indifferent |
| 1,000,000 | 14,280.3 | 7,123.0 | Air |

This threshold counts only carrying cost. In practice, air is chosen at lower values because of stock-out penalties, product obsolescence, perishability, demand uncertainty, and the need to hold less safety stock. These factors effectively add a time penalty beyond $h$ [Inference].

---

### Cost versus Price: Charging Conventions

Observed **rates** (prices) are not identical to **costs**. The following conventions shape the data a location analyst will actually observe.

- **Cost-of-service pricing** sets the rate close to the carrier's cost plus margin. **Value-of-service pricing** sets rates according to cargo value and shipper willingness to pay, so higher-value goods pay more per tonne-km on the same lane.
- **Rate tapering** means the charge per tonne-km falls with distance. A typical tariff is $R(d)=a+b\,d$ with $R'' \le 0$ over bands.
- **Directional imbalance:** The headhaul direction (high demand) is priced higher than the backhaul. Using a single average rate in both directions mis-prices inbound versus outbound flows.
- **Minimum charges and shipment-size breaks:** LTL, air, and LCL (less-than-container-load) sea shipments have minimums. Full-load rates fall steeply with shipment size.
- **Chargeable-unit rules:** Air uses chargeable weight, sea uses W/M or TEU, and road uses weight class or pallet positions. Converting quoted rates to USD/t-km requires the actual density of the cargo.
- **Surcharges and market volatility:** Fuel, security, congestion, and peak-season surcharges can be a substantial share of the all-in rate, and spot rates (especially sea and air) can swing widely.

---

### Intermodal Chains

A multimodal move chains legs and transfers. Total cost is the sum of leg costs and transfer costs:

$$C_{chain} = \sum_{\ell} c_\ell\,\kappa_\ell\, d_\ell + \sum_{k} \tau_k$$

For a road–rail–road move, with $D$ the cost of each drayage leg and $\tau_{lift}$ the cost of each modal transfer:

$$C = 2\,D + 2\,\tau_{lift} + c_{rail}\,\kappa_{rail}\, d_{rail}$$

Each transfer also adds waiting and handling time to $t_{0}$. Because $\tau$ and $D$ are paid regardless of rail distance, they form the intercept that long-distance rail or sea must amortize. Siting a facility at an intermodal node removes one drayage leg and one transfer, shifting the breakeven toward shorter distances.

---

### Externalities and Carbon Pricing

When carbon pricing or an emissions-based levy applies, an additional distance-proportional cost term arises:

$$C^{ext}_m = p_{CO_2}\; e_m\; \kappa_m\, d$$

where $p_{CO_2}$ is the carbon price (USD per tonne of CO₂) and $e_m$ is the emission intensity (tonnes CO₂ per tonne-km).

**Illustration:** At $p_{CO_2}=100$ USD/t CO₂:

| Mode | Emission intensity (g/t-km, indicative) | Added cost (USD/t-km) |
| --- | --- | --- |
| Road | 100 | 0.0100 |
| Rail | 25 | 0.0025 |
| Sea | 10 | 0.0010 |
| Air | 600 | 0.0600 |

Carbon pricing increases the slope $B_m$ of each mode in proportion to its emission intensity. It strengthens the cost advantage of rail and sea, and it penalizes road and especially air. Because the pass-through and coverage of carbon charges differ by jurisdiction and mode, actual effects must be measured case by case.

---

### Implications for Facility Location and Center-of-Gravity Models

#### Effective Weights Must Use Marginal Rates

The CoG iteration (the Weiszfeld algorithm) minimizes $\sum_i w_i\,g_i(\lVert x-p_i\rVert)$. For a differentiable cost $g$, the stationarity condition is:

$$x = \frac{\sum_i w_i\, g'(d_i)\, p_i / d_i}{\sum_i w_i\, g'(d_i)/d_i}$$

For the piecewise-affine envelope, $g'(d)$ equals the slope $B_m$ of the **currently dominant mode**. The correct weight in a CoG step is therefore the **marginal** rate $w_i B_{m(d_i)}$, not the average rate $f(d_i)/d_i$. The fixed charge $A_m$ does not change the gradient, but it determines which mode is active and shifts the objective level.

#### The Objective Is Non-Convex

Because $f(d)$ is concave in distance, the total cost is not convex in $x$. Consequences:

- Several local minima can exist, and the Weiszfeld-type iteration converges only to a stationary point, not necessarily the global optimum.
- Optimal solutions tend to pull toward **demand or supply nodes** and **transshipment points** (ports, rail heads), a result related to Hoover's transfer-cost argument: where a mode change must occur anyway, locating the facility there avoids paying terminal costs twice.
- At mode breakeven distances, the marginal rate drops discontinuously, so naive iteration can oscillate or stall. Damping, multi-start, and a final derivative-free polish on the true objective are good practice.

#### Discrete Mode and Location Choice

The joint problem is:

$$\min_{x\in\mathcal{X}}\ \sum_i w_i \min_{m\in\mathcal{M}_i(x)}\left[A_m + B_m\,\lVert x-p_i\rVert\right]$$

where $\mathcal{X}$ is the feasible set of candidate sites and $\mathcal{M}_i(x)$ is the set of modes physically available on the lane from $x$ to node $i$. Sea and air are only available when $x$ and $p_i$ have port or airport access, and rail requires a siding or terminal.

#### Inbound versus Outbound Asymmetry

Inbound bulk raw materials typically move by rail or sea (low $B_m$), while outbound finished goods to dispersed customers move by road or air (higher $B_m$). The effective CoG weights for outbound flows are therefore larger per unit distance, and this pulls the optimal site toward markets for such supply chains and toward sources or ports for bulk-intensive ones.

---

### Implementation

The following Python code implements the modal cost model, breakeven distances, a marginal-rate Weiszfeld iteration, and a pattern-search polish on the true objective. Behavior depends on parameters and starting points, and results are not guaranteed to be globally optimal.

```python
from dataclasses import dataclass
import numpy as np

@dataclass(frozen=True)
class Mode:
    name: str
    a: float        # fixed cost, USD/t (terminals + first/last mile + documentation)
    b: float        # line-haul cost, USD/t-km
    speed: float    # effective speed on the line-haul leg, km/h
    t0: float       # fixed time (handling, dwell, pickup/delivery), h
    kappa: float = 1.0  # circuity factor: network distance / geodesic distance

MODES = [
    Mode("Road", 5.0, 0.070, 55.0, 6.0),
    Mode("Rail", 22.0, 0.030, 25.0, 24.0),
    Mode("Sea", 45.0, 0.008, 25.0, 96.0),
    Mode("Air", 120.0, 0.550, 600.0, 36.0),
]

def carry_per_hour(value_per_t, annual_rate=0.25):
    """In-transit inventory carrying cost, USD per tonne-hour."""
    return value_per_t * annual_rate / 8760.0

def total_cost(m, d_geo, h):
    d = m.kappa * d_geo
    return (m.a + h * m.t0) + (m.b + h / m.speed) * d

def best_mode(d_geo, h, modes=MODES):
    costs = {m.name: total_cost(m, d_geo, h) for m in modes}
    name = min(costs, key=costs.get)
    return name, costs[name]

def breakeven(m_lo, m_hi, h):
    """Distance at which the higher-fixed-cost mode m_hi overtakes m_lo."""
    a1, b1 = m_lo.a + h * m_lo.t0, (m_lo.b + h / m_lo.speed) * m_lo.kappa
    a2, b2 = m_hi.a + h * m_hi.t0, (m_hi.b + h / m_hi.speed) * m_hi.kappa
    return None if b1 <= b2 else (a2 - a1) / (b1 - b2)

def marginal_rate(d_geo, h, modes=MODES):
    m = min(modes, key=lambda mm: total_cost(mm, d_geo, h))
    return (m.b + h / m.speed) * m.kappa

def objective(x, P, w, h, modes=MODES):
    d = np.linalg.norm(P - x, axis=1)
    return sum(wi * best_mode(di, h, modes)[1] for wi, di in zip(w, d))

def weiszfeld_modal(P, w, h, x0=None, modes=MODES, iters=500, tol=1e-6):
    P = np.asarray(P, float); w = np.asarray(w, float)
    x = (w[:, None] * P).sum(0) / w.sum() if x0 is None else np.asarray(x0, float)
    for _ in range(iters):
        d = np.maximum(np.linalg.norm(P - x, axis=1), 1e-9)
        g = np.array([marginal_rate(di, h, modes) for di in d])
        c = w * g / d
        x_new = (c[:, None] * P).sum(0) / c.sum()
        if np.linalg.norm(x_new - x) < tol:
            return x_new
        x = x_new
    return x

def pattern_search(x, P, w, h, modes=MODES, step=100.0, min_step=0.01):
    """Derivative-free polish on the true (non-smooth) objective."""
    x = np.asarray(x, float); fx = objective(x, P, w, h, modes)
    dirs = [np.array(v, float) for v in ((1, 0), (-1, 0), (0, 1), (0, -1),
                                         (1, 1), (1, -1), (-1, 1), (-1, -1))]
    while step > min_step:
        improved = False
        for dv in dirs:
            cand = x + step * dv
            fc = objective(cand, P, w, h, modes)
            if fc < fx - 1e-12:
                x, fx, improved = cand, fc, True
        if not improved:
            step /= 2.0
    return x, fx

def solve_multistart(P, w, h, modes=MODES):
    P = np.asarray(P, float); w = np.asarray(w, float)
    centroid = (w[:, None] * P).sum(0) / w.sum()
    starts = [centroid] + [p for p in P]
    results = []
    for s in starts:
        x = weiszfeld_modal(P, w, h, x0=s, modes=modes)    # fast descent heuristic
        results.append(pattern_search(x, P, w, h, modes))  # validate on true objective
    return min(results, key=lambda r: r[1])

if __name__ == "__main__":
    h = carry_per_hour(20_000)
    road, rail, sea, air = MODES
    print(f"h = {h:.4f} USD per tonne-hour")
    print(f"Road->Rail breakeven: {breakeven(road, rail, h):.0f} km")
    print(f"Rail->Sea  breakeven: {breakeven(rail, sea, h):.0f} km")

    P = np.array([(0, 0), (1200, 100), (400, 900), (1500, 1000), (900, 300)], float)
    w = np.array([120, 80, 150, 60, 90], float)

    centroid = (w[:, None] * P).sum(0) / w.sum()
    x_w = weiszfeld_modal(P, w, h)
    x_best, f_best = solve_multistart(P, w, h)

    print(f"Centroid          : {centroid.round(1)}  cost = {objective(centroid, P, w, h):,.1f}")
    print(f"Marginal Weiszfeld: {x_w.round(1)}  cost = {objective(x_w, P, w, h):,.1f}")
    print(f"Multistart+polish : {x_best.round(1)}  cost = {f_best:,.1f}")

    d = np.linalg.norm(P - x_best, axis=1)
    for p, di in zip(P, d):
        name, c = best_mode(di, h)
        print(f"  node {tuple(int(v) for v in p)}: d = {di:7.1f} km, mode = {name}, cost = {c:6.1f} USD/t")
```

**Output:**

```text
h = 0.5708 USD per tonne-hour
Road->Rail breakeven: 990 km
Rail->Sea  breakeven: 2913 km
Centroid          : [654. 460.]  cost = 29,196.0
Marginal Weiszfeld: [679.4 427.7]  cost = 29,179.1
Multistart+polish : [719.8 429.8]  cost = 29,167.4
  node (0, 0): d =   838.4 km, mode = Road, cost =   75.8 USD/t
  node (1200, 100): d =   582.5 km, mode = Road, cost =   55.2 USD/t
  node (400, 900): d =   568.7 km, mode = Road, cost =   54.1 USD/t
  node (1500, 1000): d =   966.3 km, mode = Road, cost =   86.1 USD/t
  node (900, 300): d =   222.0 km, mode = Road, cost =   26.3 USD/t
```

**Interpretation of the output:**

- The plain weighted centroid is the cheapest to compute but not optimal under the modal cost function.
- The marginal-rate Weiszfeld iteration improves on it, but it settles at a stationary point near the node at (1500, 1000), whose distance of about 1,000 km sits just beyond the 990 km road-to-rail breakeven. That point is a kink in a concave cost curve, so the iteration is trapped in a different basin from the best solution.
- The pattern-search polish on the true objective moves to a location where all five lanes use road, which is cheaper overall.
- In this compact example the improvement is about 0.1%, because all lanes are short and mostly in one mode. The gap grows when lanes span multiple breakeven distances or when fixed charges differ widely across modes.

---

### Mode-Selection Logic

```mermaid
flowchart TD
    S["Shipment: value density, volume, distance, urgency"] --> U{"Time-critical or very high value per kg?"}
    U -- "Yes" --> AIR["Air, with road legs to and from airports"]
    U -- "No" --> W{"Ocean or navigable waterway between origin and destination?"}
    W -- "Yes" --> LD{"Long distance and large volume?"}
    LD -- "Yes" --> SEA["Sea, with road or rail pre-carriage and on-carriage"]
    LD -- "No" --> RR{"Distance above road-rail breakeven and rail terminals available?"}
    W -- "No" --> RR
    RR -- "Yes" --> RAIL["Rail or intermodal, with drayage"]
    RR -- "No" --> ROAD["Road, door-to-door"]
```

---

### Common Pitfalls

- **Using one average rate for all lanes.** This ignores tapering and overstates long-haul cost, which biases the CoG toward distant nodes.
- **Treating price as cost.** Quoted rates include margin, surcharges, and directional pricing. Check whether a rate is a spot quote, contract rate, or cost estimate.
- **Ignoring fixed and terminal charges.** Omitting $a_m$ makes high-fixed-cost modes (rail, sea, air) look cheaper than they are on short distances.
- **Ignoring time cost.** Omitting in-transit inventory cost understates the advantage of faster modes for high-value cargo.
- **Using straight-line distance for every mode.** Road, rail, sea, and air have different circuity, and sea routes depend on canals and straits. Use mode-specific network distances.
- **Ignoring empty running.** A one-directional flow can double the effective cost per loaded tonne-km.
- **Ignoring modal access constraints.** Sea and air are available only at ports and airports, and rail only where terminals or sidings exist.
- **Unit mismatches.** Converting rates quoted per TEU, per container, per pallet, or per chargeable kilogram to USD/t-km requires the actual cargo density and load factor.
- **Treating a stationary point as the optimum.** Concave piecewise costs create local minima. Validate the final location against the true objective.

---

**Key Points**

- Each mode has a distinct **fixed-versus-variable cost structure**: road has low fixed and high variable cost; rail and sea have high fixed and low variable cost; air has high fixed (terminal/handling) and by far the highest variable cost, but the shortest transit time.
- Freight plus time cost gives an affine function per mode, $TLC_m(d)=A_m+B_m d$. The **lower envelope** of these lines is concave and piecewise linear, and it explains the tapering of transport cost with distance.
- **Breakeven distances** follow $d^*_{ij}=(A_j-A_i)/(B_i-B_j)$. A mode with both higher intercept and higher slope is dominated.
- **Value density** controls the role of time: the critical value $V^*$ at which air beats sea is derived from the ratio of the freight-cost gap to the transit-time gap, and in the worked example it is roughly 434,000 USD/t when only inventory carrying cost is counted.
- In CoG models, the effective weight in the iteration is the **marginal rate** of the dominant mode, while the objective itself must include fixed charges. The resulting problem is non-convex, so multi-start and validation on the true objective are advisable.
- Sites at **intermodal nodes** (ports, rail terminals, airports) avoid duplicated terminal costs and can shift mode breakevens.
- All numeric parameters here are illustrative. Real rates vary with region, commodity, time, fuel prices, and market conditions.

**Conclusion**

Modal cost structures replace the CoG model's single constant rate with a mode-dependent, distance-dependent cost function. Fixed terminal and handling costs, line-haul rates, speed, time value, circuity, and policy costs together determine which mode dominates at each distance and for each cargo value. Incorporating the lower-envelope cost function, using marginal rates in the iterative update, and validating results on the true non-convex objective makes facility location models consistent with how freight is actually moved and priced.

**Related Topics**

- Tapering rate structures and distance-band tariffs
- Circuity factors and network versus Euclidean distance measures
- Intermodal terminal location and hub-and-spoke network design
- Inventory-in-transit and safety-stock costing in mode choice
- Transport cost functions with shipment-size economies (LTL, FTL, TEU)
- Weiszfeld algorithm variants and non-convex facility location heuristics
- Carbon-adjusted logistics cost and mode shift under emissions pricing
- Freight rate indices and volatility in sea and air markets
- Hoover's transfer-point principle and transshipment-based location theory