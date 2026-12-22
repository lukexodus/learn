## Ports, Terminals and Inland Logistics Nodes


### Overview

Every physical logistics network is built from **nodes** (facilities where freight is received, stored, sorted, transferred, or released) and **links** (the transport lanes between nodes). Ports, terminals, and inland logistics nodes are the nodes where the mode of transport changes, where regulatory control is exercised, and where volumes are consolidated or broken down.

- **Ports** are gateways between maritime and land transport. A seaport may contain many terminals handling different cargo types (containers, dry bulk, liquid bulk, roll-on/roll-off vehicles, breakbulk).
- **Terminals** are the operating units inside a port or at an inland site. They provide berths, yards, equipment, and gates for a defined cargo type or mode.
- **Inland logistics nodes** are facilities away from the coast: dry ports, inland container depots, rail terminals, transload sites, truck terminals, cross-docks, distribution centers, and logistics parks. They extend the reach of the port, consolidate freight, and move value-adding and customs processes away from congested coastal areas.

Three ideas frame the rest of this reference:

- A node is both a **capacity constraint** and a **control point**. Throughput, dwell time, and clearance speed at nodes usually determine end-to-end lead time more than line-haul speed does.
- Nodes obey queueing behavior: waiting time grows steeply as utilization approaches capacity, so a node that looks adequate on average can be a bottleneck at peak.
- In tiered supply chains (Tier-3 raw material suppliers feeding Tier-2 component makers feeding Tier-1 assemblers feeding the OEM or brand owner), nodes are where flows from many tiers merge, so their location and design shape inventory, cost, and resilience across the whole structure.

### Network Chain Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 380" width="880" height="380" role="img">
<title>Port-to-Inland Node Chain (svg_diagram)</title>
<rect x="0" y="0" width="880" height="380" fill="#ffffff" />
<text x="440" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Port-to-Inland Node Chain (svg_diagram)</text>
<g stroke-width="2">
<rect x="20" y="60" width="170" height="80" rx="8" fill="#e8f0fa" stroke="#1d4f86" />
<rect x="230" y="60" width="170" height="80" rx="8" fill="#e8f0fa" stroke="#1d4f86" />
<rect x="440" y="60" width="170" height="80" rx="8" fill="#e8f0fa" stroke="#1d4f86" />
<rect x="650" y="60" width="170" height="80" rx="8" fill="#fdf1e3" stroke="#a85f14" />
<rect x="20" y="230" width="170" height="80" rx="8" fill="#eef6ee" stroke="#3b7a3b" />
<rect x="230" y="230" width="170" height="80" rx="8" fill="#eef6ee" stroke="#3b7a3b" />
<rect x="440" y="230" width="170" height="80" rx="8" fill="#f3eaf8" stroke="#6b3a8a" />
<rect x="650" y="230" width="170" height="80" rx="8" fill="#f3eaf8" stroke="#6b3a8a" />
</g>
<g font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#222222">
<text x="105" y="96">Deep-sea vessel</text>
<text x="315" y="96">Berth and</text>
<text x="315" y="114">quay cranes</text>
<text x="525" y="96">Container yard</text>
<text x="735" y="96">Gate, rail and</text>
<text x="735" y="114">barge interface</text>
<text x="105" y="266">Inland corridor</text>
<text x="315" y="266">Inland node</text>
<text x="525" y="266">Distribution center</text>
<text x="735" y="266">Customer or</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#333333">
<text x="105" y="114">arrives on schedule</text>
<text x="525" y="114">stack blocks, reefer racks</text>
<text x="105" y="284">truck, rail shuttle, barge</text>
<text x="315" y="284">dry port, ICD, transload</text>
<text x="525" y="284">or Tier-1 plant</text>
<text x="735" y="284">assembly line</text>
</g>
<g stroke="#555555" stroke-width="2" fill="none">
<line x1="190" y1="100" x2="228" y2="100" marker-end="url(#arrNode)" />
<line x1="400" y1="100" x2="438" y2="100" marker-end="url(#arrNode)" />
<line x1="610" y1="100" x2="648" y2="100" marker-end="url(#arrNode)" />
<polyline points="735,140 735,185 105,185 105,228" marker-end="url(#arrNode)" />
<line x1="190" y1="270" x2="228" y2="270" marker-end="url(#arrNode)" />
<line x1="400" y1="270" x2="438" y2="270" marker-end="url(#arrNode)" />
<line x1="610" y1="270" x2="648" y2="270" marker-end="url(#arrNode)" />
</g>
<text x="420" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Customs release, container release, drayage or train departure</text>
<text x="440" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Import direction shown. Export containers and empty equipment move in the opposite direction through the same nodes.</text>
</svg>

### Core Definitions and Terminology

