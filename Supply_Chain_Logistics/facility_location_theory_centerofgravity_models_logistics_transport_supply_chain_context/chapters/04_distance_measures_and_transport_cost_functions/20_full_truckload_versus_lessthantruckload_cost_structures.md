## Full Truckload Versus Less-Than-Truckload Cost Structures

### Overview

Truck freight is bought in two fundamentally different ways, and each produces a different cost function when distance, shipment size, and facility placement are modeled:

- **Full truckload (FTL):** a shipper pays for exclusive use of a vehicle, so the price is driven by the *distance the truck travels*. Cost is almost independent of the weight loaded, up to the vehicle's capacity.
- **Less-than-truckload (LTL):** a shipper pays for a share of a vehicle and a terminal network, so the price is driven by *shipment weight, density, and lane*. Cost rises with weight but falls per unit of weight.

Location models need this distinction because the transport rate in the Weber objective (minimize total weighted transport cost from one or more facilities to demand or supply points) is not a constant. It depends on shipment size, mode, and distance. A center-of-gravity calculation (the weighted mean of point coordinates, with weights proportional to volume times rate) is only as good as the rates behind its weights. This topic covers how each structure is built, where they cross over, and how they feed into location analysis.

### Definitions and Operating Characteristics

| Aspect | Full Truckload (FTL) | Less-Than-Truckload (LTL) |
| --- | --- | --- |
| Pricing basis | Per loaded mile or flat lane rate per truck | Per hundredweight (cwt) by freight class, weight break, and lane, less a negotiated discount |
| Cost driver | Vehicle distance, deadhead, driver time | Weight, density/class, terminal handling, linehaul share |
| Dependence on weight | Flat up to payload or cube limit | Increasing in weight, with decreasing cost per unit weight |
| Dependence on distance | Approximately linear | Concave (tapering) |
| Handling | Typically loaded once and unloaded once | Handled at origin and destination terminals, sometimes at intermediate ones |
| Typical shipment size | Roughly a full trailer (payload commonly 40,000–45,000 lb, about 26–30 pallet positions) | Commonly from under 100 lb up to about 20,000 lb |
| Transit behavior | Direct, one driver-day covers roughly 500 miles under US hours-of-service rules | Slower and more variable because of terminal dwell and network scheduling |
| Damage and loss exposure | Lower, because of fewer touches | Higher, because of cross-dock handling |
| Best fit | Large shipments, dedicated lanes, private fleets | Small shipments, frequent replenishment, many-to-many flows |

Typical payloads and pallet counts vary by trailer type, tare weight, axle limits, and jurisdiction.

### Full Truckload Cost Structure

#### Pricing Formula

For a single-pickup, single-delivery move of distance $d$:

$$C_{FTL}(d) = \max\left(M_{FTL},\; r_{FTL}\, d\right) + A$$

- $r_{FTL}$: all-in rate per loaded mile (or the base rate plus a fuel surcharge).
- $M_{FTL}$: minimum charge for the lane.
- $A$: accessorial charges.

The load must satisfy both $w \le Q_w$ (weight capacity) and $V \le Q_v$ (cube capacity). Within those limits, $C_{FTL}$ does not depend on $w$, so the cost per ton falls hyperbolically as the truck fills:

$$c_{FTL}(w) = \frac{C_{FTL}(d)}{w}$$

For a multi-stop truckload with $s$ delivery stops, add a stop-off charge $\sigma$ and use the routed distance:

$$C_{FTL}(D_{route}, s) = \max\left(M_{FTL},\; r_{FTL}\, D_{route}\right) + \sigma\,(s-1) + A$$

#### Carrier Cost Build-Up

The carrier's cost is priced per loaded mile but must recover the empty miles it drives to reposition. With $c_m$ the carrier's all-in cost per vehicle-mile, $\epsilon$ the share of miles driven empty, and $\mu$ a margin:

$$r_{FTL} = \frac{c_m}{1-\epsilon}\,(1+\mu)$$

