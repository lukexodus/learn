## Kanban, Milk Runs and Inbound Consolidation


### Overview

Kanban, milk runs, and inbound consolidation are three linked mechanisms for moving material into a manufacturing plant with low inventory and high predictability.

- **Kanban** is a pull-based signaling system. It authorizes replenishment only when material has been consumed.
- **A milk run** is a fixed-route, fixed-schedule transport loop in which one vehicle collects from several suppliers (inbound) or delivers to several consumption points (internal) on a repeating cycle.
- **Inbound consolidation** combines small supplier shipments into fewer, fuller, more frequent loads through milk runs, cross-docks, consolidation hubs, or supplier parks.

In a tiered manufacturing network, the three work together. Kanban tells the supplier what to replenish and when. Milk runs and consolidation hubs decide how those small replenishments travel economically. The result is frequent small deliveries without a proportional increase in freight cost.

**Key Points**

- Kanban converts consumption into replenishment signals. It limits work in process and inventory by capping the number of containers in circulation.
- Milk runs replace many partial truckloads with one predictable loop, trading routing complexity for transport efficiency and schedule discipline.
- Consolidation hubs and cross-docks extend the benefit to suppliers that are too distant or too dispersed for a direct milk run.
- The three mechanisms depend on leveled demand, standard packaging, reliable information exchange, and disciplined supplier performance.
- The design objective is to minimize total landed cost (inventory, transport, handling, and disruption risk), not transport cost alone.

### Position in a Tiered Network

A manufacturing network is commonly described in tiers. The OEM (Original Equipment Manufacturer) performs final assembly. Tier 1 suppliers deliver modules and systems to the OEM, Tier 2 suppliers deliver components to Tier 1, and Tier 3 suppliers deliver raw materials and standard parts upstream of Tier 2.

| Flow Segment | Typical Signal | Typical Transport Mode | Typical Frequency |
| --- | --- | --- | --- |
| Tier 3 to Tier 2 | Min-max, VMI, forecast | Full truckload, rail, sea or air | Weekly to daily |
| Tier 2 to Tier 1 | Supplier kanban, scheduled call-off | Milk run, direct, or hub | Daily to several per day |
| Tier 1 to OEM | JIT call-off, kanban, or sequence | Dedicated shuttle, milk run, cross-dock | Hourly to several per day |
| Inside the plant | Internal kanban | Tugger train, AGV, forklift loop | Every few minutes to hourly |

```mermaid
flowchart LR
    T3[Tier 3 raw material] -->|min-max or VMI| T2[Tier 2 component plant]
    T2 -->|supplier kanban| HUB[Consolidation hub or cross-dock]
    T2 -->|supplier kanban| MR[Milk run vehicle]
    T1[Tier 1 module plant] -->|supplier kanban| MR
    MR --> DOCK[OEM receiving dock]
    HUB --> DOCK
    DOCK --> SM[Plant supermarket]
    SM -->|internal kanban| LINE[Line-side point of use]
    LINE -.->|empty container or card| SM
    SM -.->|replenishment signal| MR
```

### Kanban

#### Principles and Rules

Kanban originated in the Toyota Production System as a visual control for pull replenishment. The classic operating rules are:

1. The downstream process withdraws only what it needs, when it needs it.
2. The upstream process produces only what was withdrawn.
3. Defective parts are never passed downstream.
4. The number of kanbans is minimized over time.
5. Kanban is used to adapt to small fluctuations in demand.
6. The process is stabilized and rationalized continuously.

Kanban's purpose is to cap inventory in each loop. Because a fixed number of containers circulates, upstream overproduction is blocked by the lack of an empty container or card.

#### Kanban Types

| Type | Function | Typical Use |
| --- | --- | --- |
| Withdrawal (conveyance) kanban | Authorizes moving a container from the supplier or supermarket to the consumer | Internal and external movement |
| Production kanban | Authorizes the supplying process to produce one container quantity | Supplier or plant fabrication cell |
| Signal kanban | Triggers production when stock drops to a trigger point | Batch processes such as stamping, molding, heat treatment |
| Supplier (vendor) kanban | A withdrawal kanban that crosses the company boundary | Tier 1 and Tier 2 replenishment |
| Two-bin kanban | The empty bin is the signal; the full bin supplies the line | Low-value C-class parts such as fasteners |
| e-Kanban | Electronic signal from a scan, sensor, or system event | Multi-site and supplier-facing loops |
| Triangle kanban | Triggers a lot-size production in a signal-kanban system | Batch changeover processes |

#### Kanban Loop Anatomy

A kanban loop has a consumer location, a supplier location (or supermarket), a transport path, a container, and a signal.

```mermaid
sequenceDiagram
    participant L as Line-side consumer
    participant H as Material handler
    participant S as Supplier or supermarket
    participant T as Milk run vehicle
    L->>L: Operator empties container
    L->>H: Card or scan signals consumption
    H->>S: Withdrawal signal released
    S->>S: Pick or produce one container quantity
    S->>T: Container staged for collection
    T->>L: Delivered on next scheduled run
    L->>L: Full container replaces empty
    T->>S: Empty returned for refill
```

#### Kanban Card Content

A physical or electronic kanban commonly carries:

- Part number, description, and revision
- Container type and standard pack quantity (SPQ)
- Supplier name and pickup location
- Consumer location and line-side address
- Card sequence (for example 3 of 14) and loop identifier
- Replenishment frequency or route ID
- Barcode or QR code for scanning

#### Sizing a Kanban Loop

