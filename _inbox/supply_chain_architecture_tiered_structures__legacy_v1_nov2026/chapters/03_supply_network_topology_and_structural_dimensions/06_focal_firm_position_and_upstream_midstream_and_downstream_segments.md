## Focal Firm Position and Upstream, Midstream and Downstream Segments

### Overview

A supply network is a set of organizations linked by flows of materials, information and money. It rarely forms a clean linear chain. Describing it requires a reference point. That reference point is the **focal firm**, the organization from whose perspective the network is mapped. Every directional label ("upstream", "downstream") and every tier number ("Tier 2 supplier") is only meaningful relative to that firm. Change the focal firm and the same network gets relabeled.

**Key Points**

- The focal firm is the origin (Tier 0) of the network map. It is the analytical anchor, not necessarily the largest or most powerful firm.
- Upstream means toward the sources of supply, and downstream means toward final consumption. Material flows downstream while orders and payments flow upstream.
- Segment labels (upstream, midstream, downstream) are conventions. The same word can mean different things in a focal-relative model, a value-stage model and the energy industry, so the convention should always be stated.
- The focal firm's position determines its visibility, leverage, risk exposure and the demand distortion it experiences.

### Foundational Definitions

**Focal firm.** The firm whose perspective defines the network map. It is often the firm that designs, assembles or brands the end product, or the "channel captain", but any firm can be treated as focal.

**Supply chain versus supply network.** A chain is a single path of dyadic relationships. A network is a directed graph in which firms have multiple suppliers, multiple customers, shared sub-tier suppliers and sometimes feedback loops.

**Tier notation (relative to the focal firm)**

| Label | Meaning |
| --- | --- |
| Tier 0 | The focal firm |
| S1 (Tier 1 supplier) | Direct supplier to the focal firm |
| S2, S3, ..., Sn | Suppliers of S1, of S2, and so on back toward raw materials |
| C1 | Direct customer of the focal firm |
| C2, C3, ..., Cn | Customers of C1, of C2, and so on toward the end consumer |
| End customer | Terminal consuming node |

Some industries use informal labels such as "Tier 0.5" for system integrators that sit between the original equipment manufacturer (OEM) and conventional Tier 1 suppliers. Usage varies by company.

### Formal Model

Model the network as a directed graph $G=(V,E)$. An edge $(i,j)\in E$ means firm $i$ supplies goods or services to firm $j$. Let $f\in V$ be the focal firm and $P(a,b)$ the set of directed paths from $a$ to $b$, with $|p|$ the number of edges in path $p$.

The upstream and downstream sets are:

$$U_f=\{v\in V\setminus\{f\}:P(v,f)\neq\emptyset\},\qquad D_f=\{v\in V\setminus\{f\}:P(f,v)\neq\emptyset\}$$

Tiers use the shortest-path convention:

$$t^{\uparrow}(v)=\min_{p\in P(v,f)}|p|,\qquad t^{\downarrow}(v)=\min_{p\in P(f,v)}|p|$$

Two consequences follow:

- A node can lie on several paths of different lengths, so it can belong to more than one tier (see the SteelMill case in the worked example). Some practitioners use the longest path instead. Pick one convention and document it.
- A node in both $U_f$ and $D_f$ implies a cycle through the focal firm, for example a customer that is also a supplier, or a take-back and remanufacturing loop. Algorithms that assume acyclic graphs need to handle these cases explicitly.

### Structural Dimensions Anchored on the Focal Firm

Three structural dimensions are commonly used to describe a network from the focal firm's viewpoint (following the Lambert and Cooper supply chain framework):

| Dimension | Meaning | Formalization |
| --- | --- | --- |
| Horizontal structure (depth) | Number of tiers across the network | $d^{\uparrow}=\max_{v\in U_f}t^{\uparrow}(v)$, $d^{\downarrow}=\max_{v\in D_f}t^{\downarrow}(v)$ |
| Vertical structure (breadth) | Number of firms within each tier | $w_k^{\uparrow}=\lvert\{v:t^{\uparrow}(v)=k\}\rvert$ |
| Focal firm's horizontal position | Where the focal firm sits between the raw-material source and the end customer | $\rho=\dfrac{d^{\uparrow}}{d^{\uparrow}+d^{\downarrow}}$ |

[Inference] The ratio $\rho$ is an illustrative index defined in this document, not a standardized published metric. A value near 0 suggests a firm close to the raw-material source. A value near 1 suggests a firm close to the end customer.

### Segment Definitions

This document uses a **focal-relative convention** as its working definition.

