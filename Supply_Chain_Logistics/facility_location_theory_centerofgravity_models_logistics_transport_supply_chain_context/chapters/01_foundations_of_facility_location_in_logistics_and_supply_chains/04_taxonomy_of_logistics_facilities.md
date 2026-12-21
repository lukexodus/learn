## Taxonomy of Logistics Facilities


### Definition and Purpose

A **logistics facility** is a physical node in a supply chain where goods are produced, received, stored, consolidated, sorted, transferred between modes or vehicles, processed, or handed to customers. A **taxonomy** classifies these nodes along consistent dimensions so that planners can choose the right facility type for a role, model it correctly, and compare alternatives.

Classification matters for location theory because each facility type has a distinct **cost structure, throughput pattern, service role, and siting driver**. A facility that holds inventory for months (a strategic stockpile) is sited differently from one that holds goods for hours (a cross-dock). Location models treat them differently as well: a hub is modeled with flow-routing through nodes, a retail outlet with demand capture, and a distribution center with fixed-charge assignment.

Three terms recur in this material:

- **Center of gravity (CoG):** the volume-weighted centroid of demand and supply points, $\bar{x}=\sum_i w_i x_i/\sum_i w_i$ and $\bar{y}=\sum_i w_i y_i/\sum_i w_i$, a closed-form starting location for a single facility.
- **Echelon:** a tier of the supply network (for example supplier, plant, distribution center, customer).
- **Throughput:** the volume of goods passing through a facility per unit time, as opposed to the volume stored at one moment.

**Key Points**

- No single universal taxonomy exists. Industry, academic, and public-sector sources use overlapping and sometimes inconsistent names, and terminology varies by region and sector.
- A facility is best described along **several dimensions at once** (function, echelon, ownership, mode, temperature, and so on) and not by a single label.
- Real facilities are frequently **hybrids**, for example a distribution center with a cross-dock zone and a returns area.

### Classification Dimensions

| Dimension | Categories | Why it matters for location |
| --- | --- | --- |
| Primary function | Production, storage, consolidation, transfer, sortation, fulfillment, processing, retail, return handling | Determines inputs, throughput, and required site features |
| Echelon position | Inbound (supplier side), intermediate, outbound (customer side) | Sets the direction of dominant flows and the weights in CoG-type models |
| Inventory dwell time | Flow-through (hours), short-term (days), long-term (weeks to months or longer) | Drives space, inventory cost, and fixed-charge weight |
| Mode orientation | Road, rail, sea, inland waterway, air, pipeline, multimodal | Fixes infrastructure and geographic constraints |
| Spatial scale served | Global, national, regional, metropolitan, last-mile | Determines coverage radius and number of facilities |
| Product handling | Ambient, temperature-controlled, hazardous, bulk, oversized, high-value | Fixes building specification, permits, and zoning |
| Ownership and operation | Own-operated, leased, third-party logistics (3PL) managed, shared or public-user | Affects flexibility, reversibility, and contract structure |
| Service role | Commercial, retail, humanitarian, military, public-service | Changes the objective (cost, coverage, equity) |
| Automation level | Manual, mechanized, automated, robotic | Alters capital cost, size, and labor needs |
| Network role | Node, hub, gateway, spoke, terminal | Determines whether the facility is modeled as a destination or a transit point |

### Overview of the Taxonomy

```mermaid
flowchart TD
    A["Logistics Facilities"] --> B["Production and Supply"]
    A --> C["Storage and Distribution"]
    A --> D["Transfer and Hub"]
    A --> E["Customer-Facing"]
    A --> F["Reverse and Specialized"]

    B --> B1["Factory / plant"]
    B --> B2["Supplier park / consolidation point"]
    B --> B3["Raw material yard / silo"]

    C --> C1["Distribution center (DC)"]
    C --> C2["Warehouse (general / bonded / cold)"]
    C --> C3["Fulfillment center"]
    C --> C4["Strategic stockpile"]

    D --> D1["Cross-dock"]
    D --> D2["Sortation / parcel hub"]
    D --> D3["Intermodal terminal / dry port"]
    D --> D4["Seaport / airport cargo terminal"]
    D --> D5["Truck terminal / freight village"]

    E --> E1["Retail store / ship-from-store"]
    E --> E2["Micro-fulfillment / dark store"]
    E --> E3["Pickup point / locker"]
    E --> E4["Service depot / last-mile hub"]

    F --> F1["Returns / recycling center"]
    F --> F2["Remanufacturing site"]
    F --> F3["Humanitarian depot"]
    F --> F4["Waste / hazardous facility"]
```