**Example (illustrative):** $c_m = 1.60$ USD per mile, $\epsilon = 0.15$, $\mu = 0.06$ gives $r_{FTL} = 1.60/0.85 \times 1.06 \approx 2.00$ USD per loaded mile.

Lane imbalance matters. A *headhaul* lane (high outbound demand) tends to be priced higher than the *backhaul* direction, because carriers can more easily fill a return trip on strong lanes and must reposition empty on weak ones. Contract rates and spot rates also differ, and spot rates fluctuate with capacity conditions.

#### Fuel Surcharge

Fuel surcharges are commonly indexed to a published diesel price with a fixed base and a fuel-economy peg:

$$FSC_{per\ mile} = \frac{P_{diesel} - P_{base}}{MPG_{peg}}$$

**Example (illustrative):** $P_{diesel} = 4.00$, $P_{base} = 1.20$, $MPG_{peg} = 6$ gives $FSC \approx 0.467$ USD per mile. Schedules differ by carrier and contract.

#### Common FTL Accessorials

- **Detention:** charged after a free loading or unloading window is exceeded.
- **Truck ordered not used (TONU):** compensation when a booked truck is canceled late.
- **Stop-off charges:** per additional pickup or delivery.
- **Layover:** when a driver waits overnight because of delays.
- **Lumper or driver-assist fees,** tarping, team drivers, hazmat, and temperature-control premiums.

**Key Points**

- FTL is effectively the cost-per-mile (vehicle-distance) model applied commercially: the price follows the truck, not the cargo.
- The effective cost per ton-mile depends on load factor and empty running, so the same truck rate gives very different cargo-based rates at different fill levels.

### Less-Than-Truckload Cost Structure

#### Network Economics

LTL carriers consolidate many small shipments through a terminal network. A shipment typically moves through pickup and delivery (P&D) routes, origin and destination terminals, and a linehaul between them. Costs are dominated by handling and by P&D density, which do not scale with distance. For this reason LTL pricing carries a large distance-independent component, and cost per unit weight tapers with distance.

```mermaid
flowchart LR
    S["Shipper"] --> PU["Pickup route (P&D)"]
    PU --> OT["Origin terminal: sort and consolidate"]
    OT --> LH["Linehaul trailer"]
    LH --> DT["Destination terminal: sort and deconsolidate"]
    DT --> DL["Delivery route (P&D)"]
    DL --> C["Consignee"]
```

A stylized per-cwt cost decomposition for a lane with linehaul distance $d$ is:

$$\rho(d) \approx \alpha_{P\&D} + \alpha_{term} + \beta\, d^{\gamma}, \qquad 0 < \gamma \le 1$$

Here $\alpha$ terms capture pickup, delivery, and terminal handling, and the last term captures linehaul. This is a modeling form, not a published carrier formula [Inference].

#### Tariff Mechanics

1. **Freight class:** classes run from 50 to 500 (18 classes in the NMFC system), assigned by density, stowability, handling, and liability. Higher class means a higher rate. The NMFC rules have been revised in recent years, including a density-based reform announced for 2025 [Unverified for current details; confirm the active classification rules with the carrier].
2. **Density:** computed as pounds per cubic foot, with cubic feet equal to length × width × height in inches divided by 1,728. Low-density freight is classed higher because it uses trailer space.
3. **Weight breaks:** the base rate per cwt declines at defined weight thresholds.
4. **Discount:** carriers publish a base tariff and shippers negotiate a percentage discount from it. Discounts are commonly large, but the level depends on account volume, lane, and carrier.
5. **Minimum charge:** a floor per shipment.
6. **Fuel surcharge:** a percentage applied to the discounted charge, indexed to diesel prices.
7. **Accessorials:** liftgate, residential delivery, limited-access locations, inside delivery, appointment scheduling, redelivery, and reweigh or reclassification fees.

#### Rating Function

With $w$ the shipment weight, $b_j$ the weight-break thresholds, $R(\cdot)$ the base rate per cwt for the lane and class, $\delta$ the discount, $\phi$ the fuel surcharge rate, and $M$ the minimum charge:

$$base(w) = \min\left\{ \frac{w}{100}\,R(w),\;\; \min_{b_j > w} \frac{b_j}{100}\,R(b_j) \right\}$$



$$C_{LTL}(w,d) = (1+\phi)\,\max\left\{ M,\; (1-\delta)\, base(w) \right\} + A$$

The inner minimum implements the common *rate at the higher weight break* rule: when shipping slightly under a break would cost more than paying for the next break, the shipper is charged for the break weight.

**Example (weight-break rule):** if a 9,000 lb shipment would cost $90 \times 17 = 1{,}530$ at the 5,000 lb band's rate but only $100 \times 14 = 1{,}400$ at the 10,000 lb band's rate, the lower figure applies.

#### Unit Cost Behavior

$$c_{LTL}(w) = \frac{C_{LTL}(w,d)}{w}$$

This is a decreasing step-like function of $w$. Cost per unit weight drops at each weight break, and for very light shipments it rises sharply because of the minimum charge.

**Key Points**

- LTL cost is increasing in weight, but cost per ton is decreasing in weight, which creates an incentive to consolidate.
- Density and class can change the price more than distance does, so cubic volume must be tracked alongside weight.
- Reweigh and reclassification can raise the invoiced charge above the quoted one.

### Cost Curves and Breakeven Analysis

The cost-minimizing mode for a shipment of weight $w$ over distance $d$ is the lower envelope:

$$C(w,d) = \min\left\{ C_{LTL}(w,d),\; C_{FTL}(d) \right\}$$

Because $C_{FTL}$ is flat in $w$ and $C_{LTL}$ is increasing, the curves cross once. The crossing weight $w^*$ solves $C_{LTL}(w^*,d) = C_{FTL}(d)$. If the net LTL charge within the relevant weight band is a constant $\rho$ USD per cwt (after discount and fuel), then:

$$w^* = \frac{100\, C_{FTL}(d)}{\rho}$$

Below $w^*$, LTL is cheaper. Above it, FTL is cheaper. The lower envelope is not convex, so optimization that includes mode choice generally needs enumeration or mixed-integer formulations rather than gradient methods.

#### Effect of Distance

FTL cost grows roughly linearly in distance, while the LTL per-cwt rate grows concavely. In that stylized setting, the breakeven weight increases with distance, so LTL stays competitive for heavier shipments on long lanes [Inference]. Actual tariffs are zone- or band-based, so the effect appears as steps rather than a smooth curve. Service differences also matter, since long LTL lanes can take several days longer than a direct truckload.

#### Beyond Cost

Breakeven weight is a screening figure. Shipments near the breakeven are often decided by transit time, damage exposure, pallet or cube utilization, inventory implications, and carrier reliability, not by freight price alone.

### Intermediate Options

| Option | Description | Cost behavior |
| --- | --- | --- |
| Volume LTL / partial truckload | Large LTL shipments (commonly several pallets to about 20,000 lb) quoted on linear feet or cube, often with a spot or flat quote | Lower rate per cwt than standard tariffs, with less handling |
| Multi-stop truckload (milk run) | One dedicated truck serves several pickup or delivery stops | Cost is $r \cdot D_{route} + \sigma(s-1)$, which can beat several separate LTL shipments |
| Pooled or consolidated distribution | A third party combines many shippers' freight into truckloads for part of the route, then breaks it down regionally | Gives FTL linehaul economics on part of the lane, with extra handling at the breakpoints |
| Zone-skipping | LTL freight is consolidated into a truckload to a distant regional hub, then injected into the local LTL network | Replaces a long LTL linehaul with a cheaper FTL linehaul plus a short local LTL leg |

### Shipment Size, Frequency, and Inventory Trade-off

Freight cost per unit falls as shipment size $q$ rises, but larger shipments mean longer replenishment cycles and more cycle stock. For annual demand $D$ and holding cost $h$ per unit per year:

