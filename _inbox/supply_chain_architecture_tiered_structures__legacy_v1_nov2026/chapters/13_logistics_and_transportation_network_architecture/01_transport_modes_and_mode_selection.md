## Transport Modes and Mode Selection


### Overview

A shipper must move 20 pallets of electronic components from a factory in southern China to a distribution center near Chicago. Air freight arrives in about five days but costs many times more per kilogram. Ocean freight takes about five weeks and is far cheaper per unit, but it ties up inventory for longer and varies more in arrival time. A rail-and-truck combination from a U.S. West Coast port sits in between. The right answer depends on the product's value, the urgency, the shipment size, and how much variability the receiving site can tolerate.

A **transport mode** is a way of moving goods over a network: road, rail, ocean, inland waterway, air, or pipeline. **Mode selection** is the decision of which mode, or combination of modes, to use for a given shipment, lane, or product. It is made by comparing the total cost and service consequences of each option. Mode selection affects transport spend and also inventory levels, customer service, risk, and emissions.

**Key Points**

- Each mode has a different **cost structure** (fixed versus variable), **speed**, **reliability**, **capacity**, and **accessibility**. No mode wins on all of them.
- The cheapest freight rate does not always give the lowest **total logistics cost**, because slower or less reliable modes raise in-transit inventory and safety stock.
- Value density, shipment size, distance, urgency, and product handling needs usually narrow the options to two or three modes.
- Mode selection is made at several levels: network strategy (which modes the network is built around), contract and routing guides (which carriers and modes are the default), and shipment-level exceptions such as expediting.

---

### Prerequisites

We need these five ideas first, because every mode comparison combines cost, time, and inventory.

| Prerequisite | Why we need it first | Concise refresher |
| --- | --- | --- |
| **Fixed versus variable cost** | Modes differ mainly in how cost splits between per-shipment and per-distance components. | A fixed cost is incurred per shipment or per asset regardless of distance. A variable cost grows with distance or weight. |
| **Mean and variability of lead time** | Reliability affects safety stock as much as speed does. | Lead time has an average and a standard deviation. A higher standard deviation requires more buffer inventory. |
| **Carrying cost of inventory** | Slow modes tie up working capital while goods are in transit. | Carrying cost is the annual cost of holding inventory, expressed as a rate $h$ (for example 20% of value per year), covering capital, risk, and obsolescence. |
| **Safety stock** | Variable transit times must be absorbed by stock. | Safety stock is $z\,\sigma_L$, where $z$ is the standard normal factor for the target service level and $\sigma_L$ is the standard deviation of demand over the lead time. |
| **Shipment-size categories** | Pricing and mode availability depend on shipment size. | Parcels are small packages. Less-than-truckload (LTL) shipments share a truck. Full truckload (FTL) uses a whole truck. Containers are shipped as full container load (FCL) or less than container load (LCL). |

**Checkpoint (answer before continuing)**

1. A mode that is 20% cheaper per kilogram but takes 20 days longer. What other costs might offset the saving?
2. Why might a carrier with a 5-day average transit time and a large standard deviation force a shipper to hold more safety stock than a carrier with a 6-day average and a small standard deviation?

Both questions are answered in later sections.

---

### Key Terms

| Term | Definition |
| --- | --- |
| **Tonne-kilometre (tonne-km)** | One tonne of freight moved one kilometre, the standard unit for comparing transport work and cost |
| **TEU / FEU** | Twenty-foot equivalent unit and forty-foot equivalent unit (1 FEU = 2 TEU), the standard counting units for containers |
| **ULD (unit load device)** | A pallet or container built to fit an aircraft hold |
| **Linehaul** | The main long-distance movement between terminals |
| **Drayage** | Short-distance movement of containers or trailers between a terminal, port, or rail ramp and a shipper or consignee |
| **First mile / last mile** | The initial pickup leg and the final delivery leg of a shipment |
| **Dwell time** | Time cargo or equipment waits at a terminal, port, or yard |
| **Chargeable weight** | The weight used to compute a charge, usually the greater of actual weight and volumetric weight |
| **Accessorial** | An additional charge for a special service, such as liftgate delivery, residential delivery, waiting time, or hazardous handling |
| **Intermodal** | Using two or more modes with the cargo remaining in the same load unit (usually a container) |
| **Transload / cross-dock** | Transferring the goods themselves between vehicles or modes |