The number of kanbans in a loop is:

$$N=\frac{D\cdot L\cdot(1+\alpha)}{C}$$

where $D$ is the demand rate, $L$ is the full replenishment loop time, $\alpha$ is the safety factor, and $C$ is the container quantity. The result is rounded up.

The loop time covers every delay between signal and replenished availability:

$$L=T_{\text{signal}}+T_{\text{wait}}+T_{\text{produce}}+T_{\text{pick}}+T_{\text{transit}}+T_{\text{receive}}$$

**Example:** A bracket is consumed at 240 pieces per hour. The loop time is 6 hours, composed of 0.5 h signal latency, 1.5 h waiting for the next milk run, 2 h production and pick, 1.5 h transit, and 0.5 h receiving. Container capacity is 60 pieces, and the safety factor is 0.10.

$$N=\frac{240\times6\times1.10}{60}=26.4\approx27\text{ kanbans}$$

At 60 pieces each, 27 containers circulate, so the maximum loop inventory is $27\times60=1620$ pieces. Reducing loop time to 3 hours would halve the requirement to $\lceil13.2\rceil=14$ kanbans.

**Key insight:** The largest controllable component of loop time is usually waiting for the next transport event. Shorter milk run cycles reduce $L$ directly and therefore reduce $N$.

#### Kanban Sizing with Demand Variability

When demand varies, the safety factor can be derived from a service level:

$$\alpha=\frac{z\cdot\sigma_{D,L}}{D\cdot L}$$

where $\sigma_{D,L}$ is the standard deviation of demand over the loop time and $z$ is the service-level factor. For independent period demands, $\sigma_{D,L}=\sigma_D\sqrt{L}$.

**Example:** With $D=240$ per hour, $\sigma_D=30$ per hour, $L=6$ hours, and $z=1.65$:

$$\sigma_{D,L}=30\sqrt{6}\approx73.5,\qquad \alpha=\frac{1.65\times73.5}{240\times6}\approx0.084$$

This is consistent with the 0.10 factor used above.

#### Kanban Operating Disciplines

- **Fixed card count:** cards are added or removed only through a controlled review.
- **Kanban board visibility:** a board or dashboard shows each loop's status zones (green, yellow, red) based on how many containers are full, in transit, or empty.
- **First-in, first-out (FIFO):** containers are consumed in arrival order to protect shelf life and revision control.
- **No card, no production:** a supplier without a returned card must not produce or ship.
- **Audit:** periodic physical counts compare containers in circulation to cards issued.

#### Kanban Board Zones

| Zone | Meaning | Response |
| --- | --- | --- |
| Green | Normal buffer, loop healthy | Continue standard replenishment |
| Yellow | Stock trending low, cards accumulating at supplier | Investigate cause, prepare expedite if needed |
| Red | Stock at or below the protective minimum | Trigger escalation or premium transport |

#### e-Kanban

e-Kanban replaces cards with electronic signals. Common triggers include a barcode scan of an empty container, a weight sensor under a bin, a camera or RFID read on a container exiting a station, or an ERP consumption posting.

**Benefits:**

- Removes card transit delay across sites
- Enables real-time dashboards and automatic card-count optimization
- Allows signals to cross company boundaries through supplier portals or EDI

**Risks:**

- Dependence on network and interface reliability
- Loss of the visual control that physical cards provide
- Weak data discipline can create phantom signals or missed signals

A hybrid approach commonly keeps a visible physical indicator at the line while the supplier-facing signal travels electronically.

#### Kanban Suitability

| Favors Kanban | Disfavors Kanban |
| --- | --- |
| Repetitive, stable-demand parts | Sporadic or highly variable demand |
| Low to moderate variant count | Very high variant count (consider sequencing) |
| Short replenishment lead time relative to loop | Long lead time that exceeds the loop's responsiveness |
| Standard pack quantities | Customer-specific one-off parts |
| Reliable transport and quality | Chronic quality or delivery problems |

### Milk Runs

#### Definition and Variants

A milk run is a scheduled, repeating route on which a vehicle visits multiple locations in a fixed sequence. The name derives from the historical practice of dairy collection.

| Variant | Description | Typical Use |
| --- | --- | --- |
| Inbound pickup milk run | One vehicle collects from several suppliers and delivers to one plant | Tier 1 and Tier 2 supply |
| Outbound delivery milk run | One vehicle delivers to several consumers (dealers, plants) | Distribution |
| Internal milk run | A tugger train or AGV loop serves line-side stations from a supermarket | Plant logistics |
| Mixed milk run | Delivers full containers and returns empties on the same loop | Returnable packaging systems |
| Dynamic milk run | Route or stop list adjusts each cycle based on actual kanban signals | Variable demand, multi-supplier |

#### Fixed Versus Dynamic Routes

- **Fixed route and schedule:** every stop is visited every cycle, whether or not parts are ready. This is simplest and most predictable, but may waste capacity when volumes fluctuate.
- **Fixed schedule with variable stops:** the timetable is fixed, but suppliers without a signal are skipped. This saves distance but adds variability in run time.
- **Fully dynamic:** routing is recomputed per cycle. This is the most efficient on paper, but it requires strong data quality and complicates driver and dock coordination.

#### Milk Run Cycle Time

For an inbound route visiting $n$ suppliers:

$$T_{\text{cycle}}=\sum_{i=0}^{n}t_{i,i+1}+\sum_{i=1}^{n}t_{\text{load},i}+t_{\text{unload}}+t_{\text{buffer}}$$