$$TC(q) = \frac{D}{q}\, C(q,d) + \frac{h\, q}{2}$$

Because $C(q,d)$ has weight breaks and a mode switch, the minimum often sits at or just beyond a weight break or near the FTL threshold rather than at a smooth interior point. A fixed order cost can be added if needed. The worked example below evaluates this trade-off numerically.

### Integration into Facility Location

#### Effective Rates Replace Constant Rates

In the Weber objective $\sum_i a_i\, d_i(x,y)$, the lane weight $a_i$ should be the freight cost per unit distance on lane $i$, not just tonnage. With mode and shipment size considered, define the effective rate per ton-mile:

$$r_i^{eff} = \frac{C_i(q_i, d_i)}{(q_i/2000)\, d_i}$$

where $q_i$ is shipment weight in pounds, $C_i$ is the cost for the selected mode, and the factor 2,000 converts pounds to short tons. The weight becomes $a_i = r_i^{eff}\, w_i$ with $w_i$ the annual tonnage.

#### Market Pull from Differentiated Inbound and Outbound Rates

Plants and distribution centers typically receive inbound freight in truckloads (low $r^{eff}$) and ship outbound in smaller lots (high $r^{eff}$). In the Weber objective, a point with a higher weight $a_i$ pulls the optimum toward itself.

**Example (one dimension):** a supplier at $x=0$ ships 1,000 tons per year inbound at 0.09 USD per ton-mile (truckload). A market at $x=400$ miles receives 1,000 tons per year outbound at 0.30 USD per ton-mile (small-lot LTL). Total cost with the facility at position $x$ is

$$TC(x) = 90\,x + 300\,(400 - x), \qquad 0 \le x \le 400$$

with weights in USD per mile per year. The cost is 120,000 USD at the supplier, 36,000 USD at the market, and decreases linearly in between, so the facility locates at the market. This is the classic result that when outbound rates exceed inbound rates, facilities are pulled toward customers. It is a stylized two-point case. Real networks with many points, fixed terminal costs, and capacity limits can give different answers.

#### Consolidation and Mode Splits

A distribution center can convert expensive small shipments into cheaper ones: it receives full truckloads inbound and delivers locally, replacing many long-haul LTL shipments with a few long-haul FTL shipments plus short local deliveries. Location models capture this by assigning different rate functions to the inbound and outbound legs, and by comparing a direct-ship network (LTL from source to customers) against a consolidated network (FTL to the facility, then local delivery).

#### Concavity and Node Solutions

Tapering LTL and fixed-plus-variable FTL cost structures are concave in distance. In location theory, concave distance-cost functions tend to push optima toward demand or supply nodes rather than interior points. This is a general tendency, not a guarantee for every instance.

#### Fixed-Point Procedure

Because rates depend on shipment mode and size, which depend on distances, which depend on the location, a common approach is iterative:

1. Initialize the location at the center of gravity.
2. Compute distances to all points.
3. Select the cheapest mode and compute $r_i^{eff}$ for each lane.
4. Update weights $a_i = r_i^{eff} w_i$ and re-solve the location (for example, with the Weiszfeld algorithm).
5. Repeat until the location and modes stop changing.

Convergence is not guaranteed because mode switches introduce discontinuities, so test several starting points [Inference].

#### Relationship to the Cost-per-Mile and Ton-Kilometer Models

The **cost-per-mile model** prices a vehicle's distance, $C = c_m D$. This is the economic core of FTL. The **ton-kilometer model** prices cargo weight times distance, $C = r \sum w_i d_i$. This is the natural description of LTL once rates are expressed per weight and distance. Converting between them depends on payload utilization $u$, rated payload $Q$, and empty-running share $\epsilon$:

$$c_{tm} = \frac{c_m}{Q\,u\,(1-\epsilon)}$$

LTL and FTL therefore lie on a continuum: LTL is the cargo-based, shared-vehicle end, and FTL is the vehicle-based, dedicated end.

### Worked Example