---

### The Transport Modes

#### Comparison

| Attribute | Road | Rail | Ocean | Inland Waterway | Air | Pipeline |
| --- | --- | --- | --- | --- | --- | --- |
| **Cost per tonne-km** | Medium | Low | Lowest for long hauls | Low | Highest | Very low at steady flow |
| **Speed** | Medium to fast | Medium | Slowest | Slow | Fastest (airport to airport) | Slow, continuous |
| **Reliability** | Generally good | Moderate (dwell, schedule) | Variable (schedule, port congestion) | Weather and water-level dependent | Good on scheduled lanes; cut-offs apply | Very high |
| **Capacity per unit** | About one trailer (roughly 20-25 tonnes of payload in many regions) | Thousands of tonnes per train | Hundreds to over 20,000 TEU per container ship | Barge tows carry thousands of tonnes | Tens of tonnes to over 100 tonnes per large freighter | Continuous flow |
| **Accessibility** | Door to door | Rail terminals or sidings | Port to port | Waterside terminals | Airport to airport | Fixed connection points |
| **Flexibility** | Highest | Low | Low | Low | Medium | Lowest |
| **Typical cargo** | Wide range, including time-sensitive and temperature-controlled | Heavy bulk, containers, automotive | Containers, bulk commodities, vehicles | Bulk (grain, aggregates, coal) | High-value, urgent, perishable, spare parts | Crude oil, refined products, natural gas |

These are qualitative rankings. Actual cost, speed, and reliability depend on the lane, season, carrier, and shipment, so any planning decision should use quotes and performance data for the specific lane.

#### Road

- **Truckload (FTL):** one shipper uses the whole trailer, priced per load or per kilometre, plus fuel surcharges. Equipment includes dry vans, refrigerated trailers (reefers), flatbeds, tankers, and container chassis.
- **Less-than-truckload (LTL):** shipments from several shippers share a trailer through a network of local terminals and linehaul hubs. Prices depend on weight, distance or zone, freight class or density, and accessorials, often with a minimum charge. Extra handling at terminals raises damage and delay risk compared with FTL.
- **Parcel and express:** sorted through hub-and-spoke networks, priced by chargeable weight and service level (ground versus time-definite), with surcharges such as residential delivery, fuel, and peak season.
- **Constraints:** driver-hours regulations limit how far a single driver can travel per day, which affects transit time on long lanes. Rules vary by jurisdiction.

#### Rail

- **Carload and unit trains:** heavy bulk moves in dedicated cars or whole trains between fixed origins and destinations.
- **Intermodal rail:** containers or trailers move on rail between terminals with drayage at each end.
- **Strengths:** efficient for heavy loads over long distances, with lower energy use per tonne-km than road [commonly reported; magnitude varies by corridor].
- **Limitations:** a fixed network, terminal handling, schedules, and dwell. Track gauge and operating rules differ between some countries, which can require transshipment at borders.

#### Ocean

- **Container liner services:** scheduled sailings between ports, with FCL priced per container and LCL priced per revenue tonne (the greater of 1,000 kg or 1 cubic metre).
- **Bulk and tanker shipping:** dry bulk (ore, grain), liquid bulk (oil, chemicals), and vehicle carriers (Ro-Ro).
- **Container capacity (approximate internal volume):** a 20-foot container holds about 33 cubic metres, a 40-foot about 67, and a 40-foot high-cube about 76.
- **Pricing components:** base freight plus surcharges such as the bunker (fuel) adjustment factor, terminal handling charges, and peak-season charges.
- **Risks:** schedule variability, port congestion, equipment availability, and long transit times that raise in-transit inventory.

#### Inland Waterways

- Barges move bulk commodities on rivers and canals at low cost per tonne-km, with slower speeds and exposure to weather, ice, and water-level changes.

#### Air