| Segment | Definition | Typical activities | Typical actors | Primary concerns |
| --- | --- | --- | --- | --- |
| Upstream | Nodes whose output flows toward the focal firm's conversion stage | Extraction, farming, refining, component fabrication, sub-assembly | Miners, growers, material processors, Tier 1 to Tier n suppliers | Commodity price volatility, supply continuity, sub-tier transparency, regulatory compliance, long lead times |
| Midstream | The focal firm's own conversion and integration stage, plus stages it directly operates or controls | Assembly, formulation, packaging, consolidation, owned warehousing and transport | Focal firm plants, owned or tolling facilities | Capacity, yield, planning, make-versus-buy decisions |
| Downstream | Nodes that receive the focal firm's output through to final consumption and post-consumption return | Distribution, wholesale, retail, fulfillment, last-mile delivery, service, returns, recycling | Distributors, retailers, fleet customers, end consumers, recyclers | Demand sensing, service levels, channel conflict, reverse flows |

**Alternative conventions**

| Convention | Upstream | Midstream | Downstream | When used |
| --- | --- | --- | --- | --- |
| Focal-relative (this document) | Suppliers | Focal firm's conversion stage | Customers | Network mapping and risk analysis |
| Value-stage (functional) | Raw materials to components | Manufacturing, processing, assembly (even if outsourced) | Distribution to end use | Brand-owner or design-led firms. For an apparel brand, fiber and fabric are upstream, contract cut-and-sew factories are midstream, and the brand and retail are downstream |
| Energy industry | Exploration and production | Transportation (pipelines, tankers, rail), storage, wholesale marketing | Refining and retail marketing | Oil and gas. Classification of some activities, such as gas processing, varies by source |

Vertically integrated firms span several segments, for example an integrated oil company or a brand that owns its factories and stores. A firm can also be upstream for one product and downstream for another.

### Visual Reference

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 400" width="100%" font-family="Arial, Helvetica, sans-serif">
<title>Focal Firm Position and Segments (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="400" fill="#ffffff" />
<text x="500" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Focal Firm Position and Segments (svg_diagram)</text>
<rect x="20" y="50" width="445" height="240" rx="8" fill="#e8f1fb" stroke="#6b94c4" />
<rect x="475" y="50" width="110" height="240" rx="8" fill="#fdf1dc" stroke="#d1a24a" />
<rect x="595" y="50" width="385" height="240" rx="8" fill="#e6f4ea" stroke="#6fae83" />
<text x="242" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#1f3a5f">UPSTREAM (suppliers)</text>
<text x="530" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#6b4a00">MIDSTREAM</text>
<text x="787" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#1d4d2b">DOWNSTREAM (customers)</text>
<text x="70" y="98" text-anchor="middle" font-size="11" fill="#111111">S4</text>
<text x="185" y="98" text-anchor="middle" font-size="11" fill="#111111">S3</text>
<text x="300" y="98" text-anchor="middle" font-size="11" fill="#111111">S2</text>
<text x="415" y="98" text-anchor="middle" font-size="11" fill="#111111">S1</text>
<text x="530" y="98" text-anchor="middle" font-size="11" fill="#111111">Focal (Tier 0)</text>
<text x="645" y="98" text-anchor="middle" font-size="11" fill="#111111">C1</text>
<text x="760" y="98" text-anchor="middle" font-size="11" fill="#111111">C2</text>
<text x="875" y="98" text-anchor="middle" font-size="11" fill="#111111">C3</text>
<line x1="115" y1="140" x2="140" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="230" y1="140" x2="255" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="345" y1="140" x2="370" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="144" x2="484" y2="190" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="300" y1="183" x2="300" y2="158" stroke="#333333" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arr)" />
<line x1="345" y1="200" x2="370" y2="200" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="200" x2="484" y2="200" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="230" y1="260" x2="255" y2="260" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="345" y1="260" x2="370" y2="260" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="256" x2="484" y2="210" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="575" y1="195" x2="600" y2="178" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="575" y1="205" x2="600" y2="232" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="690" y1="170" x2="715" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="805" y1="170" x2="830" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="25" y="124" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="70" y="144" text-anchor="middle" font-size="10" fill="#111111">LithiumMine</text>
<rect x="140" y="124" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="185" y="144" text-anchor="middle" font-size="10" fill="#111111">CathodeMaker</text>
<rect x="255" y="124" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="300" y="144" text-anchor="middle" font-size="10" fill="#111111">CellMaker</text>
<rect x="370" y="124" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="415" y="144" text-anchor="middle" font-size="10" fill="#111111">PackAssembler</text>
<rect x="255" y="184" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="300" y="204" text-anchor="middle" font-size="10" fill="#111111">SteelMill</text>
<rect x="370" y="184" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="415" y="204" text-anchor="middle" font-size="10" fill="#111111">StampingShop</text>
<rect x="140" y="244" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="185" y="264" text-anchor="middle" font-size="10" fill="#111111">ChipFab</text>
<rect x="255" y="244" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="300" y="264" text-anchor="middle" font-size="10" fill="#111111">ChipPackager</text>
<rect x="370" y="244" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="415" y="264" text-anchor="middle" font-size="10" fill="#111111">ECUSupplier</text>
<rect x="485" y="184" width="90" height="32" rx="4" fill="#ffd27f" stroke="#333333" stroke-width="2" />
<text x="530" y="204" text-anchor="middle" font-size="10" font-weight="bold" fill="#111111">OEM (focal)</text>
<rect x="600" y="154" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="645" y="174" text-anchor="middle" font-size="10" fill="#111111">Distributor</text>
<rect x="600" y="224" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="645" y="244" text-anchor="middle" font-size="10" fill="#111111">FleetOperator</text>
<rect x="715" y="154" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="760" y="174" text-anchor="middle" font-size="10" fill="#111111">Dealer</text>
<rect x="830" y="154" width="90" height="32" rx="4" fill="#ffffff" stroke="#333333" />
<text x="875" y="174" text-anchor="middle" font-size="10" fill="#111111">Consumer</text>
<text x="500" y="310" text-anchor="middle" font-size="11" fill="#111111">Dashed edge: SteelMill also feeds CellMaker, so it is S2 by shortest path and S3 by longest path.</text>
<line x1="40" y1="335" x2="960" y2="335" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="500" y="352" text-anchor="middle" font-size="11" fill="#111111">Material and shipment-information flow: upstream to downstream</text>
<line x1="960" y1="372" x2="40" y2="372" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="500" y="390" text-anchor="middle" font-size="11" fill="#111111">Orders, demand signals and payments: downstream to upstream</text>
</svg>