### Production and Supply-Side Facilities

| Type | Description | Typical siting drivers |
| --- | --- | --- |
| Factory / manufacturing plant | Transforms materials into products | Labor, raw material access, energy, incentives, market access, tariffs |
| Assembly or final-configuration site | Late-stage customization close to demand (postponement) | Proximity to markets, skilled labor |
| Supplier park / supplier cluster | Suppliers co-located near an assembler for just-in-time flow | Distance to the assembly plant, shared infrastructure |
| Consolidation point (inbound) | Collects inbound shipments from many suppliers into full loads | Supplier density, inbound lane structure |
| Raw material yard, silo, or tank farm | Bulk storage of ores, grain, coal, liquids | Rail, port, or pipeline access, environmental permits |

Production facilities are **supply points** in location models. In CoG studies, their weights typically reflect inbound flow volume times transport rate, so heavy or bulky inputs pull the optimum toward supply sources.

### Storage and Distribution Facilities

#### Warehouse and Distribution Center

The terms are often used interchangeably, but a common distinction treats a **warehouse** as a facility focused on *storage* and a **distribution center (DC)** as one focused on *receiving, order picking, and shipping with fast turnover*. Usage differs by company and region, so definitions should be fixed explicitly in any study.

| Type | Role | Characteristics |
| --- | --- | --- |
| Central or national DC | Serves a whole country or large region from one site | High inventory pooling, long outbound distances, large size |
| Regional DC (RDC) | Serves a sub-region | Balances inventory against delivery time |
| Forward stocking location (FSL) | Holds fast-moving or critical items near demand | Small, near customers, high service value |
| General merchandise warehouse | Ambient storage of palletized and case goods | Standard racking, dock doors |
| Bonded warehouse | Stores goods under customs control before duty is paid | Located near ports, airports, or borders |
| Temperature-controlled / cold chain facility | Chilled, frozen, or climate-controlled storage | High energy cost, power reliability, specialized equipment |
| Hazardous materials (hazmat) warehouse | Stores flammable, toxic, or reactive goods | Zoning, safety distances, permits |
| Bulk or tank storage | Liquids and loose commodities | Environmental and safety rules |
| Fulfillment center (e-commerce) | Picks, packs, and ships individual consumer orders | Labor pool, parcel carrier proximity, high-throughput automation |
| Spare parts / service parts depot | Holds low-volume, high-criticality items | Response-time targets, multi-echelon stocking policy |
| Strategic or buffer stockpile | Reserves for disruption (fuel, medicine, food) | Security, geographic spread, rotation of stock |

#### Inventory Pooling Effect

Concentrating stock in fewer facilities reduces aggregate safety stock. For $n$ identical, independent demand streams with standard deviation $\sigma_d$, the pooled demand deviation is

$$\sigma_{agg}=\sigma_d\sqrt{n}$$

so pooled safety stock grows with $\sqrt{n}$ and not with $n$. With pairwise correlation $\rho$ between equal-variance streams:

$$\sigma_{agg}=\sigma_d\sqrt{n+n(n-1)\rho}$$

This is the reason a central DC differs from a network of forward stocking points: the central site pools inventory but sits farther from customers.

### Transfer, Consolidation, and Hub Facilities

These facilities **move goods rather than store them**. Their value lies in consolidation, mode change, and routing efficiency.

