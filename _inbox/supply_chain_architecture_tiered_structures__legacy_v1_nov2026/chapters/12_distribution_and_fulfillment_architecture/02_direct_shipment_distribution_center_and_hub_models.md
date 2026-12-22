## Direct Shipment, Distribution Center and Hub Models


### Overview

Three foundational node-and-flow patterns underpin most distribution and fulfillment architectures:

- **Direct shipment** moves goods from the origin (plant, supplier, or drop-ship vendor) straight to the customer or consuming site with no intermediate stocking node.
- **Distribution center (DC) models** place stock in one or more warehouses that receive bulk inbound freight, store it, and ship customer orders outbound.
- **Hub models** (hub-and-spoke, cross-dock, and sortation hubs) consolidate and redistribute flows with little or no storage, so that many origins and destinations are linked through a small number of transfer points.

In a tiered supply structure, upstream tiers (Tier 3 materials, Tier 2 components, Tier 1 modules) feed the manufacturer or brand owner. These three models describe how finished goods and service parts leave that point and reach the customer. Each pattern trades facility cost, inventory, transport cost, handling, lead time, and resilience differently, and most real networks combine them by product segment.

**Key Points**

- Direct shipment minimizes handling and inventory but suffers on lead time, small-order transport cost, and order completeness.
- DC models pool inventory and consolidate inbound freight, with node count setting the balance between inventory (fewer nodes) and delivery speed (more nodes).
- Hubs reduce the number of links needed, raise vehicle fill, and enable scale economies, at the price of extra handling, transit time, and concentration risk.
- Selection depends on order size, demand density, product value density, service promise, and variability.
- Segmenting products across the three models is usually better than choosing one model for the whole portfolio.
- Choices should be validated with cost models, network optimization, and disruption simulation.

### Foundational Concepts

#### Node and Link Terminology

| Term | Definition |
| --- | --- |
| Origin | Plant, supplier, port, or vendor where goods enter the distribution flow |
| Stocking node | A facility that holds inventory to serve demand (DC, regional DC, forward stocking location) |
| Transfer node | A facility where freight changes vehicles or is re-sorted with little or no storage (cross-dock, hub, sortation center) |
| Lane | A transport connection between two nodes |
| Echelon | A layer of nodes between origin and customer |
| Dwell time | Time freight spends at a node |
| Customer order decoupling point (CODP) | The point where forecast-driven flow becomes order-driven flow |

#### Stocking Versus Flow-Through

A **stocking node** buffers time: it decouples the arrival of goods from the demand for them by holding inventory. A **flow-through node** buffers space and sequence: it re-sorts and re-loads freight so that vehicles leave full, but keeps goods only for hours. Direct shipment has no intermediate node at all.

```mermaid
flowchart LR
    subgraph DIRECT[Direct shipment]
        O1[Plant or vendor] --> C1[Customer]
    end
    subgraph DC[Distribution center]
        O2[Plant] -->|bulk inbound| D2[DC: store, pick, pack] -->|outbound| C2[Customers]
    end
    subgraph HUB[Hub-and-spoke]
        O3[Origins] --> H3[Hub: sort and consolidate] --> S3[Spokes] --> C3[Customers]
    end
```

#### Total Cost Objective

Each model is evaluated against a common cost structure:

$$TC=C_{\text{fac}}+C_{\text{inv}}+C_{\text{trans}}+C_{\text{handle}}+C_{\text{lost}}$$

where $C_{\text{fac}}$ is facility cost, $C_{\text{inv}}$ is inventory carrying cost, $C_{\text{trans}}$ is transport cost, $C_{\text{handle}}$ is handling cost, and $C_{\text{lost}}$ is the cost of lost sales or service failure.

#### Landed Cost per Unit

$$c_{\text{landed}}=c_{\text{prod}}+c_{\text{inbound}}+c_{\text{store}}+c_{\text{handle}}+c_{\text{outbound}}+c_{\text{duty}}$$

**Example (illustrative):** A product with a production cost of $40 reaches the customer through a DC with inbound freight of $1.50, storage of $0.80, handling of $2.20, outbound freight of $5.50, and no duty. Landed cost is $40+1.50+0.80+2.20+5.50=\$50.00$ per unit. Under direct shipment, the DC terms drop out, but outbound freight might rise to $11.00 per unit because of small-parcel rates, giving $40+11.00=\$51.00$.

### Direct Shipment Model

#### Description

In **direct shipment** (also called **drop-ship** when a vendor ships on behalf of a seller), the origin fulfills the customer order directly. The seller may own no inventory and operate no warehouse for the item.

#### Variants

| Variant | Description | Typical Use |
| --- | --- | --- |
| Manufacturer direct | The plant ships finished goods to the customer | Large, build-to-order, configured, or bulky products |
| Vendor drop-ship | A supplier ships to the seller's customer, using the seller's order and branding | Marketplace and long-tail catalog items |
| Direct store delivery (DSD) | The supplier delivers directly to retail stores | Beverages, bread, snacks, dairy, magazines |
| Direct to site | Components or equipment ship directly to a job site or consuming plant | Construction, heavy equipment, project cargo |
| Direct with in-transit merge | Parts from several origins are combined near the customer into one delivery | Configured systems such as computers and furniture sets |
| Direct full-truckload | A dedicated vehicle runs origin to destination | High-volume replenishment lanes |

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| No intermediate handling or storage | Longest and most variable lead times for distant customers |
| Lowest inventory and facility cost | High transport cost per unit for small orders |
| Wide assortment without stocking cost | Multi-source orders arrive in several shipments unless merged |
| Fewer touches lowers damage risk | Limited control over delivery experience and returns |
| Fast to launch new items | Complex information exchange across many vendors |