where $t_{i,i+1}$ is the drive time between consecutive stops (including the leg to and from the plant), $t_{\text{load},i}$ is the dwell time at supplier $i$, $t_{\text{unload}}$ is the unloading time at the plant, and $t_{\text{buffer}}$ is a time reserve for traffic and variability.

**Example:** A route has four suppliers. Drive legs total 95 minutes, loading dwell is 12 minutes at each supplier (48 minutes in all), plant unload is 25 minutes, and the buffer is 20 minutes:

$$T_{\text{cycle}}=95+48+25+20=188\text{ minutes}$$

If a vehicle and driver are available for an 8-hour shift (480 minutes), the route can be completed about $\lfloor480/188\rfloor=2$ times per shift with one vehicle.

#### Delivery Frequency and Pickup Interval

The frequency at which each supplier is visited is set by the cycle time and the number of vehicles:

$$f=\frac{k}{T_{\text{cycle}}}$$

where $k$ is the number of vehicles running the same loop in staggered sequence. The pickup interval is the inverse. Doubling vehicles on the same loop halves the interval between visits for each supplier, with proportional cost.

#### Vehicle Capacity Utilization

$$U=\frac{\sum_i q_i}{Q_{\text{cap}}}$$

where $q_i$ is the volume (or weight, or pallet positions) collected from supplier $i$ and $Q_{\text{cap}}$ is the vehicle capacity. Both cube and weight constraints must be checked, along with the number of pallet positions or rack footprints.

**Example:** A trailer has 26 pallet positions. Pickups per cycle are 6, 8, 5, and 4 pallet positions, a total of 23, so $U=23/26=88.5\%$. If one supplier's volume rises by 5 positions, the load exceeds capacity, and a second vehicle or a changed schedule is required.

#### Milk Run Versus Direct Shipment

A milk run is economical when individual supplier volumes are too small to justify a dedicated truck at the required frequency. A simple comparison of cost per delivery cycle:

$$C_{\text{direct}}=\sum_{i=1}^{n}c_i^{\text{direct}},\qquad C_{\text{milk}}=c_{\text{fixed}}+c_{\text{km}}\cdot d_{\text{route}}+c_{\text{stop}}\cdot n$$

where $c_i^{\text{direct}}$ is the cost of a direct (often part-loaded) trip from supplier $i$, $c_{\text{fixed}}$ is the vehicle and driver fixed cost per cycle, $c_{\text{km}}$ the distance cost, $d_{\text{route}}$ the total route distance, and $c_{\text{stop}}$ the per-stop handling cost.

**Example (assumed costs):** Four suppliers, each at roughly $280 per direct part-load trip, give $C_{\text{direct}}=\$1120$. A milk run has a fixed cost of $250 per cycle, a route of 140 km at $1.60/km ($224), and a stop cost of $35 per stop ($140), giving $C_{\text{milk}}=\$614$. The milk run saves about $506 per cycle, or about 45%. These are illustrative values and not benchmarks.

#### Milk Run Design Procedure

1. **Collect data:** supplier locations, pickup volumes per cycle, container dimensions and weights, time windows, and plant receiving capacity.
2. **Cluster suppliers:** group suppliers by geography and demand. Radial or corridor-based grouping is common.
3. **Choose the frequency:** match the cycle to the kanban loop time target and the cost of more frequent pickups.
4. **Sequence stops:** optimize the visiting order to minimize distance and respect time windows. This is a variant of the vehicle routing problem (VRP).
5. **Check capacity:** confirm weight, volume, and loading-sequence feasibility, including returnable empties on the inbound leg.
6. **Define standard work:** pickup time at each stop, loading rules, documents, and exception handling.
7. **Pilot and tune:** run the route with a buffer, measure on-time performance, then tighten.

#### Routing as an Optimization Problem

The inbound milk run is a capacitated vehicle routing problem with time windows (CVRPTW). A simplified objective is:

$$\min\ \sum_{r}\Big(c_{\text{fixed}}\cdot y_r+c_{\text{km}}\cdot d_r\Big)\quad\text{s.t.}\quad q_r\le Q_{\text{cap}},\quad T_r\le T_{\max}$$

where $y_r$ indicates whether route $r$ is used, $d_r$ is its distance, $q_r$ its load, and $T_r$ its duration. The problem is NP-hard in general, so practical planners use heuristics such as the savings algorithm and local search, or commercial routing solvers.

#### Savings Heuristic Example

The Clarke-Wright savings algorithm merges individual out-and-back trips into shared routes when the combined route is shorter. The saving from joining suppliers $i$ and $j$ into one route from the plant (node 0) is:

$$s_{ij}=d_{0i}+d_{0j}-d_{ij}$$

Pairs are ranked by saving and merged if capacity and time constraints still hold.

**Example:** Distances from the plant are $d_{0A}=40$ km and $d_{0B}=50$ km, and the distance between A and B is $d_{AB}=15$ km. Then $s_{AB}=40+50-15=75$ km. A single route plant to A to B to plant is 105 km versus 180 km for two separate trips.