| Term | Meaning |
| --- | --- |
| **Node / link** | A facility where freight is handled or transferred, and the transport connection between two nodes |
| **Seaport** | A harbor with berths, terminals, and hinterland connections where cargo transfers between ships and land transport |
| **Terminal** | An operating unit with its own berths or tracks, yard, equipment, and gates, dedicated to a cargo type or mode |
| **Gateway port** | A port whose cargo mainly originates in or is destined for its own hinterland |
| **Transshipment hub** | A port where containers move from one vessel to another, often from a mainline ship to a feeder, with no onward land transport |
| **Hub-and-spoke network** | A topology in which freight is consolidated at a central node and redistributed to peripheral nodes, instead of moving directly between every origin and destination |
| **Hinterland** | The inland area from which a port draws and to which it distributes cargo |
| **Foreland** | The overseas area connected to a port through its shipping services |
| **TEU / FEU** | Twenty-foot equivalent unit, the standard container volume measure, and forty-foot equivalent unit (2 TEU) |
| **Quay / berth** | The structure along the water's edge and the designated place along it where a vessel moors |
| **STS crane** | Ship-to-shore gantry crane that loads and discharges containers on a vessel |
| **TGS** | Total ground slots, the number of container footprints available in a yard |
| **Dwell time** | The time a container or cargo unit spends inside a terminal between arrival and departure |
| **Dry port** | An inland terminal connected to one or more seaports by rail or road, where cargo can be handled and customs-cleared much as at the seaport itself |
| **ICD** | Inland container depot, a facility for container storage, stuffing, unstuffing, and often customs clearance away from the port |
| **Extended gate** | A concept in which an inland terminal functions as a remote extension of the seaport gate, with container release and port-side processes performed there |
| **Drayage** | Short-distance trucking of containers, typically between a port or rail terminal and a nearby facility |
| **Transload** | Transfer of freight between modes or equipment types, for example from an ocean container to a domestic trailer |
| **Cross-docking** | Moving freight from inbound to outbound vehicles with little or no storage in between |
| **Free zone / foreign trade zone** | A designated area where goods are treated as outside the customs territory for duty purposes until they enter the domestic market |
| **TOS** | Terminal operating system, the software that plans berths, yards, equipment, and gate flows |
| **Port community system (PCS)** | A neutral electronic platform that exchanges data among port stakeholders, such as carriers, terminals, forwarders, customs, and truckers |
| **THC** | Terminal handling charge, a charge that covers terminal handling services at origin or destination |
| **Landlord port** | Governance model in which the port authority owns land and infrastructure and leases them to private operators |
| **Modal split** | The share of hinterland volume carried by each mode (truck, rail, barge) |

### Node Taxonomy

| Node type | Primary function | Typical flows | Key assets |
| --- | --- | --- | --- |
| **Container terminal** | Transfers containers between ships and land modes, stores them temporarily | Gateway and transshipment boxes | Berths, STS cranes, yard, gates, rail ramps |
| **Dry bulk terminal** | Handles unpackaged commodities (ore, coal, grain) | Mass flows by conveyor, rail, or hopper | Unloaders, stockyards, silos, conveyors |
| **Liquid bulk terminal** | Handles crude, products, chemicals, LNG | Pipeline, tank truck, rail tank car | Jetties, tank farms, pumps, pipelines |
| **Ro-ro terminal** | Handles wheeled cargo (vehicles, trailers) | Finished vehicles, machinery | Ramps, marshalling yards, vehicle storage |
| **Breakbulk and project terminal** | Handles heavy, oversize, or non-containerized cargo | Steel, machinery, project equipment | Heavy-lift cranes, laydown areas |
| **Air cargo terminal** | Handles palletized and containerized air freight | High-value and time-critical goods | Cargo build-up areas, cold rooms, security screening |
| **Rail intermodal terminal** | Transfers containers or trailers between truck and train | Rail shuttle, domestic intermodal | Gantry cranes, reach stackers, track modules |
| **Barge / inland waterway terminal** | Transfers cargo between barges and land modes | Bulk and containers on rivers and canals | Quay, cranes, container stacking |
| **Dry port / ICD** | Extends the port inland, with storage, customs, and consolidation | Port-linked containers | Yard, CFS, customs office, rail siding |
| **Container freight station (CFS)** | Stuffs and unstuffs LCL containers | Consolidated and deconsolidated cargo | Warehouse, dock doors |
| **Transload facility** | Changes equipment or mode, often with light sorting | Ocean-to-domestic transfers | Dock doors, yard, short-term storage |
| **Cross-dock** | Flow-through transfer with minimal storage | Multi-supplier consolidation | Dock doors on opposite sides, sorting area |
| **Distribution center (DC)** | Stores and distributes goods to markets | Replenishment and order fulfillment | Racking, WMS, dock doors |
| **Truck terminal** | Consolidates and sorts truck freight | LTL and parcel | Dock doors, sortation |
| **Logistics park / cluster** | Co-locates many logistics operators and services | Mixed flows | Shared infrastructure, rail, customs, services |
| **Free zone / bonded facility** | Defers or suspends duties and enables manufacturing or storage under customs control | Components, re-exports | Bonded warehouse, customs supervision |

### Anatomy of a Container Terminal

A container terminal is organized as a pipeline with distinct subsystems, each with its own capacity.

| Subsystem | Role | Typical constraint |
| --- | --- | --- |
| **Waterside (berth and quay)** | Vessel mooring, crane operation | Berth length, water depth, crane count and reach |
| **Quay transfer** | Horizontal transport between quay and yard | Number of yard tractors, AGVs, or straddle carriers |
| **Yard** | Temporary storage and stacking | Ground slots, stack height, reefer plugs, dangerous-goods zones |
| **Landside gate** | Truck entry and exit, document and condition checks | Gate lanes, transaction time, truck arrival pattern |
| **Rail interface** | On-dock or near-dock rail loading | Track length, crane coverage, train planning |
| **Barge interface** | Inland waterway loading | Berth availability, barge call scheduling |
| **Support areas** | Customs inspection, container repair, empty depot, reefer service | Space and scheduling |

