## Physical Internet and Open Logistics Networks


### Overview and Scope

A **tiered supply chain structure** organizes a network around a *focal firm* (the OEM or brand owner). Upstream are **Tier 1 suppliers** (direct contractual suppliers), **Tier 2 suppliers** (suppliers to Tier 1), and **Tier 3+** (sub-suppliers down to raw materials). Downstream are distributors, retailers, and end customers. **Supply chain architecture** is the structural design of nodes, flows (material, information, financial), systems, data standards, and governance across those tiers.

In a conventional tiered network, each firm or small group of firms builds its own logistics: dedicated carriers, private warehouses, proprietary tracking, and bilateral contracts. The **Physical Internet (PI)** is a concept for replacing these silos with an **open, interconnected, standards-based logistics system**. Goods are encapsulated in standardized modular containers, handled through open nodes by many operators, and routed by shared protocols, much as data packets are routed across the digital Internet.

An **open logistics network** is the practical, incremental form of this idea. It is a network of transport, storage, and handling resources that multiple shippers and operators can access under transparent rules, with interoperable physical, digital, and operational interfaces. The PI is the end-state vision, and open logistics networks are the stepping stones (pooling, shared warehousing, horizontal collaboration, freight platforms, interoperable data exchange).

The idea was popularized by the term "physical internet" in a 2006 logistics survey in *The Economist* and developed into a research program by Benoit Montreuil and collaborators from about 2009 onward. It is promoted in Europe by the ALICE (Alliance for Logistics Innovation through Collaboration in Europe) technology platform and in an annual international research conference series. Research and pilot activity continues, and **no universal, globally adopted PI standard exists today**.

**Key Points**

- The PI changes the *unit of logistics* from firm-specific loads to standardized, encapsulated, uniquely identified modular containers that any certified operator can handle.
- It changes the *topology* of logistics from closed hub-and-spoke networks per firm to a shared, multi-operator web with many route options.
- For tiered supply chains, it weakens the link between a firm's tier position and its logistics assets. Tier 1 and Tier 2 flows can share the same open network, which improves consolidation, resilience, and potentially multi-tier visibility.
- Benefits depend on critical mass, standards, trust, and fair cost allocation, and physical handling costs make the analogy with data packets imperfect.
- Claims about savings, emissions reductions, and adoption timelines vary widely by study and context. Treat published figures as scenario-specific, and verify current standards, regulations, and roadmaps.

### The Problem the Physical Internet Addresses

Montreuil's founding argument was that global logistics is *unsustainable* economically, environmentally, and socially, and that the symptoms share a root cause: fragmented, poorly interconnected logistics systems. Typical symptoms are:

| Symptom | Mechanism | PI Response |
| --- | --- | --- |
| Low vehicle fill and empty running | Each shipper's volume is too small or imbalanced to fill a dedicated vehicle, and return legs lack cargo | Pool loads across shippers and match backhauls through an open network |
| Duplicated lanes and facilities | Parallel private networks serve the same corridors | Shared hubs and lanes with open access |
| Excess packaging and air shipped | Non-modular packaging does not tile into vehicles | Modular, composable containers sized to a common dimensional system |
| Long dwell and slow flow | Handling and storage are optimized locally, not network-wide | Network-level routing with standardized fast transfer at hubs |
| Fragile single-route dependence | A firm's network has few alternatives when a node or lane fails | Many interoperable alternative routes and operators |
| Poor visibility across tiers | Each tier uses different identifiers and systems | Shared identification and event standards |
| Labor and congestion strain | Long-haul, point-to-point driving and urban delivery inefficiency | Relay-style, hub-to-hub transport and multi-segment handoffs |

Published statistics in many regions show substantial empty running and load factors well below capacity, but the figures differ by country, mode, commodity, and year. Verify current statistics for the region being studied.

### Core Components

The PI is usually described through four building blocks, summarized with the "π" prefix.

| Component | Description | Examples |
| --- | --- | --- |
| **π-containers** | Standardized, modular, smart containers that encapsulate goods and are designed to be handled by any compliant node or mover | Transport (T), handling (H), and packaging (P) containers, nested so smaller units compose into larger ones |
| **π-nodes** | Open facilities that receive, sort, store, compose, decompose, and transfer π-containers | Transit hubs, cross-docks, gateways between modes or regions, open warehouses, port and rail terminals |
| **π-movers** | Vehicles and equipment that carry or handle π-containers | Trucks, trains, barges, vessels, conveyors, automated guided vehicles, lifts |
| **π-protocols** | Standard rules for identification, handling, routing, access, pricing, contracting, certification, and liability | Interface specifications, message standards, service-level and access terms |

**Container hierarchy (nesting).**

- **Packaging (P) containers** hold products and are designed to fit modular dimensions.
- **Handling (H) containers** group P-containers into units that are easy to move and sort.
- **Transport (T) containers** are sized for vehicle and intermodal interfaces. They can be composed from H-containers and decomposed at nodes.

A modular dimensional system (common base module with multiples that tile cleanly) allows composition without wasted space. The EU-funded MODULUSHCA project explored such modular box families compatible with existing load carriers and ISO containers. Verify dimension sets and compatibility details against project deliverables and current ISO unit-load standards.

**Smart containers.** A π-container is envisioned as carrying an identity and, optionally, sensors and communication, so that it can report location, condition (temperature, shock, tamper), and routing needs. Whether intelligence resides in the container, the platform, or both is an architectural choice.

**Contents opacity.** A key design property is that carriers and hubs handle the *container*, not its contents. This supports confidentiality, because competing shippers can share infrastructure without exposing product details, although customs, safety, and security rules still require appropriate data access for authorized parties.