```python
import math
from itertools import combinations

# Supplier coordinates in km (plant at origin) and pickup volumes in pallet positions
plant = (0.0, 0.0)
suppliers = {
    "A": ((30.0, 25.0), 6),
    "B": ((38.0, 32.0), 8),
    "C": ((-20.0, 35.0), 5),
    "D": ((-28.0, 28.0), 4),
    "E": ((10.0, -45.0), 9),
}
CAPACITY = 26


def dist(p, q):
    return math.hypot(p[0] - q[0], p[1] - q[1])


def route_distance(route):
    pts = [plant] + [suppliers[s][0] for s in route] + [plant]
    return sum(dist(pts[i], pts[i + 1]) for i in range(len(pts) - 1))


def route_load(route):
    return sum(suppliers[s][1] for s in route)


# Start with one route per supplier, then merge by descending savings
routes = [[s] for s in suppliers]
savings = []
for i, j in combinations(suppliers, 2):
    s_ij = (
        dist(plant, suppliers[i][0])
        + dist(plant, suppliers[j][0])
        - dist(suppliers[i][0], suppliers[j][0])
    )
    savings.append((s_ij, i, j))
savings.sort(reverse=True)

for s_ij, i, j in savings:
    ri = next(r for r in routes if i in r)
    rj = next(r for r in routes if j in r)
    if ri is rj:
        continue
    # Only merge if i and j are at route ends (so a join preserves a valid path)
    if ri[-1] == i and rj[0] == j:
        merged = ri + rj
    elif rj[-1] == j and ri[0] == i:
        merged = rj + ri
    elif ri[0] == i and rj[0] == j:
        merged = list(reversed(ri)) + rj
    elif ri[-1] == i and rj[-1] == j:
        merged = ri + list(reversed(rj))
    else:
        continue
    if route_load(merged) <= CAPACITY:
        routes.remove(ri)
        routes.remove(rj)
        routes.append(merged)

for r in routes:
    print(f"Route {r}: load={route_load(r)} pallets, distance={route_distance(r):.1f} km")
```

This script is illustrative. It ignores time windows and road networks. Exact output depends on the data, and production planning typically uses road-network distances and a dedicated routing solver.

#### Time Windows and Dock Scheduling

- **Supplier pickup window:** each supplier has a stated time at which the load must be ready. Late readiness stalls the entire route.
- **Plant receiving window:** the dock assigns an appointment so that arrivals do not queue.
- **Dock-to-line time:** unloading, quality scanning, and delivery to the supermarket or line should follow a standard.
- **Yard and appointment systems:** reduce truck waiting and detention.

#### Returnable Packaging and Empties

Inbound milk runs commonly carry full containers inbound and empties outbound on the same cycle. A returnable pool needs:

- Standard container sizes that stack or collapse
- Tracking of container location, count, and condition
- A defined return path so empties are available at the supplier when needed
- A pool size that covers containers in the line, in transit, at suppliers, and in cleaning or repair

The container pool size is estimated as:

$$P=\sum_{\text{loops}}N_{\text{loop}}\times\Big(1+\beta\Big)$$

where $\beta$ is a spare factor for damage, loss, and repair stock.

#### Internal Milk Runs

Inside the plant, a tugger train or AGV follows a fixed loop between the supermarket and line-side locations. The material handler (often called a water spider or *mizusumashi*) follows standard work and collects kanban signals on each loop.

The internal loop time and number of cart positions are set by:

$$T_{\text{loop}}\le\text{target replenishment interval},\qquad \text{Cart capacity}\ge\sum_i\Big(\frac{D_i\cdot T_{\text{loop}}}{C_i}\Big)$$

where $D_i$ is demand and $C_i$ is container quantity for part $i$ on the loop.

**Example:** A tugger loop serves parts with demands of 120, 90, and 60 pieces per hour, with container quantities of 30, 30, and 20. At a 30-minute loop, containers consumed per loop are $(120\times0.5)/30=2$, $(90\times0.5)/30=1.5$, and $(60\times0.5)/20=1.5$, a total of 5 containers. The tugger must therefore carry at least 5 containers per run, rounded to cart configuration.

### Inbound Consolidation

#### Why Consolidate

Frequent small shipments from many suppliers drive up transport cost per unit, congest the receiving dock, and increase handling. Consolidation combines freight from multiple origins, so that vehicles are fuller and arrivals more predictable.

#### Consolidation Models

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Direct milk run to plant | A vehicle visits suppliers and delivers to the plant | Lowest handling, simple chain | Needs supplier clustering and moderate distances |
| Cross-dock | Inbound loads are received, sorted, and shipped out with little or no storage | Fast, low inventory | Requires tight timing and good information |
| Consolidation hub (regional) | Suppliers deliver to a hub that builds full vehicles for the plant | Good for dispersed suppliers, enables long-haul efficiency | Added handling and transit |
| Supplier park (cluster) | Suppliers co-locate near the OEM plant | Short transit, low risk of delay | Needs long-term commitment and land |
| Third-party logistics (3PL) managed | A provider runs routes and hubs on behalf of the OEM or supplier | Expertise and scale | Needs governance and data sharing |
| In-plant or nearby warehouse | Short-term stock held at or near the plant | Buffers variability | Holding and handling cost |

#### Flow Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="900" height="460" role="img" aria-labelledby="t2">
<title id="t2">Inbound Consolidation Network Options (svg_diagram)</title>
<rect x="0" y="0" width="900" height="460" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Inbound Consolidation Network Options (svg_diagram)</text>

<text x="30" y="70" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="`#0f172a`">1. Direct milk run</text>

<rect x="30" y="85" width="80" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="70" y="108" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Supplier A</text>

<rect x="140" y="85" width="80" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="180" y="108" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Supplier B</text>

<rect x="250" y="85" width="80" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="290" y="108" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Supplier C</text>

<rect x="740" y="85" width="130" height="36" rx="6" fill="`#fef3c7`" stroke="`#334155`" />

