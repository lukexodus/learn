## Intermodal and Multimodal Systems


### Overview

A 40-foot container of consumer goods leaves a factory in southern China bound for a distribution center in Columbus, Ohio. A truck carries it to the port, a container ship carries it across the Pacific to Los Angeles, a train carries it to Chicago, and a truck delivers it to Columbus. The container is never opened between factory and distribution center. Four modes, several terminals, and at least four companies handled one unit of cargo, and for the shipper it was one shipment.

**Intermodal** transport uses two or more modes with the cargo staying in the same load unit, normally a container, so the goods themselves are never handled when the mode changes. **Multimodal** transport is carriage by at least two modes under a single contract, with one party responsible for the whole journey. These systems exist because each mode is cheap where it is strong (long distance, high volume) and expensive where it is weak (short, flexible, door-to-door). Combining modes lets a shipper use each mode where it performs best.

**Key Points**

- Intermodal efficiency comes from the **standardized load unit**, which makes transfers between modes fast and cheap, and from using low-cost modes for the long leg.
- The cost structure is **high fixed cost, low variable cost**: drayage and terminal handling are paid on every shipment, while the linehaul is cheap per kilometre. Intermodal therefore wins on cost only above a break-even distance.
- Reliability is the weak point. Every handoff adds dwell time and the chance of a missed connection, and chain reliability is the product of its parts.
- Intermodal systems depend on equipment management, documents, data exchange, and contracts as much as on vehicles and tracks.

---

### Prerequisites

We need these five ideas first, because every intermodal design question is a trade-off between handoff cost, linehaul cost, and time.

| Prerequisite | Why we need it first | Concise refresher |
| --- | --- | --- |
| **Fixed versus variable cost** | Intermodal pays fixed handling cost on every shipment in return for cheap per-kilometre linehaul. | A fixed cost is incurred per shipment regardless of distance. A variable cost grows with distance. A simple model is $C = F + vd$. |
| **Dwell time and variability** | Terminals add waiting time, and reliability depends on its variability. | Dwell time is the time cargo or equipment waits at a terminal. Lead time has a mean and a standard deviation. |
| **Unit load** | The standardized load unit is what makes intermodal transfers possible. | A unit load groups goods into one handleable item, such as a pallet or container, so equipment can move it without handling the contents. |
| **Network nodes and links** | Intermodal chains are paths through terminals (nodes) and services (links). | A network is a set of nodes connected by links, each link with a cost and a travel time. |
| **Value of time** | The speed penalty of intermodal is weighed against its cost saving. | The cost of holding goods for one day is $\frac{vh}{365}$, where $v$ is cargo value and $h$ the annual carrying-cost rate. |

**Checkpoint (answer before continuing)**

1. Why would a rail shipment of 300 km often cost more than a truck even though rail is cheaper per tonne-kilometre?
2. If three legs have on-time rates of 95%, 90%, and 95%, what is the chance that the whole chain is on time, assuming the legs are independent?

Both questions are answered in later sections.

---

### Definitions and Taxonomy

| Term | Definition | Goods Handled at Mode Change? |
| --- | --- | --- |
| **Unimodal** | One mode from origin to destination | Not applicable |
| **Multimodal** | Two or more modes under one transport contract, with one operator responsible for the whole carriage | Possibly |
| **Intermodal** | Two or more modes with the cargo remaining in the same load unit | No |
| **Combined transport** | A term used in some regions for intermodal movements where the main leg is by rail, inland waterway, or sea and the initial and final legs are by road as short as possible | No |
| **Transload / transshipment** | The goods themselves are moved from one vehicle or unit to another | Yes |
| **Sea-air** | An ocean leg to a hub followed by an air leg | Often, because air uses different load units |
| **Land bridge** | A rail crossing between two seas, so a cargo moves ship, rail, ship | No |
| **Mini-landbridge / micro-landbridge** | Overseas cargo moves by rail across a continent to a coastal port (mini) or to an inland destination (micro) under a single through rate | No |
| **Co-modality** | A policy term for the efficient use of different modes alone and in combination | Not applicable |
| **Synchromodality** | A concept of planning and switching modes flexibly and in near real time under one coordinating party; practical adoption varies [Unverified] | No |