(svg_diagram) The following diagram contrasts siloed logistics with an open logistics web serving the same suppliers and destinations.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="100%" role="img" aria-label="Siloed logistics compared with an open logistics web using shared hubs">
<title>Siloed Logistics versus Open Logistics Web (svg_diagram)</title>
<rect x="0" y="0" width="900" height="430" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="17" font-weight="bold" fill="#111827">Siloed Logistics versus Open Logistics Web (svg_diagram)</text>
<rect x="20" y="50" width="410" height="300" rx="8" fill="#f8fafc" stroke="#94a3b8" stroke-width="1.5" />
<text x="225" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Siloed Networks</text>
<text x="70" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">Suppliers</text>
<text x="380" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">Destinations</text>
<line x1="86" y1="130" x2="364" y2="300" stroke="#2563eb" stroke-width="3" />
<line x1="86" y1="215" x2="364" y2="130" stroke="#ea580c" stroke-width="3" />
<line x1="86" y1="300" x2="364" y2="215" stroke="#16a34a" stroke-width="3" />
<circle cx="70" cy="130" r="16" fill="#2563eb" />
<circle cx="70" cy="215" r="16" fill="#ea580c" />
<circle cx="70" cy="300" r="16" fill="#16a34a" />
<circle cx="380" cy="130" r="16" fill="#ea580c" />
<circle cx="380" cy="215" r="16" fill="#16a34a" />
<circle cx="380" cy="300" r="16" fill="#2563eb" />
<text x="225" y="334" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">Dedicated trucks, duplicated lanes, low fill (illustrative)</text>
<rect x="470" y="50" width="410" height="300" rx="8" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="675" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Open Logistics Web</text>
<text x="510" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">Suppliers</text>
<text x="840" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">Destinations</text>
<line x1="526" y1="130" x2="657" y2="165" stroke="#64748b" stroke-width="2" />
<line x1="526" y1="215" x2="657" y2="175" stroke="#64748b" stroke-width="2" />
<line x1="526" y1="215" x2="657" y2="255" stroke="#64748b" stroke-width="2" stroke-dasharray="5 4" />
<line x1="526" y1="300" x2="657" y2="265" stroke="#64748b" stroke-width="2" />
<line x1="693" y1="165" x2="824" y2="130" stroke="#1d4ed8" stroke-width="5" />
<line x1="693" y1="175" x2="824" y2="215" stroke="#1d4ed8" stroke-width="5" />
<line x1="693" y1="255" x2="824" y2="215" stroke="#1d4ed8" stroke-width="5" stroke-dasharray="8 4" />
<line x1="693" y1="265" x2="824" y2="300" stroke="#1d4ed8" stroke-width="5" />
<circle cx="510" cy="130" r="16" fill="#2563eb" />
<circle cx="510" cy="215" r="16" fill="#ea580c" />
<circle cx="510" cy="300" r="16" fill="#16a34a" />
<rect x="657" y="152" width="36" height="36" rx="4" fill="#1e3a8a" />
<text x="675" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">H1</text>
<rect x="657" y="242" width="36" height="36" rx="4" fill="#1e3a8a" />
<text x="675" y="265" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">H2</text>
<circle cx="840" cy="130" r="16" fill="#ea580c" />
<circle cx="840" cy="215" r="16" fill="#16a34a" />
<circle cx="840" cy="300" r="16" fill="#2563eb" />
<text x="675" y="334" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1e3a8a">Shared hubs consolidate loads; dashed links are alternate routes</text>

<text x="450" y="382" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#1f2937`">Same suppliers and destinations; interconnection replaces parallel private lanes with shared, standardized flows</text>

<text x="450" y="408" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#6b7280`">Schematic only; hubs and routes in real networks are far more numerous and constrained</text>

</svg>

### Digital Internet versus Physical Internet

The analogy is a design inspiration, not an identity. Differences drive the architecture.

| Aspect | Digital Internet | Physical Internet |
| --- | --- | --- |
| Unit | Packet, which can be copied, fragmented, and reassembled | Container, which cannot be copied, has fixed size, and carries physical goods |
| Switching cost | Near zero | Each handling costs time and money and carries damage and loss risk |
| Latency | Milliseconds | Hours to weeks |
| Loss handling | Retransmit | A lost or damaged shipment needs a replacement shipment |
| Capacity | Highly elastic | Bounded by vehicles, lanes, and node throughput |
| Routing | Per-packet, fully distributed | Per-container or per-load, usually planned and re-planned, with dwell and time windows |
| Asset ownership | Infrastructure operators with common protocols | Assets owned by many firms with insurance, liability, and regulatory constraints |
| Security | Encryption and authentication | Theft, tampering, customs, dangerous goods, plus cybersecurity |
| Externalities | Congestion | Congestion, emissions, noise, safety |

Consequence: a PI design must minimize *unnecessary handlings* (each one has a cost), and routing must trade off consolidation gains against transfer costs and delay.

### Open Logistics Interconnection Reference Model

Researchers proposed a layered **Open Logistics Interconnection (OLI)** model by analogy to the seven-layer OSI model of digital networks. Layers separate concerns so that interfaces, not whole systems, need to be standardized.

| Layer | Name | Role (paraphrased) | Approximate Digital Analogue |
| --- | --- | --- | --- |
| 7 | Logistics Web | Matches demand with logistics services across the open web, including access, pricing, and agreements | Application |
| 6 | Encapsulation | Packs, composes, and decomposes goods into modular containers | Presentation |
| 5 | Shipping | Manages a shipment as a service from source to destination (contract, tracking, delivery assurance) | Session |
| 4 | Routing | Selects and adapts paths and consolidation across nodes | Transport |
| 3 | Network | End-to-end addressing and carriage through the network | Network |
| 2 | Link | Reliable handoff between adjacent nodes | Data link |
| 1 | Physical | Physical movement and handling of containers by movers and nodes | Physical |