### Flow Directions and Segment Interfaces

Three flow types cross the segment boundaries, and each has its own direction:

- **Material and service flow** moves downstream from raw materials to the end customer.
- **Information flow** is bidirectional. Orders, forecasts and point-of-sale data travel upstream, while shipment notices and quality data travel downstream.
- **Financial flow** mainly moves upstream as payments, with credit and payment terms shaping working capital at each interface.

A fourth flow, **reverse flow** (returns, recalls, recycling), travels back from downstream toward the focal firm or upstream. It turns the graph cyclic.

```mermaid
flowchart LR
    subgraph UP["Upstream Segment"]
        RM["Raw Material Source (S3)"] --> S2["Tier 2 Supplier (S2)"] --> S1["Tier 1 Supplier (S1)"]
    end
    subgraph MID["Midstream Segment"]
        F["Focal Firm: Conversion and Integration"]
    end
    subgraph DOWN["Downstream Segment"]
        D["Distributor (C1)"] --> R["Retailer (C2)"] --> C["End Customer (C3)"]
    end
    S1 -->|"materials and components"| F
    F -->|"finished goods"| D
    F -.->|"orders and payments"| S1
    D -.->|"orders and payments"| F
    C -.->|"returns and recycling"| R
```

### Focal Firm Position Archetypes

| Archetype | Typical focal firms | Upstream depth | Downstream depth | Dominant concerns |
| --- | --- | --- | --- | --- |
| Source-proximate | Mining, agricultural and commodity processing firms | Shallow | Deep | Price volatility, demand visibility, customer concentration |
| Mid-network integrator | Automotive and aerospace OEMs, electronics assemblers | Deep and wide | Moderate | Sub-tier visibility, supplier risk, complexity management |
| Customer-proximate | Retailers, e-commerce firms, brand owners | Deep and very wide | Shallow | Sourcing breadth, compliance, inventory, last mile, returns |
| Intermediary | Distributors, wholesalers, third-party logistics (3PL) providers | Shallow | Shallow | Margin pressure, disintermediation, consolidation |

**Implications of position**

- **Visibility.** Contracts normally exist only between adjacent tiers, so the focal firm's influence on S2 and beyond is indirect, usually through flow-down clauses imposed on S1. Information quality tends to fall with tier distance.
- **Hidden concentration.** Several S1 suppliers may rely on the same sub-tier supplier, such as a single semiconductor fabrication plant. The focal firm then carries concentration risk that the Tier 1 view does not show.
- **Demand distortion.** The farther a node is from the end customer, the more order-variance amplification it tends to experience (see the quantitative lenses below).
- **Leverage.** Bargaining power depends on the focal firm's share of its partners' sales and how easily either side can substitute. Position in the network does not by itself confer power.