<text x="805" y="108" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">OEM plant dock</text>

<line x1="110" y1="103" x2="136" y2="103" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<line x1="220" y1="103" x2="246" y2="103" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<line x1="330" y1="103" x2="736" y2="103" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<text x="530" y="95" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#0f172a`">One vehicle, fixed loop</text>

<text x="30" y="170" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="`#0f172a`">2. Cross-dock</text>

<rect x="30" y="185" width="80" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="70" y="208" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Supplier D</text>

<rect x="30" y="230" width="80" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="70" y="253" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Supplier E</text>

<rect x="420" y="205" width="130" height="40" rx="6" fill="`#dcfce7`" stroke="`#334155`" />

<text x="485" y="229" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Cross-dock</text>

<rect x="740" y="205" width="130" height="40" rx="6" fill="`#fef3c7`" stroke="`#334155`" />

<text x="805" y="229" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">OEM plant dock</text>

<line x1="110" y1="203" x2="416" y2="220" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<line x1="110" y1="248" x2="416" y2="233" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<line x1="550" y1="225" x2="736" y2="225" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<text x="643" y="217" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#0f172a`">Consolidated load</text>

<text x="30" y="305" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="`#0f172a`">3. Regional consolidation hub</text>

<rect x="30" y="320" width="80" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="70" y="343" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Supplier F</text>

<rect x="30" y="365" width="80" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="70" y="388" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Supplier G</text>

<rect x="30" y="410" width="80" height="36" rx="6" fill="`#e0f2fe`" stroke="`#334155`" />

<text x="70" y="433" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Supplier H</text>

<rect x="330" y="360" width="150" height="46" rx="6" fill="`#ede9fe`" stroke="`#334155`" />

<text x="405" y="380" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">Regional hub</text>

<text x="405" y="396" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#0f172a`">sort, stage, load</text>

<rect x="740" y="360" width="130" height="46" rx="6" fill="`#fef3c7`" stroke="`#334155`" />

<text x="805" y="387" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0f172a`">OEM plant dock</text>

<line x1="110" y1="338" x2="326" y2="375" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<line x1="110" y1="383" x2="326" y2="383" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<line x1="110" y1="428" x2="326" y2="395" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<line x1="480" y1="383" x2="736" y2="383" stroke="`#334155`" stroke-width="2" marker-end="url(#a1)" />

<text x="608" y="375" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#0f172a`">Full-load or scheduled shuttle</text>

</svg>

#### Consolidation Economics

Consolidation reduces transport cost per unit, but it adds handling and transit time. A comparison for a hub model:

$$C_{\text{hub}}=\sum_{i}c_i^{\text{feed}}+c_{\text{hub}}+c^{\text{long-haul}}$$

where $c_i^{\text{feed}}$ is the short feeder leg from supplier $i$ to the hub, $c_{\text{hub}}$ is hub handling and operating cost, and $c^{\text{long-haul}}$ is the consolidated transport to the plant. The hub is favored when:

$$C_{\text{hub}}+C_{\text{inventory,extra}}<C_{\text{direct}}$$

where $C_{\text{inventory,extra}}$ is the cost of additional pipeline and safety stock caused by the added transit and handling time.

**Example (assumed values):** Direct shipment from ten distant suppliers costs $900 each per cycle, so $9000. A hub model has feeder legs at $150 each ($1500), hub handling of $1200, and a consolidated long-haul of $2600, a total of $5300. If the extra pipeline inventory carries $800 of holding and risk cost per cycle, the hub model's total is $6100, which is still below the direct cost. Results are sensitive to volume, distance, and shipment frequency.

#### Cross-Dock Operation

A cross-dock moves freight from inbound to outbound vehicles with minimal or no storage, typically within hours.

**Operating requirements:**

- Advance shipment notices (ASN) so the dock knows content and destination before arrival
- Scheduled appointments and dock door assignments
- Labels and barcodes that support automated sorting
- Defined maximum dwell time (often measured in hours, not days)
- Clear exception handling for shortages, damage, or mismatches

**Dwell time check:**

$$T_{\text{dwell}}=t_{\text{out}}-t_{\text{in}}\le T_{\text{target}}$$

Freight exceeding the target dwell is converted into stock and should be investigated.

#### Frequency and Consolidation Trade-Off

More frequent deliveries lower inventory but reduce load fill if volumes do not scale. For a fixed annual demand $D$, order cost $S$ per delivery, and holding cost $H$ per unit-year, the cost-minimizing lot is:

$$Q^*=\sqrt{\frac{2DS}{H}}$$

Consolidation lowers the effective $S$ for each supplier because transport cost is shared across suppliers. A lower $S$ reduces $Q^*$ and raises delivery frequency, which is the mechanism by which consolidation enables kanban-sized lots economically.

**Example:** With $D=200{,}000$ units per year and $H=\$5$ per unit-year, an $S$ of $200 gives $Q^*\approx4000$ units, or 50 deliveries per year. With consolidation reducing $S$ to $25, $Q^*\approx1414$ units, or about 141 deliveries per year.

#### Pooled Shipping and Postponed Transport

Some networks consolidate by time rather than geography. They hold small shipments at the supplier for a short, bounded period until a vehicle is full or a departure time is reached. This lowers cost per unit but adds delay. The delay must remain inside the kanban loop's allowance.

#### Supplier Parks and Co-Location

In a supplier park, Tier 1 suppliers operate adjacent to the OEM plant. Transit is short and often executed by dedicated shuttles or conveyors. Benefits include very short loop times and fast problem resolution. Constraints include land and building investment, long-term volume commitments, and concentration risk if many suppliers sit at one site.

