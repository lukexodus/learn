## Core Vocabulary and Mapping Notation


### Overview

Supply chain architecture relies on a shared vocabulary and a consistent notation for drawing networks. Without them, two analysts describing the "same" chain will disagree about who is a supplier, which tier a firm occupies, and what a line between two boxes means. This reference defines the core terms used to describe tiered supply structures, then specifies a practical mapping notation for diagrams, tabular maps, and machine-readable data.

**Key Points**

- Tier numbering is **relative to a focal firm** and to a specific **product or flow**. The same company can be Tier 1 in one chain and Tier 3 in another.
- A **link** (relationship) and a **flow** (material, information, or funds) are distinct things and should be notated separately.
- Real structures are **networks**, not linear chains. A node can appear at several tiers at once, so a tier assignment should be stated as "minimum tier," "all tiers," or "per path."
- A map is only interpretable if it states its **scope**: focal firm, product, time stamp, and depth.
- Source quality matters. Supplier-declared, contract-derived, and inferred relationships should be marked differently.

### Foundational Terms

#### Actors and Roles

| Term | Definition |
| --- | --- |
| **Focal firm** | The organization from whose perspective the chain is described and tiered. It is the reference point for all tier numbers. |
| **OEM (original equipment manufacturer)** | A firm that designs and assembles a finished product, often under its own brand. An OEM is frequently, though not always, the focal firm. |
| **Supplier** | An organization that provides goods or services to another organization in the chain. |
| **Customer** | An organization or person that receives goods or services from a node. |
| **Upstream / downstream** | Upstream means toward raw-material sources; downstream means toward end consumers. Both are relative to a chosen node. |
| **Raw material source** | The origin of unprocessed inputs (mine, farm, well, forest, recycler). |
| **Manufacturer / converter** | A node that transforms inputs into different items. |
| **Distributor / wholesaler** | A node that holds and resells goods with limited or no transformation. |
| **Retailer** | A node that sells to end consumers. |
| **3PL / 4PL** | A third-party logistics provider performs logistics services (transport, warehousing) for a client. A fourth-party logistics provider orchestrates multiple providers and technology on behalf of a client. |
| **Broker / trader / agent** | An intermediary that arranges transactions without necessarily taking physical possession. It can obscure the true origin of goods. |
| **Contract manufacturer (CM / EMS)** | A firm that manufactures to another firm's specification. In electronics it is commonly called an electronics manufacturing services provider. |
| **System integrator / module supplier** | A Tier 1 supplier responsible for designing and assembling a subsystem from components sourced from lower tiers. |
| **Sole source / single source / dual source** | Sole source means only one qualified supplier exists. Single source means one supplier is chosen although others exist. Dual source means two qualified suppliers share the demand. |
| **Directed buy (nominated supplier)** | A sub-tier supplier selected or mandated by the OEM, even though the contract is held by a Tier 1 supplier. |

#### Tier Terminology

| Term | Definition |
| --- | --- |
| **Tier 1** | A direct supplier to the focal firm for the item in scope. |
| **Tier 2** | A direct supplier to a Tier 1 supplier. |
| **Tier N** | A supplier whose shortest supply path to the focal firm passes through $N-1$ intermediate suppliers. |
| **Tier 0** | Used by some practitioners for the focal firm itself, or for in-house or captive units. Because usage varies, state the convention in the map legend. |
| **Sub-tier** | Any supplier below Tier 1, or occasionally below Tier 2. Definitions vary, so state which. |
| **Customer tier** | The downstream equivalent: Customer Tier 1 is the focal firm's direct customer, Customer Tier 2 is that customer's customer. |
| **Depth** | The number of tiers represented in a map. |
| **Breadth** | The number of nodes at a given tier, or the number of suppliers per item. |
| **Span** | Depth and breadth together, often used to describe overall network extent. |

**Tier assignment rule.** For a node $v$ and focal firm $f$, define the supply path set $P(v,f)$ as all directed supplier-to-customer paths from $v$ to $f$. A common convention is:

$$\text{tier}(v) = \min_{p \in P(v,f)} \lvert p \rvert$$

where $\lvert p \rvert$ is the number of edges (supply relationships) on path $p$. Under this convention, a firm that supplies both the focal firm directly and a Tier 1 supplier is Tier 1. Some organizations instead record **every** tier at which a node appears, which preserves information about indirect dependence. State the chosen rule in the map.

**Example**

Firm X supplies resin directly to the OEM (path length 1) and also supplies resin to Firm Y, which supplies a molded housing to the OEM (path length 2).