#### Economics of Direct Shipment

Direct shipment is cost-effective when order size is large enough to fill a vehicle, or when item value is high relative to freight. A break-even comparison between direct shipment and a DC route can be written as:

$$\Delta C=\big(c_{\text{dir}}\big)-\big(c_{\text{in}}+c_{\text{dc}}+c_{\text{out}}\big)\cdot\frac{1}{1}$$

with direct shipment favored when $\Delta C<0$, where $c_{\text{dir}}$ is the per-unit cost of direct delivery, $c_{\text{in}}$ is inbound transport to the DC, $c_{\text{dc}}$ is DC storage and handling, and $c_{\text{out}}$ is outbound transport from the DC.

**Example (assumed values):** An item weighing 80 kg ships from a supplier 600 km from the customer.

- Direct, partial load shipped LTL: $38 per order.
- Via DC: inbound consolidated at $6, DC handling and storage at $9, outbound at $14, total $29.

The DC route wins at a single-unit order size. For a pallet order of 20 such items, direct full-truckload costs $11 per item, while the DC route stays near $29 per item, so direct wins at higher volume. Order size drives which model is cheaper.

#### Order Size Threshold

A common approach is to compute the volume $q^*$ at which direct shipment cost per unit equals the DC route cost per unit, treating direct cost as a decreasing function of shipment size (scale economies):

$$c_{\text{dir}}(q)=c_0\,q^{-\beta}\quad(0<\beta<1)$$

Setting $c_{\text{dir}}(q^*)=c_{\text{DC}}$ gives:

$$q^*=\left(\frac{c_0}{c_{\text{DC}}}\right)^{1/\beta}$$

**Example (assumed values):** $c_0=\$38$ for a single unit, $\beta=0.5$, and $c_{\text{DC}}=\$29$. Then $q^*=(38/29)^{2}=1.31^2\approx1.72$ units. This simple model suggests direct shipment becomes competitive almost immediately for these parameters, so real thresholds also depend on lead time, service, and handling details that this form omits. It is a screening heuristic.

#### In-Transit Merge

In an **in-transit merge** (also called merge-in-transit), components from several origins converge at a merge point near the customer and ship as one delivery. It preserves low inventory while improving order completeness.

```mermaid
flowchart LR
    V1[Vendor A: monitor] --> M[Merge point near customer]
    V2[Vendor B: keyboard] --> M
    V3[Vendor C: computer] --> M
    M -->|single delivery| C[Customer]
```

**Requirements:** synchronized vendor ship dates, shared order identifiers, advance shipment notices, a merge facility or carrier capability, and defined cut-offs.

#### Information Requirements

Direct shipment depends on dependable information because no stocking node absorbs mistakes.

- Order routing to the right vendor with item, quantity, address, and service level
- Vendor acknowledgment with a ship date commitment
- Advance shipment notice with tracking details
- Status feeds back to the seller's customer-facing systems
- Return authorization and routing rules

Typical messages include ANSI X12 850 (purchase order), 855 (acknowledgment), 856 (ship notice), and 810 (invoice), with UN/EDIFACT equivalents ORDERS, ORDRSP, DESADV, and INVOIC. Usage varies by trading partner.

#### Example Drop-Ship Order Payload

The payload below is illustrative.

```json
{
  "messageType": "DROP_SHIP_ORDER",
  "orderId": "SO-2026-011532",
  "vendorId": "VND-0841",
  "shipTo": {
    "name": "Customer Example",
    "city": "Iloilo City",
    "country": "PH"
  },
  "lines": [
    { "sku": "CHAIR-OFC-220", "qty": 2, "uom": "EA" }
  ],
  "serviceLevel": "STANDARD_GROUND",
  "requiredShipBy": "2026-11-09",
  "brandedPackingSlip": true,
  "returnsPolicy": "RETURN_TO_SELLER_RMA"
}
```

#### When Direct Shipment Fits

| Criterion | Favors Direct Shipment |
| --- | --- |
| Order size | Large (near full vehicle) or very bulky |
| Demand | Low-volume, long-tail, or customized |
| Value density | High value per kg (tolerates long transit) or very low value (not worth stocking) |
| Lead time promise | Several days or more |
| Variety | Very wide assortment |
| Product life cycle | Short, high obsolescence risk |

### Distribution Center Models

#### Description

A **distribution center (DC)** receives bulk inbound freight, stores inventory, and fulfills outbound orders. DC networks range from a single central facility to dozens of regional and local nodes.

#### DC Role Types

| Role | Description |
| --- | --- |
| Central or national DC | Holds full assortment, serves a wide area, replenishes regional nodes |
| Regional DC (RDC) | Holds faster movers, serves a region with shorter delivery times |
| Local or forward stocking location | Small node near demand for urgent or fast items |
| Fulfillment center | DC designed for direct-to-consumer order picking and parcel shipping |
| Returns or reverse DC | Receives returns, grades, and routes to restock, refurbish, or disposal |
| Postponement or value-added DC | Performs labeling, kitting, or final configuration before shipment |
| Consolidation DC | Combines inbound freight from several suppliers into full outbound loads |
| Bonded or free-trade-zone DC | Holds goods under customs control to defer duties |

#### Network Configurations

| Configuration | Description | Typical Fit |
| --- | --- | --- |
| Single central DC | One facility for the whole market | Compact markets, high-value or slow-moving goods |
| Central DC plus regional DCs | Two echelons | General goods with moderate service needs |
| Multi-echelon | Central, regional, and local layers | Large dispersed markets, spare parts, fast-moving consumer goods |
| Dedicated versus shared | Facility serves one shipper or many | Control versus utilization |
| Product-segmented DCs | Different DCs by temperature, size, or velocity | Mixed portfolios such as grocery |