#### Customs, Cross-Border, and Multi-Modal Considerations

- **Cross-border consolidation:** customs clearance and border delays introduce variability that can break a tight loop. Bonded consolidation hubs, pre-clearance, and trusted trader programs can reduce delay. Applicability varies by country and regime.
- **Multi-modal moves:** rail or sea legs lengthen lead time and require more buffer stock. Consolidation hubs at the origin port or rail terminal can build full containers.
- **Container build planning:** loading plans consider weight limits, stackability, and unloading sequence so that parts needed first are accessible first.

### Integrating Kanban, Milk Runs, and Consolidation

#### Loop Time Decomposition

The kanban loop time is shaped by the transport design. For a loop served by a milk run with cycle $T_{\text{cycle}}$:

- Average wait for the next pickup is about $T_{\text{cycle}}/2$ if signals arrive uniformly in time.
- Worst-case wait approaches $T_{\text{cycle}}$.

So the loop time can be written as:

$$L\approx T_{\text{signal}}+\frac{T_{\text{cycle}}}{2}+T_{\text{prep}}+T_{\text{transit}}+T_{\text{receive}}$$

When designing for service, the worst-case wait is used for protective sizing, and the average for expected inventory.

**Example:** With a 3-hour milk run cycle, the average wait is 1.5 hours and the worst-case wait is 3 hours. If other components total 3 hours, the loop is about 4.5 hours on average and up to 6 hours at worst. Halving the cycle to 90 minutes cuts the worst-case loop to 4.5 hours, which reduces the kanban count by about 25% for the same demand.

#### Design Interaction Table

| Design Lever | Effect on Kanban Count | Effect on Transport | Effect on Handling |
| --- | --- | --- | --- |
| Shorter milk run cycle | Fewer cards needed | More vehicle-hours per day | Same or more dock events |
| Larger container quantity | Fewer cards, larger lots | Better cube utilization per stop | Heavier containers, ergonomics |
| Added consolidation hub | More cards (longer loop) | Lower freight cost per unit | Added hub handling |
| Supplier relocation to park | Fewer cards | Short shuttle | Higher fixed investment |
| Leveled schedule | Smaller safety factor | Stable route volumes | Smoother dock workload |

#### Example: Combined Network Calculation

A plant receives a part family from five suppliers on one milk run. Each part family has a demand, a container quantity, and the loop time set by a 4-hour milk run cycle.

| Part | Demand (pcs/hr) | Container Qty | Loop Time (hr) | Safety Factor | Kanbans |
| --- | --- | --- | --- | --- | --- |
| P1 | 180 | 60 | 6 | 0.10 | $\lceil180\times6\times1.1/60\rceil=\lceil19.8\rceil=20$ |
| P2 | 120 | 40 | 6 | 0.10 | $\lceil120\times6\times1.1/40\rceil=\lceil19.8\rceil=20$ |
| P3 | 60 | 20 | 6 | 0.10 | $\lceil60\times6\times1.1/20\rceil=\lceil19.8\rceil=20$ |
| P4 | 300 | 100 | 6 | 0.10 | $\lceil300\times6\times1.1/100\rceil=\lceil19.8\rceil=20$ |
| P5 | 90 | 30 | 6 | 0.10 | $\lceil90\times6\times1.1/30\rceil=\lceil19.8\rceil=20$ |

Containers needed per milk run cycle (4 hours) are demand multiplied by 4 hours divided by container quantity: P1 has $180\times4/60=12$, P2 has $120\times4/40=12$, P3 has $60\times4/20=12$, P4 has $300\times4/100=12$, and P5 has $90\times4/30=12$. In total, 60 containers are collected per cycle. If each occupies one pallet position, a 26-position trailer would be insufficient, so the design requires either two vehicles, larger-capacity equipment, double-stacking, or a shorter cycle with smaller loads per run. This illustrates how container size and cycle length together determine vehicle utilization.

### Information Systems and Data Exchange

#### Signal Flow

| Function | Typical Mechanism | Standards or Tools |
| --- | --- | --- |
| Kanban signal to supplier | e-Kanban, EDI release, supplier portal | ANSI X12 862 Shipping Schedule; UN/EDIFACT DELJIT |
| Forecast and capacity planning | Rolling forecast | ANSI X12 830 Planning Schedule; DELFOR |
| Shipment notice | ASN sent at pickup | ANSI X12 856; UN/EDIFACT DESADV; VDA 4913 |
| Receipt confirmation | Dock scan and receiving advice | ANSI X12 861; UN/EDIFACT RECADV |
| Route and appointment data | TMS, yard management system | Vendor-specific or API-based |
| Container tracking | Barcode, RFID, GPS | AIAG B-10 and Odette labels, GS1-128 |
| Event visibility | Shipment and scan event streams | Messaging brokers, control towers |

Message usage and field conventions vary by trading partner and program.

#### Example e-Kanban Signal Payload

The payload below is illustrative.

```json
{
  "messageType": "KANBAN_SIGNAL",
  "loopId": "LOOP-BRKT-0042",
  "partNumber": "BRKT-7781-C",
  "revision": "C",
  "supplierId": "SUP-0193",
  "consumerLocation": "PLANT01-LS-ST14",
  "containerType": "RACK-60",
  "containerQuantity": 60,
  "cardIndex": 7,
  "cardTotal": 27,
  "signalTime": "2026-11-05T07:42:10Z",
  "requiredBy": "2026-11-05T13:30:00Z",
  "routeId": "MR-NORTH-02",
  "pickupWindow": "2026-11-05T10:00:00Z/2026-11-05T10:20:00Z"
}
```