- **Capacity types:** cargo space in passenger aircraft (belly cargo), dedicated freighters, and integrator networks.
- **Pricing:** rate per kilogram on chargeable weight, plus fuel and security surcharges and a minimum charge.
- **Speed:** airport-to-airport time is short, but door-to-door time includes pickup, cut-off times, security screening, customs, and delivery.
- **Restrictions:** dangerous goods and lithium batteries follow strict air transport rules.
- **Typical use:** high-value, urgent, perishable, or spare-part shipments, and sea-air combinations as a middle option.

#### Pipeline

- High fixed cost, very low variable cost, and continuous flow for liquids and gases. Pipelines serve fixed origin-destination pairs and are inflexible once built.

#### Emerging Options

Drones, autonomous trucks, and other new options have limited commercial deployment, and their economics vary by application [Unverified].

---

### Mode Economics

#### Fixed and Variable Cost Per Shipment

A common simplified cost model for one mode is:

$$C = F + v\,d$$

where $F$ is the fixed cost per tonne (handling, terminals, drayage, documentation), $v$ is the variable cost per tonne-km, and $d$ is distance. Cost per tonne-km is then $\frac{F}{d} + v$, so it falls as distance grows. Modes with high $F$ and low $v$ (rail, ocean) become attractive at longer distances.

**Break-even distance** between two modes 1 and 2 with $F_2 > F_1$ and $v_2 < v_1$:

$$d^{*} = \frac{F_2 - F_1}{v_1 - v_2}$$

**Example (illustrative values)**

Truck: $F = \$15$ per tonne, $v = \$0.09$ per tonne-km. Intermodal rail with drayage: $F = \$45$ per tonne, $v = \$0.05$ per tonne-km.

- $d^{*} = \frac{45 - 15}{0.09 - 0.05} = 750$ km.
- At 500 km: truck costs $60.00 per tonne and intermodal $70.00.
- At 1,200 km: truck costs $123.00 per tonne (about $0.1025 per tonne-km) and intermodal $105.00 (about $0.0875 per tonne-km).

Cost alone favors the truck below about 750 km and intermodal rail above it, before accounting for transit time and reliability.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="100%" role="img" aria-labelledby="svgt svgd">
<title id="svgt">Truck Versus Intermodal Cost Crossover (svg_diagram)</title>
<desc id="svgd">Cost per tonne rises with distance for truck and intermodal rail; intermodal starts higher but rises more slowly and crosses below truck at about 750 km.</desc>
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Truck Versus Intermodal Cost Crossover (svg_diagram)</text>
<line x1="80" y1="320" x2="720" y2="320" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="320" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="320" x2="80" y2="325" stroke="currentColor" stroke-width="1.5" />
<text x="80" y="340" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<line x1="293.3" y1="320" x2="293.3" y2="325" stroke="currentColor" stroke-width="1.5" />
<text x="293.3" y="340" text-anchor="middle" font-size="11" fill="currentColor">500</text>
<line x1="506.7" y1="320" x2="506.7" y2="325" stroke="currentColor" stroke-width="1.5" />
<text x="506.7" y="340" text-anchor="middle" font-size="11" fill="currentColor">1000</text>
<line x1="720" y1="320" x2="720" y2="325" stroke="currentColor" stroke-width="1.5" />
<text x="720" y="340" text-anchor="middle" font-size="11" fill="currentColor">1500</text>
<line x1="75" y1="320" x2="80" y2="320" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="324" text-anchor="end" font-size="11" fill="currentColor">0</text>
<line x1="75" y1="255" x2="80" y2="255" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="259" text-anchor="end" font-size="11" fill="currentColor">40</text>
<line x1="75" y1="190" x2="80" y2="190" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="194" text-anchor="end" font-size="11" fill="currentColor">80</text>
<line x1="75" y1="125" x2="80" y2="125" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="129" text-anchor="end" font-size="11" fill="currentColor">120</text>
<line x1="75" y1="60" x2="80" y2="60" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="64" text-anchor="end" font-size="11" fill="currentColor">160</text>
<line x1="80" y1="295.6" x2="720" y2="76.2" stroke="currentColor" stroke-width="2.5" />
<line x1="80" y1="246.9" x2="720" y2="125" stroke="currentColor" stroke-width="2.5" stroke-dasharray="8 4" />
<text x="600" y="100" text-anchor="middle" font-size="12" fill="currentColor">Truck: 15 + 0.09 per km</text>
<text x="600" y="178" text-anchor="middle" font-size="12" fill="currentColor">Intermodal rail: 45 + 0.05 per km</text>
<line x1="400" y1="320" x2="400" y2="186" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<circle cx="400" cy="185.9" r="5" fill="currentColor" />
<line x1="400" y1="192" x2="400" y2="228" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<text x="400" y="242" text-anchor="middle" font-size="12" fill="currentColor">Crossover: about 750 km</text>
<text x="400" y="365" text-anchor="middle" font-size="12" fill="currentColor">Distance (km)</text>
<text x="22" y="190" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 22 190)">Cost per tonne (USD, illustrative)</text>
</svg>