| Type | Function | Dwell time | Notes |
| --- | --- | --- | --- |
| Cross-dock | Receives inbound loads and transfers them directly to outbound vehicles, with little or no storage | Hours, often under 24 hours | Needs precise inbound-outbound synchronization |
| Transshipment point | Generic transfer between vehicles or modes | Hours to days | Broad term covering several specific types |
| Sortation or parcel hub | Sorts parcels by destination in a hub-and-spoke or multi-hub network | Hours | Highly automated, night-time peak flows |
| Truck terminal | Consolidates less-than-truckload (LTL) freight into line-haul trailers | Hours | Sited on highway corridors near urban areas |
| Intermodal terminal | Transfers containers or trailers between rail, road, and sometimes water | Hours to days | Needs rail access and crane or lift equipment |
| Dry port (inland port) | Inland intermodal terminal linked to a seaport, often with customs and storage | Days | Extends port capacity inland |
| Seaport container terminal | Ship-to-shore transfer, stacking, and gate operations | Days | Water depth, hinterland connections |
| Bulk / liquid port terminal | Handles dry bulk, oil, gas, chemicals | Days to weeks | Specialized berths and storage |
| Airport cargo terminal | Air freight handling, screening, and build-up of unit load devices | Hours to a day | Located at or beside airports, time-critical goods |
| Freight village / logistics park | Cluster of logistics facilities and services at a shared infrastructure node | Varies | Combines modes, services, and operators |
| Border and customs facility | Inspection and clearance point | Hours to days | Regulatory and geographic constraints |

Hub facilities are typically modeled with the $p$-hub median problem. With flows $w_{ij}$ between origin-destination pairs, a collection cost factor $\chi$, a transfer (inter-hub) discount factor $\alpha<1$, and a distribution cost factor $\delta$, the route through hubs $k$ and $m$ costs

$$C_{ijkm}=\chi\,d_{ik}+\alpha\,d_{km}+\delta\,d_{mj}$$

and the objective sums $w_{ij}\,C_{ijkm}$ over all pairs, with $p$ hubs chosen to minimize that sum.

#### Cross-Dock versus Warehouse Cost Logic

A cross-dock avoids storage and picking cost, but gains only if loads are consolidated efficiently. Using a simple per-unit comparison with illustrative numbers:

| Cost per unit shipped (illustrative) | Warehouse path | Cross-dock path |
| --- | --- | --- |
| Storage and inventory carrying | 1.20 | 0.05 |
| Put-away and pick handling | 1.50 | 0.60 |
| Facility fixed cost allocation | 0.80 | 0.40 |
| Outbound transport (consolidated) | 2.00 | 1.90 |
| **Total** | **5.50** | **2.95** |

The difference is realistic in direction but depends on volume, product stability, and synchronization quality, so these figures are illustrative only. A cross-dock is poorly suited to erratic, low-volume, or slow-moving items.

### Customer-Facing and Last-Mile Facilities

| Type | Function | Typical siting logic |
| --- | --- | --- |
| Retail store | Sales and often local inventory | Foot traffic, catchment area, competition (gravity or Huff-type models) |
| Ship-from-store node | Store inventory used for online order fulfillment | Existing store network, local stock accuracy |
| Dark store / micro-fulfillment center (MFC) | Small, urban, fulfillment-only site, often highly automated | Dense demand, delivery-time promises, rent and zoning |
| Last-mile delivery hub / urban consolidation center | Transfer from large vehicles to small vehicles, bikes, or couriers | Proximity to dense delivery zones, access restrictions |
| Pickup point / parcel locker | Customer-collected delivery location | Footfall, convenience, host availability |
| Service depot / field service base | Staging for technicians and parts | Response-time coverage |
| Mobile or pop-up node | Temporary facility for events or peaks | Flexibility, short-lease or non-permanent sites |

These nodes are usually **demand-capture** or **coverage** problems. Each added node reduces delivery distance but increases fixed cost and fragments inventory, which raises total stock needs.

### Reverse Logistics and Specialized Facilities

