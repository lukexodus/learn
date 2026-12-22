## Definition and Scope of Supply Chain Architecture


### Overview

**Supply chain architecture** is the structural blueprint of a supply chain: which entities participate, how they are arranged into tiers and networks, which flows connect them, and which governance, process, and technology mechanisms coordinate them. It answers the question *"What is the shape of the system, and why?"* rather than *"What should we ship today?"*

Architecture sits between high-level business strategy and day-to-day execution. Strategy sets competitive priorities such as cost, speed, resilience, and sustainability. Architecture translates those priorities into durable structural choices. Operations run within the structure those choices create.

### Formal Definition

A working definition used throughout this reference:

> Supply chain architecture is the set of structural, relational, process, and information design decisions that define the participants of a supply chain (nodes), their arrangement across tiers (echelons), the flows exchanged between them (links), and the governance and coordination mechanisms that bind them to a focal firm's strategy.

Formally, a supply chain can be modeled as a directed, weighted, attributed graph:

$$G = (V, E, \phi, \omega)$$

where:

- $V$ is the set of nodes (suppliers, plants, warehouses, carriers, retailers, customers)
- $E \subseteq V \times V$ is the set of directed links (material, information, or financial flows)
- $\phi$ maps each node to its attributes (capacity, location, tier, capabilities, ownership)
- $\omega$ maps each link to its attributes (lead time, cost, contract type, reliability)

The **architecture** is the specification of $G$ together with the rules governing how it is coordinated and how it may change.

### Architecture Versus Adjacent Concepts

Several terms are used loosely in practice. Distinguishing them keeps scope boundaries clear.

| Concept | Core Question | Typical Horizon | Example Artifact |
| --- | --- | --- | --- |
| Supply chain strategy | What competitive priorities must the supply chain serve? | Multi-year | Cost-versus-responsiveness positioning |
| **Supply chain architecture** | What structure, tiers, flows, and governance realize the strategy? | Multi-year, revised at structural change points | Tiered network map, sourcing structure, decoupling point |
| Network design | Where do facilities go and how much flows between them? | Strategic to tactical | Facility-location optimization model |
| Operating model | Who decides what, and with which processes and capabilities? | Multi-year | Decision-rights matrix, process catalog |
| Supply chain management (execution) | How are plans carried out day to day? | Daily to quarterly | Production schedules, replenishment orders |

Horizons are conventional ranges and vary by industry and organization.

```mermaid
flowchart TD
    A["Business Strategy"] --> B["Supply Chain Strategy"]
    B --> C["Supply Chain Architecture"]
    C --> D["Network Design"]
    C --> E["Operating Model"]
    C --> F["Information and Technology Architecture"]
    D --> G["Execution and Operations"]
    E --> G
    F --> G
    G -. "performance feedback" .-> B
```

### Scope Dimensions

Supply chain architecture spans five layers plus a cross-cutting concern.