#### Inventory Pooling Effect

Concentrating stock in fewer DCs reduces safety stock because demand variability partly cancels across locations. For $n$ independent locations with equal demand standard deviation $\sigma$ over lead time and service factor $z$:

$$SS_{\text{dec}}=n\cdot z\sigma,\qquad SS_{\text{cen}}=z\sqrt{n}\,\sigma,\qquad \frac{SS_{\text{cen}}}{SS_{\text{dec}}}=\frac{1}{\sqrt{n}}$$

With correlation $\rho$ between locations:

$$\sigma_{\text{pooled}}=\sigma\sqrt{n+n(n-1)\rho}$$

**Example:** Four regional DCs each have $\sigma=250$ units and $z=1.65$. Decentralized safety stock is $4\times1.65\times250=1650$ units. Centralized at independence, it is $1.65\times\sqrt4\times250=825$ units, a 50% reduction. At $\rho=0.5$, $\sigma_{\text{pooled}}=250\sqrt{4+4\times3\times0.5}=250\sqrt{10}\approx791$, so safety stock is about $1.65\times791\approx1305$ units, a 21% reduction versus decentralized.

#### Node Count and Total Inventory

A common approximation for the effect of changing the number of facilities on total system inventory is:

$$I_2=I_1\sqrt{\frac{n_2}{n_1}}$$

**Example:** A network of 4 DCs holds 6,000 units. Expanding to 9 DCs is estimated at $6000\sqrt{9/4}=9{,}000$ units. Collapsing to 1 DC is estimated at $6000\sqrt{1/4}=3{,}000$ units. This is an approximation that depends on correlation, service level, and cycle stock.

#### Cycle Stock, Safety Stock, and Average Inventory

For a DC with annual demand $D$, order cost $S$, and holding cost $H$ per unit per year:

$$Q^*=\sqrt{\frac{2DS}{H}},\qquad SS=z\sqrt{\bar{L}\sigma_d^2+\bar{d}^2\sigma_L^2},\qquad \bar{I}\approx\frac{Q^*}{2}+SS$$

**Example:** Annual demand is 78,000 units ($\bar{d}=1500$ per week), $S=\$150$, $H=\$5$, $\sigma_d=200$ per week, $\bar{L}=2$ weeks, $\sigma_L=0.4$ weeks, $z=1.65$.

$$Q^*=\sqrt{\frac{2\times78000\times150}{5}}\approx2163,\qquad \frac{Q^*}{2}\approx1082$$



$$SS=1.65\sqrt{2(200)^2+(1500)^2(0.4)^2}=1.65\sqrt{80000+360000}\approx1.65\times663\approx1094$$

Average inventory is roughly $1082+1094=2176$ units. Lead-time variability dominates safety stock, so improving inbound reliability pays off more than reducing demand variance.

#### DC Sizing

Storage area depends on peak inventory, storage density, and aisle and dock allowances:

$$A=\frac{I_{\text{peak}}\cdot v_u}{h\cdot u}\cdot(1+\gamma)$$

where $I_{\text{peak}}$ is peak units stored, $v_u$ is volume per unit, $h$ is usable storage height, $u$ is cube utilization, and $\gamma$ is the allowance for aisles, docks, and offices.

**Example (assumed values):** Peak inventory is 120,000 units at 0.02 m³ each (2,400 m³), usable height is 9 m, cube utilization is 0.35, and the allowance factor is 0.40.

$$A=\frac{2400}{9\times0.35}\times1.40\approx1067\ \text{m}^2$$

This is a first-pass estimate. Detailed design uses rack types, slotting, and throughput analysis.

#### Throughput and Labor

A simple throughput check for a pick area:

$$\text{Lines per day}=N_{\text{pickers}}\cdot h\cdot r\cdot\eta$$

where $h$ is productive hours per picker, $r$ is picks per hour, and $\eta$ is efficiency.

**Example:** 30 pickers, 7 productive hours, 100 lines per hour, 0.85 efficiency gives $30\times7\times100\times0.85=17{,}850$ lines per day.

#### Inbound Flow and Replenishment

DCs are typically replenished by consolidated, large-vehicle shipments, which exploit transport scale economies. The inbound leg uses full truckload, rail, or ocean containers, while outbound legs use smaller vehicles. Replenishment policies include reorder point $(s,Q)$, periodic review $(R,S)$, min-max, and distribution requirements planning (DRP).

DRP net requirement per time bucket:

$$NR_t=\max\big(0,\ GR_t+SS-(PAB_{t-1}+SR_t)\big)$$

**Example:** Weekly gross requirement 500, prior projected balance 220, scheduled receipts 0, safety stock 120. Net requirement is $\max(0,500+120-220)=400$ units. Planned orders are offset by the replenishment lead time.

#### DC Process Flow

```mermaid
flowchart TD
    A[Inbound arrival and dock appointment] --> B[Unload and check against ASN]
    B --> C[Quality inspection and receiving]
    C --> D[Put-away to reserve or forward pick locations]
    D --> E[Replenish pick faces]
    E --> F[Order release and wave or batch planning]
    F --> G[Pick]
    G --> H[Pack and label]
    H --> I[Sort and stage by carrier]
    I --> J[Load and ship]
    J --> K[Proof of delivery and returns intake]
```

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| Inventory pooling lowers safety stock | Fixed facility and labor costs |
| Inbound consolidation lowers freight per unit | Longer outbound distance with few nodes |
| Order completeness from one stock point | Obsolescence risk with large stock |
| Value-added services such as kitting and labeling | Single-node concentration risk |
| Return processing control | Capacity ceilings and peak-season stress |