A shipper sends freight over a 500-mile lane.

**Assumptions (all illustrative):**

- FTL: 2.00 USD per loaded mile all-in, minimum charge 350 USD. Cost per truck is $\max(350, 2.00 \times 500) = 1{,}000$ USD.
- LTL: class 100 base tariff by weight break (below), 60% discount, 25% fuel surcharge on the net charge, and a net minimum charge of 95 USD before fuel.

| Weight band (lb) | Base rate (USD per cwt) | Net rate after 60% discount (USD per cwt) |
| --- | --- | --- |
| 0–499 | 38.00 | 15.20 |
| 500–999 | 32.00 | 12.80 |
| 1,000–1,999 | 26.00 | 10.40 |
| 2,000–4,999 | 21.00 | 8.40 |
| 5,000–9,999 | 17.00 | 6.80 |
| 10,000–19,999 | 14.00 | 5.60 |
| 20,000 and over | 11.50 | 4.60 |

Within the 10,000–19,999 lb band, the net rate including fuel is $5.60 \times 1.25 = 7.00$ USD per cwt, so the breakeven formula gives $w^* = 100 \times 1000 / 7.00 \approx 14{,}286$ lb.

```python
BREAKS = [  # (minimum weight in lb, base rate in USD per cwt)
    (0, 38.00), (500, 32.00), (1000, 26.00), (2000, 21.00),
    (5000, 17.00), (10000, 14.00), (20000, 11.50),
]
DISCOUNT = 0.60
FUEL = 0.25
LTL_MIN = 95.00      # net minimum charge before fuel
FTL_RATE = 2.00      # USD per loaded mile, all-in
FTL_MIN = 350.00
DIST = 500           # miles


def band_rate(w):
    rate = BREAKS[0][1]
    for lo, r in BREAKS:
        if w >= lo:
            rate = r
    return rate


def ltl_cost(w):
    best = (w / 100) * band_rate(w)
    for lo, r in BREAKS:            # rate at a higher weight break if cheaper
        if lo > w:
            best = min(best, (lo / 100) * r)
    net = max(LTL_MIN, best * (1 - DISCOUNT))
    return net * (1 + FUEL)


def ftl_cost():
    return max(FTL_MIN, FTL_RATE * DIST)


print(f"Lane distance: {DIST} miles")
print(f"FTL cost per truck: {ftl_cost():,.2f} USD\n")
print(f"{'Weight (lb)':>12} {'LTL (USD)':>10} {'FTL (USD)':>10} "
      f"{'LTL/ton-mi':>13} {'FTL/ton-mi':>13}  Cheaper")
for w in [400, 800, 1500, 3000, 6000, 9000, 12000, 20000]:
    l, f = ltl_cost(w), ftl_cost()
    tm = (w / 2000) * DIST
    cheaper = "LTL" if l < f else "FTL"
    print(f"{w:>12,} {l:>10,.2f} {f:>10,.2f} {l / tm:>13.4f} {f / tm:>13.4f}  {cheaper}")

w_star = next(w for w in range(1, 44001) if ltl_cost(w) >= ftl_cost())
print(f"\nBreakeven weight (LTL cost >= FTL cost): {w_star:,} lb")

D = 78_000   # annual demand in lb
H = 0.40     # holding cost in USD per lb-year
print("\nShipment size trade-off (annual):")
for q in [1500, 3000, 6000, 12000]:
    n = D / q
    freight = n * ltl_cost(q)
    hold = (q / 2) * H
    print(f"q = {q:>6,} lb  shipments = {n:5.1f}  freight = {freight:>9,.2f}  "
          f"holding = {hold:>8,.2f}  total = {freight + hold:>9,.2f}")
```

**Output**