```mermaid
flowchart TD
    A["Vessel arrival notice and berth request"] --> B["Berth and crane planning"]
    B --> C["Discharge by quay cranes"]
    C --> D["Horizontal transport to yard"]
    D --> E["Yard stacking and inventory control"]
    E --> F{"Customs and container release complete?"}
    F -- "No" --> G["Hold in yard, dwell time accrues"]
    G --> F
    F -- "Yes" --> H{"Onward mode"}
    H -- "Truck" --> I["Gate-out after appointment check"]
    H -- "Rail" --> J["Train build and rail loading"]
    H -- "Barge" --> K["Barge loading"]
    I --> L["Inland node or consignee"]
    J --> L
    K --> L
```

#### Container handling system choices

| Yard system | Characteristic | Strength | Limitation |
| --- | --- | --- | --- |
| **Rubber-tired gantry (RTG)** | Gantry cranes on tires move between stack blocks | Flexible and widely used | Moderate density, labor and diesel or hybrid power |
| **Rail-mounted gantry (RMG)** | Cranes on fixed rails over stack blocks | High stacking density, easy to automate | Less flexible, high investment |
| **Automated stacking crane (ASC)** | Automated RMG with a transfer zone | High throughput and lower labor, suitable for new terminals | High capital cost, rigid layout |
| **Straddle carrier** | Vehicle that lifts, carries, and stacks | Flexible, one machine for several tasks | Low stacking density, more space needed |
| **Reach stacker or forklift** | Mobile handling machines | Low investment, flexible | Low density, mainly small terminals and depots |

Choice depends on land cost, volume, labor environment, and capital. Densely stacked, automated systems suit land-constrained, high-volume terminals, and flexible mobile systems suit smaller or uncertain operations.

### Port Governance and Operating Models

| Model | Infrastructure | Superstructure and equipment | Labor | Typical examples |
| --- | --- | --- | --- | --- |
| **Service port** | Public | Public | Public | Fully public ports, now less common |
| **Tool port** | Public | Public | Private | Authority owns cranes, private operators supply labor |
| **Landlord port** | Public | Private | Private | Most major container ports |
| **Fully privatized port** | Private | Private | Private | Some ports in a few countries |

In a **landlord** model, the port authority acts as regulator and developer. It plans land use, leases terminals through **concessions** with performance obligations, and collects port dues and lease fees. Concession terms (length, minimum throughput guarantees, productivity targets) strongly affect investment and service.

**Terminal ownership patterns** include independent terminal operating companies, operators owned by shipping lines (dedicated terminals), and joint ventures between operators and carriers. Dedicated terminals can give carriers priority and predictability, while multi-user terminals offer neutral access but can face conflicting priorities.

### Terminal Operating Systems and Data Standards

A **terminal operating system** automates planning and control across berth, yard, and gate. Core functions include:

- **Berth planning:** assigns vessels to berth positions and time windows.
- **Stowage and vessel planning:** manages the container position plan for each ship.
- **Yard planning:** decides where each container is stacked, using rules for destination, weight, type, and departure time.
- **Equipment dispatch:** assigns cranes, tractors, and carriers to jobs.
- **Gate management:** verifies truck and container data, appointments, and damage inspection.
- **Billing and reporting:** records services and calculates charges.

**Standards and message types commonly used**

| Standard or message | Purpose |
| --- | --- |
| **ISO 6346** | Container identification: owner code, equipment category, serial number, check digit |
| **UN/LOCODE** | Standard codes for locations, including ports and terminals |
| **UN/EDIFACT COPARN** | Container announcement, such as a booking-based release or receiving order |
| **UN/EDIFACT CODECO** | Gate-in and gate-out report for containers |
| **UN/EDIFACT COARRI / COPRAR** | Container discharge and loading report, and discharge and loading order |
| **UN/EDIFACT BAPLIE** | Bayplan or stowage plan occupied and empty locations |
| **Verified gross mass (VGM)** | Under SOLAS rules, packed export containers need a verified weight before loading on a ship |
| **IMDG Code** | International rules for sea carriage of dangerous goods, which drive yard segregation |

APIs and cloud platforms increasingly complement EDIFACT messages. Message coverage and data quality vary by terminal and region.

### Capacity and Performance Formulas

#### Berth and vessel time

Berth productivity from cranes per vessel $n_c$, crane productivity $p_c$ (moves per hour), and TEU per move $\phi$:

$$P_b = n_c \, p_c \, \phi$$

Vessel time at berth for $M$ container moves with fixed (non-productive) time $t_{fix}$ for mooring, lashing, and documents:

$$T_{berth} = \frac{M}{n_c \, p_c} + t_{fix}$$

Annual berth capacity with $N_b$ berths, $H$ available hours per year, and berth utilization $u$:

$$C_{berth} = N_b \, H \, u \, P_b$$

Berth utilization (occupancy) from vessel times:

$$u = \frac{\sum_i T_{berth,i}}{N_b \, H}$$

#### Yard capacity

By Little's Law, the average number of containers in a stable system equals the arrival rate times the average time each container spends in the system:

$$N = \lambda \, W$$

Ground slots required, with peak factor $\pi$ and effective stacking height $h_{eff}$ (average number of containers per slot, accounting for accessibility and reshuffling):

$$TGS = \frac{N \, \pi}{h_{eff}}$$

#### Gate capacity and queueing

Service rate per lane with average transaction time $s$ in seconds, and utilization with arrival rate $\lambda$:

$$\mu = \frac{3600}{s} \qquad \rho = \frac{\lambda}{\mu}$$

A single-lane M/M/1 approximation of average queue wait (trucks arrive randomly, service times are exponentially distributed):

$$W_q = \frac{\rho}{\mu\,(1-\rho)}$$

As $\rho \to 1$, waiting grows without bound. This simplified model illustrates the nonlinear effect. Real gates use several lanes, appointment systems, and non-exponential service, so actual waits depend on the specific setup.

#### Rail versus truck break-even distance

With truck cost $c_t$ per TEU-km, rail line-haul cost $c_r$ per TEU-km, and fixed rail-chain cost $F_r$ (terminal lifts at both ends plus drayage at both ends):

$$d^{*} = \frac{F_r}{c_t - c_r}$$

Beyond $d^{*}$ rail is cheaper on transport cost, provided volume fills trains and the extra transit time and handling are acceptable.

#### Port choice total cost

For port $j$ with ocean freight $F_j$, terminal and port charges $H_j$, inland transport $I_j$, goods value $V$, annual holding-cost rate $h$, and expected port dwell and waiting time $d_j$ days:

$$TC_j = F_j + H_j + I_j + V \, h \, \frac{d_j}{365}$$

### Worked Examples

All figures are illustrative and are not drawn from any specific port, tariff, or operator.

#### Example 1: Berth capacity and vessel turnaround

A terminal has 4 berths, 8,760 operating hours per year, and 65% berth utilization. Each berth works with 3 cranes at 25 gross moves per hour and 1.5 TEU per move. A vessel exchanges 2,400 moves and needs 4 hours of fixed time.

- $P_b = 3 \times 25 \times 1.5 = 112.5$ TEU/h
- $T_{berth} = \frac{2400}{3 \times 25} + 4 = 32 + 4 = 36$ h
- $C_{berth} = 4 \times 8760 \times 0.65 \times 112.5 \approx 2{,}562{,}300$ TEU/year

| Cranes per berth | $P_b$ (TEU/h) | Vessel time (h) | Annual capacity (TEU) |
| --- | --- | --- | --- |
| 2 | 75.0 | 52 | 1,708,200 |
| 3 | 112.5 | 36 | 2,562,300 |
| 4 | 150.0 | 28 | 3,416,400 |

The table assumes crane productivity stays constant as cranes are added. [Inference: in practice, crane interference, yard-side delivery limits, and vessel stowage constraints reduce the gain from each additional crane.]

#### Example 2: Yard sizing with Little's Law

A terminal's yard receives 2,000,000 TEU per year, so $\lambda = 2{,}000{,}000 / 365 \approx 5{,}479$ TEU/day. Average dwell is 4.5 days, the peak factor is 1.25, and the effective stacking height is 3.

- $N = 5{,}479.45 \times 4.5 \approx 24{,}658$ TEU on average
- $TGS = \frac{24{,}658 \times 1.25}{3} \approx 10{,}274$ ground slots

| Average dwell (days) | Average stock (TEU) | Required TGS |
| --- | --- | --- |
| 3.0 | 16,438 | 6,849 |
| 4.5 | 24,658 | 10,274 |
| 6.0 | 32,877 | 13,699 |

Dwell time is a direct yard-space driver. Halving avoidable dwell, through faster customs release, appointment-based pickup, and storage-fee incentives, frees space without new land.

#### Example 3: Gate queueing

A gate lane has an average transaction time of 90 seconds, so $\mu = 40$ trucks/hour per lane. A ten-lane gate therefore has a nominal maximum of 400 trucks per hour.

| Arrivals per lane ($\lambda$) | Utilization $\rho$ | Mean queue wait $W_q$ |
| --- | --- | --- |
| 28/h | 0.70 | 3.5 min |
| 34/h | 0.85 | 8.5 min |
| 38/h | 0.95 | 28.5 min |

Raising utilization from 85% to 95% increases the queue wait more than threefold. Smoothing truck arrivals through appointments often delivers more than adding lanes, because it reduces the peaks that create the queue.

#### Example 4: Rail versus truck for an inland container move

| Parameter | Value |
| --- | --- |
| Truck cost $c_t$ | $1.00 per TEU-km |
| Rail line-haul cost $c_r$ | $0.40 per TEU-km |
| Terminal lift cost | $60 per lift, 2 lifts, so $120 |
| Drayage at both ends | $150 + $150 = $300 |
| Fixed rail-chain cost $F_r$ | $420 |

$$d^{*} = \frac{420}{1.00 - 0.40} = 700 \text{ km}$$

| Distance | Truck cost | Rail chain cost | Cheaper |
| --- | --- | --- | --- |
| 300 km | $300 | $540 | Truck |
| 500 km | $500 | $620 | Truck |
| 700 km | $700 | $700 | Break-even |
| 1,000 km | $1,000 | $820 | Rail |
| 1,500 km | $1,500 | $1,020 | Rail |

The comparison covers transport cost only. Rail typically has longer and less flexible transit, which adds in-transit inventory cost, while truck costs are exposed to driver shortages and fuel prices. A dry port with a short, high-frequency rail shuttle lowers $F_r$ and so reduces the break-even distance.

#### Example 5: Port choice under congestion

A shipper values cargo at $40,000 per TEU and uses a 20\% annual holding-cost rate, so each day in a port costs about $21.92 per TEU in carrying cost.