#### Who Does What

| Actor | Role |
| --- | --- |
| **Beneficial cargo owner (BCO)** | The shipper or consignee who owns the goods and pays for transport |
| **Ocean carrier** | Operates the vessels |
| **Rail operator** | Operates the trains and sometimes the terminals |
| **Terminal operator** | Runs the port or inland terminal |
| **Drayage carrier** | Moves containers by truck between terminals and customers |
| **Freight forwarder** | Arranges transport for shippers, often consolidating cargo |
| **NVOCC (non-vessel-operating common carrier)** | Issues its own bills of lading to shippers without operating vessels |
| **Multimodal transport operator (MTO)** | Contracts to carry goods door to door using two or more modes and takes responsibility for the whole carriage |
| **Intermodal marketing company (IMC)** | Buys rail capacity wholesale and sells it to shippers (common in North America) |
| **Customs broker** | Handles customs clearance |

#### Contract Terms for Containerized Freight

| Term | Meaning |
| --- | --- |
| **CY/CY** | Container yard to container yard. The carrier is responsible between terminals only. |
| **CY/Door, Door/CY, Door/Door** | The carrier arranges inland haulage at one or both ends (carrier haulage) |
| **Merchant haulage** | The shipper arranges the inland leg itself |
| **CFS (container freight station)** | Facility where less-than-container-load (LCL) cargo is consolidated into or deconsolidated from containers |
| **FCL / LCL** | Full container load (one shipper) and less than container load (several shippers share a container) |

#### Liability and Legal Frameworks

- **Network liability:** the liability regime of the leg where the loss occurred applies, with a default regime when the leg is unknown.
- **Uniform liability:** one regime applies regardless of where the loss occurred.
- **Through bill of lading:** the issuing carrier subcontracts later legs, and its responsibility may be limited to its own leg.
- **Multimodal transport document:** the operator takes responsibility from receipt to delivery. Contractual rules for multimodal transport documents are widely used. A UN convention on international multimodal transport and the Rotterdam Rules were adopted but, to my knowledge, are not in force [Unverified current status; verify].
- **General average (sea):** under the York-Antwerp Rules, a voluntary sacrifice made to save the voyage is shared by all cargo interests, which is one reason cargo insurance matters.
- **Carrier liability limits** are typically per kilogram or per package and are often far below the value of the goods, so separate cargo insurance is common.

---

### Load Units and Equipment

| Unit | Description | Notes |
| --- | --- | --- |
| **ISO container, 20 ft** | One TEU. Internal volume about 33 m³. | Common for dense cargo |
| **ISO container, 40 ft and 40 ft high-cube** | Two TEU. Internal volume about 67 m³ and 76 m³. | Common for light, bulky cargo |
| **Reefer** | Temperature-controlled container | Needs power at terminals, on ships, and on rail |
| **Open-top, flat rack, platform** | For oversize or heavy cargo | Often need special handling |
| **Tank container** | Bulk liquids and gases | Chemical and food-grade variants |
| **Domestic containers (53 ft)** | Used in North American domestic intermodal | Not standard ISO sizes |
| **Swap body** | Demountable body widely used in European combined transport | Can be lifted between truck and train without a chassis |
| **Semi-trailer on flatcar / container on flatcar** | North American trailer-on-train and container-on-train services | Container-on-flatcar allows double-stacking |
| **Rolling highway** | Whole trucks driven onto trains | Used on some European corridors |
| **Roll-on/roll-off (Ro-Ro)** | Vessels carrying wheeled cargo | Used for trailers and vehicles |
| **Unit load device (ULD)** | Air cargo pallet or container | Not interchangeable with ISO containers |

The **TEU** is the standard counting unit, and a 40-foot container counts as 2 TEU. A terminal moving 30 twenty-foot and 45 forty-foot boxes handled $30 + 2 \times 45 = 120$ TEU.

**Weight and safety.** A container's maximum gross mass is commonly rated at about 30 tonnes, but actual limits depend on road axle-load rules, rail wagon limits, and terminal equipment, so a container that is acceptable on a ship may be overweight for a road leg. Containers carry a safety approval plate, and under maritime safety rules the shipper must provide a **verified gross mass (VGM)** before a container is loaded on a ship.