```text
Lane distance: 500 miles
FTL cost per truck: 1,000.00 USD

 Weight (lb)  LTL (USD)  FTL (USD)    LTL/ton-mi    FTL/ton-mi  Cheaper
         400     118.75   1,000.00        1.1875       10.0000  LTL
         800     128.00   1,000.00        0.6400        5.0000  LTL
       1,500     195.00   1,000.00        0.5200        2.6667  LTL
       3,000     315.00   1,000.00        0.4200        1.3333  LTL
       6,000     510.00   1,000.00        0.3400        0.6667  LTL
       9,000     700.00   1,000.00        0.3111        0.4444  LTL
      12,000     840.00   1,000.00        0.2800        0.3333  LTL
      20,000   1,150.00   1,000.00        0.2300        0.2000  FTL

Breakeven weight (LTL cost >= FTL cost): 14,286 lb

Shipment size trade-off (annual):
q =  1,500 lb  shipments =  52.0  freight = 10,140.00  holding =   300.00  total = 10,440.00
q =  3,000 lb  shipments =  26.0  freight =  8,190.00  holding =   600.00  total =  8,790.00
q =  6,000 lb  shipments =  13.0  freight =  6,630.00  holding = 1,200.00  total =  7,830.00
q = 12,000 lb  shipments =   6.5  freight =  5,460.00  holding = 2,400.00  total =  7,860.00
```

Exact printed digits may vary slightly with floating-point behavior.

**Reading the results:**

- The 9,000 lb shipment is rated at the 10,000 lb break (1,400 USD base, 560 USD net, 700 USD with fuel) because that is cheaper than rating it at the 5,000 lb band's rate.
- Cost per ton-mile for LTL falls from 1.1875 USD at 400 lb to 0.23 USD at 20,000 lb, while FTL cost per ton-mile falls much faster, from 10.00 to 0.20 USD, because the truck's fixed charge is spread over more weight.
- In the shipment-size table, total cost is lowest at 6,000 lb and nearly equal at 12,000 lb, so ordering policy matters as much as mode choice.

**Breakeven sensitivity to the FTL rate** (same LTL tariff, 500 miles, within the 10,000–19,999 lb band):

| FTL rate (USD per mile) | FTL cost per truck (USD) | Breakeven weight (lb, approx.) |
| --- | --- | --- |
| 1.60 | 800 | 11,429 |
| 2.00 | 1,000 | 14,286 |
| 2.40 | 1,200 | 17,143 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 380" width="620" height="380" role="img">
<title>LTL vs FTL Cost by Shipment Weight (svg_diagram)</title>
<rect width="620" height="380" fill="#ffffff" />
<text x="310" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">LTL vs. FTL Cost by Shipment Weight, 500-Mile Lane (svg_diagram)</text>
<line x1="70" y1="40" x2="70" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="300" x2="560" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="213.3" x2="560" y2="213.3" stroke="#dddddd" stroke-width="1" />
<line x1="70" y1="126.7" x2="560" y2="126.7" stroke="#dddddd" stroke-width="1" />
<line x1="70" y1="40" x2="560" y2="40" stroke="#dddddd" stroke-width="1" />
<text x="62" y="304" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">0</text>
<text x="62" y="217" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">500</text>
<text x="62" y="131" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">1,000</text>
<text x="62" y="44" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">1,500</text>
<text x="70" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">0</text>
<text x="168" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">5,000</text>
<text x="266" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">10,000</text>
<text x="364" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">15,000</text>
<text x="462" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">20,000</text>
<text x="560" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">25,000</text>
<text x="315" y="345" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Shipment weight (lb)</text>
<text x="18" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(-90 18 170)">Cost per shipment (USD)</text>
<line x1="70" y1="126.7" x2="560" y2="126.7" stroke="#c0392b" stroke-width="2.5" />
<polyline points="70,279.4 77.8,279.4 85.7,277.8 99.4,266.2 128.8,245.4 187.6,211.6 246.4,178.7 305.2,154.4 350,126.7 462,100.7 560,50.8" fill="none" stroke="#1f5fa8" stroke-width="2.5" />
<circle cx="350" cy="126.7" r="5" fill="#222222" />
<text x="356" y="146" font-family="sans-serif" font-size="11" fill="#222222">Breakeven ≈ 14,286 lb</text>
<line x1="90" y1="62" x2="115" y2="62" stroke="#1f5fa8" stroke-width="2.5" />
<text x="121" y="66" font-family="sans-serif" font-size="11" fill="#222222">LTL (tabulated points, linear interpolation)</text>
<line x1="90" y1="82" x2="115" y2="82" stroke="#c0392b" stroke-width="2.5" />
<text x="121" y="86" font-family="sans-serif" font-size="11" fill="#222222">FTL (1,000 USD per truck)</text>
<text x="315" y="368" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555555">Illustrative tariff; the segment beyond 20,000 lb is extrapolated at the 20,000+ lb rate</text>
</svg>