#### Shipment Size: FTL Versus LTL

LTL is priced per unit of weight, FTL per load. If an FTL load costs $C_{FTL}$ and the LTL rate is $r$ per kilogram, the break-even weight is:

$$W^{*} = \frac{C_{FTL}}{r}$$

**Example:** an FTL price of $1,400 per load and an LTL rate of $0.32 per kilogram give $W^{*} = 1{,}400 / 0.32 = 4{,}375$ kg. Above about 4.4 tonnes on this lane, the full truck costs less than LTL on price alone (assuming the shipper has no cheaper partial-load or pooled option). Actual thresholds vary with carrier rates, freight class, and accessorials.

#### Utilization

Cost per tonne depends on how full the vehicle is. With load factor $\lambda_f$ (actual load divided by capacity):

$$\text{cost per tonne} = \frac{\text{cost per trip}}{\text{capacity} \times \lambda_f}$$

A $1,400 trip with 24 tonnes of capacity costs $58.33 per tonne when full and $97.22 per tonne at a 60% load factor. Directional imbalances (a full headhaul and an empty backhaul) leave vehicles empty in one direction, and carriers build that into their rates.

#### Chargeable Weight

Air and parcel carriers charge on the greater of actual and volumetric weight, because bulky, light cargo uses scarce space.

- **Parcel:** $\text{volumetric weight} = \frac{L \times W \times H}{\text{divisor}}$. A box of 60 × 40 × 40 cm is 96,000 cm³; with a divisor of 5,000 cm³ per kg, it weighs 19.2 kg volumetrically, so an 8 kg box is billed at 19.2 kg. Divisors vary by carrier and service.
- **Air freight:** a common standard is 6,000 cm³ per kg (1 cubic metre ≈ 167 kg). A pallet of 120 × 100 × 110 cm is 1.32 m³, or 220 kg volumetric. A 180 kg actual weight is billed at 220 kg.
- **Ocean LCL:** billed per revenue tonne. A shipment of 3 m³ weighing 1,800 kg is 3 revenue tonnes (the greater of volume and weight in tonnes).

---

### Transit Time and Reliability

#### Door-to-Door Time

Headline speed (airport to airport, port to port) understates total time. Door-to-door time includes pickup, terminal dwell, cut-offs, customs, and delivery.

| Leg | Ocean (illustrative) | Air (illustrative) |
| --- | --- | --- |
| Pickup and export handling | 3 days | 1 day |
| Port or airport dwell and loading | 4 days | 1 day |
| Main carriage | 20 days | (included above) |
| Discharge, customs, and onward transport | 6 days | 1.5 days |
| Final delivery | 2 days | 1.5 days |
| **Total** | **35 days** | **5 days** |

#### Variability

Planners often use a high percentile of the transit time distribution (for example the 90th or 95th percentile) instead of the mean when setting lead times. A mode with a large spread forces either higher safety stock or more late deliveries. The impact on safety stock is captured by:

$$\sigma_L = \sqrt{L\,\sigma_d^2 + d^2\,\sigma_{LT}^2}$$

where $L$ is mean lead time, $\sigma_{LT}$ is the standard deviation of lead time, $d$ is mean daily demand, and $\sigma_d$ is the standard deviation of daily demand.