**Container identification (ISO 6346).** A container number has an owner code of three letters, an equipment category letter (commonly U for freight containers), a six-digit serial number, and a check digit. The check digit helps catch transcription errors. Letters are given values starting at A = 10, skipping multiples of 11, each character's value is multiplied by $2^{i}$ for its position $i$ from 0 to 9, the sum is taken modulo 11, then modulo 10.

```python
import string

def letter_values():
    """A=10, B=12, C=13 ... : values that are multiples of 11 are skipped."""
    values, n = {}, 10
    for ch in string.ascii_uppercase:
        if n % 11 == 0:
            n += 1
        values[ch] = n
        n += 1
    return values

LV = letter_values()

def check_digit(first10):
    total = sum((LV[c] if c.isalpha() else int(c)) * 2**i for i, c in enumerate(first10))
    return (total % 11) % 10

def is_valid(container_no):
    code = container_no.replace(" ", "").upper()
    return len(code) == 11 and code[:4].isalpha() and code[4:].isdigit() \
        and check_digit(code[:10]) == int(code[10])

for number in ("CSQU3054383", "CSQU3054384"):
    print(number, is_valid(number))
```

**Output**



```
CSQU3054383 True
CSQU3054384 False
```

A valid check digit shows that a number is well formed and does not prove that the container exists or that the number belongs to the cargo.

---

### Terminals and Nodes

#### Terminal Types

| Terminal | Function |
| --- | --- |
| **Seaport container terminal** | Ship-to-shore interface, yard storage, truck and rail gates |
| **Inland rail terminal (ramp)** | Rail-to-truck transfer inland |
| **Dry port / inland port** | Inland terminal linked to a seaport by rail or barge, often with customs services, that extends the port's capacity inland |
| **Inland waterway terminal** | Barge-to-truck or barge-to-rail transfer |
| **Airport cargo terminal** | Handles ULDs and air freight |
| **Transload facility / freight village / logistics park** | Where goods are transferred between modes or consolidated, sometimes with value-added services |

An **extended gate** arrangement lets an inland terminal act as a seaport's gate, so containers can be released and cleared there rather than at the congested port.

#### Equipment

- **Ship-to-shore (quay) cranes** load and unload vessels.
- **Rubber-tyred and rail-mounted gantry cranes** stack containers in the yard.
- **Reach stackers, straddle carriers, and top loaders** move and stack containers.
- **Terminal tractors and automated guided vehicles** move containers within the terminal.
- A **terminal operating system (TOS)** plans yard, berth, and gate operations.

#### Terminal Performance and Congestion

Terminal metrics include throughput (TEU per year), crane moves per hour, berth productivity, dwell time, truck turn time, and yard occupancy. Congestion rises sharply as utilization approaches capacity. A single-server queue (M/M/1, a simplification, since real gates have several lanes) with service rate $\mu$ and utilization $\rho$ has mean waiting time in queue:

$$W_q = \frac{\rho}{\mu(1-\rho)}$$

**Example:** a gate that can process $\mu = 60$ trucks per hour gives mean waits of 4 minutes at $\rho = 0.80$, 9 minutes at $\rho = 0.90$, and 19 minutes at $\rho = 0.95$. A modest rise in utilization more than doubles the wait. Terminals use **appointment systems** (truck or vehicle booking systems) to smooth arrivals.

---

### Intermodal Chain Architecture

```mermaid
flowchart LR
    A["Shipper dock: stuff and seal container"] --> B["First-mile drayage"]
    B --> C["Origin terminal: gate-in, yard, lift"]
    C --> D["Linehaul by rail, ship, or barge"]
    D --> E["Transshipment hub (optional)"]
    E --> F["Destination terminal: lift, yard, pickup"]
    D --> F
    F --> G["Last-mile drayage"]
    G --> H["Consignee dock: unstuff"]
    H --> I["Empty container return or repositioning"]
    I -.-> A
```

The chain has several features:

- **Handoffs:** each terminal transfer involves gate processing, lifting, waiting for the next service, and documentation.
- **Cut-offs:** a container must arrive at a terminal before a deadline (the cut-off) to make a specific vessel or train. Missing it can delay the shipment by a full service cycle.
- **Empty equipment loop:** after unloading, the container (or chassis, or trailer) must return to where it is needed next, so equipment moves as well as cargo.
- **Free time:** terminals and carriers allow limited time for pickup and return before charging, which couples operations to commercial terms.

---

### Intermodal Economics

#### Fixed and Variable Costs

Intermodal cost per container is:

$$C_{IM} = \underbrace{c_{dray,o} + c_{lift,o} + c_{lift,d} + c_{dray,d} + c_{equip}}_{F_{IM}} + v_{IM}\,d$$

and a truck-only alternative is $C_T = F_T + v_T\,d$. The break-even distance, where the two are equal, is:

$$d^{*} = \frac{F_{IM} - F_T}{v_T - v_{IM}}$$

**Example (illustrative values per container)**

| Component | Truck Only | Intermodal |
| --- | --- | --- |
| Fixed cost | $150 | $760 (drayage $250 + $250, terminal lifts $100 + $100, equipment and admin $60) |
| Variable cost per km | $1.45 | $0.60 (rail linehaul) |

- $d^{*} = \frac{760 - 150}{1.45 - 0.60} \approx 718$ km.
- At 500 km: truck $875, intermodal $1,060, so truck wins.
- At 1,000 km: truck $1,600, intermodal $1,360, a saving of $240 (15.0%).
- At 1,500 km: truck $2,325, intermodal $1,660, a saving of $665 (28.6%).

The fixed handoff costs dominate at short distances (71.7% of intermodal cost at 500 km) and shrink as a share at longer ones (45.8% at 1,500 km).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="100%" role="img" aria-labelledby="svgt svgd">
<title id="svgt">Cost Composition at 1,500 km (svg_diagram)</title>
<desc id="svgd">Two stacked horizontal bars compare truck-only cost per container (2,325) with intermodal cost (1,660), showing drayage, terminal lifts, equipment and admin, and rail linehaul.</desc>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Cost Composition at 1,500 km (svg_diagram)</text>
<text x="122" y="100" text-anchor="end" font-size="12" font-weight="bold" fill="currentColor">Truck only</text>
<rect x="130" y="70" width="36" height="50" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<rect x="166" y="70" width="522" height="50" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="1.5" />
<text x="148" y="64" text-anchor="middle" font-size="10" fill="currentColor">Fixed 150</text>
<text x="427" y="100" text-anchor="middle" font-size="12" fill="currentColor">Linehaul 2,175</text>
<text x="696" y="100" font-size="12" font-weight="bold" fill="currentColor">2,325</text>
<text x="122" y="180" text-anchor="end" font-size="12" font-weight="bold" fill="currentColor">Intermodal</text>
<rect x="130" y="150" width="120" height="50" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<rect x="250" y="150" width="48" height="50" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="1.5" />
<rect x="298" y="150" width="14.4" height="50" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<rect x="312.4" y="150" width="216" height="50" fill="currentColor" fill-opacity="0.4" stroke="currentColor" stroke-width="1.5" />
<text x="190" y="180" text-anchor="middle" font-size="12" fill="currentColor">Drayage 500</text>
<text x="420" y="180" text-anchor="middle" font-size="12" fill="currentColor">Rail linehaul 900</text>
<line x1="274" y1="200" x2="274" y2="212" stroke="currentColor" stroke-width="1" />
<text x="274" y="226" text-anchor="end" font-size="11" fill="currentColor">Terminal lifts 200</text>
<line x1="305" y1="200" x2="305" y2="212" stroke="currentColor" stroke-width="1" />
<text x="305" y="226" text-anchor="start" font-size="11" fill="currentColor">Equipment and admin 60</text>
<text x="536" y="180" font-size="12" font-weight="bold" fill="currentColor">1,660</text>
<text x="130" y="272" font-size="12" fill="currentColor">Saving: 665 per container (28.6%) at 1,500 km. Illustrative values in USD per container.</text>
</svg>