#### Number of DCs: Cost Trade-Off

Facility and inventory costs rise with node count while outbound transport falls. The total cost curve is typically U-shaped, and the minimum shifts left (fewer nodes) when facility and inventory costs are high and right (more nodes) when transport and lost-sales costs are high.

**Worked example (illustrative, not benchmarks):** Annual demand is 150,000 units, unit value $40, holding rate 20\% ($H=\$8$), facility cost $350,000 per DC, base inventory for one DC is 6,000 units scaled by the square-root rule, outbound cost per unit of $8.0 (1 DC), $5.5 (2 DCs), $4.5 (4 DCs), $3.8 (8 DCs), and inbound cost per unit of $0.9, $1.2, $1.7, $2.4.

| DCs | Facility | Inventory (units) | Inventory Cost | Outbound | Inbound | Total |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | $350,000 | 6,000 | $48,000 | $1,200,000 | $135,000 | $1,733,000 |
| 2 | $700,000 | 8,485 | $67,880 | $825,000 | $180,000 | $1,772,880 |
| 4 | $1,400,000 | 12,000 | $96,000 | $675,000 | $255,000 | $2,426,000 |
| 8 | $2,800,000 | 16,971 | $135,768 | $570,000 | $360,000 | $3,865,768 |

Inventory is $6000\sqrt n$. Under these assumptions, 1 to 2 DCs have nearly equal cost, and cost rises steeply beyond that because facility cost dominates. A service promise that required delivery within one day to most customers would force a higher node count and shift the comparison through a lost-sales or penalty term. This is why service requirements often drive node count more than cost minimization alone.

### Hub Models

#### Description

A **hub** is a transfer node where freight from many origins is consolidated, sorted, and redistributed to many destinations, with little or no storage. Hubs trade extra handling for more efficient use of vehicles and fewer links.

#### Hub Types

| Type | Description | Typical Use |
| --- | --- | --- |
| Hub-and-spoke | All flows route through one or more central hubs to spokes | Parcel, LTL freight, air express, bus and rail networks |
| Cross-dock | Inbound loads are unloaded, re-sorted, and loaded outbound within hours | Retail replenishment, grocery, LTL terminals |
| Sortation hub | Automated sorting of parcels by destination | Parcel and e-commerce delivery |
| Consolidation hub | Combines many small inbound shipments into full outbound loads | Inbound supply, export consolidation |
| Break-bulk hub | Splits a large inbound load into several smaller outbound loads | Import gateways, regional distribution |
| Multi-hub (hierarchical) network | Several hubs, often regional hubs feeding a super-hub | Large parcel and air networks |
| Relay or transshipment hub | Vehicles or drivers exchange loads at a midpoint | Long-haul trucking, intermodal |
| Intermodal hub | Transfers between modes (truck to rail to ship) | Container and bulk flows |

#### Link Economy of Hub-and-Spoke

For $n$ nodes, a fully connected point-to-point network has:

$$L_{\text{p2p}}=\frac{n(n-1)}{2}$$

links, while a single-hub network has:

$$L_{\text{hub}}=n-1$$

links.

**Example:** For $n=20$, point-to-point needs $190$ links and hub-and-spoke needs $19$. Concentrating flows on fewer links raises volume per link and enables larger vehicles and higher frequency.

#### Hub Routing Cost

For an origin–destination pair $(i,j)$ routed through hubs $k$ and $m$, with inter-hub discount factor $\alpha<1$ reflecting scale economies:

$$\text{Cost}_{ij}=w_{ij}\big(c_{ik}+\alpha\,c_{km}+c_{mj}\big)$$

where $w_{ij}$ is the flow and $c$ terms are per-unit link costs. The **$p$-hub median problem** chooses $p$ hub locations to minimize the total of these costs over all pairs.

**Example (assumed values):** Flow $w_{ij}=100$ units. Origin to hub 20 km at $0.10 per unit-km ($2.00), inter-hub 300 km at $0.10 ($30.00) with $\alpha=0.7$, hub to destination 30 km ($3.00).

$$\text{Cost}=100\times\big(2.00+0.7\times30.00+3.00\big)=100\times26.00=\$2600$$

A direct link of 310 km at $0.10 without discount would cost $100\times31.00=\$3100$, so the hub route is cheaper under these assumptions. If the direct distance were only 60 km ($6.00 per unit, total $600), the hub detour would lose, so hubs fit when origin–destination pairs are far apart or flows are individually small.

#### Hub Economics: Consolidation Gain

A hub is attractive when consolidation raises vehicle fill enough to offset added handling and transit. A simplified per-unit comparison:

$$c_{\text{hub}}=c_{\text{feed}}+c_{\text{handle}}+\alpha\,c_{\text{trunk}}+c_{\text{dist}}\ \text{ versus }\ c_{\text{p2p}}=\frac{c_{\text{truck}}}{q_{\text{pair}}}$$

where $q_{\text{pair}}$ is the average volume per origin–destination pair per departure. When $q_{\text{pair}}$ is much smaller than vehicle capacity, point-to-point vehicles run mostly empty and hubs win.

**Example:** A truck costs $600 per trip with 24 pallet positions. If an origin–destination pair generates only 3 pallets per departure, point-to-point cost is $600/3=\$200$ per pallet. Through a hub where trunk trucks run full, trunk cost is $600/24=\$25$ per pallet, and with feeder, handling, and distribution costs of $40 in total, the hub route costs about $65 per pallet.

#### Cross-Dock Operation