---

### Total Logistics Cost Comparison

#### Cost Components

$$TLC = C_{\text{transport}} + C_{\text{in-transit}} + C_{\text{safety stock}} + C_{\text{cycle}} + C_{\text{loss/damage}} + C_{\text{admin}}$$

- **In-transit inventory cost:** $C_{\text{in-transit}} = D\,v\,h\,\frac{T}{365}$, where $D$ is annual units, $v$ unit value, $h$ the carrying rate, and $T$ transit days (average pipeline stock is $D\,T/365$ units).
- **Safety stock cost:** $C_{\text{safety stock}} = z\,\sigma_L\,v\,h$.
- **Value of time per unit-day:** $\frac{v\,h}{365}$.

#### Worked Example: Air Versus Ocean

Product value $200 per unit. Annual demand $D = 24{,}000$ units, daily demand mean 65.75 and standard deviation 20. Carrying rate $h = 20\%$ and a 95\% service target ($z = 1.645$). Air costs $9.00 per unit with 5 days transit (standard deviation 0.5 days). Ocean costs $1.20 per unit with 35 days transit (standard deviation 7 days).

```python
import math
from statistics import NormalDist

modes = {
    "Air":   {"rate_per_unit": 9.00, "transit_days": 5,  "transit_std": 0.5},
    "Ocean": {"rate_per_unit": 1.20, "transit_days": 35, "transit_std": 7.0},
}

D = 24000            # annual demand (units)
h = 0.20             # annual carrying-cost rate
z = NormalDist().inv_cdf(0.95)
d_mean, d_std = D / 365, 20.0   # daily demand mean and standard deviation

def total_logistics_cost(m, unit_value):
    transport = D * m["rate_per_unit"]
    in_transit = D * unit_value * h * m["transit_days"] / 365
    sigma_L = math.sqrt(m["transit_days"] * d_std**2 + d_mean**2 * m["transit_std"]**2)
    safety_stock = z * sigma_L
    ss_cost = safety_stock * unit_value * h
    return transport, in_transit, ss_cost, transport + in_transit + ss_cost

for unit_value in (100, 200, 500, 1000):
    costs = {k: total_logistics_cost(m, unit_value)[3] for k, m in modes.items()}
    best = min(costs, key=costs.get)
    print(f"unit value ${unit_value:>5}: air {costs['Air']:>9,.0f}  ocean {costs['Ocean']:>9,.0f}  -> {best}")

t, i, s, tot = total_logistics_cost(modes["Ocean"], 200)
print(f"ocean @ $200: transport {t:,.0f}, in-transit {i:,.0f}, safety stock {s:,.0f}, total {tot:,.0f}")
```

**Output**



```
unit value $  100: air   224,401  ocean    90,461  -> Ocean
unit value $  200: air   232,803  ocean   152,123  -> Ocean
unit value $  500: air   258,007  ocean   337,107  -> Air
unit value $ 1000: air   300,013  ocean   645,414  -> Air
ocean @ $200: transport 28,800, in-transit 92,055, safety stock 31,268, total 152,123
```

**Interpretation**

- At $200 per unit, ocean is cheaper in total (about $152,000 versus $233,000) even though its transit-related inventory costs are far higher, because the transport saving of $187,200 outweighs them.
- The break-even unit value, where air and ocean cost the same, is about $351 in this example: the extra carrying cost of ocean is about $532.6 per dollar of unit value, and $187{,}200 / 532.6 ≈ $351.5. Above that value, speed and reliability pay for themselves.
- Per unit at $200, air's 30 saved days are worth about $3.29 of in-transit carrying cost, and its lower variability saves about $1.15 of safety stock, for $4.44 in total, which is less than air's $7.80 per-unit premium.

The model leaves out stockout cost, obsolescence risk, and demand loss from long lead times, which favor faster modes, as well as loss and damage differences and the carbon price. Real decisions usually add these effects.

---

### Mode Selection Methods

#### 1. Rule-Based Screening

A first filter based on shipment attributes reduces the choice to a few feasible modes.