#### Time and Reliability

Intermodal usually takes longer than a direct truck because of terminal dwell and fixed schedules. In the example, a truck takes about 40 hours door to door and the intermodal chain about 78 hours (3 hours drayage, 72 hours terminal and rail, 3 hours drayage). For cargo worth $80,000 with a 20\% annual carrying rate, a day's holding cost is $\frac{80{,}000 \times 0.20}{365} \approx \$43.84$, so about two extra days costs roughly $87.67. The net saving is $665 - 87.67 \approx \$577$ per container, before any reliability effects.

#### Generalized Cost and Route Choice

Mode and route choices are compared on a **generalized cost** that adds time to money: $GC = \text{cost} + \text{VOT} \times \text{hours}$, where the value of time $\text{VOT} = \frac{vh}{8760}$ dollars per container-hour. A shortest-path search over a network of services finds the lowest generalized cost route.

```python
import heapq

# Arcs: (from, to, mode, cost_usd_per_container, hours)
arcs = [
    ("Factory", "DC",         "truck",      2325, 40),   # truck door to door
    ("Factory", "OriginRamp", "drayage",     250,  3),
    ("OriginRamp", "DestRamp","rail",       1100, 72),   # lifts + linehaul + terminal dwell
    ("DestRamp", "DC",        "drayage",     250,  3),
    ("Factory", "Port1",      "drayage",     200,  4),
    ("Port1", "Port2",        "ocean",      1500, 120),
    ("Port2", "DC",           "truck",       600, 12),
]

def cheapest_path(cargo_value, h=0.20):
    vot = cargo_value * h / 8760          # value of time, $ per container-hour
    graph = {}
    for a, b, mode, cost, hrs in arcs:
        graph.setdefault(a, []).append((b, mode, cost + vot * hrs, cost, hrs))
    pq = [(0.0, "Factory", [], 0.0, 0.0)]
    seen = set()
    while pq:
        gc, node, path, cost, hrs = heapq.heappop(pq)
        if node in seen:
            continue
        seen.add(node)
        if node == "DC":
            return vot, gc, path, cost, hrs
        for nxt, mode, arc_gc, c, t in graph.get(node, []):
            heapq.heappush(pq, (gc + arc_gc, nxt, path + [mode], cost + c, hrs + t))

for value in (80_000, 500_000, 835_000, 1_200_000):
    vot, gc, path, cost, hrs = cheapest_path(value)
    print(f"cargo ${value:>9,}: VOT ${vot:5.2f}/h  best {'+'.join(path):<22} "
          f"cost {cost:,.0f}  hours {hrs:.0f}  generalized {gc:,.0f}")
```

**Output**



```
cargo $   80,000: VOT $ 1.83/h  best drayage+rail+drayage   cost 1,600  hours 78  generalized 1,742
cargo $  500,000: VOT $11.42/h  best drayage+rail+drayage   cost 1,600  hours 78  generalized 2,490
cargo $  835,000: VOT $19.06/h  best drayage+rail+drayage   cost 1,600  hours 78  generalized 3,087
cargo $1,200,000: VOT $27.40/h  best truck                  cost 2,325  hours 40  generalized 3,421
```

The preference flips at about $19.08 per hour, which corresponds to cargo worth roughly $836,000 per container at a 20% carrying rate: $\text{VOT}^{*} = \frac{2325 - 1600}{78 - 40} \approx 19.08$. The model leaves out reliability, damage risk, emissions, and capacity limits, which also affect the choice.

---

### Network Design

#### Direct Versus Hub Structures

Linking $N$ origins to $M$ destinations directly needs $N \times M$ services, while routing through one hub needs $N + M$. Ten ports served directly require 100 port-to-port links and via one hub 20. Hubs concentrate volume, which supports larger vessels or more frequent trains, at the price of an extra handling (transshipment) and a longer path for some flows.