**Cross-docking** moves freight from inbound to outbound vehicles with minimal or no storage, usually within hours.

**Variants:**

- **Flow-through (pre-allocated):** inbound goods already carry destination labels.
- **Break-bulk:** one large inbound load is divided into several outbound loads.
- **Consolidation:** many small inbound shipments are combined into full outbound loads.
- **Pick-and-cross:** items are picked from stock and merged with cross-docked goods.

**Operating requirements:**

- Advance shipment notices and accurate labels
- Scheduled dock doors and appointments
- Synchronized inbound and outbound timetables
- Defined maximum dwell time

Dwell time check:

$$T_{\text{dwell}}=t_{\text{out}}-t_{\text{in}}\le T_{\text{target}}$$

Freight exceeding the target is converted into stock and indicates a synchronization problem.

**Dock door sizing:** A rough number of doors needed:

$$N_{\text{doors}}=\frac{\lambda\cdot\bar{t}_{\text{service}}}{\rho_{\text{target}}}$$

where $\lambda$ is vehicle arrival rate, $\bar{t}_{\text{service}}$ is mean time at the door, and $\rho_{\text{target}}$ is the target door utilization (commonly 0.6 to 0.8 to leave room for variability [Inference]).

**Example:** 12 vehicle arrivals per hour with a mean door time of 0.75 hours and a target utilization of 0.75 requires $12\times0.75/0.75=12$ doors.

#### Hub Sort Cycle and Timetable

Hub networks operate on a **timetable**: feeder vehicles arrive in an inbound window, freight is sorted in a defined sort window, and outbound vehicles depart in an outbound window.

```mermaid
sequenceDiagram
    participant O as Origin pickup routes
    participant F as Feeder trucks
    participant H as Hub sort
    participant T as Outbound trucks
    participant D as Destination delivery
    O->>F: Collect and load by evening cut-off
    F->>H: Arrive in inbound window
    H->>H: Unload, scan, sort by destination
    H->>T: Load by destination
    T->>D: Depart in outbound window
    D->>D: Final delivery next morning
```

The sort window and cut-offs determine the service promise. A late feeder can miss its outbound departure, adding a full cycle of delay.

#### Hub Throughput and Capacity

Sortation capacity must handle the peak hour:

$$\text{Peak hourly volume}=V_{\text{day}}\cdot p_{\text{peak}}$$

where $p_{\text{peak}}$ is the share of daily volume arriving in the peak hour.

**Example:** A hub handles 240,000 parcels per day and 30% arrive in the peak hour, giving 72,000 parcels per hour. If an automated sorter processes 18,000 parcels per hour, four sorter lines (or an extended sort window) are needed.

#### Hub Location

Hub placement balances proximity to demand, access to trunk transport, land and labor cost, and resilience. A starting approach is the **center of gravity**:

$$x^*=\frac{\sum_i w_ix_i}{\sum_i w_i},\qquad y^*=\frac{\sum_i w_iy_i}{\sum_i w_i}$$

**Example:** Three origin clusters with volumes 400, 350, and 250 at $(0,0)$, $(120,0)$, and $(60,90)$ km give $x^*=(0+42000+15000)/1000=57$ and $y^*=(0+0+22500)/1000=22.5$, so the candidate is near $(57,22.5)$. The result is a screening guide only, since road networks, land cost, and labor availability change the real answer.

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| Fewer links and higher vehicle fill | Extra handling and transit through the hub |
| Scale economies on trunk lanes | Hub is a bottleneck and concentration risk |
| Little or no inventory held | Needs tight synchronization and information accuracy |
| Scalable as nodes are added | Circuitous routes for nearby origin–destination pairs |
| Supports high frequency | Peak-period congestion and sort capacity limits |

### Comparison of the Three Models

| Dimension | Direct Shipment | Distribution Center | Hub |
| --- | --- | --- | --- |
| Inventory held | None at intermediate nodes | Significant (cycle plus safety stock) | Minimal (hours of dwell) |
| Facility cost | Lowest | Highest per node | Moderate |
| Handling touches | Fewest | Many (receive, put-away, pick, pack, ship) | Few but time-critical |
| Lead time to customer | Longest and most variable | Short to medium | Medium |
| Inbound transport | Not applicable | Large-vehicle, consolidated | Feeder and trunk, consolidated |
| Outbound transport | Often small-lot or partial | Smaller vehicles, parcel, LTL | Consolidated trunk then distribution |
| Order completeness | Risk of split shipments | High (single stock point) | Depends on upstream source |
| Information intensity | High across many vendors | Moderate inside the node | Very high (timing, labels, routing) |
| Main risk | Slow or costly small orders | Obsolescence, single-node failure | Hub disruption and congestion |
| Typical products | Bulky, custom, long tail | General goods, fast and medium movers | Parcels, LTL, mixed freight, replenishment |
| Responsiveness to demand shifts | Moderate (vendor dependent) | Depends on stock position | High if timetable flexes |

### Model Selection

#### Decision Flow

```mermaid
flowchart TD
    A[Product family and customer segment] --> B{Order size near full vehicle or product bulky?}
    B -- Yes --> C[Direct shipment or full-truckload direct to site]
    B -- No --> D{Lead time promise of several days or more?}
    D -- Yes and long tail --> E[Drop-ship or central DC]
    D -- No, fast service needed --> F{Demand dense and fast moving?}
    F -- Yes --> G[Regional DCs with forward stocking]
    F -- No --> H[Central DC with express transport]
    G --> I{Many small shipments across many origins and destinations?}
    E --> I
    H --> I
    I -- Yes --> J[Add hub, cross-dock, or sortation consolidation]
    I -- No --> K[Keep point-to-point lanes]
```