**[Inference: layer descriptions paraphrase published work and the mapping to OSI layers is approximate. Descriptions differ among sources, so verify against the primary literature.]**

**Interconnectivity dimensions.** The ALICE roadmap frames the PI in terms of three kinds of interconnectivity.

| Dimension | Scope | Examples |
| --- | --- | --- |
| Physical | Standard containers, interoperable equipment and facilities, modal interfaces | Modular boxes, standard handling interfaces, open hubs |
| Digital | Shared identification, data models, APIs, event exchange, data-sharing governance | Unique container IDs, event standards, interoperable platforms |
| Operational | Common rules for access, pricing, contracting, performance, and liability | Open access terms, service-level agreements, dispute resolution |

Research also describes interacting "webs" (for example, mobility, distribution, realization, supply, and service webs) that together form an open global supply web. Treat this decomposition as a conceptual framework.

### Reference Architecture

(Conceptual architecture, not a published standard.) The architecture combines physical assets, a digital interoperability layer, and governance.

```mermaid
flowchart TB
    subgraph Users["Network Users"]
        SH["Shippers: Focal Firm, Tier 1, Tier 2"]
        CU["Receivers and Customers"]
    end
    subgraph Platform["Open Logistics Platform Layer"]
        DISC["Service Discovery and Capacity Marketplace"]
        ROUTE["Routing and Consolidation Engine"]
        CONTRACT["Contracting, Pricing, Settlement"]
        TRACK["Identity, Event Tracking, Visibility"]
        TRUST["Access Control, Certification, Audit"]
    end
    subgraph Data["Interoperability Layer"]
        API["Open APIs and Event Streams"]
        ID["Container and Entity Identifiers"]
        DS["Data Sharing Rules and Data Spaces"]
    end
    subgraph Physical["Physical Network"]
        CONT["Modular Containers"]
        HUB["Open Hubs and Warehouses"]
        MOV["Vehicles, Rail, Barge, Sea, Air"]
    end
    SH --> DISC
    DISC --> ROUTE
    ROUTE --> CONTRACT
    CONTRACT --> API
    TRACK --> API
    TRUST --> API
    API --> ID
    API --> DS
    ID --> CONT
    ROUTE --> HUB
    ROUTE --> MOV
    CONT --> HUB
    HUB --> MOV
    MOV --> CU
    HUB -->|handling events| TRACK
    MOV -->|position and condition events| TRACK
```

**Design principles**

- **Separate interfaces from implementations.** Standardize what crosses organizational boundaries (identifiers, messages, handling interfaces, access terms), not internal systems.
- **Federation over centralization.** A single global platform is unlikely. Multiple interoperable platforms exchanging data through agreed protocols are more plausible.
- **Neutral governance.** Access rules, pricing transparency, and dispute resolution should not favor any single operator.
- **Selective visibility.** Parties see what they need (identity, status, constraints) and not competitors' commercial details.
- **Graceful degradation.** The network must still work when platforms fail, with manual or fallback procedures.

### Identification, Data, and Standards Landscape

The PI builds on existing standards where possible. Versions and adoption change, so verify current editions and regulatory status.

| Area | Existing Standard or Initiative | Relevance |
| --- | --- | --- |
| Container identification | ISO 6346 (freight container coding and identification) | Intermodal container identity |
| Logistic unit identification | GS1 identifiers such as SSCC (serial shipping container code), GLN (location) | Pallet, box, and location identity |
| Event data | GS1 EPCIS and Core Business Vocabulary | Capture and share "what, where, when, why" events |
| Ocean container data | DCSA standards | Carrier-neutral ocean data and process interfaces |
| Air cargo data | IATA ONE Record | Linked-data approach to shipment information |
| Electronic transport documents | EU eFTI Regulation (Regulation (EU) 2020/1056) | Digital freight transport information. Verify application dates and implementing acts. |
| Emissions accounting | ISO 14083 and the GLEC Framework | Consistent logistics emissions calculation |
| Dangerous goods | ADR (road), IMDG (sea), IATA DGR (air) | Handling compatibility and segregation |
| Identity and access | OAuth 2.0, OpenID Connect, mutual TLS, verifiable credentials | Authenticating operators and authorizing data access |
| Data-sharing frameworks | Data-space initiatives, such as those from the International Data Spaces Association and Gaia-X | Sovereign data exchange between organizations. Verify current specifications. |
| API description | OpenAPI and AsyncAPI | Machine-readable interface contracts |

**Example: illustrative smart-container descriptor.** This is a hypothetical schema for explanation, not a published standard.

```json
{
  "containerId": "urn:epc:id:sscc:0614141.1234567890",
  "class": "pi-handling",
  "dimensionsMm": { "length": 1200, "width": 800, "height": 1000 },
  "grossWeightKg": 310,
  "constraints": {
    "stackable": true,
    "maxStackLayers": 2,
    "temperatureRangeC": { "min": 2, "max": 8 },
    "dangerousGoodsClass": null
  },
  "origin": "urn:epc:id:sgln:0614141.00001.0",
  "destination": "urn:epc:id:sgln:0614141.00002.0",
  "routingPolicy": {
    "deadline": "2027-03-14T18:00:00Z",
    "maxHandlings": 3,
    "maxTransitHours": 48,
    "objective": "min_generalized_cost"
  },
  "visibility": {
    "contents": "sealed",
    "eventSharing": ["shipper", "receiver", "authorized_carriers"]
  }
}
```