| Pattern | Description | Trade-offs |
| --- | --- | --- |
| **Point-to-point (shuttle)** | Dedicated service between two terminals | High volume needed; simple operations |
| **Hub-and-spoke** | Feeder services bring cargo to a hub for onward trunk services | Higher load factors, extra handling and transit time |
| **Line / corridor** | One service serving several terminals in sequence | Wider coverage, longer total transit and more dwell |
| **Network of corridors** | Several linked corridors with interchange points | Flexible routing, complex coordination |

#### Service Frequency

If cargo arrives uniformly and services depart every $H$ time units, average waiting time for a departure is $H/2$. Weekly departures give a 3.5-day average wait, twice-weekly 1.75 days, and daily 0.5 days. Higher frequency cuts waiting time but spreads the same volume over more departures, lowering the load factor and raising cost per container.

#### Service Network Design

Planners decide which services to operate and how to route containers over them. A simplified formulation uses $y_a \in \{0,1\}$ for opening service arc $a$ with fixed cost $f_a$, and $x_a^k$ for the flow of commodity $k$ on arc $a$ with unit cost $c_a$:

$$\min \sum_{a} f_a\,y_a + \sum_{k}\sum_{a} c_a\,x_a^{k}$$

subject to flow conservation for each commodity at each node, capacity limits $\sum_k x_a^k \le u_a\,y_a$, and time-window or transit-time requirements. Real models add equipment balance, schedule timing, and transshipment capacity, and are solved with heuristics or specialized solvers.

---

### Equipment and Commercial Terms

#### Fleet Sizing With Little's Law

Little's Law states that the average number of items in a system equals the arrival rate times the average time each spends in it: $N = \lambda T$. For container fleets, $N$ is the number of containers needed in circulation.

**Example:** a lane moves 500 loaded containers a week and a container's full cycle (loading, transit, unloading, empty return, waiting) takes 28 days, or 4 weeks. The fleet in circulation is $500 \times 4 = 2{,}000$ containers, before any buffer for variability.

#### Trade Imbalance and Empty Repositioning

When flow in one direction exceeds the other, containers accumulate at the importing end and must be moved empty to where cargo originates.

**Example:** 1,000 loaded containers move from A to B and 500 loaded containers move from B to A, so 500 empties must move B to A. The B-to-A legs carry 1,000 containers in total, 50% of them empty. At $300 per empty move, repositioning costs $150,000 per period, which averages $100 per loaded container across all 1,500 loaded moves (carriers allocate the cost in different ways in practice).

#### Demurrage, Detention, and Per Diem

| Charge | Applies To |
| --- | --- |
| **Demurrage** | A container remaining inside a terminal beyond the free time |
| **Detention** | A container held outside the terminal (by the customer) beyond the free time |
| **Per diem** | A daily charge for the use of equipment, such as a chassis or rail car, owned by another party |

**Example:** with 5 days of free time beyond arrival, $100 per day for the first 5 chargeable days and $200 per day afterwards, a container left 12 days is charged for 7 days: $5 \times 100 + 2 \times 200 = \$900$. Free time and rates are set by tariffs and contracts and vary widely.

#### Rate Components

A multimodal rate is often built from a base freight plus surcharges, such as bunker or fuel adjustments, terminal handling charges, chassis fees, peak-season and congestion charges, and drayage accessorials such as waiting time and extra stops. Comparing quotes requires putting them on the same basis (what is included and excluded).

---

### Information, Documents, and Visibility

#### Transport Documents

| Document | Use |
| --- | --- |
| **Bill of lading (B/L)** | Receipt, contract of carriage, and (when negotiable) document of title for sea carriage |
| **Multimodal bill of lading / combined transport document** | Covers door-to-door carriage under one operator |
| **Sea waybill** | Non-negotiable alternative to a B/L |
| **Consignment notes (road, rail)** | Contract and receipt for road or rail legs |
| **Air waybill** | Non-negotiable contract for air carriage |
| **Delivery order / release** | Authorizes the terminal to release a container to a named party |
| **Verified gross mass declaration** | Required for containers loaded on ships |
| **Customs documents** | Declarations, transit documents, and in-bond movement papers |

Electronic bills of lading and electronic transferable records are gaining legal recognition in several jurisdictions, such as through a UNCITRAL model law and national legislation, though acceptance varies by country and by counterparty [Unverified; verify locally].