- Minimum-tier convention: X is Tier 1.
- All-tiers convention: X is recorded at Tier 1 and Tier 2.
- Per-path convention: two path records, one for each route.

The all-tiers and per-path conventions reveal that a failure at X affects the OEM through two routes, which the minimum-tier convention hides.

#### Structural and Graph Terms

| Term | Definition |
| --- | --- |
| **Supply chain** | A sequence-oriented view of the organizations and activities linking sources to customers. Often a simplification of a network. |
| **Supply network** | The full set of interconnected organizations and relationships, including multiple suppliers, customers, and cross-links. |
| **Node** | An entity in the map: a firm, a legal entity, a site, or a facility, depending on the chosen granularity. |
| **Edge (link, arc)** | A directed relationship or flow between two nodes. |
| **Path** | An ordered sequence of nodes connected by edges, from a source to the focal firm. |
| **Echelon** | A stage or level in a distribution or production system, often used in inventory theory. It is related to, but not identical with, tier. |
| **Bill of materials (BOM)** | A hierarchical list of the components and quantities needed to make an item. BOM levels commonly correspond to potential supplier tiers. |
| **Multi-tier** | Involving more than one supplier layer. |
| **Concentration** | The degree to which many flows depend on a small number of nodes, regions, or technologies. |
| **Chokepoint (single point of failure)** | A node or link whose loss disrupts a large share of flow, with no quick substitute. |
| **Bottleneck** | A node or resource that limits throughput. |
| **Cut vertex / articulation point** | A graph-theory term for a node whose removal disconnects part of the network. It is a formal model of a chokepoint. |

#### Entity Granularity

Mapping accuracy depends on choosing the right level of entity.

| Level | Description | Typical use |
| --- | --- | --- |
| **Corporate group** | Ultimate parent company | Financial exposure, ownership concentration |
| **Legal entity** | A registered company with its own legal identity | Contracts, compliance, sanctions screening |
| **Site / facility** | A specific plant, mine, farm, or warehouse | Geographic risk, capacity, audit |
| **Line / process / work center** | A production line or process step within a site | Capacity and bottleneck analysis |
| **Item / part number** | The specific material or component | BOM-level mapping |

A common error is mapping at the corporate-group level and then drawing conclusions about geographic risk, which depends on site-level data. Different sites of the same company may sit in different regions with different risk profiles.

### Flow and Relationship Terms

| Term | Definition |
| --- | --- |
| **Material flow** | Movement of physical goods, including returns and waste. |
| **Information flow** | Movement of orders, forecasts, inventory status, specifications, and shipment notices. |
| **Financial flow** | Movement of payments, credit, invoices, and terms. |
| **Contractual relationship** | A legal agreement between two nodes. |
| **Physical-only relationship** | Goods move between two nodes without a direct contract (for example, a directed buy delivered to a Tier 1 plant). |
| **Lead time** | Elapsed time between placing an order and receiving it. |
| **Cycle time** | Time to complete one unit of a process. |
| **Flow time** | Total time an item spends in a system. |
| **Throughput** | Rate at which items pass through a node or system. |
| **Visibility** | The ability to see identity, location, status, and relationships of nodes or items. It varies by tier depth and data type. |
| **Traceability** | The ability to follow an item (or lot) forward and backward through the chain. |
| **Provenance** | Documented origin and history of an item or material. |
| **Mass balance / segregation / identity preservation** | Chain-of-custody models for materials that are mixed, partially mixed, or kept strictly separate. |

### Mapping Notation

#### Purpose and Scope Statement

Every map should begin with a **scope header** so that readers can interpret tier numbers and edges correctly.

| Field | Description | Example |
| --- | --- | --- |
| Focal firm | Reference point for tiers | Acme Mobility |
| Product or item | Product family or part number in scope | Battery pack BP-200 |
| Direction | Upstream, downstream, or both | Upstream |
| Depth | Number of tiers mapped | Tier 1 to Tier 3, selected Tier 4 |
| Tier convention | Minimum tier, all tiers, or per path | Minimum tier, with multi-path flag |
| Entity level | Corporate, legal, or site | Site |
| Date | Snapshot date | 2026-10-25 |
| Source classes | Evidence types used | Declared, contract, inferred |

#### Standard Node Symbols

The following symbol set is a **recommended convention**, not an industry standard. Adopt it consistently and include a legend.