```mermaid
flowchart TD
    A["Shipment to plan"] --> B{"Bulk liquid or gas with pipeline access?"}
    B -->|"Yes"| P["Pipeline"]
    B -->|"No"| C{"Overseas or across water?"}
    C -->|"Yes"| D{"Urgent or high value density?"}
    D -->|"Yes"| E["Air freight or sea-air"]
    D -->|"No"| F["Ocean: FCL or LCL"]
    C -->|"No"| G{"Urgent, small, or time-definite?"}
    G -->|"Yes"| H["Parcel, express, or expedited truck"]
    G -->|"No"| I{"Large volume, long distance, rail or barge access?"}
    I -->|"Yes"| J["Rail, intermodal, or barge"]
    I -->|"No"| K{"Shipment size?"}
    K -->|"Small to mid size"| L["LTL"]
    K -->|"Near or full truck"| M["Full truckload"]
```

Typical thresholds, such as the parcel-to-LTL and LTL-to-FTL boundaries, depend on carrier rates and are best calibrated from a company's own rate data.

#### 2. Total Cost Comparison

Compute total logistics cost for each feasible mode, as in the Total Logistics Cost Comparison section, and pick the lowest cost that satisfies service constraints.

#### 3. Weighted Scoring

When criteria are hard to monetize, score each mode on each criterion and weight them:

$$S_m = \sum_k w_k\,s_{mk}, \qquad \sum_k w_k = 1$$

**Example** (scores from 1 to 5, with 5 the best, are illustrative judgments)

| Criterion | Truck | Intermodal | Air |
| --- | --- | --- | --- |
| Cost | 3 | 4 | 1 |
| Speed | 4 | 2 | 5 |
| Reliability | 4 | 3 | 4 |
| Flexibility | 5 | 2 | 3 |
| Sustainability | 2 | 4 | 1 |

| Weight Set | Cost | Speed | Reliability | Flexibility | Sustainability | Truck | Intermodal | Air |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Balanced | 0.35 | 0.25 | 0.20 | 0.10 | 0.10 | **3.55** | 3.10 | 2.80 |
| Time-critical | 0.10 | 0.55 | 0.15 | 0.10 | 0.10 | 3.80 | 2.55 | **3.85** |

The ranking changes when the weights shift toward speed, so weighted scoring is sensitive to both the weights and the scores. A sensitivity analysis across plausible weight sets shows how robust the choice is.

#### 4. Optimization

When many shipments compete for limited capacity or service constraints, mode selection can be formulated as an optimization problem. Let $x_{sm} = 1$ if shipment $s$ uses mode $m$:

$$\min \sum_{s}\sum_{m} c_{sm}\,x_{sm}$$

subject to:

$$\sum_{m} x_{sm} = 1 \;\; \forall s, \qquad \sum_{m} t_{sm}\,x_{sm} \le T_s \;\; \forall s, \qquad \sum_{s} q_s\,x_{sm} \le K_m \;\; \forall m, \qquad x_{sm} \in \{0,1\}$$

where $c_{sm}$ is cost, $t_{sm}$ transit time, $T_s$ the latest acceptable time, $q_s$ the shipment quantity, and $K_m$ the available capacity of mode $m$. Real models add routing, consolidation, time windows, and carrier-specific contract commitments.

#### 5. Base-and-Flex Policies

Many networks use a low-cost slow mode as the default (the base) and a faster, costlier mode for exceptions (the flex). A typical trigger is an inventory position that falls below the demand expected during the base mode's remaining transit time. An expedite is worthwhile when:

$$c_{\text{expedite}} - c_{\text{standard}} < p_{\text{stockout}} \times \text{shortage cost}$$

Tracking the share of freight spend on premium or expedited shipments shows whether the base plan is too slow or planning is too late.

---

### Mode Selection by Product Characteristics