The descriptor separates *what the network needs to handle the container* (dimensions, constraints, routing policy) from *what is confidential* (contents). Actual implementations differ by platform and jurisdiction, and customs and safety rules may require disclosure of contents to authorized authorities.

### Hub Operations and Container Journey

A shipment passes through several handoffs. Each is a potential interface for standardization.

```mermaid
flowchart LR
    A["Goods Encapsulated in Modular Containers"] --> B["Container Registered with Identity and Constraints"]
    B --> C["Routing Engine Selects Route and Consolidation"]
    C --> D["First-Leg Mover Collects"]
    D --> E["Open Hub: Identify and Verify"]
    E --> F{"Next leg ready within policy?"}
    F -->|Yes| G["Compose into Outbound Load"]
    F -->|No, dwell limit near| H["Reroute or Expedite"]
    H --> G
    G --> I["Dispatch on Next Mover"]
    I --> J{"Final destination?"}
    J -->|No| E
    J -->|Yes| K["Delivery, Proof, Settlement"]
    E -.->|events| L["Visibility and Performance Data"]
    I -.->|events| L
```

**Hub types** (names and definitions vary across the literature)

| Hub Function | Purpose |
| --- | --- |
| Transit / cross-dock | Transfer between movers with minimal storage |
| Sorting and composition | Decompose inbound loads and compose outbound loads by next destination |
| Gateway / intermodal | Transfer between modes or between regional networks |
| Open warehouse / store | Shared storage with access rules for multiple users |
| Urban hub | Consolidation and last-mile handoff at the city edge |