| Type | Function | Notes |
| --- | --- | --- |
| Returns processing center | Receives, inspects, grades, and routes returned goods | Needs grading capacity and disposition options (resale, refurbish, recycle) |
| Refurbishment / remanufacturing site | Restores used products to a like-new state | Closed-loop supply chains; reverse flows from many points |
| Recycling and material recovery facility | Separates and processes material | Environmental permits |
| Collection or consolidation point (reverse) | Gathers returns from many sources | Often co-located with existing nodes |
| Humanitarian relief depot / pre-positioned stockpile | Stores relief supplies for disasters | Hazard exposure, access under disruption, equity-based coverage |
| Military or defense logistics base | Supports operations and supply lines | Strategic and security criteria |
| Waste, hazardous, or other undesirable facility | Landfill, treatment, incineration | Obnoxious or semi-obnoxious location: maximize distance from sensitive areas (maxisum) |

Undesirable facilities reverse the usual objective: closeness to people is penalized, so models use maximin distance or weighted distance penalties instead of minimization of transport.

### Functional Characteristics Compared

| Facility | Inventory held | Throughput | Typical size | Labor intensity | Automation potential | Site features required |
| --- | --- | --- | --- | --- | --- | --- |
| Central DC | High | High | Very large | Moderate | High | Highway and rail access, large parcel |
| Regional DC | Medium | Medium to high | Large | Moderate | Medium to high | Regional road access, labor pool |
| Cross-dock | Very low | High | Medium, long and narrow | Moderate | Medium | Many dock doors, trailer yard |
| Fulfillment center | High (many SKUs) | High (many small orders) | Very large | High | High | Labor pool, parcel carrier access |
| Micro-fulfillment / dark store | Low to medium | Medium | Small | Moderate | High | Urban location, short lease |
| Parcel hub | Very low | Very high, peaked | Very large | Moderate | Very high | Airport or highway node |
| Intermodal terminal | Low | High | Very large | Low to moderate | Medium | Rail and road access, large yard |
| Cold storage | Medium | Medium | Medium to large | Moderate | Medium | Reliable power, refrigeration infrastructure |
| Returns center | Medium | Variable | Medium | High | Low to medium | Labor, outbound resale channels |

The ratings are qualitative generalizations, and individual facilities vary widely [Unverified: ranges differ by region and operator].

### Mapping Facility Type to Location Model

| Facility class | Typical model family | Main decision | Notes |
| --- | --- | --- | --- |
| Plants and single DCs | Weber, center of gravity | Coordinates for one facility | CoG gives a screening point |
| Multi-DC networks | Fixed-charge UFLP and CFLP, $p$-median | Which sites to open and the assignment | Number of facilities is an output of fixed-versus-transport trade-off |
| Emergency, service, and humanitarian | Covering (LSCP, MCLP), $p$-center | Coverage within time or distance standard | Equity and worst-case objectives |
| Hubs and cross-dock networks | $p$-hub median, hub-covering | Hub sites and flow routing | Hub discount factor $\alpha$ is central |
| Retail and competitive sites | Gravity and Huff-type, competitive location | Market capture | Demand depends on rival locations |
| Return and closed-loop nodes | Location with reverse flows | Collection and processing sites | Additional flow direction in the network |
| Undesirable facilities | Maxisum, maximin | Distance from sensitive areas | Opposite sign to the usual objective |
| Mixed networks | Multi-echelon, location-routing, location-inventory | Sites together with routes or stock | Interactions between tiers |