| Node type | Suggested shape | Label |
| --- | --- | --- |
| Focal firm | Double-bordered rectangle | Name |
| Manufacturer / supplier | Rectangle | Name, country, tier |
| Raw material source | Trapezoid or triangle | Material, region |
| Distribution center / warehouse | Rounded rectangle | Name, location |
| Logistics provider | Parallelogram | Provider, mode |
| Port / cross-dock / transfer point | Small circle | Name |
| Customer | Ellipse | Segment or name |
| Unknown / unresolved node | Dashed rectangle | "Unidentified supplier" |

#### Standard Edge Notation

| Edge style | Meaning |
| --- | --- |
| Solid arrow (supplier to customer) | Material flow, drawn in the direction goods move |
| Dashed arrow | Information flow (orders, forecasts), often drawn in the reverse direction |
| Dotted arrow | Financial flow |
| Heavy line | High-volume or high-spend relationship |
| Double line or colored line | Directed buy or nominated relationship |
| Dashed outline on an edge | Inferred (unconfirmed) relationship |

**Edge direction convention.** State whether arrows point in the direction of **material flow** (supplier to customer) or of **demand/order flow** (customer to supplier). The two conventions are both in common use. The recommended default is material-flow direction, with information flows drawn as separate dashed edges.

#### Recommended Edge Attributes

Attach data to each edge, not only to nodes.

| Attribute | Description |
| --- | --- |
| Item or category | What is supplied |
| Share of supply | Percentage of the customer's requirement for that item |
| Annual spend or volume | Quantity or monetary value |
| Lead time | Typical and worst-case |
| Mode | Truck, rail, ocean, air, pipeline, digital |
| Contract status | Contracted, spot, nominated, informal |
| Confidence | Declared, verified, inferred |
| Last verified date | Currency of the data |

#### Source Confidence Classes

| Class | Description | Reliability note |
| --- | --- | --- |
| **Verified** | Confirmed by documents (contract, bill of lading, audit, certificate) | Highest |
| **Declared** | Reported by the supplier through a questionnaire or platform | Depends on supplier honesty and completeness |
| **Derived** | Computed from BOM, trade data, or ERP records | Dependent on data quality |
| **Inferred** | Estimated from third-party datasets or analytics | Needs validation |
| **Unknown** | Relationship known to exist but node unidentified | Mark explicitly |

### Notation Examples

#### Linear Upstream Map

```mermaid
flowchart LR
    T3["Tier 3<br/>Lithium Mine<br/>(Region A)"] -->|"lithium carbonate"| T2["Tier 2<br/>Cathode Material Plant<br/>(Country B)"]
    T2 -->|"cathode powder"| T1["Tier 1<br/>Cell Manufacturer<br/>(Country C)"]
    T1 -->|"battery cells"| F["Focal Firm<br/>Pack Assembly<br/>(Country D)"]
    F -->|"battery packs"| C1["Customer Tier 1<br/>Vehicle OEM"]
```

This is the simplest view. It is easy to read but hides parallel suppliers and cross-links.

#### Network Map with Multi-Path and Unknown Nodes

```mermaid
flowchart LR
    S1["Supplier S1<br/>Resin"] --> Y["Tier 1: Y<br/>Molded Housing"]
    S1 --> F["Focal Firm"]
    S2["Supplier S2<br/>Resin"] --> Y
    U["Unidentified Tier 2<br/>(Unknown)"] -.-> Y
    Y --> F
    Z["Tier 1: Z<br/>Control Board"] --> F
    S3["Tier 2: S3<br/>Semiconductor"] --> Z
    S3 --> Y
    F --> C["Customer"]
```

Observations from this map:

- S1 reaches the focal firm along two paths (direct and through Y). Under the minimum-tier convention S1 is Tier 1, but it is also a Tier 2 dependency through Y.
- S3 supplies both Z and Y, which makes it a shared upstream dependency and a potential concentration point.
- The dotted edge from the unidentified node marks a known but unresolved relationship.

#### Three-Flow Notation

```mermaid
flowchart LR
    SUP["Supplier"] ==>|"material flow"| BUY["Buyer"]
    BUY -. "orders / forecasts" .-> SUP
    BUY -. "payment" .-> SUP
```

In practice, the three flows are usually shown on separate layers or separate maps to avoid clutter.