| Product Attribute | Implication |
| --- | --- |
| **High value density (high value per kilogram or cubic metre)** | Faster modes pay for themselves through lower carrying cost and lower theft or damage exposure per dollar of freight |
| **Low value density, heavy, or bulky** | Rail, barge, and ocean are favored because freight is a large share of landed cost |
| **Perishable or temperature-controlled** | Refrigerated road, rail, or ocean containers, or air for short shelf life; cold-chain integrity matters at every handoff |
| **Fragile** | Fewer touches (direct truck), protective packaging, careful handling at terminals |
| **Hazardous** | Mode-specific rules limit what can be shipped and how it is packed, labeled, and documented |
| **Oversize or project cargo** | Specialized equipment such as flatbeds, heavy-lift, or breakbulk, with permits and route surveys |
| **Seasonal or promotional demand** | Plan base capacity in advance, keep flex options for surges |
| **High security or theft risk** | Controlled handoffs, secure facilities, tracking |

---

### Intermodal and Multimodal Transport

#### Definitions

- **Intermodal:** several modes are used with the cargo in the same load unit, such as a container, with no handling of the goods themselves between modes.
- **Multimodal:** carriage by at least two modes under a single contract, with one party responsible for the whole journey.
- **Combined transport:** a term used in some regions for intermodal movements with the main leg by rail, inland waterway, or sea.
- **Sea-air:** an ocean leg to a hub followed by an air leg, offering a cost and speed point between ocean and air.

```mermaid
flowchart LR
    A["Shipper dock"] --> B["First-mile drayage"]
    B --> C["Origin terminal: gate, lift, dwell"]
    C --> D["Linehaul by rail or ship"]
    D --> E["Destination terminal: lift, dwell, pickup"]
    E --> F["Last-mile drayage"]
    F --> G["Consignee dock"]
    G --> H["Empty equipment return or repositioning"]
    H -.-> A
```

#### Design Issues

- **Handoff reliability:** each terminal transfer adds dwell time and a chance of delay.
- **Equipment management:** containers, chassis, and unit load devices must be positioned where needed. Directional trade imbalances create empty repositioning costs.
- **Drayage capacity:** short moves at both ends can limit the whole chain, especially near congested ports.
- **Visibility:** tracking across carriers and terminals depends on data sharing between parties.
- **Responsibility:** with multimodal contracts one carrier takes end-to-end responsibility, while separate contracts leave the shipper to coordinate.

---

### Contracts, Documents, and Liability

| Mode | Common Transport Document | Common Liability Framework (verify current terms) |
| --- | --- | --- |
| Road | Consignment note (CMR for international road in many countries), bill of lading domestically | CMR Convention for international road; national rules domestically |
| Rail | Rail consignment note | International rail conventions (COTIF-CIM) for cross-border rail in covered regions |
| Ocean | Bill of lading, sea waybill | Hague-Visby Rules or similar, depending on jurisdiction |
| Air | Air waybill | Montreal Convention for international air carriage |

Carrier liability limits are often well below the value of high-value cargo, so shippers typically buy separate cargo insurance. **Incoterms** (published by the International Chamber of Commerce, with the 2020 edition the latest at the time of writing; check the current edition) allocate costs, risk, and responsibilities between buyer and seller. Some terms apply to any mode and others to sea and inland waterway only, so the chosen term must fit the chosen mode.

---

### Regulation, Risk, and Sustainability

#### Dangerous Goods

| Mode | Common Regulatory Framework |
| --- | --- |
| Road | ADR in Europe and national rules elsewhere |
| Rail | RID in Europe and national rules elsewhere |
| Sea | IMDG Code |
| Air | IATA Dangerous Goods Regulations and ICAO Technical Instructions |

#### Emissions

A simple estimate multiplies mass, distance, and an emission factor $EF$ (kg CO₂e per tonne-km):

$$E = m \times d \times EF$$

**Example (placeholder factors for illustration only, not benchmarks):** shipping 10 tonnes over 1,200 km with $EF = 0.08$ gives 960 kg CO₂e, and with $EF = 0.025$ gives 300 kg CO₂e. Real calculations should use recognized frameworks, such as the GLEC Framework or ISO 14083, with factors specific to the carrier, vehicle, fuel, and load factor. Per tonne-km, air is commonly reported as the most carbon-intensive mode and ocean and rail as the least, but values vary widely by source and method [Unverified].

#### Resilience