### Illustrative Network Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="Facility types across the supply chain echelons">
<title>Facility Types Across Supply Chain Echelons (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Facility Types Across Supply Chain Echelons (svg_diagram)</text>
<rect x="20" y="70" width="130" height="64" rx="6" fill="#ffe8cc" stroke="#9a5b00" stroke-width="1.5" />
<text x="85" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Suppliers</text>
<text x="85" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Supplier park, yard</text>
<rect x="190" y="70" width="130" height="64" rx="6" fill="#cfe8ff" stroke="#1f5f99" stroke-width="1.5" />
<text x="255" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Plants</text>
<text x="255" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Factory, assembly</text>
<rect x="360" y="70" width="130" height="64" rx="6" fill="#d8f3dc" stroke="#2d6a4f" stroke-width="1.5" />
<text x="425" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Central DC</text>
<text x="425" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Warehouse, port</text>
<rect x="530" y="70" width="130" height="64" rx="6" fill="#fff3bf" stroke="#946c00" stroke-width="1.5" />
<text x="595" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Regional DC</text>
<text x="595" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Cross-dock, hub</text>
<rect x="530" y="190" width="130" height="64" rx="6" fill="#ffd6d6" stroke="#9d2b2b" stroke-width="1.5" />
<text x="595" y="218" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Last-mile node</text>
<text x="595" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Micro-fulfillment</text>
<rect x="360" y="270" width="130" height="64" rx="6" fill="#e6ddff" stroke="#5a3d99" stroke-width="1.5" />
<text x="425" y="298" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Customers</text>
<text x="425" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Stores, homes, lockers</text>
<rect x="190" y="270" width="130" height="64" rx="6" fill="#f0f0f0" stroke="#555555" stroke-width="1.5" />
<text x="255" y="298" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Returns center</text>
<text x="255" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Reverse flow</text>
<line x1="150" y1="102" x2="188" y2="102" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<line x1="320" y1="102" x2="358" y2="102" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<line x1="490" y1="102" x2="528" y2="102" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<line x1="595" y1="134" x2="595" y2="188" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<line x1="530" y1="240" x2="492" y2="285" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<line x1="360" y1="302" x2="322" y2="302" stroke="#444444" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#a1)" />
<line x1="255" y1="270" x2="255" y2="136" stroke="#444444" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#a1)" />
</svg>

Solid arrows show forward flow and dashed arrows show reverse flow.

### Worked Example: Classifying and Choosing Facility Types

A retailer of mixed consumer goods must serve 4 metro regions. Annual volume is 40 million units: 60 percent fast movers (high volume, stable demand) and 40 percent slow movers (low volume, erratic demand). It also sells chilled items (10 percent of volume) and offers a 2-hour delivery option in one dense city.

| Requirement | Facility choice | Reason |
| --- | --- | --- |
| Fast movers from many suppliers to stores | Cross-dock or flow-through DC | Stable volume supports direct transfer with little storage |
| Slow movers | Central DC with pooled inventory | Pooling reduces safety stock for erratic demand |
| Chilled items | Temperature-controlled regional facility | Shelf life and cold-chain constraints |
| 2-hour urban delivery | Micro-fulfillment node or ship-from-store | Fast delivery needs a node inside the dense zone |
| Customer returns | Returns center co-located with the central DC | Reuses labor, space, and outbound resale channels |

A simple scoring script can encode the classification logic and flag the facility class for each product-flow profile.

**Example**

```python
def recommend_facility(daily_volume, demand_cv, shelf_life_days, delivery_hours):
    """Heuristic facility-type selector. Thresholds are illustrative, not standards."""
    if delivery_hours <= 3:
        return "micro-fulfillment / dark store"
    if shelf_life_days <= 10:
        return "temperature-controlled regional DC"
    if demand_cv < 0.4 and daily_volume >= 500:
        return "cross-dock / flow-through DC"
    if demand_cv >= 0.4:
        return "central DC with pooled inventory"
    return "regional DC"

flows = [
    ("fast movers",     800, 0.20, 365, 48),
    ("slow movers",      60, 1.10, 365, 72),
    ("chilled items",   150, 0.35,   7, 24),
    ("2-hour delivery",  40, 0.80, 365,  2),
]

for name, vol, cv, shelf, hrs in flows:
    print(f"{name}: {recommend_facility(vol, cv, shelf, hrs)}")
```

**Output**

```text
fast movers: cross-dock / flow-through DC
slow movers: central DC with pooled inventory
chilled items: temperature-controlled regional DC
2-hour delivery: micro-fulfillment / dark store
```

The thresholds are placeholders. Real decisions use cost models, service targets, and site availability, and the rule order matters because the first matching rule wins.

#### Pooling Check for Slow Movers

Suppose four regions each have weekly demand standard deviation $\sigma_d=50$ units for a slow-moving item, independent across regions, and lead time $L=4$ weeks with service factor $z=1.65$ (about 95 percent cycle service). Safety stock per location is $z\,\sigma_d\sqrt{L}=1.65\times 50\times 2=165$ units.

| Configuration | Safety stock calculation | Total safety stock |
| --- | --- | --- |
| Four regional stocks | $4\times 165$ | 660 units |
| One central stock ($\rho=0$) | $1.65\times(50\sqrt{4})\times\sqrt{4}=330$ | 330 units |

The central stock holds half as much, matching the factor $\sqrt{n}/n=1/\sqrt{4}=0.5$. A positive correlation $\rho$ between regions reduces this benefit, so the real saving is smaller.

### Selecting Facility Type: Decision Factors

| Factor | Pushes toward |
| --- | --- |
| Stable, high-volume flows | Cross-dock, flow-through DC |
| Erratic or slow-moving demand | Centralized stock, pooled inventory |
| Fast delivery promise | Forward nodes, micro-fulfillment, ship-from-store |
| High transport cost relative to storage cost | More, smaller, closer facilities |
| High fixed and inventory cost relative to transport | Fewer, larger, central facilities |
| Product requires special conditions | Specialized facility (cold, hazmat, bonded) |
| Uncertainty in volume or location | Leased, modular, or 3PL-operated capacity |
| Disruption exposure | Geographic dispersion, dual sites, buffer stock |
| Reverse flow share | Co-located or dedicated returns processing |

### Common Pitfalls

**Key Points**

- **Inconsistent terminology.** "Warehouse," "DC," "hub," and "terminal" are used differently across companies and regions. Define each term in the model documentation.
- **Single-label thinking.** Describing a site by one label hides hybrid roles, for example a DC with cross-dock and returns zones.
- **Ignoring facility-specific constraints.** Cold chain, hazmat, and customs facilities have siting rules (power, zoning, safety distances, proximity to border or port) that purely cost-based models miss.
- **Applying one model to every type.** A fixed-charge model fits DCs, but hubs need routing logic, retail needs demand capture, and undesirable facilities need an opposite objective.
- **Treating dwell time as secondary.** Dwell time determines whether inventory cost or handling cost dominates, so a mismatch between the chosen facility type and the product profile raises cost.
- **Overlooking the transition between types.** Converting a warehouse to a cross-dock, or adding a micro-fulfillment node, has capital and process change cost beyond the facility's steady-state economics.
- **Ignoring operator and ownership effects.** A 3PL-managed shared-user site has different flexibility and reversibility than an owned site.

**Conclusion**

Logistics facilities can be classified along several dimensions: primary function, echelon, dwell time, mode orientation, product handling, ownership, service role, and automation. The main families are production and supply nodes, storage and distribution facilities, transfer and hub facilities, customer-facing and last-mile nodes, and reverse and specialized facilities. Each family has a different cost structure, siting logic, and appropriate location model: Weber and center-of-gravity methods for single sites, fixed-charge and $p$-median models for DC networks, hub models for flow-through nodes, covering models for service and humanitarian depots, competitive models for retail, and maxisum models for undesirable facilities. The worked examples show that choosing the facility type comes first (flow-through for stable volume, pooled stock for erratic demand, micro-fulfillment for fast urban delivery), and that location modeling then follows from the type. A sound taxonomy keeps terminology precise, recognizes hybrids, and links each facility class to the data and model it requires.

**Related Topics**

- Warehouse and distribution center design and functions
- Cross-docking operations and synchronization
- Hub-and-spoke network design and $p$-hub median problems
- Intermodal terminals, dry ports, and freight villages
- Port and airport cargo terminal siting
- Cold chain and temperature-controlled facility requirements
- Hazardous materials storage regulation and zoning
- E-commerce fulfillment, micro-fulfillment, and dark stores
- Last-mile and urban consolidation centers
- Reverse logistics, returns processing, and closed-loop networks
- Humanitarian logistics depots and pre-positioning
- Undesirable (obnoxious) facility location models
- Center-of-gravity method and the Weber problem
- Fixed-charge facility location (uncapacitated and capacitated)
- Risk pooling and the square-root law for inventory
- Multi-echelon network design and location-inventory models
- Third-party logistics (3PL) and shared-user facility models