#### SVG Layered Reference View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img" aria-label="Reference layout of tiers and legend">
<title>Tier Layout and Legend (svg_diagram)</title>
<rect x="0" y="0" width="860" height="330" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Tier Layout and Legend (svg_diagram)</text>
<text x="80" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#444444">Tier 3</text>
<text x="250" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#444444">Tier 2</text>
<text x="420" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#444444">Tier 1</text>
<text x="590" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#444444">Focal firm</text>
<text x="760" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#444444">Customer</text>
<rect x="30" y="85" width="100" height="44" rx="4" fill="#fff4e0" stroke="#b9770e" />
<text x="80" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Raw Material</text>
<rect x="200" y="85" width="100" height="44" rx="4" fill="#eef3fb" stroke="#4a6fa5" />
<text x="250" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Processor</text>
<rect x="370" y="85" width="100" height="44" rx="4" fill="#eef3fb" stroke="#4a6fa5" />
<text x="420" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Supplier A</text>
<rect x="536" y="81" width="108" height="52" rx="4" fill="#e8f5e9" stroke="#2e7d32" stroke-width="3" />
<text x="590" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Focal Firm</text>
<ellipse cx="760" cy="107" rx="55" ry="24" fill="#f3e5f5" stroke="#7b1fa2" />
<text x="760" y="111" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Customer</text>
<rect x="200" y="165" width="100" height="44" rx="4" fill="#fafafa" stroke="#888888" stroke-dasharray="5,3" />
<text x="250" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Unidentified</text>
<rect x="370" y="165" width="100" height="44" rx="4" fill="#eef3fb" stroke="#4a6fa5" />
<text x="420" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Supplier B</text>
<line x1="130" y1="107" x2="198" y2="107" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="107" x2="368" y2="107" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="107" x2="534" y2="107" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="644" y1="107" x2="703" y2="107" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="187" x2="368" y2="187" stroke="#888888" stroke-width="2" stroke-dasharray="4,4" marker-end="url(#arr)" />
<line x1="470" y1="187" x2="560" y2="135" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="30" y="255" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">Legend</text>
<line x1="30" y1="275" x2="80" y2="275" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="90" y="279" font-family="sans-serif" font-size="11" fill="#222222">Verified / declared material flow</text>
<line x1="330" y1="275" x2="380" y2="275" stroke="#888888" stroke-width="2" stroke-dasharray="4,4" marker-end="url(#arr)" />
<text x="390" y="279" font-family="sans-serif" font-size="11" fill="#222222">Inferred relationship</text>
<rect x="590" y="265" width="40" height="20" rx="3" fill="#fafafa" stroke="#888888" stroke-dasharray="5,3" />
<text x="640" y="279" font-family="sans-serif" font-size="11" fill="#222222">Unidentified node</text>
</svg>

### Tabular and Machine-Readable Representations

Diagrams communicate, but tables and structured data scale. A tiered map should be stored as a **node table** and an **edge table**, from which any diagram can be generated.

**Node table**

| node_id | name | entity_level | country | site_id | role | declared_tier_min |
| --- | --- | --- | --- | --- | --- | --- |
| N001 | Acme Mobility | legal | DE | S-001 | focal | 0 |
| N002 | CellCo | legal | KR | S-210 | manufacturer | 1 |
| N003 | CathodeWorks | site | CN | S-340 | processor | 2 |
| N004 | LithiumSource | site | CL | S-415 | raw_material | 3 |

**Edge table**

| edge_id | from_node | to_node | item | share_of_supply | lead_time_days | contract_status | confidence | verified_on |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| E001 | N004 | N003 | lithium carbonate | 0.60 | 45 | contracted | declared | 2026-08-14 |
| E002 | N003 | N002 | cathode powder | 0.80 | 30 | contracted | verified | 2026-09-02 |
| E003 | N002 | N001 | battery cells | 1.00 | 21 | contracted | verified | 2026-09-02 |

**Example**

The following Python code derives minimum tier numbers from an edge list using a breadth-first search from the focal firm, traversing edges in reverse (customer to supplier):

```python
from collections import deque, defaultdict

edges = [  # (supplier, customer)
    ("N004", "N003"),
    ("N003", "N002"),
    ("N002", "N001"),
    ("N005", "N001"),   # a second Tier 1 supplier
    ("N004", "N005"),   # N004 also reaches the focal firm via N005
]
focal = "N001"

suppliers_of = defaultdict(list)
for supplier, customer in edges:
    suppliers_of[customer].append(supplier)

tier = {focal: 0}
queue = deque([focal])
while queue:
    node = queue.popleft()
    for s in suppliers_of[node]:
        if s not in tier:            # first visit = shortest path = minimum tier
            tier[s] = tier[node] + 1
            queue.append(s)

for node, t in sorted(tier.items(), key=lambda x: (x[1], x[0])):
    print(f"{node}: Tier {t}")
```