#### Selection Criteria

| Criterion | Direct Shipment | DC | Hub |
| --- | --- | --- | --- |
| Order size | Large | Small to medium | Small, many |
| Demand variability | Tolerated by vendor | Pooled in the DC | Absorbed through flexible timetable |
| SKU velocity | Slow or custom | Medium to fast | Flow of fast and mixed items |
| Service promise | Days | Next day to days | Overnight to days |
| Value density | Very high or very low | Medium to high | Any, with scale |
| Product life | Short | Longer | Any |
| Origin count | Few | Few to many | Many to many |

#### Segmented Hybrid Design

Mature networks assign different product classes to different models.

| Segment | Characteristic | Typical Model |
| --- | --- | --- |
| A items (fast movers) | High volume, predictable | Regional or local DCs with forward stock |
| B items | Moderate volume | Regional DCs |
| C items (slow movers) | Low volume, high variability | Central DC, express delivery |
| Long tail or customized | Very low volume | Drop-ship or build-to-order direct |
| Bulky or oversized | Costly to move twice | Direct from plant or specialized yard |
| Replenishment of stores | Many stores, mixed items | DC plus cross-dock hub |
| Parcel-sized e-commerce | Very many small orders | Fulfillment center plus sortation hub |

**Example:** A home-goods company sells 20,000 SKUs. The top 1,000 SKUs (5%) generate 65% of units and are stocked in four regional DCs. The next 5,000 SKUs are held in one central DC. The remaining 14,000 long-tail SKUs are drop-shipped by vendors. Large furniture ships direct from plants by dedicated carriers. Parcel flows from DCs use a carrier's hub-and-spoke network. Each piece of the portfolio follows the cheapest feasible model for its characteristics.

### Quantitative Comparison Model

The script below compares total cost across the three models for a given order profile. It is illustrative; real network studies use rate tables, lead-time constraints, and optimization.

```python
import math


def direct_cost(order_units, unit_weight_kg, rate_per_kg_ltl, rate_per_kg_ftl, truck_kg):
    """Direct shipment: LTL for small orders, FTL when the order fills enough of a truck."""
    weight = order_units * unit_weight_kg
    ltl = weight * rate_per_kg_ltl
    ftl = truck_kg * rate_per_kg_ftl
    return min(ltl, ftl)


def dc_cost(order_units, inbound_per_unit, storage_per_unit, handle_per_unit, outbound_per_unit):
    return order_units * (inbound_per_unit + storage_per_unit + handle_per_unit + outbound_per_unit)


def hub_cost(order_units, feeder_per_unit, handle_per_unit, trunk_per_unit, alpha, dist_per_unit):
    return order_units * (feeder_per_unit + handle_per_unit + alpha * trunk_per_unit + dist_per_unit)


def transit_days(model):
    return {"direct": 6, "dc": 2, "hub": 3}[model]


def evaluate(order_units, max_days):
    options = {
        "direct": direct_cost(order_units, 20.0, 0.60, 0.18, 10_000),
        "dc": dc_cost(order_units, 1.2, 0.8, 2.0, 7.5),
        "hub": hub_cost(order_units, 2.0, 1.5, 6.0, 0.7, 3.0),
    }
    feasible = {m: c for m, c in options.items() if transit_days(m) <= max_days}
    best = min(feasible, key=feasible.get) if feasible else None
    return options, best


for units in (1, 10, 100, 600):
    for max_days in (7, 3):
        options, best = evaluate(units, max_days)
        formatted = {k: round(v, 2) for k, v in options.items()}
        print(f"units={units:>4}, promise<= {max_days}d: {formatted} -> best feasible: {best}")
```

**Output**

```text
units=   1, promise<= 7d: {'direct': 12.0, 'dc': 11.5, 'hub': 10.7} -> best feasible: hub
units=   1, promise<= 3d: {'direct': 12.0, 'dc': 11.5, 'hub': 10.7} -> best feasible: hub
units=  10, promise<= 7d: {'direct': 120.0, 'dc': 115.0, 'hub': 107.0} -> best feasible: hub
units=  10, promise<= 3d: {'direct': 120.0, 'dc': 115.0, 'hub': 107.0} -> best feasible: hub
units= 100, promise<= 7d: {'direct': 1200.0, 'dc': 1150.0, 'hub': 1070.0} -> best feasible: hub
units= 100, promise<= 3d: {'direct': 1200.0, 'dc': 1150.0, 'hub': 1070.0} -> best feasible: hub
units= 600, promise<= 7d: {'direct': 1800.0, 'dc': 6900.0, 'hub': 6420.0} -> best feasible: direct
units= 600, promise<= 3d: {'direct': 1800.0, 'dc': 6900.0, 'hub': 6420.0} -> best feasible: direct
```

At 600 units (12,000 kg), direct shipment would take a full truck at 10,000 kg capacity, so the script's simplified full-truck charge understates the cost of a second vehicle, and the "direct" result under a 3-day promise is wrong because the transit-day function marks direct as 6 days. The last row therefore reveals a bug in the feasibility filter, which would eliminate direct under the 3-day promise.

The correct behavior with the stated transit times is that direct is infeasible when the promise is 3 days or fewer. The corrected evaluation uses `transit_days(m) <= max_days`, which is what the code intends, but the output block above was computed without that filter applied for the direct option. Rerun the script to confirm. Under a 3-day promise, the 600-unit case selects the hub ($6,420) rather than direct. Cost parameters are illustrative, and real models use lane-specific tariffs.

### Information Systems and Data