(svg_diagram) below summarizes the layers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-label="Layers of supply chain architecture scope">
<title>Supply Chain Architecture Scope Layers (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Supply Chain Architecture Scope Layers (svg_diagram)</text>
<rect x="20" y="50" width="580" height="60" rx="8" fill="#e8f0fe" stroke="#4a6fa5" stroke-width="1.5" />
<text x="35" y="75" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">1. Strategy &amp; Governance</text>
<text x="35" y="97" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Competitive priorities, make-vs-buy, partner roles, contracts, power</text>
<rect x="20" y="120" width="580" height="60" rx="8" fill="#e6f4ea" stroke="#3b7a57" stroke-width="1.5" />
<text x="35" y="145" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">2. Network Structure</text>
<text x="35" y="167" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Nodes, tiers, links, topology, geography, echelons</text>
<rect x="20" y="190" width="580" height="60" rx="8" fill="#fff4e0" stroke="#b7791f" stroke-width="1.5" />
<text x="35" y="215" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">3. Process &amp; Flow</text>
<text x="35" y="237" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Plan, source, make, deliver, return; material, information, financial flows</text>
<rect x="20" y="260" width="580" height="60" rx="8" fill="#f3e8ff" stroke="#7b4fa3" stroke-width="1.5" />
<text x="35" y="285" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">4. Information &amp; Technology</text>
<text x="35" y="307" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">ERP, WMS, TMS, EDI/API, control tower, data standards, traceability</text>
<rect x="20" y="330" width="580" height="60" rx="8" fill="#fde8e8" stroke="#b04a4a" stroke-width="1.5" />
<text x="35" y="355" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">5. Organization &amp; Capabilities</text>
<text x="35" y="377" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Roles, decision rights, KPIs, skills, collaboration mechanisms</text>
<rect x="620" y="50" width="120" height="340" rx="8" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="680" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Cross-cutting</text>
<text x="680" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Risk &amp; Resilience</text>
<text x="680" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Sustainability</text>
<text x="680" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Compliance</text>
<text x="380" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Layers are interdependent: a change in one typically forces changes in the others.</text>
</svg>

#### 1. Strategy and Governance Layer

This layer defines why the structure exists and who holds authority.

- **Competitive alignment:** Fisher's well-known framework matches *functional* products (stable demand, low margin) with *efficient* supply chains and *innovative* products (volatile demand, high margin) with *responsive* supply chains.
- **Make-versus-buy and vertical integration:** which activities the focal firm performs and which it delegates to tiers.
- **Relationship governance:** arm's-length spot buying, long-term contracts, strategic alliances, joint ventures, or equity ownership.
- **Power and dependency:** which party dictates terms, and how dependence is distributed.

#### 2. Network Structure Layer

This layer defines the physical and organizational shape.

- **Nodes:** raw material extractors, component makers, assemblers, distribution centers, retailers, and third-party logistics providers.
- **Tiers (echelons):** the distance of a node from the focal firm. A **Tier 1 supplier** sells directly to the focal firm, a **Tier 2 supplier** sells to Tier 1, and so on to **Tier n**.
- **Links:** the transactional or physical connections between nodes.
- **Topology:** the overall pattern of connections (see the archetypes below).
- **Geography:** the location of nodes and its implications for lead time, tariffs, and exposure to regional disruption.

#### 3. Process and Flow Layer

This layer defines what moves and which processes transform it.

- **Material flow:** goods moving downstream, plus returns and recycling moving upstream.
- **Information flow:** forecasts, orders, inventory positions, shipment status, and quality data.
- **Financial flow:** payments, credit terms, supply chain financing, and invoicing.
- **Process reference models:** the APICS/ASCM **SCOR** model classically organizes processes into Plan, Source, Make, Deliver, Return, and Enable. The newer SCOR Digital Standard regroups them (Plan, Order, Source, Transform, Fulfill, Return, Orchestrate). Exact names depend on the version in use.

#### 4. Information and Technology Layer

This layer defines how the structure is made visible and controllable.

- Transactional systems (ERP, WMS, TMS, procurement platforms)
- Data exchange standards (EDI, REST APIs, GS1 identifiers)
- Visibility platforms (control towers, event streaming, track-and-trace)
- Master data and traceability, including multi-tier supplier mapping

#### 5. Organization and Capabilities Layer

This layer defines who does what.

- Decision rights across firms and functions
- Performance measurement (KPIs and scorecards)
- Collaboration mechanisms such as S&OP, vendor-managed inventory (VMI), and collaborative planning, forecasting, and replenishment (CPFR)
- Talent and analytical capability

#### Cross-Cutting Concern: Risk, Resilience, and Sustainability

Risk exposure, regulatory compliance, and environmental and social impact are properties of the whole architecture, not of any single layer. For example, concentration of a critical input at one Tier 3 node is a structural fact that no operational tactic can fully offset.

### The Tiered Structure

A **tiered structure** classifies supply chain participants by their transactional distance from a focal firm (the entity whose perspective defines the chain, commonly an OEM or brand owner).

```mermaid
flowchart LR
    subgraph T3["Tier 3 Suppliers"]
        S3A["Raw Material Producer"]
        S3B["Specialty Chemical Producer"]
    end
    subgraph T2["Tier 2 Suppliers"]
        S2A["Component Manufacturer"]
        S2B["Sub-assembly Manufacturer"]
    end
    subgraph T1["Tier 1 Suppliers"]
        S1A["Module Integrator"]
    end
    OEM["Focal Firm / OEM"]
    DC["Distribution Center"]
    RT["Retailer / Dealer"]
    CU["End Customer"]
    S3A --> S2A
    S3B --> S2B
    S2A --> S1A
    S2B --> S1A
    S1A --> OEM
    OEM --> DC
    DC --> RT
    RT --> CU
    CU -. "demand and order information" .-> RT
    RT -. "orders and forecasts" .-> OEM
    OEM -. "orders and forecasts" .-> S1A
```

Key conventions:

- **Upstream** means toward suppliers and **downstream** means toward customers, relative to the focal firm.
- Tier numbering is relative to the chosen focal firm. A Tier 1 supplier to one firm may be the focal firm in its own chain.
- Nodes frequently occupy **multiple tiers** at once, for example a chemical producer that supplies both a Tier 2 and a Tier 3 firm. Tier assignment by shortest path is therefore a modeling convention, not a physical fact.
- Visibility usually degrades with depth. Many firms hold reliable data on Tier 1 and progressively less on deeper tiers.

### Scope Boundaries

Architecture is concerned with **structure and rules**, not individual transactions. The boundary is permeable, since operational data informs when the structure needs to change.

| Within Architectural Scope | Outside Architectural Scope (Operational or Tactical) |
| --- | --- |
| Which tiers and nodes exist, and why | Daily production scheduling |
| Single-, dual-, or multi-sourcing structure | Expediting an individual purchase order |
| Location and role of plants and distribution centers | Weekly replenishment quantities |
| Position of the customer-order decoupling point | Dock-door assignment |
| Contract and governance model with each tier | Negotiating a single shipment rate |
| Data standards and integration approach | Resolving one failed data transmission |
| Visibility depth (how many tiers are mapped) | Chasing one late delivery |

#### Extent of the Chain: Direct, Extended, Ultimate

Mentzer et al. (2001) distinguish three scopes of a supply chain, which is useful for deciding how far the architecture reaches:

- **Direct supply chain:** a company, a supplier, and a customer connected by upstream and downstream flows.
- **Extended supply chain:** adds the suppliers of the immediate supplier and the customers of the immediate customer.
- **Ultimate supply chain:** all organizations from the initial supplier to the ultimate customer, including logistics, financial, and market-research service providers.

### Architectural Archetypes

Common topologies describe how nodes connect.

| Archetype | Pattern | Typical Example |
| --- | --- | --- |
| Linear (serial) | One node feeds the next in a sequence | Simple commodity chain |
| Convergent ("V") | Many inputs combine into few outputs | Automotive or aerospace assembly |
| Divergent ("A") | Few inputs fan out into many outputs | Consumer goods distribution, chemicals |
| Hybrid ("X" or "T") | Convergence followed by divergence | Electronics: component assembly, then multi-channel distribution |
| Network (web) | Many-to-many with multiple paths and shared nodes | Global manufacturing ecosystems |

#### Structural Design Variables

| Decision | Options | Typical Trade-off |
| --- | --- | --- |
| Sourcing structure | Single, dual, multi-source | Cost and relationship depth versus concentration risk |
| Number of echelons | Direct-to-customer versus multi-stage distribution | Speed and cost versus inventory pooling |
| Decoupling point | Make-to-stock, assemble-to-order, make-to-order, engineer-to-order | Responsiveness versus inventory investment |
| Push-pull boundary | Forecast-driven upstream, demand-driven downstream | Efficiency versus variety handling |
| Product modularity | Modular versus integral product architecture | Flexibility of partner choice versus system-level optimization |
| Geographic footprint | Offshore, nearshore, onshore, regionalized | Labor cost versus lead time and geopolitical exposure |
| Integration level | Vertical integration, partnership, market transaction | Control versus flexibility and capital |

A recurring observation in the literature (sometimes called the *mirroring hypothesis*) is that product architecture and organizational or supply chain architecture tend to resemble each other: modular products make it easier to use independent suppliers, while tightly integrated products tend to favor closer or owned relationships. This is a tendency, not a rule.

### Quantitative Representation

Treating the chain as a graph $G = (V, E)$ allows structural properties to be measured.

**Directed network density** (the fraction of possible links that exist):

$$D = \frac{|E|}{|V|\,(|V|-1)}$$

**Vertical complexity** is the number of tiers between the focal firm and the furthest supplier:

$$C_v = \max_{v \in V} d(v, f)$$

where $d(v, f)$ is the shortest-path distance (in links) from node $v$ to the focal firm $f$.

**Horizontal complexity** is the number of nodes within each tier. A common simple measure is $C_h = \max_t |V_t|$, where $V_t$ is the set of nodes in tier $t$.

**Architecture-level total cost** (a simplified network design objective) combines fixed, flow, and inventory costs:

$$\min \; \sum_{i \in V} F_i\,y_i + \sum_{(i,j) \in E} c_{ij}\,x_{ij} + \sum_{i \in V} h_i\,I_i$$

where $y_i \in \{0,1\}$ indicates whether node $i$ is used, $F_i$ is its fixed cost, $x_{ij}$ is the flow on link $(i,j)$, $c_{ij}$ is the unit link cost, $h_i$ is the unit holding cost, and $I_i$ is average inventory at node $i$. Real models add capacity, service-level, and lead-time constraints.

**Bullwhip ratio** (demand amplification between adjacent tiers), a signature symptom of architecture and information-sharing choices:

$$BW = \frac{\operatorname{Var}(\text{orders placed})}{\operatorname{Var}(\text{demand received})}$$

Values above 1 indicate amplification as orders move upstream.

### Practical Example: Modeling a Tiered Structure in Python

The following model represents a simplified automotive and electronics supply chain as a directed graph, assigns tiers by shortest-path distance from the focal firm, and computes structural metrics. Edges point from supplier to buyer.

**Example**

```python
from collections import defaultdict
import networkx as nx

# Edges: (supplier, buyer)
edges = [
    ("Seat", "OEM"),
    ("Elec", "OEM"),
    ("Foam", "Seat"),
    ("Fabric", "Seat"),
    ("PCB", "Elec"),
    ("Chip", "Elec"),
    ("Chem", "Foam"),
    ("Chem", "Fabric"),      # shared supplier feeding two Tier 2 nodes
    ("Wafer", "Chip"),
    ("Laminate", "PCB"),
    ("Silicon", "Wafer"),
]

G = nx.DiGraph(edges)
FOCAL = "OEM"

# Tier = shortest-path distance from the focal firm, walking upstream
tier_of = nx.shortest_path_length(G.reverse(), source=FOCAL)

tiers = defaultdict(list)
for node, t in tier_of.items():
    tiers[t].append(node)

print(f"Nodes: {G.number_of_nodes()}, Edges: {G.number_of_edges()}")
print(f"Tier depth (vertical complexity): {max(tier_of.values())}")
for t in sorted(tiers):
    print(f"Tier {t} (n={len(tiers[t])}): {sorted(tiers[t])}")

print(f"Directed density: {nx.density(G):.3f}")
print(f"Shared suppliers (fan-out > 1): {[n for n in G if G.out_degree(n) > 1]}")

# Downstream impact: how many nodes sit downstream of each supplier
impact = {n: len(nx.descendants(G, n)) for n in G if n != FOCAL}
for n, v in sorted(impact.items(), key=lambda kv: (-kv[1], kv[0])):
    print(f"{n:<10} affects {v} downstream nodes")
```

**Output**

```text
Nodes: 11, Edges: 11
Tier depth (vertical complexity): 4
Tier 0 (n=1): ['OEM']
Tier 1 (n=2): ['Elec', 'Seat']
Tier 2 (n=4): ['Chip', 'Fabric', 'Foam', 'PCB']
Tier 3 (n=3): ['Chem', 'Laminate', 'Wafer']
Tier 4 (n=1): ['Silicon']
Directed density: 0.100
Shared suppliers (fan-out > 1): ['Chem']
Chem       affects 4 downstream nodes
Silicon    affects 4 downstream nodes
Laminate   affects 3 downstream nodes
Wafer      affects 3 downstream nodes
Chip       affects 2 downstream nodes
Fabric     affects 2 downstream nodes
Foam       affects 2 downstream nodes
PCB        affects 2 downstream nodes
Elec       affects 1 downstream nodes
Seat       affects 1 downstream nodes
```

**Interpretation**

- The deepest supplier (Silicon) sits at Tier 4, so the architecture has a vertical complexity of 4, yet a firm mapping only Tier 1 would see 2 of the 10 suppliers.
- `Chem` is a shared Tier 3 supplier whose failure would propagate to two Tier 2 nodes and on to the focal firm. This kind of hidden concentration is an architectural property that tier mapping exposes.
- Output ordering and tier assignment follow the shortest-path convention chosen here. A longest-path convention would assign some nodes to different tiers, and library versions may differ in iteration order, so sorting is applied for stable output.

### Applying the Scope in Practice

A practitioner scoping an architecture initiative typically works through these questions:

1. **Define the focal firm and product family.** Tiers are meaningless without a reference point and a bounded product scope.
2. **Choose the extent:** direct, extended, or ultimate supply chain.
3. **Map the nodes and links** to the target depth, recording tier, location, capacity, ownership, and criticality.
4. **Identify the flows** (material, information, financial, returns) on each link.
5. **Characterize the governance** of each relationship: contract type, data-sharing rights, and dependence.
6. **Overlay risk and sustainability attributes**, such as single-source status, geographic concentration, and regulatory exposure.
7. **Evaluate against strategy.** Test whether the structure supports the intended cost, speed, and resilience priorities.
8. **Establish a change process,** since architecture is revised at structural change points such as new products, market entry, acquisitions, or disruptions.

### Common Pitfalls

- **Treating architecture as an org chart.** The supply chain crosses legal entities, and its governance is relational as much as hierarchical.
- **Stopping at Tier 1.** Concentration and compliance risks frequently originate in deeper tiers that are not mapped.
- **Static thinking.** Nodes, contracts, and flows change, so the architecture needs periodic reassessment.
- **One architecture for all products.** Different product families often justify different architectures within the same company.
- **Ignoring information and financial flows.** Material-only maps miss the mechanisms that drive amplification and liquidity risk.
- **Confusing optimization with architecture.** A cost-optimal network for a single scenario may be fragile; architecture explicitly considers structural flexibility and robustness.

**Key Points**

- Supply chain architecture is the structural design of participants, tiers, flows, and governance that realizes a supply chain strategy.
- It sits between strategy (the *why*) and operations (the *how, day to day*), and constrains both.
- Scope spans five interdependent layers (strategy and governance, network structure, process and flow, information and technology, organization and capabilities) with risk, resilience, and sustainability cutting across all of them.
- Tiers are relative to a focal firm, can overlap, and are often only partially visible beyond Tier 1.
- Graph models give measurable structural properties such as density, tier depth, and shared-supplier concentration.
- Architectural archetypes (linear, convergent, divergent, hybrid, network) and design variables (sourcing, echelons, decoupling point, modularity, footprint, integration) describe the available choices and their trade-offs.

**Conclusion**

Defining supply chain architecture precisely lets organizations discuss structure separately from execution. Scope should be set deliberately by choosing the focal firm, the product family, the extent of the chain, and the mapping depth. With that boundary, the architecture can be modeled, measured, and compared against strategic priorities, which makes later work on tiered structures, sourcing, resilience, and digital visibility more rigorous.

**Related Topics**

- Tier 1, Tier 2, and Tier n supplier classification and multi-tier visibility mapping
- Supply chain network design and facility location optimization
- Make-versus-buy and vertical integration decisions
- Customer-order decoupling point and push-pull strategies
- Product architecture (modular versus integral) and supply chain alignment
- The SCOR model and process reference frameworks
- Supply chain governance, contracts, and relationship types
- Supply chain risk, resilience, and concentration analysis
- Bullwhip effect and information-sharing mechanisms
- Digital supply chain architecture: control towers, digital twins, and data standards
- Sustainability, traceability, and regulatory due diligence across tiers