**Output**

```plaintext
N001: Tier 0
N002: Tier 1
N005: Tier 1
N003: Tier 2
N004: Tier 2
```

N004 supplies N003 (which is Tier 2, so that path gives N004 a Tier 3 value) and also supplies N005 (Tier 1). The breadth-first search finds the shorter path through N005, so N004 receives minimum tier 2. An all-tiers convention would record N004 at both Tier 2 and Tier 3.

**Convention note.** The code treats the focal firm as Tier 0. Some organizations number the focal firm as unnumbered and begin tiers at 1 for direct suppliers. The legend should state which is used.

### Quantitative Descriptors of a Map

Simple metrics make maps comparable and allow structural analysis. Let $N$ be the number of nodes and $E$ the number of edges.

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Tier count (depth) | $\max_v \text{tier}(v)$ | How far upstream the map extends |
| Tier width | Number of nodes in tier $k$ | Breadth at a given tier |
| In-degree of node $v$ | Number of suppliers feeding $v$ | Supplier base breadth for $v$ |
| Out-degree of node $v$ | Number of customers served by $v$ | Customer dependence on $v$ |
| Supply share | $s_{uv} = \dfrac{q_{uv}}{\sum_w q_{wv}}$ | Fraction of $v$'s input of an item supplied by $u$ |

**Concentration index.** The Herfindahl-Hirschman Index (HHI) is commonly applied to supplier shares for an item:

$$\text{HHI} = \sum_{i=1}^{n} s_i^2$$

where $s_i$ is supplier $i$'s share expressed as a fraction (so HHI ranges from $1/n$ to $1$).

**Example**

An item is supplied by three suppliers with shares 0.70, 0.20, and 0.10.

$$\text{HHI} = 0.70^2 + 0.20^2 + 0.10^2 = 0.49 + 0.04 + 0.01 = 0.54$$

Equal shares across three suppliers would give $3 \times (1/3)^2 \approx 0.333$. The value 0.54 indicates substantially higher concentration. Thresholds for "high" concentration are context-dependent, so treat any cutoff as a local policy decision.

**Mapping coverage.** A useful data-quality measure is the fraction of known spend or volume for which the supplier is identified at each tier:

$$\text{coverage}_k = \frac{\text{spend traced to identified nodes at tier } k}{\text{total estimated spend at tier } k}$$

Coverage typically declines with tier depth. Reporting it prevents a visually complete map from being mistaken for a complete picture.

### Mapping from a Bill of Materials

A BOM provides a structured starting point for upstream mapping. The correspondence between BOM levels and supplier tiers is **approximate**, because a single BOM level can involve multiple supplier tiers, and a purchased subassembly collapses several BOM levels into one purchase.

| BOM level | Item | Source type | Likely tier |
| --- | --- | --- | --- |
| 0 | Finished product | Focal firm assembly | Focal firm |
| 1 | Subassembly (purchased as a module) | Supplier | Tier 1 |
| 2 | Components inside that module | Supplier's suppliers (not visible in the focal firm's BOM if module is purchased as a unit) | Tier 2 |
| 3 | Materials inside those components | Lower-tier suppliers | Tier 3 or lower |

**Procedure for BOM-driven mapping**

1. Export the multi-level BOM and the approved vendor list for each purchased item.
2. Identify purchased parts and attach Tier 1 suppliers and ship-from sites.
3. For each critical Tier 1 supplier, request sub-tier disclosure for that item.
4. Resolve legal-entity names to a consistent identifier (see below).
5. Assign confidence classes to each edge.
6. Prioritize deeper investigation where spend, criticality, or concentration is highest.

### Entity Identification and Data Hygiene

Mapping fails when the same company appears under several names or when different companies share a name.

- **Use persistent identifiers** where available, such as a Dun & Bradstreet D-U-N-S Number, a Legal Entity Identifier (LEI), or an internal vendor master ID. Maintain a crosswalk between them.
- **Normalize names** (case, punctuation, legal suffixes such as "Ltd" and "GmbH") before matching.
- **Record parent-child relationships** so that sites roll up to legal entities and legal entities to corporate groups.
- **Geocode sites** to a consistent coordinate or address standard so that regional risk overlays are accurate.
- **Classify items** using a consistent taxonomy, for example the Harmonized System (HS) codes for traded goods or an internal commodity taxonomy.
- **Timestamp everything.** Relationships change, and a map without a snapshot date cannot be audited.