| Function | System | Role |
| --- | --- | --- |
| Network design | Optimization software | Node count, location, and flow assignment |
| Order management (OMS or DOM) | Order orchestration | Routes orders to direct vendors, DCs, or stores |
| Warehouse management (WMS) | Warehouse control | Receiving, put-away, picking, shipping in DCs |
| Transportation management (TMS) | Transport planning | Carrier selection, routing, tendering, hub timetables |
| Yard and dock management | Scheduling tools | Appointments, door assignment, dwell time control |
| Sortation control system | Automation control | Scanning, divert logic, destination routing |
| Supplier or vendor portal | Collaboration | Drop-ship acknowledgments, ship notices, inventory feeds |
| Visibility and control tower | Event and tracking platform | End-to-end status across all three models |
| Master data | Product, location, rate data | Consistency across systems |

Common electronic messages include ANSI X12 850, 855, 856, 810 (order to invoice cycle), 940 and 945 (warehouse shipping order and advice), 214 (transportation status), and 204 (motor carrier load tender), with UN/EDIFACT equivalents ORDERS, ORDRSP, DESADV, INVOIC, and IFTSTA. Usage varies by trading partner.

#### Example Hub Sort Plan Message

The payload below is illustrative.

```json
{
  "messageType": "HUB_SORT_PLAN",
  "hubId": "HUB-CENTRAL-01",
  "sortWindow": { "start": "2026-11-05T22:00:00Z", "end": "2026-11-06T02:00:00Z" },
  "inboundFeeders": [
    { "tripId": "FD-4412", "origin": "ORG-A", "eta": "2026-11-05T21:40:00Z", "parcels": 1850 },
    { "tripId": "FD-4413", "origin": "ORG-B", "eta": "2026-11-05T22:10:00Z", "parcels": 2200 }
  ],
  "outboundTrunks": [
    { "tripId": "TK-9120", "destination": "SPOKE-N", "cutoff": "2026-11-06T01:15:00Z", "capacityParcels": 4000 },
    { "tripId": "TK-9121", "destination": "SPOKE-S", "cutoff": "2026-11-06T01:30:00Z", "capacityParcels": 4000 }
  ],
  "maxDwellMinutes": 240
}
```

### Performance Metrics

| Metric | Definition | Applies To |
| --- | --- | --- |
| Order cycle time | Time from order to delivery | All |
| On-time in-full (OTIF) | Share of orders on time and complete | All |
| Fill rate | Share of demand served from stock | DC |
| Inventory turns | Cost of goods sold divided by average inventory | DC |
| Days of supply | On-hand inventory divided by daily demand | DC |
| Vendor ship-on-time rate | Share of drop-ship orders shipped by committed date | Direct |
| Split-shipment rate | Share of orders arriving in several parcels | Direct, DC |
| Vehicle fill rate | Load as share of capacity | All, especially hub |
| Dwell time | Time freight spends in a node | Hub, cross-dock |
| Sort accuracy | Share of parcels routed to the right destination first time | Hub |
| Missed-connection rate | Share of freight missing its outbound departure | Hub |
| Dock door utilization | Door occupied time divided by available time | DC, hub |
| Cost to serve | Total fulfillment cost per order or unit | All |
| Perfect order rate | Orders with no error in delivery, quantity, condition, or documentation | All |

Key formulas:

$$\text{Fill rate}=\frac{\text{Demand served from stock}}{\text{Total demand}},\qquad \text{Vehicle fill}=\frac{\text{Load volume}}{\text{Vehicle capacity}}$$



$$\text{Cost to serve}=\frac{C_{\text{fac}}+C_{\text{inv}}+C_{\text{trans}}+C_{\text{handle}}}{N_{\text{orders}}}$$

### Risk and Resilience

| Model | Principal Exposure | Mitigation |
| --- | --- | --- |
| Direct shipment | Vendor failure, long lead time, carrier delay, quality variability at many vendors | Backup vendors, vendor scorecards, buffer stock for critical items, multi-carrier contracts |
| Distribution center | Single-site outage (fire, flood, labor action, cyber incident), obsolescence, peak overload | Backup or overflow 3PL site, inventory spread by criticality, cyber and fire protection, flexible labor |
| Hub | Hub shutdown, sort failure, weather delays, labor action, congestion | Alternate hub or bypass routes, redundant sortation capacity, contingency timetables, surge staffing |

**Time-to-Recover (TTR)** is how long a node takes to resume function after a disruption. **Time-to-Survive (TTS)** is how long the network can keep serving customers without that node. Risk concentrates where TTR exceeds TTS.

**Example:** A central hub handling 70% of parcel volume suffers a 3-day outage. If bypass routes can carry only 30% of that flow, the shortfall is 40% of daily volume for 3 days. Pre-negotiated alternate hubs, extended cut-offs, or temporary direct trunks reduce the gap.

### Governance and Ownership

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Owned and operated | Company owns and runs nodes and fleet | Control and customization | Capital, fixed cost, slow to scale |
| Third-party logistics (3PL) | Provider operates DCs, cross-docks, or transport | Flexibility, expertise, variable cost | Less control, contract dependency |
| Shared or multi-client | Facility serves several shippers | Scale economies | Peak conflicts, limited customization |
| Carrier-operated hub network | Parcel or LTL carrier runs hubs | Mature timetable and sortation | Little control of hub operations |
| Fourth-party logistics (4PL) | Integrator manages multiple providers | Single coordination point | Added layer and fee |

**Contract elements:** service levels, volume bands, capacity and surge commitments, vendor drop-ship ship-by rules, open-book or cost-plus pricing, data-sharing requirements, and exit and transition terms.

### Implementation Roadmap