#### Data Exchange

| Message Family | Examples |
| --- | --- |
| **UN/EDIFACT** | IFTMIN (transport instruction), IFTSTA (transport status), COPARN (container announcement), CODECO (gate-in and gate-out report), COARRI (container discharge and loading report), BAPLIE (vessel stowage plan) |
| **ANSI X12 (North America)** | 204 (motor carrier load tender), 214 (shipment status), 210 (freight invoice), 322 (terminal operations and intermodal ramp activity) |
| **APIs and portals** | Carrier and terminal APIs, port community systems, customs single windows |

#### Container Lifecycle Events

```mermaid
flowchart TD
    A["Booking confirmed"] --> B["Empty release from depot"]
    B --> C["Stuffing and sealing at shipper"]
    C --> D["Gate-in at origin terminal (gate report)"]
    D --> E["Loaded on vessel or train (load report)"]
    E --> F["In transit (status updates)"]
    F --> G["Discharged at destination terminal (discharge report)"]
    G --> H["Gate-out to consignee (gate report)"]
    H --> I["Delivered and unstuffed"]
    I --> J["Empty return to depot"]
    J --> B
```

Visibility sources include terminal and carrier event messages, vessel position data, rail and truck telematics, and container tracking devices. Each source has gaps and delays, so planners compare sources and treat estimated times of arrival as forecasts, not promises.

Systems that support intermodal operations typically include a transportation management system for planning and tendering, a terminal operating system and appointment system at nodes, port community systems and customs single windows for clearance, and visibility platforms. Features differ by vendor and region.

---

### Reliability and Risk

#### Chain Reliability

If legs are independent, on-time reliability multiplies:

$$R = \prod_i R_i$$

Legs at 95%, 90%, and 95% give $0.95 \times 0.90 \times 0.95 \approx 81.2\%$ for the chain. Dependence between legs (a port strike delaying both a vessel and a train connection) can change this, so the product is an approximation.

#### Connection Reliability

Whether a container makes its onward service depends on the buffer between expected arrival and the cut-off. If arrival time is approximately normal with standard deviation $\sigma$ and the mean arrival is $b$ before the cut-off:

$$P(\text{connection made}) = \Phi\!\left(\frac{b}{\sigma}\right)$$

With $\sigma = 6$ hours, a 10-hour buffer gives $\Phi(1.667) \approx 95.2\%$ and a 6-hour buffer gives $\Phi(1.0) \approx 84.1\%$. Longer buffers improve connection reliability but lengthen transit time.

#### Main Risks

- Terminal and port congestion, labor disruption, and equipment shortages (containers, chassis, rail cars)
- Rail service disruptions, track capacity limits, and weather
- Missed cut-offs and cancelled or skipped sailings
- Customs holds and documentation errors
- Cargo damage, theft, and tampering, especially during dwell
- Misdeclared or overweight containers, which can be refused by road or rail
- Liability gaps between legs when contracts are separate

Mitigations include buffers at connections, backup routes and modes, multiple carriers, pre-clearance and electronic documentation, equipment pools, and cargo insurance.

---

### Sustainability and Policy

Shifting long-haul freight from road to rail, barge, or ship is a common emissions strategy. A simple estimate is $E = m \times d \times EF$, with $EF$ in kg CO₂e per tonne-km.

**Example (placeholder factors for illustration only, not benchmarks):** a 20-tonne load over 1,500 km by truck with $EF = 0.08$ emits 2,400 kg CO₂e. By intermodal rail, 1,400 km at $EF = 0.025$ gives 700 kg and 100 km of truck drayage at 0.08 gives 160 kg, for 860 kg in total, about 64% less. Real calculations should use recognized methods, such as the GLEC Framework or ISO 14083, with factors that reflect the actual carriers, fuels, and load factors. Policy support for intermodal and combined transport (for example subsidies, infrastructure funding, and regulatory directives in the European Union) varies and changes over time [Unverified current status].

---

### Regional Patterns

These are general descriptions, and details vary by corridor and operator.