[Unverified] Third-party identifier coverage varies by country and entity size, and small or informal suppliers at deep tiers frequently lack any standard identifier, so the availability of each identifier type should be verified for the geography and tier in scope.

### Related Modeling Notations

Tiered structure maps are one of several notations used in supply chain work. Each answers a different question.

| Notation | Primary question answered | Typical elements |
| --- | --- | --- |
| **Tiered network map** | Who supplies whom, at which depth? | Nodes, directed edges, tier labels |
| **Value stream map (VSM)** | Where is time and waste in a flow? | Process boxes, inventory triangles, push/pull arrows, timeline ladder |
| **SIPOC** | What is the high-level scope of a process? | Suppliers, Inputs, Process, Outputs, Customers |
| **SCOR process notation** | How are supply chain processes structured and measured? | Plan, Source, Make, Deliver, Return (and Enable) at several levels |
| **BPMN swimlane diagram** | Who performs which step in a process? | Pools, lanes, tasks, gateways, events |
| **Geographic / GIS map** | Where are nodes and routes located? | Coordinates, routes, risk overlays |
| **Bill of materials tree** | What is the product composed of? | Parent-child item hierarchy with quantities |
| **Flow-of-funds diagram** | How does money move? | Payment, credit, and terms edges |

A SIPOC view of a single sourcing process illustrates how the notations differ in scale:

| Suppliers | Inputs | Process | Outputs | Customers |
| --- | --- | --- | --- | --- |
| Tier 1 component supplier | Purchase order, forecast | Source and receive | Inspected components | Assembly line |
| Carrier | Shipment notice | Transport | Delivered goods | Receiving dock |

### Common Pitfalls and Misconceptions

- **Omitting the focal firm and product from the map.** A tier number without a reference firm and item is ambiguous.
- **Assuming tiers are exclusive.** One supplier can occupy several tiers, and one supplier's tier can differ by product.
- **Confusing tier with importance.** A Tier 3 mineral source can be more critical than a Tier 1 packaging supplier.
- **Confusing legal entity, site, and group.** Each supports different conclusions (contracts, geography, ownership).
- **Mixing flow types on one edge.** A line that might mean orders, goods, or payments is unreadable. Separate or style them.
- **Hiding uncertainty.** Drawing inferred relationships with the same line as verified ones overstates certainty. Use confidence classes.
- **Treating the map as static.** Networks change with re-sourcing, mergers, and capacity shifts. Define a refresh cadence.
- **Equating a BOM level with a supplier tier.** A purchased module hides multiple BOM levels behind a single supplier relationship.
- **Inconsistent tier-zero convention.** Some maps count the focal firm as Tier 0, others do not. Mismatched conventions cause off-by-one errors when maps are merged.
- **Over-mapping.** Mapping every tier for every item is rarely cost-effective. Prioritize by spend, criticality, and risk.

### Quick Reference: Mapping Checklist

1. State the focal firm, product scope, depth, date, and tier convention.
2. Choose entity granularity (group, legal entity, site) and apply it consistently.
3. Define node and edge symbols, and include a legend.
4. Choose arrow direction (material flow recommended) and keep it constant.
5. Separate material, information, and financial flows.
6. Record attributes on edges (item, share, lead time, contract status).
7. Tag every relationship with a confidence class.
8. Mark unresolved nodes explicitly instead of omitting them.
9. Store the map as node and edge tables, and generate diagrams from them.
10. Report coverage by tier so readers know how complete the map is.

**Conclusion**

A precise vocabulary and a disciplined notation turn a supply chain diagram into an analyzable model. The essential practices are to anchor tier numbers to a focal firm and product, distinguish flows from relationships, record the evidence quality of every edge, and store maps in structured node and edge tables so that tier assignment, concentration, and coverage can be computed rather than eyeballed. Notation choices such as symbol sets, tier-zero numbering, and edge direction are conventions rather than universal standards, so the key requirement is to declare them in a legend and apply them consistently.

**Related Topics**

- Tier structures and multi-tier mapping methods
- Bill of materials structures and supplier-tier correspondence
- Supply network graph models and centrality analysis
- Value stream mapping and SIPOC for supply processes
- SCOR model process hierarchy
- Supplier master data management and entity resolution
- Sub-tier visibility, traceability, and chain-of-custody models
- Concentration metrics and single-point-of-failure analysis
- Geospatial supply chain mapping and risk overlays