### Mode Selection Logic

```mermaid
flowchart TD
    A["Shipment: weight w, volume V, distance d, service needs"] --> B{"Does w or V approach truck capacity?"}
    B -- Yes --> C["Full truckload (FTL)"]
    B -- No --> D{"Is w above breakeven weight w*?"}
    D -- Yes --> E["Request volume LTL or partial truckload quote"]
    D -- No --> F["Standard LTL with class and weight-break tariff"]
    E --> G{"Can pooling or multi-stop routing beat the quote?"}
    G -- Yes --> H["Multi-stop truckload or pooled distribution"]
    G -- No --> I["Keep as volume LTL"]
    F --> J{"Can orders be consolidated to raise q?"}
    J -- Yes --> D
    J -- No --> K["Ship LTL as is"]
```

### Practical Considerations and Pitfalls

- **Quoted versus invoiced weight and class:** LTL carriers reweigh and re-measure freight. Poor density or dimension data leads to reclassification charges.
- **Accessorial creep:** liftgate, residential, and limited-access fees can add materially to LTL cost on small shipments, and detention and TONU charges can do the same for FTL. Include expected accessorials in effective-rate calculations.
- **Capacity and cube limits:** a truck can cube out before it weighs out. Always check both constraints.
- **Rate data:** use carrier contracts and tariffs where possible. Published averages are only for early screening.
- **Service value:** LTL transit variability, damage exposure, and tracking differences are not captured in a pure freight-cost comparison.
- **Discontinuities:** weight breaks, minimum charges, and mode switches make the cost function non-smooth. Smooth location algorithms such as Weiszfeld need care, and grid search or mixed-integer methods are often safer.
- **Common errors:** using a flat average rate for all shipment sizes, ignoring deadhead in FTL cost-per-ton-mile, comparing LTL and FTL without the same fuel and accessorial treatment, and ignoring the effect of order frequency on shipment size.
- **Behavior varies:** tariff rules, fuel surcharge schedules, and classification practices differ by carrier and change over time.

### Conclusion

FTL and LTL embody two cost structures. FTL charges for the vehicle's distance and is nearly flat in cargo weight, so unit cost falls rapidly with load. LTL charges for the cargo's weight and class and recovers network handling costs, so cost rises with weight but unit cost tapers through weight breaks. Their lower envelope creates a breakeven shipment weight that depends on the FTL rate, the LTL discount and fuel terms, the lane, and the weight-break structure. In facility location, this means rates attached to lanes must reflect the mode and shipment size actually used, inbound and outbound legs often carry very different effective rates, and consolidation can reshape the network. A defensible location study states its rate assumptions explicitly, tests sensitivity to the FTL rate, the LTL discount, and shipment size, and treats the resulting piecewise cost function with appropriate solution methods.

### Related Topics

- Weber problem and the Weiszfeld algorithm with mode-dependent weights
- Freight classification (NMFC), density, and dimensional pricing
- Parcel and small-package cost structures
- Intermodal, rail, and drayage cost structures
- Multi-stop routing and milk-run economics
- Economic order quantity with freight discounts and weight breaks
- Consolidation, cross-docking, and zone-skipping networks
- Backhaul pricing, lane imbalance, and contract versus spot rates
- Circuity factors and routed distance in transport cost estimation