| Item | Port A (near, congested) | Port B (farther, efficient) |
| --- | --- | --- |
| Ocean freight | $1,800 | $1,780 |
| Terminal and port charges | $220 | $200 |
| Inland transport | $150 | $330 |
| Expected port dwell and wait | 6 days ($131.51) | 3 days ($65.75) |
| **Total per TEU** | **$2,301.51** | **$2,375.75** |

Port A is cheaper by about $74 at 6 days. Port A's break-even dwell against Port B is:

$$d_A^{*} = \frac{2{,}375.75 - 2{,}170}{21.92} \approx 9.39 \text{ days}$$

At 14 days of dwell, Port A's total rises to about $2,476.85, which exceeds Port B. Congestion that erodes reliability can therefore redirect cargo, and the shipper's real decision should also weigh service variance, since the figures above use averages.

### Reference Implementation

```python
def vessel_hours(moves, cranes, crane_mph, fixed_h):
    return moves / (cranes * crane_mph) + fixed_h

def berth_capacity_teu(berths, hours, utilization, cranes, crane_mph, teu_per_move):
    productivity = cranes * crane_mph * teu_per_move
    return productivity, berths * hours * utilization * productivity

def yard_requirement(teu_per_year, dwell_days, peak, eff_height):
    daily = teu_per_year / 365
    avg_stock = daily * dwell_days
    return avg_stock, avg_stock * peak / eff_height

def mm1_wait_minutes(arrivals_per_h, service_s):
    mu = 3600 / service_s
    rho = arrivals_per_h / mu
    return rho, 60 * rho / (mu * (1 - rho))

def rail_breakeven(truck_per_km, rail_per_km, fixed_rail):
    return fixed_rail / (truck_per_km - rail_per_km)

def port_total(ocean, thc, inland, dwell_days, value, hold_rate):
    return ocean + thc + inland + value * hold_rate * dwell_days / 365

if __name__ == "__main__":
    print(f"Vessel time at berth: {vessel_hours(2400, 3, 25, 4):.1f} h")
    pb, cap = berth_capacity_teu(4, 8760, 0.65, 3, 25, 1.5)
    print(f"Berth productivity: {pb:.1f} TEU/h")
    print(f"Annual berth capacity: {cap:,.0f} TEU")

    stock, tgs = yard_requirement(2_000_000, 4.5, 1.25, 3)
    print(f"Average yard stock: {stock:,.0f} TEU | required ground slots: {tgs:,.0f} TGS")

    for lam in (28, 34, 38):
        rho, wq = mm1_wait_minutes(lam, 90)
        print(f"Gate lambda={lam}/h rho={rho:.2f} Wq={wq:.1f} min")

    ct, cr, fixed = 1.00, 0.40, 420
    print(f"Rail break-even distance: {rail_breakeven(ct, cr, fixed):.0f} km")
    for d in (300, 500, 1000, 1500):
        truck, rail = ct * d, fixed + cr * d
        winner = "truck" if truck < rail else "rail"
        print(f"{d:,} km: truck ${truck:,.0f} | rail ${rail:,.0f} -> {winner}")

    value, rate = 40_000, 0.20
    a6 = port_total(1800, 220, 150, 6, value, rate)
    b3 = port_total(2310 - 330 - 200, 200, 330, 3, value, rate)
    per_day = value * rate / 365
    be = (b3 - (1800 + 220 + 150)) / per_day
    a14 = port_total(1800, 220, 150, 14, value, rate)
    print(f"Port A (6 d): ${a6:,.2f} | Port B (3 d): ${b3:,.2f}")
    print(f"Break-even dwell at Port A: {be:.2f} days")
    print(f"Port A at 14 d: ${a14:,.2f}")
```

**Output**



```
Vessel time at berth: 36.0 h
Berth productivity: 112.5 TEU/h
Annual berth capacity: 2,562,300 TEU
Average yard stock: 24,658 TEU | required ground slots: 10,274 TGS
Gate lambda=28/h rho=0.70 Wq=3.5 min
Gate lambda=34/h rho=0.85 Wq=8.5 min
Gate lambda=38/h rho=0.95 Wq=28.5 min
Rail break-even distance: 700 km
300 km: truck $300 | rail $540 -> truck
500 km: truck $500 | rail $620 -> truck
1,000 km: truck $1,000 | rail $820 -> rail
1,500 km: truck $1,500 | rail $1,020 -> rail
Port A (6 d): $2,301.51 | Port B (3 d): $2,375.75
Break-even dwell at Port A: 9.39 days
Port A at 14 d: $2,476.85
```

### Inland Logistics Nodes

#### Why inland nodes exist

- **Decongest the port:** moving storage, customs, and empty management inland frees quay and yard space.
- **Consolidate freight:** pooling small flows at an inland hub makes full trains, barges, or truckloads feasible.
- **Move processes to cheaper land:** devanning, inspection, and value-added work can happen where land and labor are less costly.
- **Serve industrial clusters:** a node near manufacturers shortens first-mile and last-mile trucking.
- **Provide customs access inland:** clearing at the inland node lets cargo move in bond from the port.

#### Inland node types and roles