**Hub inventory (Little's law).** The average number of containers present in a hub equals throughput times average dwell time:

$$L = \lambda W$$

For a hub processing $\lambda = 1200$ containers per day with average dwell $W = 0.25$ days (6 hours), $L = 300$ containers are present on average. If dwell grows to 12 hours, $L$ doubles to 600, and the space and labor needs grow accordingly. This is why dwell-time targets are central to hub design and why network-level routing must avoid piling flows onto one hub.

### Routing and Network Flow

**Generalized cost.** A routing engine scores each arc (leg or transfer) with a combination of money, time, and externalities:

$$g_{ij} = c_{ij} + \lambda\, t_{ij} + \rho\, e_{ij}$$

Here $c_{ij}$ is monetary cost (including handling at the receiving node), $t_{ij}$ is time, $e_{ij}$ is emissions, $\lambda$ is the value of time, and $\rho$ is an emissions price or weight.

**Consolidation-aware network design.** A common formulation is a multi-commodity network flow with vehicle capacity. Let $x_{ij}^{k}$ be the flow of shipment $k$ on arc $(i,j)$, $n_{ij}$ the integer number of vehicles on the arc, $f_{ij}$ the fixed cost per vehicle, $h_j$ the handling cost at node $j$, and $C$ the vehicle capacity:

$$\min \sum_{(i,j)} f_{ij}\,n_{ij} + \sum_{k}\sum_{(i,j)} h_{j}\,x_{ij}^{k}$$

subject to flow conservation for each shipment, a capacity link

$$\sum_{k} x_{ij}^{k} \le C\,n_{ij}, \qquad n_{ij}\in\mathbb{Z}_{\ge 0}$$

and time-window, node-capacity, and compatibility constraints in full models. The integer vehicle term is what rewards consolidation, and the handling term is what penalizes excessive transfers. Large instances are typically solved with heuristics, decomposition, or hybrid methods, and runtime varies with instance size and solver.

**Route diversity and resilience.** If $m$ route options each have independent availability $a_r$, the probability that at least one is available is:

$$A = 1 - \prod_{r=1}^{m}\left(1 - a_r\right)$$

For three routes at $a_r = 0.95$, $A = 1 - 0.05^{3} = 0.999875$. **[Inference: independence rarely holds. Routes sharing a hub, bridge, port, or platform fail together, so true availability is lower than this idealized value.]**

**Example: dynamic re-routing across open hubs (Python 3)**

```python
import heapq

VOT = 5.0  # value of time, currency units per hour

def build(edges):
    g = {}
    for (u, v), (cost, hours) in edges.items():
        w = cost + VOT * hours
        g.setdefault(u, []).append((v, w, cost, hours))
        g.setdefault(v, []).append((u, w, cost, hours))
    return g

def shortest(g, src, dst):
    pq = [(0.0, 0.0, 0.0, src, [src])]  # (generalized, cost, hours, node, path)
    best = {}
    while pq:
        gen, cost, hrs, node, path = heapq.heappop(pq)
        if node == dst:
            return path, cost, hrs, gen
        if best.get(node, float("inf")) <= gen:
            continue
        best[node] = gen
        for nxt, w, c, h in g.get(node, []):
            if nxt not in path:
                heapq.heappush(pq, (gen + w, cost + c, hrs + h, nxt, path + [nxt]))
    return None

EDGES = {  # (cost, hours)
    ("P", "H1"): (100, 6), ("P", "H2"): (130, 5),
    ("H1", "H3"): (90, 8), ("H2", "H3"): (60, 7),
    ("H1", "DC"): (200, 10), ("H3", "DC"): (60, 4), ("H2", "DC"): (210, 9),
}

def show(label, edges):
    path, cost, hrs, gen = shortest(build(edges), "P", "DC")
    print(f"{label}: {' -> '.join(path)} | cost={cost:.0f} time={hrs:.0f}h generalized={gen:.0f}")

show("Baseline", EDGES)
show("H3-DC congested", {**EDGES, ("H3", "DC"): (120, 4)})  # congestion surcharge
```

**Output**



```
Baseline: P -> H2 -> H3 -> DC | cost=250 time=16h generalized=330
H3-DC congested: P -> H1 -> DC | cost=300 time=16h generalized=380
```

The congestion surcharge on one link flips the best route to a different hub, even though the new path costs more in money. A production router would add capacities, time windows, consolidation, stochastic travel times, and operator contracts. The behavior of any real system depends on its data, solver, and rules.

**Routing design questions**

- **Planning versus reacting.** How often are routes recomputed, and what stability rules prevent constant flip-flopping between routes?
- **Local versus global optimization.** Greedy per-shipment decisions can congest shared hubs. Network-level coordination or price signals can spread load.
- **Commitment.** Booked capacity, contractual minimums, and cancellation terms constrain how dynamic routing can really be.

### Economics: Consolidation, Handling, and Emissions

**Utilization.** For shipments with volumes $v_s$ carried in $N$ vehicles of capacity $C$:

$$U = \frac{\sum_{s} v_s}{N\,C}$$

**Example: dedicated versus pooled flows (Python 3)**

```python
import math

TRUCK_CAP = 33               # pallet positions per truck
COST_PER_KM = 1.20           # currency units per truck-km
DISTANCE_KM = 400
HANDLING_PER_PALLET = 3.00   # extra cost for open-hub consolidation

daily_pallets = {"Supplier A": 9, "Supplier B": 11, "Supplier C": 7, "Supplier D": 13}
total = sum(daily_pallets.values())

def report(label, trucks, handling):
    util = total / (trucks * TRUCK_CAP)
    cost = trucks * DISTANCE_KM * COST_PER_KM + handling * total
    print(f"{label:<10} trucks={trucks} utilization={util:.1%} "
          f"cost={cost:,.2f} per_pallet={cost / total:.2f}")
    return cost

dedicated = report("Dedicated", len(daily_pallets), 0.0)
pooled_trucks = math.ceil(total / TRUCK_CAP)
pooled = report("Shared", pooled_trucks, HANDLING_PER_PALLET)
saving = (dedicated - pooled) / dedicated
breakeven = (dedicated - pooled_trucks * DISTANCE_KM * COST_PER_KM) / total
print(f"Saving = {saving:.2%}; break-even handling cost = {breakeven:.2f} per pallet")
```

**Output**



```
Dedicated  trucks=4 utilization=30.3% cost=1,920.00 per_pallet=48.00
Shared     trucks=2 utilization=60.6% cost=1,080.00 per_pallet=27.00
Saving = 43.75%; break-even handling cost = 24.00 per pallet
```

Pooling halves truck-kilometers here (4 trucks become 2), and savings persist until handling costs reach 24 per pallet. The calculation ignores detours, waiting for loads to accumulate, delivery-time impacts, and hub fixed costs, all of which erode savings in practice.

**Emissions per pallet-kilometer.** A simple linear vehicle model uses emissions per vehicle-km $a + b\,u$, where $a$ is the empty-vehicle baseline, $b$ the load-dependent increment, and $u$ the load factor. Per pallet-km:

$$e_{pallet} = \frac{a + b\,u}{C\,u}$$

**Example (illustrative coefficients, not measured data).** With $a = 0.60$ and $b = 0.25$ kg CO2e per km, $C = 33$:

- At $u = 40/132 \approx 0.303$ (10 pallets per truck): $e \approx 0.0676$ kg CO2e per pallet-km.
- At $u = 40/66 \approx 0.606$ (20 pallets per truck): $e \approx 0.0376$ kg CO2e per pallet-km.

That is a reduction of about 44% for the line-haul leg before adding handling-related and detour emissions. Real accounting should follow a recognized method such as ISO 14083 and the GLEC Framework with measured or default emission factors.

**Other economic mechanisms**

| Mechanism | Description | Caution |
| --- | --- | --- |
| Asset pooling | Shared pallets, crates, containers circulate among users | Repositioning costs, ownership and damage rules |
| Backhaul matching | Fill return legs with cargo from other shippers | Needs demand symmetry and timely matching |
| Shared warehousing | Multiple firms use common capacity on demand | Slotting, access, inventory-ownership clarity |
| Multimodal shift | Route more volume on rail or inland waterways | Transfer costs and reliability |
| Inventory pooling | Share stock positions across firms or sites | Contracts, risk allocation, competition-law review |
| Network effects | More users and nodes create more route options and density | Needs critical mass. Early adopters bear the cost of low density. |

### Collaboration, Cost Allocation, and Pricing

Collaborative savings must be allocated so that every participant prefers staying in the coalition. Equal split or volume-proportional split can be seen as unfair. Cooperative game theory offers principled alternatives such as the **Shapley value**:

$$\phi_i = \sum_{S \subseteq N\setminus\{i\}} \frac{|S|!\,(|N|-|S|-1)!}{|N|!}\left[c(S\cup\{i\}) - c(S)\right]$$

where $c(S)$ is the cost of serving coalition $S$.

**Example (illustrative).** Four suppliers ship 9, 11, 7, and 13 pallets per day. A truck costs 480 per day on the lane (400 km at 1.20) and carries up to 33 pallets, so $c(S) = 480\cdot\lceil V_S/33\rceil$ where $V_S$ is the coalition's volume.

- Any coalition of one to three suppliers fits in one truck (the largest triple, 9+11+13, equals 33 exactly), so $c(S)=480$.
- The grand coalition carries 40 pallets and needs two trucks, so $c(N)=960$.
- A supplier adds cost only when it enters first (480) or last (960 − 480 = 480), and zero otherwise. Each of these two positions has probability 1/4, so $\phi_i = 480\cdot\frac{1}{4} + 480\cdot\frac{1}{4} = 240$.

| Supplier | Volume | Proportional Share of 960 | Shapley Share |
| --- | --- | --- | --- |
| A | 9 | 216 | 240 |
| B | 11 | 264 | 240 |
| C | 7 | 168 | 240 |
| D | 13 | 312 | 240 |

In this stylized case the Shapley rule gives equal shares because the cost function depends only on whether a second truck is needed, not on who contributes how much. Volume-proportional sharing may feel fairer to large shippers, and which rule is acceptable is a negotiated governance decision. Real systems also add handling charges, fixed platform fees, and service-level premiums.

**Pricing and contracting models**

| Model | Description | Watch For |
| --- | --- | --- |
| Contract rates | Fixed rates for committed volumes | Low flexibility for dynamic routing |
| Spot and auction | Capacity priced per request or through auctions | Volatility, gaming |
| Subscription / membership | Fee for network access plus usage charges | Fairness for small users |
| Shared savings | Savings split by an agreed rule | Needs credible baselines |
| Dynamic congestion pricing | Prices rise at congested hubs or lanes | Predictability for shippers |
| Bundled service | Combined transport, storage, and handling price | Transparency |

### Governance, Legal, and Trust

| Area | Issue | Mitigation |
| --- | --- | --- |
| Competition law | Sharing prices, volumes, or customer data among competitors can raise antitrust concerns (for example, under Article 101 TFEU in the EU or Section 1 of the Sherman Act in the US) | Neutral third-party platforms, aggregation, clean-team rules, legal review. Verify current guidance, including EU horizontal cooperation guidelines. |
| Liability | Multi-operator carriage needs clear responsibility for loss, damage, and delay. Existing regimes (such as the CMR Convention for international road carriage) are mode-specific. | Contract-based back-to-back liability, standard terms, insurance, and legal harmonization work |
| Data sovereignty | Firms must control who accesses their data | Data-space frameworks, access policies, usage control |
| Access rules | Open access needs admission criteria and non-discrimination | Certification of operators, transparent tariffs, neutral governance body |
| Performance accountability | Operators on shared networks need measurable service levels | Standard KPIs, audit trails, dispute-resolution procedures |
| Customs and trade compliance | Opaque containers still require lawful declarations | Authorized-party data access, digital customs interfaces |
| Safety and special cargo | Dangerous goods, food, pharma, and live goods have handling rules | Compatibility rules, certified nodes, condition monitoring |
| Security | Theft, tampering, fraudulent identities, cyberattacks | Strong identity, tamper-evident seals, anomaly detection, incident procedures |
| Standards governance | Who maintains the specifications? | Multi-stakeholder standards bodies and open consultation |

Regulation differs across jurisdictions and evolves. Involve legal and compliance specialists early.

### Implications for Tiered Supply Chain Architecture

| Architecture Element | Conventional Tiered Network | With Open Logistics Networks |
| --- | --- | --- |
| Inbound flows | Each Tier 1 supplier ships via its own carriers or the buyer's contracted carriers | Flows from several suppliers consolidate through shared hubs |
| Tier 2+ flows | Often unmanaged by the focal firm, using whatever the Tier 1 supplier arranges | Can use the same open network, giving shared identifiers and event data |
| Visibility | Fragmented identifiers and tracking systems per party | Common container identity and event standards support end-to-end tracking |
| Inventory | Buffer stocks held per firm and per tier | Pooled or distributed buffers across open warehouses (subject to contracts) |
| Network topology | Fixed lanes aligned with contractual relationships | Dynamic routing decoupled from the tier hierarchy |
| Resilience | Few alternate routes, dependence on specific carriers | More route and operator alternatives, but potential concentration in shared hubs |
| Product and packaging design | Firm-specific packaging | Design for modular containers (packaging sized to common modules) |
| Governance | Bilateral contracts and scorecards | Network-level access rules, standards, and shared KPIs |
| IT integration | Many bilateral interfaces per partner | Integration through a common interoperability layer |

**Design implications**

- **Tier-aware, not tier-bound.** Logistics planning treats all tiers' flows as shipments on one network, while commercial contracts still follow the tiered structure.
- **Visibility for sub-tier nodes.** When Tier 2 shipments carry standard identifiers and publish standard events, the focal firm can see sub-tier movement it previously could not, subject to confidentiality agreements.
- **Packaging and product design.** Product, packaging, and pallet-load patterns need to fit modular container dimensions. This requires collaboration between Tier 1 packaging engineers and the focal firm.
- **Supplier readiness.** Low-maturity suppliers need an entry route that does not demand full integration, such as a portal or a managed service from a hub operator.
- **Systemic risk.** A shared hub or platform that many tiers depend on is a concentration risk. Include open-network nodes in the risk register, and maintain fallback routes.

### Business Models and Actors

| Actor | Role |
| --- | --- |
| Shippers (focal firm, Tier 1, Tier 2) | Demand logistics services and supply goods and data |
| Carriers and asset owners | Provide movers and capacity under open access terms |
| Hub and warehouse operators | Provide node capacity and handling |
| Platform operators | Provide marketplace, routing, tracking, and settlement, preferably neutrally governed |
| Container and pallet pool operators | Own and circulate standardized containers |
| Technology providers | Supply identification, sensors, automation, analytics |
| Standards bodies and consortia | Maintain specifications and conformance rules |
| Regulators and authorities | Set liability, safety, customs, and competition rules |
| Cities and port authorities | Provide land use, access rules, and urban hub sites |

Existing practices already approximate parts of the vision: pallet pooling, shared warehousing, freight exchange and digital freight-matching platforms, horizontal collaboration among shippers, synchromodal planning (flexible switching among modes), and urban consolidation centers. Each solves one piece, and the PI vision asks whether they can be interconnected under common standards.

### Enabling Technologies

| Technology | Contribution | Caution |
| --- | --- | --- |
| IoT and sensors | Container location, condition, and seal status | Cost, battery life, connectivity gaps, data volume |
| Event streaming and APIs | Real-time exchange among platforms and partners | Standard schemas and versioning needed |
| Digital twins and simulation | Test network designs and routing policies before deployment | Model fidelity and data quality |
| Optimization and machine learning | Routing, consolidation, demand and ETA prediction | Validate on local data. Models can fail under novel conditions. |
| Automation and robotics | Fast, low-cost container handling at hubs | Capital cost and need for standardized interfaces |
| Autonomous and electric vehicles | Hub-to-hub relay transport and low-emission movement | Regulation and infrastructure vary by region |
| Distributed ledgers | Shared record of events and agreements | Often a shared database with access controls is enough [Inference: depends on trust model and consortium governance] |
| Digital identity and credentials | Authenticate operators, vehicles, and containers | Interoperability across identity frameworks |

### Adoption Roadmap [Inference: composite model, not a formal standard]

| Stage | Name | Characteristics | Typical Actions |
| --- | --- | --- | --- |
| 1 | Siloed | Private networks, bilateral integration | Baseline utilization, empty running, and dwell metrics |
| 2 | Pooled assets | Shared pallets, containers, or warehouse capacity | Join pooling schemes, standardize load carriers |
| 3 | Collaborative | Horizontal shipper collaboration and shared consolidation | Pilot a neutral platform, agree on cost allocation |
| 4 | Interconnected | Multiple operators and platforms exchange data and capacity through open interfaces | Adopt common identifiers and event standards, open access terms |
| 5 | Physical Internet | Modular containers, open hubs, and protocol-based routing at regional or global scale | Conformance certification, federated governance, network-wide optimization |

Most real programs sit between stages 2 and 4 today. Pilots typically begin in a bounded corridor, region, or industry sector where participants share a strong common interest.

### Metrics

| Category | Metric | Definition | Direction |
| --- | --- | --- | --- |
| Utilization | Vehicle fill rate | Carried volume divided by vehicle capacity | Up |
| Utilization | Empty-running share | Empty vehicle-km divided by total vehicle-km | Down |
| Flow | Average hub dwell time | Mean time a container spends at a node | Down |
| Flow | Handlings per shipment | Number of transfers between origin and destination | Watch for increases |
| Service | On-time-in-full (OTIF) | Share of shipments delivered on time and complete | Up |
| Service | Transit-time variability | Spread of transit times on a lane | Down |
| Cost | Cost per pallet-km | Total logistics cost divided by pallet-km | Down |
| Environment | Emissions per pallet-km | Per ISO 14083-aligned method | Down |
| Resilience | Route alternatives per critical lane | Number of qualified alternative routes | Up |
| Network | Participation and coverage | Share of in-scope flows using open-network interfaces | Up |
| Data | Event completeness and timeliness | Share of expected events received within latency target | Up |
| Fairness | Savings distribution spread | Dispersion of savings across participants | Monitor |

### Worked Example

**Scenario (hypothetical, all figures illustrative).** An electronics OEM (focal firm) receives components from four Tier 1 suppliers located in an industrial corridor about 400 km from the OEM's distribution center. The suppliers ship 9, 11, 7, and 13 pallets per day. Each historically used a dedicated truck (33 pallet positions, cost 1.20 per truck-km). The corridor also hosts a critical Tier 2 foundry that ships castings to one of the Tier 1 suppliers. A neutral operator offers an open consolidation hub near the corridor origin ("P") and connections to two intermediate open hubs (H1, H2, H3) toward the OEM's distribution center ("DC").

**Steps**

1. **Baseline.** Four dedicated trucks run at 30.3% average fill. Daily line-haul cost is 1,920 (48.00 per pallet).
2. **Encapsulate and register.** Suppliers pack goods into modular handling containers sized to the hub's accepted dimensions. Each container has a unique identifier, handling constraints, and a delivery deadline.
3. **Consolidate.** At hub P, the 40 pallets are composed into two outbound trucks (60.6% fill). Even after a 3.00-per-pallet handling charge, daily cost drops to 1,080 (27.00 per pallet), a saving of 840 per day (43.75%). Over 250 operating days that is 210,000, before platform fees and transition costs.
4. **Allocate savings.** The four suppliers evaluate an equal split of the pooled cost (Shapley-style, 240 each before handling) versus volume-proportional (216, 264, 168, 312). The supplier council agrees on volume-proportional sharing with a minimum-contribution floor, since larger shippers would otherwise subsidize smaller ones.
5. **Route.** The routing service evaluates paths from P to DC using generalized cost. The best path is P → H2 → H3 → DC (cost 250, 16 hours, generalized cost 330).
6. **Disruption.** Before departure, hub H3 reports congestion on its outbound link to DC (a surcharge raises that link's cost from 60 to 120). The router recomputes and moves the load to P → H1 → DC (cost 300, 16 hours, generalized cost 380). Time is unchanged, and the extra cost (50 per load in money terms) buys on-time arrival.
7. **Extend upstream.** The Tier 2 foundry registers its castings on the same network using the same identifiers. Its shipments to the Tier 1 supplier consolidate with other regional flows, and the focal firm gains event visibility on a sub-tier flow it previously could not see (subject to the data-sharing agreement).
8. **Review.** The council tracks fill rate, dwell time, OTIF, and emissions per pallet-km. It also reviews concentration risk: if H3 had failed entirely, three alternative routes at 95% individual availability would imply about 99.99% nominal availability, but the hubs' shared dependency on one platform and one regional rail line limits that figure in practice.

```mermaid
sequenceDiagram
    participant S as Tier 1 Suppliers
    participant P as Origin Hub P
    participant R as Routing Service
    participant H as Hub H3
    participant C as Carrier Network
    participant D as OEM Distribution Center
    S->>P: Tender containers with deadline and constraints
    P->>R: Request route and consolidation plan
    R-->>P: Route P-H2-H3-DC, generalized cost 330
    H-->>R: Event, outbound link congested
    R->>R: Recompute with updated link cost
    R-->>P: New route P-H1-DC, generalized cost 380
    P->>C: Book two consolidated loads
    C->>D: Deliver on new route
    D-->>S: Proof of delivery and shared events
    D-->>R: Performance data for future routing
```

**Conclusion of the example.** Pooling and open routing cut line-haul cost and truck-kilometers while preserving delivery commitments despite a hub disruption. The result depends on volume density, honest cost sharing, neutral governance, and shared standards. Outcomes in real corridors will vary with demand variability, detours, handling performance, and participant behavior.

### Risks and Anti-patterns

| Risk or Anti-pattern | Early Indicator | Mitigation |
| --- | --- | --- |
| Treating the PI as a technology project only | Pilot stalls on contracts, liability, or cost sharing | Address governance and commercial terms at the start |
| No critical mass | Low density, few matching opportunities | Start in a dense corridor or sector, anchor with committed volume |
| Standards fragmentation | Multiple incompatible identifiers or platforms | Adopt existing standards, support federation, participate in standards bodies |
| Excess handlings | Rising transfers per shipment, damage or delay | Penalize handlings in routing, set maximum-handling policies |
| Free-riding and unfair allocation | Large users leave the coalition | Transparent allocation rules (for example, Shapley-based or negotiated), periodic review |
| Antitrust exposure | Sensitive data visible to competitors | Neutral platform, aggregation, legal review |
| Hub and platform concentration | Many flows depend on one node or operator | Redundant hubs, multi-platform interoperability, fallback procedures |
| Congestion and herding | Many routing engines send flows to the same cheap hub | Congestion pricing, capacity reservation, coordinated load balancing |
| Weak liability framework | Disputes over loss or damage | Clear contract terms, insurance, harmonized claims procedures |
| Ignoring special cargo | Dangerous or temperature-controlled goods mishandled | Certified nodes, compatibility rules, condition monitoring |
| Supplier exclusion | Small suppliers cannot meet technical requirements | Low-tech entry track, managed services, co-funded onboarding |
| Overstated benefits | Business case relies on best-case studies | Validate with local data and sensitivity analysis |
| Cyber and identity attacks | Spoofed operators, fake events | Strong authentication, signed events, anomaly detection |
| Data quality gaps | Missing or late events degrade routing | Data-quality KPIs, validation, penalties and incentives |

### Practitioner Checklist

- [ ] Baseline logistics metrics (fill rate, empty running, dwell, OTIF, emissions) measured for target corridors
- [ ] Candidate flows and partners identified, including relevant Tier 1 and critical Tier 2 shippers
- [ ] Pilot corridor or sector chosen with sufficient volume density
- [ ] Container, pallet, and packaging compatibility assessed against modular dimensions
- [ ] Identification and event standards selected (container IDs, location IDs, event vocabulary)
- [ ] Interoperability layer defined (APIs, event streams, data-sharing rules)
- [ ] Neutral governance body or operator defined, with access, pricing, and dispute rules
- [ ] Competition-law and data-sharing review completed
- [ ] Liability, insurance, and customs responsibilities documented
- [ ] Cost-allocation method agreed and tested on historical data
- [ ] Routing policy defined (generalized cost, handling limits, congestion rules)
- [ ] Fallback routes, manual procedures, and incident playbooks established
- [ ] Low-maturity supplier onboarding track available
- [ ] Emissions accounting method aligned with ISO 14083 or equivalent
- [ ] KPIs and review cadence agreed, with a staged expansion plan

**Conclusion**

The Physical Internet reframes logistics as a shared, interconnected infrastructure instead of a collection of private networks. Standardized modular containers, open hubs, common identification and data standards, and protocol-based routing allow shipments from many firms and many tiers to travel through a common web. For tiered supply chain architectures, the main gains are consolidation (higher fill, fewer trucks), route and operator diversity (resilience), and shared identity and event data (visibility, including at sub-tier nodes). The main constraints are physical rather than digital: handling is costly, capacity is finite, losses cannot be retransmitted, and assets, liability, and competition law fragment the landscape. Success depends as much on governance, fair cost sharing, trust, and standards as on routing algorithms or sensors. Full PI realization remains a long-term research and standardization agenda, while open logistics networks (pooling, shared warehousing, collaborative consolidation, interoperable platforms) can deliver value today. Standards, regulations, roadmaps, and vendor claims evolve, so verify current specifications and validate any savings estimates on local data.

**Related Topics**

- Horizontal collaboration and collaborative transportation management
- Synchromodal and multimodal transport planning
- Modular packaging and unit-load standards (ISO 6346, pallet and container dimensions)
- GS1 identification and EPCIS event standards
- Logistics data spaces and federated platform interoperability
- Open warehousing and shared fulfillment networks
- Urban consolidation centers and city logistics
- Cooperative game theory for cost allocation (Shapley value, nucleolus)
- Network design and multi-commodity flow optimization
- Logistics emissions accounting (ISO 14083, GLEC Framework)
- Competition law and data-sharing agreements in logistics
- Digital twins for logistics network simulation