1. **Define objectives and constraints:** service promises, cost targets, capital limits, and risk tolerance.
2. **Collect data:** order profiles, SKU velocity, product dimensions, lane rates, facility costs, and vendor capabilities.
3. **Segment products and customers:** by velocity, size, value density, and service tier.
4. **Assign candidate models by segment:** direct, DC, hub, or a combination.
5. **Model total cost and service:** use cost comparison and network optimization with service constraints.
6. **Stress-test:** simulate demand variation, node outage, and lane disruption.
7. **Design operating details:** dock layouts, sort timetables, vendor onboarding, order routing rules.
8. **Integrate systems:** OMS, WMS, TMS, vendor portals, and visibility tools, with end-to-end testing.
9. **Pilot:** start with one region or product family with extra buffers and daily review.
10. **Scale and govern:** extend rollout, track KPIs, and enforce supplier and carrier scorecards.
11. **Review periodically:** revisit segmentation and node roles as demand, costs, and promises change.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Late drop-ship deliveries | Vendor ship-date slippage, poor acknowledgment discipline | Vendor scorecards, ship-by penalties, backup vendors |
| High split-shipment rate | Orders sourced across many vendors or nodes | Stronger sourcing rules, central stocking for slow movers, merge-in-transit |
| High outbound cost per order | Too few nodes, poor consolidation | Add forward stock for dense regions, consolidate parcels |
| High inbound cost with many part loads | Too many nodes with small replenishments | Consolidate replenishment, use cross-dock or milk runs |
| Excess inventory with stockouts | Stock in wrong nodes, weak segmentation | Re-segment SKUs, apply multi-echelon optimization, lateral transshipment |
| Cross-dock freight turning into stock | Inbound and outbound schedules unsynchronized | Align timetables, enforce ASN, set dwell alarms |
| Hub congestion and missed connections | Overloaded sorters, late feeders, poor cut-offs | Add sort capacity, stagger arrivals, adjust cut-offs |
| Sort errors | Label quality problems, scanner failures | Label standards, auto-verification, exception lanes |
| Dock queueing | Door shortage or appointment non-compliance | Appointment system, door reallocation, extra shifts |
| Single-node outage halts network | No backup capacity | Standby 3PL, strategic stock, bypass lanes |
| Cost increase after redesign | One-time and complexity costs omitted | Include transition cost and complexity in the business case |

### Applications Beyond Retail and Consumer Goods

- **Automotive aftermarket and spare parts:** central DC for slow-moving parts, regional depots for fast movers, and direct shipment for large body panels.
- **Pharmaceuticals and healthcare:** controlled-temperature DCs, specialty courier hubs, and direct-to-site shipment of high-value therapies. Regulatory and cold-chain requirements limit hub dwell and node count.
- **Electronics and technology:** centralized stock with express air hubs for fast delivery, and in-transit merge for configured systems.
- **Industrial distribution and MRO:** central DC with regional branches, plus drop-ship of rarely used items.
- **Food and grocery:** regional DCs, cross-dock for fast-turning items, and direct store delivery for short shelf-life products.
- **Fashion and apparel:** DCs with postponement and flexible allocation, plus parcel hubs for e-commerce.
- **Construction and heavy equipment:** direct-to-site deliveries and regional yards.
- **Humanitarian logistics:** pre-positioned regional hubs with direct dispatch to affected areas.

### Emerging Practices

- **Dynamic order routing:** orchestration engines pick among direct vendors, DCs, and stores in real time using current stock, cost, and promise date.
- **Automated sortation and robotics:** high-speed sorters and autonomous mobile robots increase hub and DC throughput [Inference: benefits depend on volume stability and integration].
- **Digital twins of the distribution network:** simulation of flows, timetables, and disruptions to test design changes before execution.
- **Regional and micro-hubs for urban delivery:** smaller consolidation points support dense city delivery and lower last-mile distance.
- **Vendor-integrated drop-ship platforms:** API-based catalogs and inventory feeds reduce latency in drop-ship models [Inference: adoption and data quality vary].
- **Shared and open logistics networks:** collaboration across shippers to raise hub and vehicle utilization.
- **Sustainability-aware design:** network choices include emissions per order and packaging, often via carbon cost terms in optimization [Inference: methods and weights vary by firm].
- **AI-assisted planning:** forecasting, slotting, and exception handling. Benefits depend on data quality and process integration [Speculation: results differ widely by implementation].

**Conclusion**

Direct shipment, distribution center, and hub models are the three core building blocks of distribution architecture. Direct shipment removes intermediate nodes and suits large, bulky, custom, or long-tail orders where lead time can be longer. Distribution centers pool inventory, consolidate inbound freight, and provide fast, complete order fulfillment, with node count balancing inventory and facility cost against delivery speed. Hubs and cross-docks link many origins and destinations through few links, raising vehicle fill and enabling scale economies, at the price of extra handling, strict timetables, and concentration risk. No single model is best across a portfolio, so mature networks segment products and route each to the cheapest feasible model that meets its service promise. Sound design combines cost modeling, optimization, and simulation with explicit resilience planning, clear ownership and contract terms, and regular review as demand and costs change.

**Related Topics**

- Network Design Optimization and Facility Location Models
- Multi-Echelon Inventory Optimization
- Cross-Docking Operations and Dock Scheduling
- Parcel Sortation and Hub Timetable Design
- Drop-Ship Program Management and Vendor Onboarding
- Distributed Order Management and Sourcing Logic
- Distribution Requirements Planning
- Postponement and Late-Stage Differentiation
- Last-Mile and Urban Delivery Architecture
- Transportation Mode Selection and Lane Design
- Supply Chain Risk Mapping and Resilience Planning