| Node | Core role | Typical services |
| --- | --- | --- |
| **Dry port** | Port extension, linked by rail or road shuttle | Container storage, customs, empty depot, carrier services |
| **ICD** | Inland storage and clearance for containers | Stuffing, unstuffing, bonded storage, customs |
| **Rail intermodal terminal** | Truck-to-train transfer | Lifts, train building, drayage coordination |
| **Barge terminal** | Water-to-land transfer | Container handling, short-term storage |
| **Transload center** | Mode or equipment change | Ocean-to-domestic transfers, palletizing, relabeling |
| **Cross-dock** | Flow-through consolidation | Multi-supplier sorting, outbound loading |
| **Distribution center** | Inventory holding and order fulfillment | Storage, picking, packing, returns |
| **Free zone / bonded warehouse** | Duty suspension | Storage and processing under customs supervision |
| **Logistics park** | Cluster of facilities | Shared access to rail, customs, and services |

#### Extended gate and dry port patterns

```mermaid
flowchart LR
    SP["Seaport terminal"] -->|"Rail or barge shuttle, in bond"| DP["Dry port or inland terminal"]
    DP --> CC["Customs clearance and container release"]
    CC --> D1["Distribution center"]
    CC --> D2["Tier-1 plant"]
    D1 --> C1["Retail and customers"]
    D2 --> C2["OEM line"]
    C1 -.->|"Empty containers and returns"| DP
    DP -.->|"Empty return and export loading"| SP
```

In an extended-gate arrangement, the inland terminal can accept export containers and issue import releases, so the seaport yard turns over faster. The main enabling conditions are a reliable shuttle service, shared data between terminals and carriers, and customs and carrier acceptance of inland release.

### Hinterland Connectivity and Modal Split

| Mode | Strengths | Limitations | Typical node requirement |
| --- | --- | --- | --- |
| **Truck** | Door-to-door flexibility, fast response | Higher cost per TEU-km, road congestion, emissions, driver availability | Gate lanes, appointment slots, truck parking |
| **Rail** | Low cost per TEU-km over distance, high capacity, lower emissions per TEU-km | Fixed schedules, terminal handling, first and last mile by truck | Track length, cranes, train planning, rail slots |
| **Barge / inland waterway** | Low cost, high capacity, low emissions | Slower, depends on water levels and waterway access | Quay, barge berth scheduling, lock capacity |
| **Pipeline** | Continuous, low operating cost for liquids and gases | Fixed route, limited product types | Tank farms, pumping stations |

**Key Points**

- Modal split targets (for example, shifting a share of containers from truck to rail or barge) often depend on **node design**, such as on-dock rail, barge berth capacity, and shuttle frequency, more than on line-haul rates alone.
- Trucking remains the final link for most hinterland moves, so gate performance and truck turn time affect every mode.
- Barge and rail calls bring their own peaks, and a late arrival can disrupt an entire berth or train plan.

#### Managing truck flows

- **Truck appointment systems (TAS):** truckers book time windows to spread arrivals and reduce gate queues. Their value depends on enforcement and on stable terminal service.
- **Dual transactions:** a truck delivers an export container and picks up an import container in the same visit, which reduces empty trips.
- **Off-peak gate hours and pre-advice:** extended hours and electronic pre-notification shorten transactions.
- **Container release control:** electronic release status and clear customs flags prevent trucks from arriving for cargo that cannot yet leave.

### Gateway Versus Transshipment Nodes

A **gateway** port serves cargo that begins or ends in its hinterland, so its success depends on hinterland connectivity, customs efficiency, and land availability.

A **transshipment hub** acts as a hub-and-spoke centre: mainline vessels bring large volumes, containers are redistributed to smaller feeder vessels, and each feeder serves a spoke port. The structure lets mainline carriers call at fewer ports, which supports economies of scale, at the price of extra handling and a longer transit for transshipped boxes.

| Dimension | Gateway port | Transshipment hub |
| --- | --- | --- |
| **Main value** | Access to local markets | Network connectivity and scale |
| **Cargo origin** | Local hinterland | Other ports |
| **Key success factors** | Rail, road, barge links, customs, land | Berth productivity, location on trunk routes, feeder connectivity |
| **Dwell time pattern** | Longer, includes import and export storage | Short, planned vessel-to-vessel |
| **Hinterland dependence** | High | Low |
| **Volume risk** | Local economy | Carrier network changes and alliance decisions |
| **Throughput counting** | Each box counted when moved over the quay | Each transshipment box usually counted twice (discharge and load) |

Many ports mix both functions, and shifts in carrier alliances or service networks can move transshipment volume between hubs quickly.

### Role in Tiered Supply Chains

In a multi-tier structure, suppliers at each tier are often in different regions, and their freight meets at ports and inland nodes before reaching the Tier-1 plant or the OEM.

| Tier interface | Typical node role |
| --- | --- |
| **Tier-3 and Tier-2 to Tier-1 (inbound)** | Origin consolidation at inland nodes or CFS, port transit, import clearance, rail or truck shuttle to a near-plant node |
| **Cross-border components** | Free zones or bonded warehouses suspend duties on components later re-exported in finished goods |
| **Tier-1 buffering** | Near-plant or on-dock buffer stock, vendor-managed inventory, and line-side sequencing sites |
| **Tier-1 to OEM or brand** | Scheduled flows through cross-docks and regional DCs, with just-in-time delivery windows |
| **Finished goods export** | Inland consolidation and customs pre-clearance, then port gateway and ocean carriage |
| **Reverse and warranty flows** | Return nodes near ports or DCs for inspection, repair, and re-export |
| **Cross-tier visibility** | Node events (gate-in, release, rail departure, delivery) feed a single tracking layer across tiers |