### Quantitative Lenses

**Tier concentration.** For tier $k$, with $s_i$ the share of the focal firm's flow or spend handled by firm $i$:

$$HHI_k=\sum_{i\in T_k}s_i^2$$

For three suppliers with shares 0.5, 0.3 and 0.2, $HHI=0.25+0.09+0.04=0.38$. Values near 1 indicate high concentration.

**Cumulative lead time.** The planning horizon for the focal firm is set by the longest weighted path into it, where $\ell_e$ is the lead time on edge $e$:

$$LT_{cum}=\max_{p\in P(v,f)}\sum_{e\in p}\ell_e$$

**Bullwhip amplification.** For a single stage with independent and identically distributed demand, a moving average over $p$ periods, and replenishment lead time $L$, a known lower bound on order-to-demand variance ratio is:

$$\frac{Var(q)}{Var(D)}\ge 1+\frac{2L}{p}+\frac{2L^2}{p^2}$$

With decentralized information across $k$ stages, the bound compounds multiplicatively:

$$\frac{Var(q^k)}{Var(D)}\ge\prod_{i=1}^{k}\left(1+\frac{2L_i}{p}+\frac{2L_i^2}{p^2}\right)$$

With $L=2$ and $p=5$, one stage gives $1+0.8+0.32=2.12$. Three stages give $2.12^3\approx 9.53$. These are model-based lower bounds, and real-world behavior varies with policies, demand patterns and information sharing.

**Cash-to-cash cycle.** The focal firm sits between payables to suppliers and receivables from customers:

$$C2C=DIO+DSO-DPO$$

where DIO is days inventory outstanding, DSO is days sales outstanding and DPO is days payables outstanding. With DIO of 60, DSO of 30 and DPO of 45, $C2C=45$ days.

### Mapping Procedure

```mermaid
flowchart TD
    A["Define focal firm and product scope"] --> B["Set boundaries: tier depth, breadth threshold, geography"]
    B --> C["Map Tier 1 and C1 from BOM, AP/AR and contract data"]
    C --> D["Extend to Tier 2+ via supplier disclosure, surveys, trade data"]
    D --> E["Classify nodes into upstream, midstream, downstream"]
    E --> F["Annotate nodes and edges: location, lead time, volume, criticality"]
    F --> G["Compute metrics: depth, breadth, concentration, lead time"]
    G --> H{"Gaps or surprises?"}
    H -->|"Yes"| D
    H -->|"No"| I["Publish and schedule periodic refresh"]
```

**Boundary decisions to document**

- **Product scope:** map per product family, since one firm has many networks.
- **Depth cutoff:** the number of tiers mapped, or all tiers reaching raw material for critical items.
- **Breadth cutoff:** spend or criticality thresholds below which suppliers are excluded.
- **Unit of analysis:** dyad (two firms), triad (three firms), chain or full network.

**Data sources.** Typical sources include bills of materials, accounts payable and receivable records, purchase orders, supplier self-disclosure, supplier surveys and customs or trade records. Sub-tier data is usually incomplete, so mark confidence per edge.

### Worked Example

An electric-vehicle OEM is the focal firm. The graph encodes S1 to S4 suppliers, downstream customers and edge lead times in weeks (illustrative values).

**Example**