#### Kanban Signal Processing Logic

```python
from dataclasses import dataclass
from datetime import datetime, timedelta


@dataclass
class Loop:
    loop_id: str
    part: str
    container_qty: int
    cards_total: int
    cards_at_supplier: int = 0
    cards_in_transit: int = 0
    cards_at_consumer_full: int = 0
    cards_at_consumer_empty: int = 0


def zone(loop: Loop) -> str:
    """Classify loop health by the share of cards that are full at the consumer."""
    full_share = loop.cards_at_consumer_full / loop.cards_total
    if full_share > 0.5:
        return "GREEN"
    if full_share > 0.25:
        return "YELLOW"
    return "RED"


def next_pickup(now: datetime, cycle_minutes: int, first_run: datetime) -> datetime:
    """Return the next scheduled milk run departure at or after now."""
    elapsed = (now - first_run).total_seconds() / 60
    runs_done = max(0, int(elapsed // cycle_minutes) + (1 if elapsed % cycle_minutes else 0))
    return first_run + timedelta(minutes=runs_done * cycle_minutes)


loop = Loop("LOOP-BRKT-0042", "BRKT-7781-C", 60, 27,
            cards_at_supplier=6, cards_in_transit=7,
            cards_at_consumer_full=9, cards_at_consumer_empty=5)
print("Zone:", zone(loop))

first = datetime(2026, 11, 5, 6, 0)
now = datetime(2026, 11, 5, 9, 17)
print("Next pickup:", next_pickup(now, 240, first).strftime("%H:%M"))
```

**Output**

```text
Zone: YELLOW
Next pickup: 10:00
```

The zone thresholds in this script are illustrative. Actual thresholds are set per loop from demand, loop time, and criticality.

### Packaging, Handling, and Presentation

- **Standard pack quantity (SPQ):** a fixed container count simplifies kanban sizing, picking, and counting.
- **Returnable racks and totes:** standard footprints (for example pallet-based modular systems) allow efficient stacking and vehicle loading.
- **Container labeling:** each container carries a label tied to part, loop, and quantity so scans update the signal system.
- **Ergonomic presentation:** line-side racks present parts at a comfortable height and orientation, reducing motion waste.
- **Loading sequence:** on a milk run, the vehicle is loaded in the reverse order of delivery so that the first drop is accessible first. For inbound pickups, the loading plan places the first-needed items at the unloading end.
- **Supermarket layout:** parts are arranged by flow and frequency, with a defined location per part, FIFO lanes, and visual min-max indicators.

### Performance Metrics

| Metric | Definition | Purpose |
| --- | --- | --- |
| Milk run on-time performance | Share of stops served within the pickup window | Route reliability |
| Vehicle fill rate | Average load as a share of capacity | Transport efficiency |
| Cycle-time adherence | Actual versus planned route time | Detects drift and congestion |
| Kanban cycle time | Time for a card to complete the loop | Loop health |
| Cards in red zone | Count or share of loops in red | Supply risk indicator |
| Line-side minutes of supply | On-hand stock divided by consumption rate | Buffer adequacy |
| Supply-caused line stop minutes | Production time lost to material shortage | Direct service impact |
| Premium freight ratio | Expedite cost relative to total freight | Planning stability |
| Container pool loss rate | Lost or damaged containers per period | Packaging program health |
| Dock dwell time | Time from arrival to release | Dock efficiency |
| Cost per unit inbound | Total inbound logistics cost divided by units | Overall efficiency |

Key formulas:

$$\text{Fill rate}=\frac{\text{Load volume}}{\text{Vehicle capacity}}\times100\%$$



$$\text{On-time performance}=\frac{N_{\text{on-time stops}}}{N_{\text{total stops}}}\times100\%$$



$$\text{Minutes of supply}=\frac{Q_{\text{on hand}}}{D_{\text{per minute}}}$$

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Line-side stockouts despite full loop | Cards lost, signals delayed, or containers not returned | Card audit, e-Kanban, container tracking |
| Cards accumulate at supplier | Supplier capacity shortfall or quality hold | Capacity review, supplier support, temporary flex |
| Milk run chronically late | Over-tight cycle, traffic, long supplier loading | Add buffer, restructure route, enforce pickup readiness |
| Low vehicle fill | Demand drop, over-frequent schedule | Merge routes, reduce frequency, or switch to dynamic stops |
| Overloaded vehicle | Volume growth, unplanned launches | Add vehicle, stagger runs, resize containers |
| Excess stock at line | Too many cards, inflated safety factor, demand decline | Card reduction review, re-size loops |
| Dock congestion | Arrivals bunched, no appointments | Appointment scheduling, staggered runs |
| Wrong revision delivered | Weak engineering change control at supplier | Revision on kanban and label, scan-to-verify at receipt |
| Empty containers unavailable at supplier | Poor return flow, pool too small | Pool sizing review, tracking, dedicated return runs |
| Hub dwell exceeds target | Poor sort scheduling or missing ASN | Sync schedules, enforce ASN, review cut-off times |
| Frequent expedites | Forecast error, unstable schedule | Demand sharing, leveling, targeted safety stock |

### Risk and Resilience