```mermaid
flowchart LR
    S3["Tier-3 suppliers"] --> IC["Inland consolidation node"]
    S2["Tier-2 suppliers"] --> IC
    IC --> PT["Port terminal"]
    PT --> DPN["Destination dry port or free zone"]
    DPN --> T1["Tier-1 plant buffer and sequencing site"]
    T1 --> OEM["OEM assembly line"]
    OEM --> FG["Finished goods DC"]
    FG --> PT2["Export port terminal"]
    PT2 --> CU["Overseas customers"]
```

**Key Points**

- Nodes are natural places for **inventory buffers**. A port-centric or near-plant buffer protects the plant from vessel delays, at the cost of holding stock.
- Locating **customs and consolidation inland** reduces the number of separate port transactions for small Tier-2 and Tier-3 suppliers.
- A single node serving several tiers concentrates risk, so dependence on one port, one terminal, or one inland hub should be assessed explicitly.
- Component flows that are later re-exported can use bonded, free-zone, or drawback procedures. The applicable rules vary by country.

### Node Selection Framework

| Factor | Question |
| --- | --- |
| **Volume and frequency** | Can flows fill trains, barges, or truckloads at the required frequency? |
| **Connectivity** | Does the node link to rail, waterway, road, and the required shipping services? |
| **Capacity and congestion** | What are current and projected utilization, dwell, and gate performance? |
| **Customs and regulatory services** | Are clearance, inspection, and bonded facilities available on site? |
| **Land and expansion** | Is there room to expand, and how does land cost compare? |
| **Cost** | What are handling, storage, transport, and charges per TEU or per tonne? |
| **Reliability** | What is the variance in dwell, vessel waiting, and rail schedule adherence? |
| **Cargo suitability** | Are reefer, dangerous-goods, oversize, or high-security capabilities available? |
| **Resilience** | Are there alternative nodes if disruption occurs? |
| **Sustainability** | Is shore power, electrified equipment, or low-emission modal options available? |

Candidate nodes can be compared with a weighted score:

$$S_n = \sum_{i=1}^{m} w_i \, s_{n,i} \qquad \text{with} \qquad \sum_{i=1}^{m} w_i = 1$$

```mermaid
flowchart TD
    A["Flow to be routed through a node"] --> B{"Hinterland distance long enough for rail or barge?"}
    B -- "Yes" --> C{"Volume fills shuttles at required frequency?"}
    B -- "No" --> D["Truck from port, near-port DC or transload"]
    C -- "Yes" --> E["Dry port or rail terminal with shuttle"]
    C -- "No" --> F["Consolidate at inland hub or use direct truck"]
    E --> G{"Customs inland feasible?"}
    G -- "Yes" --> H["Extended-gate model with inland release"]
    G -- "No" --> I["Clear at port, move cleared cargo inland"]
```

### Risks and Failure Modes

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Port and yard congestion** | High utilization causes vessel waiting, long dwell, and truck queues | Appointment systems, dwell-time fees, extended gate hours, inland buffers |
| **Labor disruption** | Strikes or shortages stop handling | Contingency routing, multiple gateways, buffer stock |
| **Equipment failure** | Crane or system outage cuts throughput | Preventive maintenance, spare equipment, manual fallback procedures |
| **Weather and natural hazards** | Storms, floods, low river levels block access | Weather-aware scheduling, alternate modes and ports |
| **Cyber incidents** | TOS or PCS compromise halts operations | Segmented networks, backups, incident response plans |
| **Hinterland link failure** | Rail or road closure strands containers in the port | Multi-modal access, shuttle contingency, flexible inland nodes |
| **Customs delays** | Inspections or document errors hold cargo | Pre-arrival filing, accurate data, trusted-trader programs |
| **Empty container imbalance** | Shortage or surplus of empties at a node | Empty repositioning planning, regional depots |
| **Carrier network changes** | Alliance or service changes shift transshipment volume | Diversified service portfolio, flexible concession terms |
| **Capacity overbuild or underbuild** | Investment mismatched to demand | Phased development, scenario planning, performance-linked concessions |
| **Security and theft** | Cargo loss or illicit use of terminals | Access control, screening, ISPS compliance, seal management |
| **Concentration risk** | Heavy reliance on one node | Alternate routings and qualified secondary nodes |

### Metrics and KPIs

| KPI | Definition | Domain |
| --- | --- | --- |
| **Berth productivity** | Containers or TEU per hour per berth | Waterside |
| **Gross and net crane moves per hour** | Moves per crane hour including or excluding delays | Waterside |
| **Vessel turnaround time** | Time from arrival to departure | Waterside |
| **Anchorage waiting time** | Time a vessel waits before berthing | Congestion |
| **Berth occupancy** | Berth time occupied ÷ available time | Utilization |
| **Yard occupancy** | Containers stored ÷ yard capacity | Yard |
| **Container dwell time** | Average time in terminal, split by import, export, and transshipment | Yard |
| **Gate turn time** | Time a truck spends from gate-in to gate-out | Landside |
| **Appointment compliance** | Trucks arriving in their window ÷ trucks booked | Landside |
| **Rail and barge modal share** | Share of hinterland volume by mode | Hinterland |
| **Rail dwell and train turnaround** | Time trains spend in the terminal | Rail interface |
| **Equipment availability** | Share of time equipment is operational | Reliability |
| **Damage and incident rate** | Damaged units and safety incidents per volume or hours | Quality and safety |
| **Cost per TEU handled** | Total terminal cost ÷ TEU | Cost |
| **Emissions per TEU** | Terminal emissions ÷ TEU handled | Sustainability |
| **Inland node release time** | Time from customs clearance to container release | Inland |