```python
from collections import defaultdict
import networkx as nx

edges = [
    ("LithiumMine", "CathodeMaker", 6),
    ("CathodeMaker", "CellMaker", 4),
    ("CellMaker", "PackAssembler", 5),
    ("PackAssembler", "OEM", 2),
    ("SteelMill", "CellMaker", 2),
    ("SteelMill", "StampingShop", 3),
    ("StampingShop", "OEM", 2),
    ("ChipFab", "ChipPackager", 10),
    ("ChipPackager", "ECUSupplier", 6),
    ("ECUSupplier", "OEM", 3),
    ("OEM", "Distributor", 2),
    ("Distributor", "Dealer", 1),
    ("Dealer", "Consumer", 1),
    ("OEM", "FleetOperator", 3),
]

G = nx.DiGraph()
G.add_weighted_edges_from(edges, weight="lt")
focal = "OEM"

# dict() wraps the result because the return type of the
# single_target function differs across networkx versions.
up = dict(nx.single_target_shortest_path_length(G, focal))
down = dict(nx.single_source_shortest_path_length(G, focal))

def group_by_tier(dist):
    tiers = defaultdict(list)
    for node, d in dist.items():
        if node != focal:
            tiers[d].append(node)
    return {d: sorted(names) for d, names in sorted(tiers.items())}

up_tiers = group_by_tier(up)
down_tiers = group_by_tier(down)

print("Upstream tiers (shortest path to focal):")
for d, names in up_tiers.items():
    print(f"  S{d}: {', '.join(names)}")
print("Downstream tiers (shortest path from focal):")
for d, names in down_tiers.items():
    print(f"  C{d}: {', '.join(names)}")

d_up, d_down = max(up_tiers), max(down_tiers)
print(f"Upstream depth = {d_up}, downstream depth = {d_down}")
print(f"Upstream-depth ratio = {d_up / (d_up + d_down):.2f}")

longest = max(len(p) - 1 for p in nx.all_simple_paths(G, "SteelMill", focal))
print(f"SteelMill: shortest = {up['SteelMill']}, longest = {longest}")

# Longest-path lead time requires an acyclic graph; reverse-logistics
# loops must be removed or modeled separately.
upstream_view = G.subgraph(nx.ancestors(G, focal) | {focal})
path = nx.dag_longest_path(upstream_view, weight="lt")
weeks = nx.dag_longest_path_length(upstream_view, weight="lt")
print(f"Critical upstream lead time = {weeks} weeks via {' -> '.join(path)}")
```

**Output**

```text
Upstream tiers (shortest path to focal):
  S1: ECUSupplier, PackAssembler, StampingShop
  S2: CellMaker, ChipPackager, SteelMill
  S3: CathodeMaker, ChipFab
  S4: LithiumMine
Downstream tiers (shortest path from focal):
  C1: Distributor, FleetOperator
  C2: Dealer
  C3: Consumer
Upstream depth = 4, downstream depth = 3
Upstream-depth ratio = 0.57
SteelMill: shortest = 2, longest = 3
Critical upstream lead time = 19 weeks via ChipFab -> ChipPackager -> ECUSupplier -> OEM
```

**Reading the result**

- The OEM sits mid-network, with four upstream tiers and three downstream tiers.
- Breadth narrows toward the raw-material end: tier widths are 3, 3, 2 and 1 going upstream.
- SteelMill appears in two tiers depending on the path. Tier labels must state their path convention.
- The 19-week semiconductor path, not the 17-week battery path, sets the planning horizon, even though the battery chain is deeper.

### Design and Governance Implications

- **Segment-specific strategies.** Upstream segments emphasize supplier development, dual sourcing and traceability. Midstream emphasizes capacity and make-versus-buy. Downstream emphasizes demand sensing, channel design and returns.
- **Extend visibility selectively.** Mapping every sub-tier node is rarely feasible, so extend depth where criticality, spend or regulatory exposure is highest.
- **Contract flow-down.** Because direct contracts reach only adjacent tiers, requirements for quality, ethics and disclosure must be cascaded through S1 and C1.
- **Re-map on change.** Acquisitions, outsourcing and new sourcing regions shift both the focal firm's position and the segment boundaries.

### Common Pitfalls

- Using "upstream" or "midstream" without stating the convention (focal-relative, value-stage or energy industry).
- Treating Tier 1 visibility as network visibility and missing shared sub-tier suppliers.
- Assuming one tier number per firm when multiple paths exist.
- Mapping one product family and extrapolating to the whole firm.
- Applying acyclic-graph algorithms to networks containing reverse-logistics loops.
- Confusing the focal firm with the most powerful firm. Focal means "the perspective", not "the dominant player".

**Conclusion**

The focal firm turns an undifferentiated web of organizations into a navigable structure. Tiers, directional segments, depth, breadth and position can all be defined and measured from that single reference point. The upstream, midstream and downstream labels are conventions, so documenting which one is in use prevents most mapping errors. Once the structure is explicit, the quantitative lenses (concentration, cumulative lead time, demand amplification and working capital) show where the focal firm's position creates exposure or opportunity.

**Related Topics**

- Tier visibility and sub-tier mapping techniques
- Dyads, triads and network-level units of analysis
- Network shapes: converging, diverging and hourglass structures
- Horizontal and vertical integration and make-versus-buy
- Channel captaincy and power in supply networks
- Bullwhip effect mitigation and information sharing
- Reverse logistics and closed-loop supply chains
- Supply network risk propagation and concentration analysis