- **Single-mode dependence** exposes a network to strikes, weather, port closures, and capacity shortages.
- **Dual-mode lanes** (for example road backing up rail) provide fallback options at higher cost.
- **Carrier diversification** and routing guides with primary and backup carriers reduce service risk.
- **Customs and border delays** add variability, especially for cross-border road and rail.

---

### Network Architecture Implications

- **Facility location:** distribution centers near ports, rail ramps, or airports enable efficient intermodal and international flows.
- **Consolidation and break-bulk:** cross-docks and consolidation hubs convert many small shipments into larger loads that qualify for lower-cost modes.
- **Inventory positioning:** longer or more variable modes need more upstream and in-transit inventory, while fast modes allow centralization.
- **Contracts and routing guides:** a routing guide ranks carriers and modes by lane. When the primary carrier declines a tender, the load moves down the list (a waterfall).
- **Spot versus contract capacity:** contracts give price and capacity stability, spot markets give flexibility, and many shippers combine both.
- **Transportation management systems (TMS):** typical functions include rate shopping, mode and carrier selection, tendering, tracking, and freight audit. Capabilities and configuration options vary by vendor.

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| **Cost per tonne-km** and **cost per unit shipped** | Transport spend normalized by work or volume |
| **On-time in-full (OTIF) delivery** | Share of deliveries arriving on time and complete |
| **Transit time mean and 95th percentile** | Central tendency and tail of door-to-door time |
| **Load factor** | Actual load divided by vehicle capacity |
| **Empty-running share** | Share of vehicle distance traveled without cargo |
| **Premium freight share** | Expedited freight spend as a share of total freight spend |
| **Mode mix** | Share of volume or spend by mode |
| **Claims rate** | Loss and damage claims per shipment or per value shipped |
| **Dwell time** | Time at terminals, ports, and yards |
| **Tender acceptance rate** | Share of loads accepted by the primary carrier |
| **Emissions intensity** | kg CO₂e per tonne-km or per shipment |
| **Freight cost as a share of sales** | Transport cost relative to revenue |

---

### Common Pitfalls

- **Choosing on freight rate alone,** ignoring in-transit inventory, safety stock, and stockout cost.
- **Using average transit time without variability,** which understates the buffer needed.
- **Comparing airport-to-airport or port-to-port times** and overlooking dwell, customs, and drayage.
- **Ignoring chargeable weight,** so light, bulky freight costs more than expected.
- **Treating mode selection as one-time,** when rates, capacity, and demand patterns change by season and year.
- **Hidden accessorials and surcharges** that change the ranking of otherwise similar options.
- **No fallback plan,** leaving the network exposed when a mode or carrier fails.
- **Applying thresholds from other companies,** because carrier rates and lane conditions differ.

---

### Conclusion

Transport modes differ in cost structure, speed, reliability, capacity, and flexibility. Mode selection compares these attributes through the lens of the product, the shipment, and the network, using total logistics cost, scoring, or optimization. The central lesson is that transport cost is only part of the picture: transit time and variability drive inventory, and service and risk requirements can override cost. A sound approach screens options by rules, compares total cost for feasible modes, tests sensitivity, and then builds contracts, routing guides, and flex rules that make the choice repeatable.

**Checkpoint Answers**

1. A slower mode's savings can be offset by higher in-transit inventory cost (more days of stock in the pipeline), larger safety stock from greater variability, longer lead times that reduce responsiveness, and greater obsolescence or stockout risk.
2. Safety stock depends on the variability of lead time, not just its average. A large standard deviation raises $\sigma_L$ and therefore the buffer needed for the same service level, which can outweigh the one-day shorter average.

**Related Topics**

- Transportation network design and hub-and-spoke structures
- Freight rate structures, tendering, and carrier procurement
- Intermodal terminals, ports, and equipment management
- Consolidation, cross-docking, and shipment pooling
- Cold chain and temperature-controlled logistics
- Dangerous goods and trade compliance
- Transportation management systems and freight visibility
- Carbon accounting for transport (GLEC Framework, ISO 14083)
- Last-mile delivery design
- Expedited and premium freight policies