Port performance indexes published by international bodies exist, and their methodologies differ, so comparisons across sources need care.

### Security, Regulatory, and Compliance Context

- **ISPS Code (International Ship and Port Facility Security Code):** requires security assessments, plans, access control, and security levels for port facilities and ships on international voyages.
- **Customs control:** goods under customs supervision remain in designated areas until cleared, and inland nodes operate in bond under customs authority.
- **Pre-arrival security filing and screening:** many jurisdictions require cargo data before loading or arrival, and some use radiation and non-intrusive inspection at terminals.
- **Dangerous goods:** the IMDG Code governs segregation and handling, with terminal permits and emergency plans.
- **Reefer and food safety:** plug monitoring, temperature records, and inspection facilities.
- **Environmental regulation:** emission control areas, ballast water, waste reception, and air-quality limits apply to ports and ships. [Unverified: specific limits and areas change, so confirm current rules for each location.]
- **Trusted-trader programs and single windows:** programs such as AEO and C-TPAT, and national single-window systems, can speed clearance for approved parties.

Requirements vary by country and change over time. Qualified advisors should confirm current rules.

### Sustainability and Trends

- **Shore power and electrification:** vessels connect to land power at berth, and terminal equipment shifts from diesel to electric or hybrid. [Inference: adoption pace and benefits depend on grid carbon intensity and cost.]
- **Automation:** automated stacking and horizontal transport raise density and consistency, with high capital cost and labor transition issues. [Inference: results vary by terminal design and labor agreements.]
- **Digital platforms:** port community systems, TOS integration, and API-based visibility improve coordination. Data quality and participation limit the benefit.
- **Truck appointment and slot-booking analytics:** forecasting gate demand and balancing flows.
- **Digital twins and simulation:** testing terminal layouts and operating rules before changing them. [Inference: accuracy depends on input data and calibration.]
- **Modal shift initiatives:** targets for rail and barge share, supported by inland terminals and shuttle services.
- **Alternative fuels infrastructure:** bunkering for LNG, methanol, ammonia, or other fuels at ports. [Speculation: the mix of fuels that will dominate is still uncertain.]
- **Resilience planning:** supply chain disruptions have increased attention to alternative gateways, buffer inventory, and visibility.

### Practical Considerations

- **Measure dwell first.** Dwell time determines yard space and cost, so identify where it comes from (customs, documents, carrier release, consignee pickup).
- **Plan for peaks, not averages.** Queueing means a node that looks adequate on average may fail at peak. Size gates, yards, and berths with peaking and variability in mind.
- **Design the interface, not just the node.** Gate, rail ramp, and barge berth interact, and the slowest interface sets the effective capacity.
- **Use data standards.** Consistent container identifiers, location codes, and message formats reduce errors and rework.
- **Validate inland release rules.** Before relying on an extended-gate model, confirm that carriers, customs, and terminals accept inland container release.
- **Model hinterland alternatives.** Compare ports by total cost and reliability, not by ocean freight alone, using a total-cost formula such as the port choice calculation above.
- **Qualify a backup node.** For critical flows, pre-arrange an alternate port, terminal, or inland hub with documented procedures.
- **Align contracts with node reality.** Free-time rules, storage fees, and detention terms should reflect actual node processing times.
- **Account for land and expansion.** Coastal land is scarce, so check whether growth can be absorbed inland.

Costs, productivity, and regulation vary by region, terminal, and period. The figures in this reference are illustrative.

**Conclusion**

Ports, terminals, and inland logistics nodes are the transfer points where mode changes, customs control, and consolidation happen. Their performance depends on interacting subsystems (berth, yard, gate, rail, and barge interfaces) whose capacities follow simple but unforgiving relationships. Berth capacity scales with crane productivity, yard space follows Little's Law as $N = \lambda W$, and waiting time at gates rises sharply as utilization approaches one. Inland nodes extend the port: dry ports, ICDs, and rail terminals can shift storage, customs, and consolidation away from congested coasts, and the break-even relationship $d^{*} = F_r / (c_t - c_r)$ shows where rail or barge shuttles beat trucking. Port choice depends on total cost and reliability, so congestion that lengthens dwell can redirect cargo to a farther port. In tiered supply chains, nodes serve as buffering, consolidation, and compliance points that connect Tier-2 and Tier-3 suppliers to the Tier-1 plant and the OEM, which makes node resilience, data quality, and alternative routing central design concerns. Good outcomes come from sizing for peaks, managing dwell and gate flows, designing the hinterland interface alongside the terminal, and qualifying backup nodes for critical flows.

**Related Topics**

- Berth allocation and quay crane scheduling optimization
- Yard planning, stacking policies, and container re-handling
- Terminal automation: ASC systems, AGVs, and remote crane operation
- Truck appointment systems and gate process design
- Port community systems and customs single windows
- Dry port development and extended-gate operations
- Rail intermodal terminal design and train planning
- Inland waterway and barge logistics
- Free zones, bonded warehouses, and duty drawback
- Port concessions, governance, and performance-based contracts
- Empty container management and repositioning
- Port resilience, disruption modeling, and alternate gateway planning
- Shore power, port electrification, and alternative-fuel bunkering
- Port and terminal performance measurement and benchmarking