| Region | Characteristics |
| --- | --- |
| **North America** | Long-haul rail intermodal with double-stack container trains, 53-foot domestic containers and trailers, chassis pools, and port-rail connections |
| **Europe** | Combined transport with swap bodies and semi-trailers, short-sea shipping, inland waterways such as the Rhine, and cross-border rail with differing electrification, signalling, and loading gauges |
| **Asia** | Port-centric networks, river and coastal feeders, and rail services between China and Europe where track gauge differs at some borders, requiring container transfer or bogie exchange |
| **Other regions** | Corridor-based networks, with dry ports used to link inland markets to seaports where rail or road capacity is limited |

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| **Door-to-door transit time (mean and 95th percentile)** | Total time from pickup to delivery |
| **Schedule reliability** | Share of vessel, train, or truck arrivals within an agreed window |
| **Terminal dwell time** | Time at origin and destination terminals |
| **Truck turn time** | Time a truck spends at the terminal gate and yard |
| **Cost per TEU-km and cost per container** | Total chain cost normalized by volume or distance |
| **Equipment cycle time and utilization** | Time per container round trip and share of time in productive use |
| **Empty container share** | Share of container moves that are empty |
| **Demurrage and detention cost per container** | Charges incurred on equipment and terminal time |
| **Modal share** | Share of volume carried by each mode |
| **Missed-connection rate** | Share of containers that miss their planned service |
| **Claims ratio** | Loss and damage claims relative to shipments |
| **Emissions intensity** | kg CO₂e per tonne-km or per container |

---

### Implementation Steps

1. Identify lanes by volume, distance, and time sensitivity, focusing on those above the break-even distance.
2. Map terminals, services, frequencies, cut-offs, and transfer times along candidate routes.
3. Build a cost and time model for each option, including drayage, terminal charges, equipment fees, and buffers.
4. Run a pilot on a limited lane, measuring reliability, dwell, and total cost.
5. Structure contracts: who is responsible for each leg, free time, equipment provision, service commitments, and liability.
6. Integrate data: booking, tracking events, documents, and invoicing across carriers and terminals.
7. Set up monitoring, backup routes, and rules for switching to another mode when a leg fails.
8. Review performance and renegotiate periodically.

---

### Common Pitfalls

- **Comparing only linehaul rates** and overlooking drayage, terminal, and equipment charges that dominate short distances.
- **Ignoring dwell and cut-offs,** which leaves too little buffer at connections.
- **Underestimating chain risk,** because reliability multiplies across legs.
- **Equipment imbalances unplanned,** leading to container, chassis, or trailer shortages.
- **Overweight or improperly secured containers,** which can be refused on road or rail legs.
- **Contract gaps between legs,** which leave liability unclear when damage or delay occurs.
- **Unreliable ETAs treated as commitments,** without checking multiple visibility sources.
- **Missing free-time controls,** which turn delays into demurrage and detention charges.

---

### Conclusion

Intermodal and multimodal systems combine the strengths of several modes through standardized load units, terminals, and coordinated contracts and data. The economic logic is a trade-off between fixed handoff costs and cheap linehaul, so intermodal wins beyond a break-even distance and loses on short hauls or highly time-sensitive cargo. The design questions are about the whole system: where terminals and hubs sit, how often services run, how equipment circulates, how reliability is protected at connections, and who is responsible when something fails. Quantitative tools such as break-even analysis, generalized cost, queueing, Little's Law, and service network design turn these questions into decisions that can be tested.

**Checkpoint Answers**

1. For a 300 km move, the fixed costs of drayage, terminal lifts, and equipment are spread over a short distance, and the cheap rail linehaul saves too little per kilometre to offset them, so the break-even distance is not reached.
2. $0.95 \times 0.90 \times 0.95 \approx 0.812$, so about 81.2%.

**Related Topics**

- Port and terminal operations and capacity planning
- Drayage operations and chassis management
- Rail network planning and freight corridors
- Inland waterway and short-sea shipping
- Container fleet management and empty repositioning
- Freight forwarding, NVOCC, and multimodal operator contracts
- Customs transit procedures and in-bond movements
- Electronic transport documents and port community systems
- Transport emissions accounting (GLEC Framework, ISO 14083)
- Service network design and optimization