- **Single point of failure:** a fixed route depends on one vehicle and driver. Backup vehicles, cross-trained drivers, and alternative routes provide continuity.
- **Hub concentration:** a consolidation hub that handles many suppliers can become a bottleneck. Contingency plans include bypass routes and temporary direct shipments.
- **Low inventory exposure:** loops sized tightly allow little time to recover from late trucks. Critical or long-lead items may justify a protective buffer.
- **Transport disruption:** weather, road closures, strikes, and border delays require time buffers and pre-agreed recovery transport.
- **Data failures:** e-Kanban interface outages should have a manual fallback with printed cards or phone-based call-offs.
- **Supplier visibility:** map the sub-tier dependencies of each loop to find concentrations that route consolidation could amplify.
- **Time-to-Recover versus Time-to-Survive:** **Time-to-Recover (TTR)** is the time a node needs to return to function. **Time-to-Survive (TTS)** is how long the network can keep serving demand without it. Loops and buffers should be set so that TTS exceeds TTR for critical nodes.

### Governance and Contracts

- **Pickup and delivery windows:** defined time bands and penalties or credits for lateness.
- **Readiness commitments:** suppliers commit to have loads ready and labeled at the pickup time.
- **Flexibility corridors:** the OEM commits to volume within bands, and suppliers commit to meet changes within agreed limits.
- **Packaging ownership:** who owns the container pool, who pays for loss, and who cleans and repairs.
- **Cost allocation:** shared or separate payment for milk runs, hubs, and expedites, with clear rules for exceptions.
- **Data sharing:** schedules, forecasts, and consumption data exchanged at agreed cadences and formats.
- **Continuous improvement:** joint reviews of loop performance and standards for adding or removing cards.

### Implementation Roadmap

1. **Map the value stream:** document material and information flow, current lead times, stock points, and transport legs for the target part families.
2. **Segment parts:** apply ABC-XYZ and variant analysis to decide which parts suit kanban, VMI, sequencing, or buffered supply.
3. **Level demand:** stabilize the production schedule so signals and route volumes are predictable.
4. **Standardize packaging:** set SPQ, container types, and labels.
5. **Cluster suppliers and design routes:** group by geography and volume, then size cycles, vehicles, and time windows.
6. **Size loops:** calculate kanban counts from demand, loop time, container size, and a justified safety factor.
7. **Configure systems:** set up e-Kanban, EDI or portal messages, TMS routing, and container tracking.
8. **Train and document standard work:** drivers, dock staff, material handlers, and suppliers follow written, time-based procedures.
9. **Pilot with buffer:** run one route or part family with extra cards and a time reserve, measuring on-time performance and fill.
10. **Scale and refine:** reduce cards and cycle time step by step, tighten windows, and expand to further parts and suppliers.
11. **Audit and govern:** review KPIs, audit card counts, and revisit route design when volume or product mix changes.

### Applications Beyond Automotive

- **Electronics and appliances:** frequent small deliveries of components to assembly lines, with milk runs from regional suppliers.
- **Heavy equipment:** consolidation hubs feeding large structural parts to assembly plants.
- **Retail and distribution:** store replenishment by scheduled multi-store delivery routes and cross-docking.
- **Healthcare:** par-level and two-bin kanban supply of consumables to wards, with scheduled internal delivery rounds.
- **Aerospace and defense:** kanban for standard hardware and consumables, with more buffering for long-lead or regulated items.
- **Food and pharmaceuticals:** shelf life, cold chain, and traceability constrain consolidation time and loop design.

### Emerging Practices

- **Dynamic and data-driven routing:** routes recalculated from live signals, traffic, and supplier readiness. Benefits depend on data quality and dock coordination [Speculation: results vary widely by implementation].
- **Sensor-based replenishment:** weight sensors, cameras, and RFID generate kanban signals automatically.
- **Autonomous internal logistics:** AGVs and autonomous mobile robots run internal milk runs on fixed or adaptive schedules.
- **Control towers and event streaming:** shared visibility of shipments, scans, and exceptions across tiers.
- **Digital twins and simulation:** models of routes, hubs, and loops to test frequency, buffer, and disruption scenarios before changes.
- **Sustainability-driven design:** higher fill rates and fewer partial trucks reduce emissions per unit, although more frequent runs can offset gains if not consolidated [Inference: net effect depends on network design].
- **Resilience-oriented lean:** retaining kanban and milk run discipline while adding multi-tier visibility, alternate routes, and targeted buffers for critical parts.

**Conclusion**

Kanban, milk runs, and inbound consolidation form a coordinated inbound logistics design. Kanban limits inventory by authorizing replenishment only after consumption. Milk runs make small, frequent pickups affordable by sharing vehicles across suppliers on a fixed cycle. Consolidation hubs, cross-docks, and supplier parks extend that logic to dispersed or distant suppliers. The loop time, route cycle, container size, and consolidation structure interact. Shortening the cycle reduces required cards and inventory but raises transport effort, while consolidation lowers freight cost but can lengthen the loop. Effective designs size each loop deliberately, level the demand, standardize packaging, exchange reliable information, and keep a measured buffer for critical items so low inventory does not become low resilience.

**Next Steps**

- Kanban Loop Design and Card Optimization
- Vehicle Routing Problem Formulations and Solvers
- Cross-Dock Design and Operations
- Returnable Packaging Pool Management
- Supplier Parks and Co-Location Models
- Vendor-Managed Inventory and Consignment Stock
- Dock Scheduling and Yard Management
- Heijunka and Demand Leveling
- EDI, VDA, and Event-Driven Supply Chain Integration
- Multi-Tier Supply Risk Mapping and Resilience Planning