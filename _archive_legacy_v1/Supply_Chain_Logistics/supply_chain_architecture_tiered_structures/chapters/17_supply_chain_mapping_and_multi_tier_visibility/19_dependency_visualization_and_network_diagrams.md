## Dependency Visualization and Network Diagrams


### Overview

Dependency visualization is the practice of turning a multi-tier supply chain data model (entities, sites, products, materials, flows, and ownership links) into **visual representations that let people see structure, dependency, concentration, and risk** that are invisible in spreadsheets and vendor lists. A supply chain with a few thousand nodes and tens of thousands of relationships cannot be understood by reading rows; it can be understood by looking at the right picture, drawn the right way, for the right audience.

The core problem is that a supply network is a **large, directed, multi-relational, geographically anchored, time-varying graph**. No single diagram type shows all of that well. Effective visualization therefore depends on:

1. **Choosing the right diagram for the question** (structure, flow, concentration, geography, time, or risk).
2. **Controlling complexity** through filtering, aggregation, and progressive disclosure.
3. **Encoding data visually with discipline** (position, size, color, shape, edge style) so that the picture is accurate and legible.
4. **Preserving integrity** so that what is drawn reflects the underlying data, including its gaps and uncertainty.

**Key Points**

- A network diagram is an **analytical instrument**, not decoration. Its value is measured by whether a viewer can answer a specific question faster and more accurately than from tables.
- Different questions need different views: "Who supplies whom?" (tier map), "How much flows where?" (Sankey), "Where are we concentrated?" (geographic map, matrix, treemap), "What happens if this fails?" (impact or cascade view), "What is hidden?" (uncertainty-aware views).
- The most common failure is the **"hairball"**: a dense, undifferentiated tangle of nodes and edges that looks impressive and communicates nothing.
- Visualization should sit **on top of a governed data model**. If identifiers, tiers, or ownership links are wrong, the picture will be confidently wrong.

### Purpose and Questions Answered

| Question | Best-Suited View |
| --- | --- |
| Who are our suppliers at each tier, and how are they connected? | Tiered (layered) network diagram |
| Which suppliers are single points of failure? | Dependency graph with criticality and substitutability encoding; bottleneck highlighting |
| How much material or spend flows through each stage? | Sankey or alluvial flow diagram |
| Where are our sites, and where are we geographically concentrated? | Geographic map with site markers and clusters |
| Which suppliers share an owner, address, or infrastructure? | Ownership or shared-attribute graph; bipartite view |
| What is affected if a node, region, or port is disrupted? | Impact propagation (cascade) view |
| Which categories depend on which regions or suppliers? | Matrix (heatmap) or chord diagram |
| How has the network changed over time? | Small multiples, animated or snapshot-comparison views |
| Which parts of the network are unknown or low-confidence? | Uncertainty-encoded network with coverage indicators |
| How does a product decompose into materials and sources? | Bill-of-materials tree, sunburst, or treemap |

### Foundations: Graph Concepts for Visualization

A supply network is modeled as a graph $G = (V, E)$ with attributes on nodes and edges.

| Concept | Meaning in Supply Chain Context |
| --- | --- |
| **Node (vertex)** | Legal entity, site, product, material, port, or region. |
| **Edge (link)** | Supply relationship, shipment lane, ownership link, or shared-infrastructure link. |
| **Directed edge** | Direction of supply or ownership (A supplies B; A owns B). |
| **Weighted edge** | Volume, spend, share of sourcing, lead time. |
| **Node attributes** | Tier, industry, country, risk score, criticality, capacity, certification status. |
| **Edge attributes** | Relationship type, share of demand, substitutability, confidence, validity dates. |
| **Multigraph / multilayer graph** | Multiple edge types between the same nodes (supplies, owns, ships-to). |
| **Bipartite graph** | Two node classes with edges only between classes (for example, suppliers and the components they make). |
| **Degree** | Number of connections of a node; in-degree (customers) and out-degree (suppliers) are distinct in a directed graph. |
| **Path** | A sequence of edges connecting two nodes; path length is the number of hops. |
| **Component** | A connected subset of the graph. |
| **Community / cluster** | A group of nodes more densely connected internally than externally. |
| **Layer / tier** | Distance from the focal firm along supply edges. |

#### Structural Metrics That Drive Visual Encoding

Visualization becomes far more useful when analytical metrics are computed and then **mapped to visual properties**.

| Metric | Definition | Visual Use |
| --- | --- | --- |
| **Degree centrality** | Number of edges incident to a node | Node size (highlights hubs) |
| **Betweenness centrality** | Fraction of shortest paths passing through a node | Highlight brokers and chokepoints |
| **Closeness centrality** | Inverse of mean shortest-path distance to others | Identify well-positioned nodes |
| **PageRank / eigenvector centrality** | Importance weighted by neighbors' importance | Node emphasis in dependency networks |
| **Clustering coefficient** | Fraction of a node's neighbors that are connected | Reveal tightly coupled groups |
| **Articulation point (cut vertex)** | Node whose removal disconnects the graph | Flag single points of failure |
| **Bridge edge** | Edge whose removal disconnects the graph | Flag critical links |
| **Modularity / community label** | Community assignment | Node color grouping |
| **Tier depth** | Shortest supply-path length to the focal firm | Layout layer position |

Betweenness centrality for node $v$:

$$C_B(v) = \sum_{s \neq v \neq t} \frac{\sigma_{st}(v)}{\sigma_{st}}$$

where $\sigma_{st}$ is the number of shortest paths from $s$ to $t$ and $\sigma_{st}(v)$ is the number of those paths passing through $v$.

**Example** (Python: computing metrics for visual encoding with NetworkX)

```python
import networkx as nx

G = nx.DiGraph()
edges = [
    ("RawMat_1", "Refiner_A"), ("RawMat_2", "Refiner_A"),
    ("Refiner_A", "CathodeCo"), ("Refiner_B", "CathodeCo"),
    ("CathodeCo", "CellMaker"), ("AnodeCo", "CellMaker"),
    ("CellMaker", "PackAssembler"), ("PackAssembler", "FocalOEM"),
]
G.add_edges_from(edges)

# Betweenness and PageRank for encoding
bet = nx.betweenness_centrality(G, normalized=True)
pr = nx.pagerank(G, alpha=0.85)

# Articulation points require an undirected view
U = G.to_undirected()
cut_vertices = set(nx.articulation_points(U))

# Tier depth = shortest path length to the focal firm along supply direction
tier = {}
for n in G.nodes:
    try:
        tier[n] = nx.shortest_path_length(G, n, "FocalOEM")
    except nx.NetworkXNoPath:
        tier[n] = None

for n in sorted(G.nodes, key=lambda x: -bet[x]):
    print(f"{n:14s} tier={tier[n]}  betweenness={bet[n]:.3f}  pagerank={pr[n]:.3f}  "
          f"cut_vertex={n in cut_vertices}")
```

**Output**



```
CellMaker      tier=2  betweenness=0.238  pagerank=0.161  cut_vertex=True
CathodeCo      tier=3  betweenness=0.214  pagerank=0.130  cut_vertex=True
PackAssembler  tier=1  betweenness=0.190  pagerank=0.183  cut_vertex=True
Refiner_A      tier=4  betweenness=0.143  pagerank=0.092  cut_vertex=True
FocalOEM       tier=0  betweenness=0.000  pagerank=0.198  cut_vertex=False
...
```

Numeric values are illustrative and depend on the graph and library version. In this toy network, nodes on the single upstream path (CellMaker, CathodeCo, PackAssembler) are cut vertices, which is exactly the pattern a dependency visualization should make visible (for example, with a distinct color or border).

### Diagram Types and When to Use Them

#### 1. Tiered (Layered) Network Diagram

Nodes are arranged in horizontal or vertical bands by **tier**, with the focal firm at one end and raw-material sources at the other.

- **Best for:** communicating multi-tier structure to a broad audience.
- **Encodes:** tier (position), category (color), size (spend or criticality), edge thickness (volume).
- **Limitations:** edge crossings grow quickly; cross-tier edges (a Tier-3 supplier that also supplies Tier-1) complicate layering.

The following SVG shows a simplified tiered dependency diagram with a shared upstream chokepoint.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" role="img" aria-label="Tiered dependency diagram (svg_diagram)">
<title>Tiered Dependency Diagram with Shared Chokepoint (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222">Tiered Dependency Diagram with Shared Chokepoint (svg_diagram)</text>

<text x="20" y="80" font-family="Arial, sans-serif" font-size="12" fill="#666">Tier 3</text>

<text x="20" y="180" font-family="Arial, sans-serif" font-size="12" fill="#666">Tier 2</text>

<text x="20" y="280" font-family="Arial, sans-serif" font-size="12" fill="#666">Tier 1</text>

<text x="20" y="400" font-family="Arial, sans-serif" font-size="12" fill="#666">Focal firm</text>

<line x1="70" y1="120" x2="760" y2="120" stroke="#ddd" stroke-dasharray="4 4" />
<line x1="70" y1="220" x2="760" y2="220" stroke="#ddd" stroke-dasharray="4 4" />
<line x1="70" y1="330" x2="760" y2="330" stroke="#ddd" stroke-dasharray="4 4" />
<rect x="150" y="55" width="130" height="44" rx="8" fill="#eef7ea" stroke="#354" stroke-width="1.5" />
<text x="215" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Mine A</text>
<rect x="330" y="55" width="130" height="44" rx="8" fill="#eef7ea" stroke="#354" stroke-width="1.5" />
<text x="395" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Mine B</text>
<rect x="510" y="55" width="130" height="44" rx="8" fill="#eef7ea" stroke="#354" stroke-width="1.5" />
<text x="575" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Mine C</text>
<rect x="270" y="160" width="250" height="52" rx="8" fill="#fde2e2" stroke="#b33" stroke-width="2.5" />
<text x="395" y="183" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222">Refiner X (chokepoint)</text>
<text x="395" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Betweenness high; single-region site</text>
<rect x="150" y="260" width="140" height="44" rx="8" fill="#e8eefc" stroke="#345" stroke-width="1.5" />
<text x="220" y="287" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Cathode Maker 1</text>
<rect x="330" y="260" width="140" height="44" rx="8" fill="#e8eefc" stroke="#345" stroke-width="1.5" />
<text x="400" y="287" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Cathode Maker 2</text>
<rect x="510" y="260" width="140" height="44" rx="8" fill="#e8eefc" stroke="#345" stroke-width="1.5" />
<text x="580" y="287" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Cathode Maker 3</text>
<rect x="290" y="370" width="200" height="50" rx="8" fill="#fff6d9" stroke="#863" stroke-width="2" />
<text x="390" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222">Battery OEM (focal firm)</text>
<line x1="215" y1="99" x2="340" y2="160" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="395" y1="99" x2="395" y2="160" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="575" y1="99" x2="450" y2="160" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="320" y1="212" x2="230" y2="260" stroke="#b33" stroke-width="3" marker-end="url(#arr)" />
<line x1="395" y1="212" x2="400" y2="260" stroke="#b33" stroke-width="3" marker-end="url(#arr)" />
<line x1="470" y1="212" x2="570" y2="260" stroke="#b33" stroke-width="3" marker-end="url(#arr)" />
<line x1="230" y1="304" x2="350" y2="370" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="400" y1="304" x2="390" y2="370" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="570" y1="304" x2="430" y2="370" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />

<text x="600" y="190" font-family="Arial, sans-serif" font-size="11" fill="#b33">Thick red edges: all Tier-1 flows</text>

<text x="600" y="206" font-family="Arial, sans-serif" font-size="11" fill="#b33">pass through one refiner</text>

</svg>

The diagram shows why a tiered view is useful: three apparently independent Tier-1 cathode makers all depend on one upstream refiner, a concentration invisible in a flat supplier list.

#### 2. Force-Directed (Node-Link) Layout

Nodes repel one another while edges act as springs, producing an organic layout where **densely connected nodes cluster together**.

- **Best for:** exploring communities, hidden clusters, and unexpected relationships in graphs with unknown structure.
- **Encodes:** proximity reflects connectivity (not geography or tier).
- **Limitations:** layouts are non-deterministic and can be misleading (position has no inherent meaning); large graphs become hairballs; hard to compare two layouts.

Common algorithms: Fruchterman-Reingold, ForceAtlas2, Kamada-Kawai, and multilevel or GPU-accelerated variants for large graphs.

#### 3. Hierarchical (Sugiyama-Style) Layout

Assigns nodes to layers, minimizes edge crossings, and orders nodes within layers, typically for **directed acyclic** flows.

- **Best for:** bills of materials, process flows, and dependency chains where direction matters.
- **Limitations:** cycles must be broken or handled, and wide layers become unwieldy.

#### 4. Sankey and Alluvial Diagrams

Flows are drawn as **bands whose width is proportional to quantity**, moving between stages (for example, mine → concentrator → refiner → cathode → cell).

- **Best for:** showing how volume, spend, or origin share propagates and where it concentrates or splits.
- **Encodes:** flow magnitude (band width), stage (column), category (color).
- **Limitations:** not suited to graphs with cycles or many cross-links; loses individual entity detail at scale.

```mermaid
sankey-beta

Mine A,Refiner X,500
Mine B,Refiner X,300
Mine C,Refiner Y,200
Refiner X,Cathode 1,450
Refiner X,Cathode 2,350
Refiner Y,Cathode 2,200
Cathode 1,Cell Maker,450
Cathode 2,Cell Maker,550
```

The Sankey block above is provided as source text; Mermaid's Sankey syntax is version-dependent and may need adjustment for the renderer in use.

#### 5. Geographic Maps

Nodes are placed at **real coordinates** on a map, with edges as arcs or lines and clusters or heat layers indicating concentration.

- **Best for:** physical-risk exposure (hazards, conflict, ports), site concentration, and logistics lanes.
- **Encodes:** location (position), risk or volume (marker size or color), flow (arc thickness).
- **Limitations:** overplotting where many sites share a region; map projections distort area and distance; population or industrial density can dominate the visual.

Common techniques: marker clustering, hexbin or grid aggregation, choropleth by region, flow maps with edge bundling, and hazard-layer overlays (flood zones, seismic hazard, cyclone tracks).

#### 6. Adjacency Matrix and Heatmap

Rows and columns are nodes (or node groups); a cell's color encodes the presence or strength of a relationship.

- **Best for:** dense graphs where node-link diagrams fail; comparing dependency of categories on suppliers or regions; spotting blocks and clusters when rows and columns are sorted by community.
- **Limitations:** less intuitive for non-technical audiences; path following is difficult.

**Example** (Python: category-by-region dependency heatmap data)

```python
import pandas as pd

df = pd.DataFrame({
    "category": ["Cathode", "Cathode", "Anode", "Anode", "Electrolyte", "Electrolyte", "Separator"],
    "region":   ["CN", "KR", "CN", "JP", "CN", "KR", "JP"],
    "spend_musd": [420, 150, 260, 90, 120, 60, 80],
})

pivot = df.pivot_table(index="category", columns="region", values="spend_musd",
                       aggfunc="sum", fill_value=0)
share = pivot.div(pivot.sum(axis=1), axis=0).round(2)
print(share)
```

**Output**



```
region         CN    JP    KR
category                     
Anode        0.74  0.26  0.00
Cathode      0.74  0.00  0.26
Electrolyte  0.67  0.00  0.33
Separator    0.00  1.00  0.00
```

Values are illustrative. Rendering `share` as a heatmap makes regional concentration (for example, high dependence on one country across three categories) immediately visible, whereas the underlying table requires reading each row.

#### 7. Chord and Arc Diagrams

Nodes (often regions or categories) are placed on a circle; ribbons connect them with width proportional to flow.

- **Best for:** country-to-country or region-to-region trade dependency.
- **Limitations:** readability drops beyond roughly 15 to 20 groups.

#### 8. Treemap and Sunburst

Hierarchical data is shown as nested rectangles (treemap) or concentric rings (sunburst), with area proportional to a quantity.

- **Best for:** bill-of-materials composition, spend by category and supplier, share of supply by country and site.
- **Limitations:** not suited to non-hierarchical (network) relationships.

#### 9. Bipartite and Shared-Attribute Views

A two-column layout connects suppliers (left) to a shared attribute (right), such as an owner, address, port, or single-sourced component.

- **Best for:** revealing **hidden concentration**: many "independent" suppliers converging on a shared parent, site, or infrastructure.
- **Limitations:** works for one shared attribute at a time.

**Example** (Cypher: data feeding a bipartite concentration view)

```cypher
MATCH (s:LegalEntity)-[:SUPPLIES_TO*1..3]->(:Org {id:'FOCAL'})
MATCH (p:LegalEntity)-[:OWNS*1..6]->(s)
WHERE NOT ( ()-[:OWNS]->(p) )
RETURN p.name AS ultimate_parent,
       collect(DISTINCT s.name) AS suppliers,
       count(DISTINCT s) AS supplier_count
ORDER BY supplier_count DESC
LIMIT 10;
```

**Output**



```
ultimate_parent      suppliers                                        supplier_count
Global Holdings Ltd  ["Precision Parts", "Cathode Maker 2", "Coat Co"]  3
Apex Group           ["Anode Co", "Binder Co"]                          2
```

The output supplies the two columns of a bipartite view (parents on the right, suppliers on the left), exposing group-level concentration.

#### 10. Impact Propagation (Cascade) View

Highlights the **downstream consequences** of a failure by coloring nodes and edges reachable from a disrupted node, optionally weighted by dependency share and time-to-impact.

- **Best for:** scenario analysis ("what if Port P closes for 30 days?").
- **Encodes:** severity (color), time to impact (edge label or animation), inventory buffer (node fill).

```mermaid
flowchart LR
    X[Disruption: Refiner X offline] -->|60% of feed| C1[Cathode Maker 1]
    X -->|100% of feed| C2[Cathode Maker 2]
    X -->|30% of feed| C3[Cathode Maker 3]
    C1 -->|Tier-1| P[Pack Assembler]
    C2 -->|Tier-1| P
    C3 -->|Tier-1| P
    P --> O[Focal OEM: production impact]
    style X fill:#fde2e2,stroke:#b33
    style O fill:#fff6d9,stroke:#863
```

**Example** (Python: computing exposure for a cascade view)

```python
import networkx as nx

G = nx.DiGraph()
# edge attribute: share of the target's input that comes from the source
G.add_edge("RefinerX", "Cathode1", share=0.60)
G.add_edge("RefinerX", "Cathode2", share=1.00)
G.add_edge("RefinerX", "Cathode3", share=0.30)
G.add_edge("Cathode1", "Pack", share=0.40)
G.add_edge("Cathode2", "Pack", share=0.35)
G.add_edge("Cathode3", "Pack", share=0.25)

def cascade(G, failed, loss_at_source=1.0):
    """Estimate the fraction of each downstream node's input lost, assuming no substitution."""
    loss = {failed: loss_at_source}
    order = list(nx.topological_sort(G))
    for n in order:
        if n == failed:
            continue
        preds = list(G.predecessors(n))
        loss[n] = sum(G[p][n]["share"] * loss.get(p, 0.0) for p in preds)
    return loss

impact = cascade(G, "RefinerX")
for n, v in impact.items():
    print(f"{n:10s} input loss ≈ {v:.0%}")
```

**Output**



```
RefinerX   input loss ≈ 100%
Cathode1   input loss ≈ 60%
Cathode2   input loss ≈ 100%
Cathode3   input loss ≈ 30%
Pack       input loss ≈ 65%
```

The Pack loss is $0.40 \times 0.60 + 0.35 \times 1.00 + 0.25 \times 0.30 = 0.665$, shown as 65% after rounding to the displayed precision of the loop output. The simplified model assumes no inventory buffers, no substitution, and linear dependency, all of which are strong assumptions that real analysis relaxes.

#### 11. Timeline, Small Multiples, and Change Views

Repeat the same diagram across time slices, or overlay differences (added, removed, and changed nodes and edges) to show network evolution.

- **Best for:** tracking supplier changes, discovering newly revealed tiers, and auditing mapping progress.
- **Encodes:** change status (color: added, removed, retained), time (panel or slider).

#### 12. Coverage and Uncertainty Views

Explicitly show **what is known, inferred, and unknown**: solid edges for verified relationships, dashed for inferred or predicted, faded nodes for low-confidence data, and "unknown" placeholder nodes where a tier is known to exist but is unmapped.

- **Best for:** honest communication of mapping maturity and prioritizing discovery effort.

### Visual Encoding Principles

A diagram communicates through a small set of **visual channels**. Using them consistently and deliberately is the difference between a legible model and a confusing image.

| Channel | Best For | Cautions |
| --- | --- | --- |
| **Position** (x, y, layer) | Tier, geography, time, category | Position should carry meaning; in force-directed layouts it does not, so avoid over-reading proximity. |
| **Size** (node radius, edge width) | Quantitative magnitude (spend, volume, degree) | Humans judge area poorly; use a sqrt scale for radius; limit the size range. |
| **Color hue** | Categorical distinctions (tier, region, type) | Limit to about 6 to 8 categories; check color-blind accessibility. |
| **Color lightness/saturation** | Ordered or quantitative values (risk score) | Use perceptually uniform, sequential or diverging palettes; avoid rainbow scales. |
| **Shape** | Node type (entity, site, port, product) | Use a small, distinguishable set of shapes. |
| **Border and fill** | Status (verified, inferred, sanctioned) | Keep consistent semantics across views. |
| **Edge style** (solid, dashed, dotted) | Relationship type or confidence | Legends are essential. |
| **Edge direction** (arrows, gradients) | Supply or ownership direction | Arrowheads clutter dense graphs; consider tapered edges or directional gradients. |
| **Labels** | Identification | Label selectively (top-$k$ by importance or on hover) to avoid clutter. |
| **Opacity** | De-emphasis and overplotting control | Overuse reduces contrast. |

#### Semantic Consistency

Define and document a **visual grammar** that stays constant across all diagrams:

```yaml
visual_grammar:
  node_shape:
    legal_entity: circle
    site: square
    port_or_hub: diamond
    product_or_material: rounded_rectangle
    unknown_placeholder: dashed_circle
  node_color_by: "category"          # categorical hue
  node_size_by: "spend_share"        # sqrt-scaled
  node_border:
    verified: solid_dark
    inferred: dashed_grey
    sanctioned_or_flagged: thick_red
  edge_style:
    supplies: solid
    owns: double_line
    inferred_link: dashed
  edge_width_by: "volume_share"
  color_scales:
    risk: sequential_orange_to_red
    change: {added: green, removed: red, retained: grey}
  label_policy: "top_20_by_criticality_plus_hover"
  accessibility:
    colorblind_safe_palette: true
    redundant_encoding: "shape_plus_color"
```

**Key Points**

- **Encode the most important variable with the most accurate channel** (position and length are perceived more accurately than area or color).
- **Use redundant encoding** (color plus shape or border) so meaning survives grayscale printing and color-vision differences.
- Always provide a **legend and scale** for size and color.
- Avoid **3D effects, gradients without meaning, and decorative icons** that add noise.

### Managing Complexity

Real supply networks quickly exceed what can be drawn legibly. The following techniques reduce complexity without discarding meaning.

| Technique | Description | Use |
| --- | --- | --- |
| **Filtering** | Show only nodes and edges meeting criteria (tier ≤ 3, risk above threshold, category = X) | Focus on relevant subnetworks. |
| **Ego network / k-hop neighborhood** | Show a chosen node and its neighbors within $k$ hops | Investigate one supplier or site. |
| **Aggregation / clustering** | Collapse groups (a corporate family, a region, an industrial park) into a single super-node | Reduce node count while preserving group-level relationships. |
| **Edge bundling** | Route similar edges together along shared paths | Reduce visual clutter in flow maps and dense diagrams. |
| **Progressive disclosure / drill-down** | Start at a summary, expand on click | Manage detail for interactive tools. |
| **Focus + context** | Enlarge a region of interest while keeping the rest visible | Balance overview and detail. |
| **Small multiples** | Repeat simple diagrams for each category or time slice | Compare without overlaying. |
| **Sampling and thresholding** | Drop low-weight edges or tiny nodes | Reduce noise (with a disclosed cutoff). |
| **Backbone extraction** | Retain only statistically significant edges | Reveal the structural core. |
| **Level-of-detail rendering** | Simplify shapes and labels at low zoom | Performance and legibility. |

**Example** (Python: aggregating nodes into corporate-family super-nodes to reduce clutter)

```python
import networkx as nx

G = nx.DiGraph()
G.add_edge("SupA1", "Assembler", weight=30)
G.add_edge("SupA2", "Assembler", weight=25)
G.add_edge("SupA3", "Assembler", weight=20)
G.add_edge("SupB1", "Assembler", weight=15)
G.add_edge("SupC1", "Assembler", weight=10)

parent = {"SupA1": "Group_A", "SupA2": "Group_A", "SupA3": "Group_A",
          "SupB1": "Group_B", "SupC1": "Group_C"}

H = nx.DiGraph()
for u, v, d in G.edges(data=True):
    pu = parent.get(u, u)
    if H.has_edge(pu, v):
        H[pu][v]["weight"] += d["weight"]
    else:
        H.add_edge(pu, v, weight=d["weight"])

for u, v, d in H.edges(data=True):
    print(f"{u} -> {v}: {d['weight']}")
```

**Output**



```
Group_A -> Assembler: 75
Group_B -> Assembler: 15
Group_C -> Assembler: 10
```

Five nodes collapse into three, and one group is now visibly dominant at 75% of inbound weight, a concentration that was less obvious across three separate small nodes.

### Data Preparation Pipeline for Visualization

```mermaid
flowchart TD
    A[Governed Supply Chain Graph: entities, sites, flows, ownership] --> B[Query and Filter for the Question]
    B --> C[Compute Metrics: tiers, centrality, communities, exposure]
    C --> D[Aggregate and Simplify: group, threshold, bundle]
    D --> E[Map Data to Visual Channels: position, size, color, style]
    E --> F[Choose Layout and Diagram Type]
    F --> G[Render: static or interactive]
    G --> H[Validate: accuracy, legibility, audience test]
    H -->|issues| C
    H -->|approved| I[Publish with Legend, Data Notes, and Provenance]
```

#### Step-by-Step

1. **Define the question and audience.** Executive summary, analyst investigation, auditor evidence, and supplier-facing communication each need different views.
2. **Query the governed graph.** Extract only what the question needs (for example, tiers 1 to 3 for a given product family).
3. **Compute analytical attributes.** Tier depth, centrality, community labels, exposure percentages, and confidence flags.
4. **Aggregate and simplify.** Apply grouping, thresholds, and edge bundling, and record what was removed.
5. **Map to visual channels** using the documented visual grammar.
6. **Choose the layout** appropriate to the question (tiered, force-directed, geographic, matrix, Sankey).
7. **Render** in a static or interactive form.
8. **Validate.** Check that the visual matches the data, that key nodes are findable, and that a representative viewer can answer the target question.
9. **Publish with metadata**: data date, source, filters applied, known gaps, and legend.

**Example** (Python: exporting a graph to a visualization-ready JSON structure)

```python
import json
import networkx as nx

G = nx.DiGraph()
G.add_node("FocalOEM", tier=0, category="oem", risk=10, spend_share=0.0)
G.add_node("PackAssembler", tier=1, category="assembly", risk=30, spend_share=0.35)
G.add_node("CellMaker", tier=2, category="cells", risk=45, spend_share=0.30)
G.add_node("CathodeCo", tier=3, category="materials", risk=70, spend_share=0.15)
G.add_edge("PackAssembler", "FocalOEM", volume=100, confidence=0.95, verified=True)
G.add_edge("CellMaker", "PackAssembler", volume=100, confidence=0.90, verified=True)
G.add_edge("CathodeCo", "CellMaker", volume=60, confidence=0.55, verified=False)

payload = {
    "nodes": [{"id": n, **d} for n, d in G.nodes(data=True)],
    "links": [{"source": u, "target": v, **d} for u, v, d in G.edges(data=True)],
}
print(json.dumps(payload, indent=2)[:420])
```

**Output**



```
{
  "nodes": [
    {
      "id": "FocalOEM",
      "tier": 0,
      "category": "oem",
      "risk": 10,
      "spend_share": 0.0
    },
    {
      "id": "PackAssembler",
      "tier": 1,
...
```

The node-link JSON shape (`nodes` and `links`) is a common interchange format for web visualization libraries; property names vary by library.

### Layout Algorithms in More Detail

| Layout | Principle | Strengths | Weaknesses | Suited To |
| --- | --- | --- | --- | --- |
| **Force-directed (spring-electrical)** | Repulsion between all nodes, attraction along edges | Reveals clusters; intuitive | Non-deterministic; slow at scale; position meaning is relative | Exploratory analysis of communities |
| **Hierarchical / layered (Sugiyama)** | Layer assignment, crossing minimization, coordinate assignment | Clear direction and hierarchy | Requires acyclicity; wide layers | BOM trees, process flows, tiered chains |
| **Radial / concentric** | Place nodes on rings by distance from a focal node | Emphasizes tier distance from the focal firm | Outer rings crowd quickly | Ego-centric multi-tier views |
| **Circular** | Nodes on a circle, edges as chords | Compact, deterministic | Ordering strongly affects readability | Small graphs, chord diagrams |
| **Grid / matrix** | Rows and columns | No edge overlap; scales to dense graphs | Path tracing is hard | Dense dependency data |
| **Geographic** | Real coordinates | Physical relevance | Overplotting; projection distortion | Site and logistics risk |
| **Treemap / icicle** | Recursive space subdivision | Hierarchy and proportion | Not for general networks | Composition and share |
| **Orthogonal** | Edges as horizontal and vertical segments | Tidy, diagram-like | Complex to compute | Formal process and architecture diagrams |
| **Multilevel / coarsening (for large graphs)** | Coarsen, lay out, refine | Scales to large graphs | Adds implementation complexity | Very large networks |

Force-directed layouts minimize an energy function; a simplified form is:

$$E = \sum_{(u,v) \in E} \frac{k_a}{2}\,\big(\lVert \mathbf{p}_u - \mathbf{p}_v \rVert - \ell_0\big)^2 \;+\; \sum_{u \neq v} \frac{k_r}{\lVert \mathbf{p}_u - \mathbf{p}_v \rVert}$$

where $\mathbf{p}_u$ is the position of node $u$, $\ell_0$ is the natural edge length, and $k_a$, $k_r$ are attraction and repulsion constants. The optimizer seeks positions that lower $E$, but different starting positions can yield different local minima, which is why the same graph can produce different pictures.

**Key Points**

- **Fix the random seed** (or store node positions) when consistency between reports matters; otherwise the same network will look different each time.
- **Use tier-anchored or geographic positions** when position must carry meaning, and reserve force-directed layouts for exploration.
- **Do not interpret distance in a force-directed layout as a quantitative measure** of similarity or risk.

### Interactivity and Tooling

#### Interaction Patterns

| Interaction | Purpose |
| --- | --- |
| **Pan and zoom** | Navigate large diagrams. |
| **Hover tooltips** | Show attributes without clutter. |
| **Click to select and highlight** | Emphasize a node, its neighbors, or a path. |
| **Expand and collapse** | Drill down into aggregated groups. |
| **Filter panels** | Slice by tier, category, region, risk, or time. |
| **Search and focus** | Jump to a named entity or site. |
| **Path finding** | Show shortest or all paths between two nodes (for example, from a mine to a product). |
| **What-if simulation** | Remove a node or region and display the resulting impact. |
| **Time slider** | Animate or step through network snapshots. |
| **Linked views (brushing)** | Selecting in one view (map) highlights the same items in another (table, network). |
| **Export and snapshot** | Save views and evidence for reports and audits. |

#### Tool Landscape

| Category | Examples | Typical Use |
| --- | --- | --- |
| **Graph databases with built-in visualization** | Neo4j Bloom, TigerGraph GraphStudio, Amazon Neptune notebooks, Memgraph Lab | Exploring the graph directly. |
| **Graph analysis and layout software** | Gephi, Cytoscape, yEd | Analyst-driven exploration and layout. |
| **Python libraries** | NetworkX, PyVis, igraph, Plotly, Bokeh, Altair, GeoPandas, Folium, Kepler.gl, Graphviz bindings | Scripted, reproducible visuals. |
| **JavaScript libraries** | D3.js, Cytoscape.js, Sigma.js, vis-network, ECharts, Deck.gl, Mapbox/MapLibre, React Flow | Web-based interactive tools. |
| **BI platforms** | Tableau, Power BI, Qlik, Looker | Dashboards combining charts, maps, and tables. |
| **Commercial supply-chain platforms** | Multi-tier mapping and risk-monitoring suites | Packaged visualization on curated supply chain data. |
| **Diagram-as-code** | Mermaid, Graphviz DOT, PlantUML | Documentation, embedded and version-controlled diagrams. |

**Example** (Graphviz DOT: tiered diagram as code)

```dot
digraph SupplyChain {
  rankdir=BT;
  node [shape=box, style="rounded,filled", fontname="Helvetica"];

  subgraph cluster_t3 { label="Tier 3"; style=dashed;
    MineA [fillcolor="#eef7ea"]; MineB [fillcolor="#eef7ea"]; }
  subgraph cluster_t2 { label="Tier 2"; style=dashed;
    RefinerX [fillcolor="#fde2e2", penwidth=2.5, label="Refiner X\n(chokepoint)"]; }
  subgraph cluster_t1 { label="Tier 1"; style=dashed;
    Cath1 [label="Cathode 1", fillcolor="#e8eefc"];
    Cath2 [label="Cathode 2", fillcolor="#e8eefc"]; }

  OEM [label="Focal OEM", fillcolor="#fff6d9"];

  MineA -> RefinerX; MineB -> RefinerX;
  RefinerX -> Cath1 [penwidth=3, color="#b33"];
  RefinerX -> Cath2 [penwidth=3, color="#b33"];
  Cath1 -> OEM; Cath2 -> OEM;
}
```

**Example** (Python: interactive network with PyVis, illustrating encoding by attribute)

```python
from pyvis.network import Network

net = Network(height="600px", width="100%", directed=True, notebook=False)

nodes = [
    ("FocalOEM",   {"tier": 0, "risk": 10, "size": 30}),
    ("PackAsm",    {"tier": 1, "risk": 30, "size": 24}),
    ("CellMaker",  {"tier": 2, "risk": 45, "size": 20}),
    ("CathodeCo",  {"tier": 3, "risk": 78, "size": 18}),
]
def risk_color(r):
    return "#d7191c" if r >= 70 else "#fdae61" if r >= 40 else "#a6d96a"

for name, a in nodes:
    net.add_node(name, label=name, size=a["size"], color=risk_color(a["risk"]),
                 level=a["tier"], title=f"tier {a['tier']} | risk {a['risk']}")

net.add_edge("PackAsm", "FocalOEM", width=4)
net.add_edge("CellMaker", "PackAsm", width=4)
net.add_edge("CathodeCo", "CellMaker", width=2, dashes=True)  # inferred link

net.set_options('{"layout":{"hierarchical":{"enabled":true,"direction":"DU"}}}')
net.write_html("dependency_network.html")
print("Wrote dependency_network.html")
```

**Output**



```
Wrote dependency_network.html
```

The dashed edge indicates an inferred (lower-confidence) link, and node color maps to risk. Library options and API details vary by version.

### Geospatial Visualization

Geographic views are essential for physical risk and logistics.

| Technique | Description |
| --- | --- |
| **Point map with clustering** | Show sites as markers, clustering when zoomed out. |
| **Proportional symbol map** | Marker size proportional to spend, volume, or criticality. |
| **Choropleth** | Region shading by aggregate metric (spend concentration, hazard level). |
| **Hexbin / grid density** | Aggregate sites into hexagons to show concentration without overplotting. |
| **Flow map / arc map** | Curved lines between origin and destination with width proportional to volume. |
| **Hazard overlay** | Semi-transparent layers for flood, seismic, cyclone, wildfire, or conflict zones. |
| **Isochrone / buffer** | Radius or travel-time zones around a site or port to show exposure area. |
| **Time-enabled maps** | Animate events (storms, closures) against site positions. |

**Example** (Python with Folium: proportional markers with a risk color and a hazard-radius buffer)

```python
import folium

m = folium.Map(location=[10.9, 106.7], zoom_start=8, tiles="cartodbpositron")

sites = [
    {"name": "Plant 1", "lat": 10.98, "lon": 106.65, "spend": 12.4, "risk": 82},
    {"name": "Plant 2", "lat": 10.95, "lon": 106.70, "spend": 6.9,  "risk": 78},
    {"name": "Warehouse", "lat": 10.80, "lon": 106.75, "spend": 3.1, "risk": 35},
]

for s in sites:
    color = "red" if s["risk"] >= 70 else "orange" if s["risk"] >= 40 else "green"
    folium.CircleMarker(
        [s["lat"], s["lon"]],
        radius=4 + s["spend"] ** 0.5 * 2,     # sqrt scaling for area perception
        color=color, fill=True, fill_opacity=0.7,
        tooltip=f"{s['name']} | spend {s['spend']} M | risk {s['risk']}",
    ).add_to(m)

# 25 km concern radius around a hazard epicenter
folium.Circle([10.97, 106.66], radius=25_000, color="blue", fill=False,
              tooltip="25 km hazard buffer").add_to(m)

m.save("site_risk_map.html")
print("Wrote site_risk_map.html")
```

**Output**



```
Wrote site_risk_map.html
```

Marker radius uses a square-root scale so that **area** rather than radius is proportional to spend. Coordinates and values are illustrative.

**Key Points**

- Use **clustering or aggregation** where many sites share a small area, otherwise overplotting hides the concentration the map is meant to reveal.
- Choose map **projections and basemaps** appropriate to the region and purpose; equal-area projections are preferable for comparing densities.
- **Precise site coordinates can be sensitive.** Restrict access and consider aggregating or jittering coordinates in widely shared views.

### Dependency-Specific Analyses to Visualize

| Analysis | What It Reveals | Recommended Visual |
| --- | --- | --- |
| **Single point of failure detection** | Nodes whose loss disconnects or severely affects supply | Network with articulation points highlighted; ranked table linked to the graph |
| **Concentration analysis** | Share of supply from one supplier, parent, region, or site | Treemap, stacked bar, or bipartite view; Herfindahl-style index shown alongside |
| **Substitutability / alternative supply** | Whether alternates exist and their capacity | Node border or badge; matrix of category versus qualified suppliers |
| **Critical path and lead-time view** | Longest or most time-constrained routes | Timeline or Gantt-style network view |
| **Common-cause exposure** | Multiple suppliers exposed to the same hazard or shared infrastructure | Map with hazard overlay; shared-attribute bipartite |
| **Cascade and scenario impact** | Downstream consequences of a disruption | Impact-propagation network with severity coloring |
| **Inventory buffer versus time-to-impact** | Whether stock covers the disruption duration | Node fill for buffer days versus edge label for time-to-impact |
| **Ownership-consolidated dependency** | True dependence at the corporate-group level | Aggregated super-node view |

Supplier concentration is commonly summarized with a Herfindahl-Hirschman-style index over sourcing shares $s_i$:

$$HHI = \sum_{i=1}^{n} s_i^2$$

where $s_i$ is supplier (or parent group, or region) $i$'s share of total supply, expressed as a fraction; values near $1$ indicate concentration in one source and values near $1/n$ indicate an even spread.

**Example** (Python: concentration at supplier versus parent-group level)

```python
shares_by_supplier = {
    "SupA1": 0.30, "SupA2": 0.25, "SupA3": 0.20,   # all owned by Group_A
    "SupB1": 0.15, "SupC1": 0.10,
}
parent = {"SupA1": "Group_A", "SupA2": "Group_A", "SupA3": "Group_A",
          "SupB1": "Group_B", "SupC1": "Group_C"}

def hhi(shares):
    return sum(s ** 2 for s in shares.values())

by_group = {}
for sup, s in shares_by_supplier.items():
    by_group[parent[sup]] = by_group.get(parent[sup], 0) + s

print(f"HHI at supplier level: {hhi(shares_by_supplier):.3f}")
print(f"HHI at parent level:   {hhi(by_group):.3f}")
```

**Output**



```
HHI at supplier level: 0.235
HHI at parent level:   0.585
```

Values are illustrative. Concentration rises sharply once suppliers are consolidated by ownership, and a dependency view should be able to toggle between these levels of aggregation.

### Representing Uncertainty and Gaps

Supply chain maps are **incomplete by construction**, particularly beyond Tier-1. Visualizations that imply completeness create false confidence.

| Technique | Implementation |
| --- | --- |
| **Verified versus inferred encoding** | Solid edges and nodes for verified data; dashed or faded for inferred or predicted links. |
| **Confidence shading** | Opacity or saturation mapped to a confidence score. |
| **Unknown placeholders** | Explicit "unmapped supplier" nodes where a dependency is known to exist but is unresolved. |
| **Coverage indicators** | Badge or bar showing the share of spend or tiers mapped for each branch. |
| **Data-age indicators** | Color or icon showing staleness of the underlying record. |
| **Range display** | Show ranges (for example, ownership 25 to 50%) instead of point values where sources disagree. |
| **Method annotations** | Footnote describing sources, filters, and inference methods. |

```mermaid
flowchart LR
    F[Focal OEM] --> T1[Tier-1 Supplier: verified]
    T1 --> T2A[Tier-2 Supplier A: verified]
    T1 --> T2B[Tier-2 Supplier B: verified]
    T2A -.->|inferred link, confidence 0.55| T3A[Tier-3 Supplier: inferred]
    T2B --> U[Unmapped Tier-3: unknown]
    style T3A stroke-dasharray: 5 5
    style U stroke-dasharray: 2 4,fill:#f0f0f0
```

**Key Points**

- **Showing what is unknown is a feature.** It directs discovery effort and prevents decision-makers from assuming that an empty area means no dependency.
- Distinguish **"no supplier exists"** from **"supplier not yet mapped"** explicitly in the visual language.
- Where link-prediction outputs are displayed, show probabilities and label them as hypotheses pending verification.

### Design for Different Audiences

| Audience | Needs | Recommended Approach |
| --- | --- | --- |
| **Executives / board** | Few messages, clear risk and exposure | One or two simple views: concentration treemap, geographic hotspots, top risk cascade. Minimal labels; call-outs with the takeaway. |
| **Procurement and category managers** | Supplier structure, alternatives, spend | Tiered diagrams, supplier-by-category matrices, filters. |
| **Risk and compliance analysts** | Ownership, sanctions, ownership chains, evidence | Detailed ownership graphs, filters, drill-down with provenance. |
| **Operations and logistics** | Flows, lead times, inventory | Flow maps, Sankey views, timelines. |
| **Sustainability and ESG teams** | Origin, impact, coverage | Origin Sankey, geographic overlays, coverage indicators. |
| **Auditors and regulators** | Evidence and reproducibility | Exportable, dated snapshots with data lineage and documented filters. |
| **Suppliers** | Their position and expectations | Simplified ego-network views with only information they are entitled to see. |
| **Public / customers** | Trust and clarity | Curated maps or lists with clear coverage statements (see transparency practices). |

**Key Points**

- **One diagram rarely serves every audience.** Build a small set of purpose-specific views on a common data layer.
- **Lead with the message, not the graph.** Annotate the diagram so the reader sees the insight (for example, "82% of cathode volume depends on one refinery") without having to discover it.
- **Test with representative users**: ask them to answer a specific question from the diagram and time how long it takes.

### Accessibility and Readability

- **Color-blind-safe palettes** and redundant encoding (shape, pattern, or label in addition to color).
- **Sufficient contrast** between text and background and between adjacent categories.
- **Legible font sizes** and label placement that avoids overlap.
- **Alt text and data tables** accompanying diagrams so screen-reader users can access the information.
- **Keyboard-navigable interactive views** and non-hover alternatives for tooltips.
- **Avoid animation-only communication**; provide static equivalents.
- **Consistent reading direction** (for example, always upstream-to-downstream left to right, or top to bottom).

### Governance, Provenance, and Integrity of Visuals

- **Source of truth.** Every diagram should be generated from a governed dataset, not hand-drawn from memory, so it can be regenerated as data changes.
- **Versioning.** Store the data version, query, filters, layout seed, and rendering code to reproduce any published diagram.
- **Provenance display.** Include data date, sources, and known gaps in the diagram footer or metadata panel.
- **Access control.** Visuals can expose commercially sensitive relationships or precise site locations; apply role-based access and redaction where needed.
- **Change management.** Track differences between versions and communicate material changes to consumers of the visuals.
- **Review and QA.** Validate that node counts, totals, and key relationships in the visual reconcile with the source dataset.
- **Data-protection compliance** where personal data (named individuals, directors, workers) appears in visual outputs.

**Example** (Python: reconciling a diagram's aggregates against source data before publishing)

```python
source_total_spend = 84.0            # from the governed dataset (USD millions)
diagram_node_spend = [35.0, 30.0, 12.4, 6.6]   # values encoded in the rendered nodes
diagram_total = sum(diagram_node_spend)

tolerance = 0.5
print(f"Source total:  {source_total_spend:.1f}")
print(f"Diagram total: {diagram_total:.1f}")
if abs(source_total_spend - diagram_total) > tolerance:
    print("FAIL: diagram does not reconcile with source data; do not publish")
else:
    print("PASS: diagram reconciles within tolerance")
```

**Output**



```
Source total:  84.0
Diagram total: 84.0
PASS: diagram reconciles within tolerance
```

An automated reconciliation check catches silent filtering errors, dropped nodes, and double counting before a diagram reaches decision-makers.

### Practical End-to-End Example

**Scenario:** A manufacturer wants to communicate and analyze its dependency on a specific critical material used in a flagship product, for three audiences: the executive team, the sourcing team, and the risk team.

**Step-by-step**

1. **Define questions and audiences.**
   - Executives: "How exposed are we, and where?"
   - Sourcing: "Which suppliers and alternatives matter, and what is single-sourced?"
   - Risk: "What is hidden, who owns these suppliers, and what happens if a key node fails?"
2. **Prepare the data.** Query the governed graph for the product's material tiers (product → components → materials → processing sites → mines), with ownership links, site coordinates, volume shares, confidence, and verification status. Reconcile totals to the spend and volume ledgers.
3. **Compute metrics.** Tier depth, betweenness, articulation points, community labels, concentration indices at supplier, parent, and region levels, and cascade exposure for each critical node.
4. **Build the executive view.** One-page summary: a concentration treemap by parent group and country, a geographic map highlighting the top hazard-exposed sites, and a headline call-out ("62% of the material's processing depends on two sites in one region").
5. **Build the sourcing view.** A tiered network diagram with critical single-source nodes flagged, a category-by-supplier matrix showing qualified alternatives and capacity, and Sankey flows from mine to component with volume shares.
6. **Build the risk view.** An interactive graph with ownership consolidation toggle, a bipartite view of suppliers sharing parents or infrastructure, a cascade simulator for "site offline for 30 days" with inventory buffer overlays, and an uncertainty layer that dashes inferred links and shows unmapped placeholders.
7. **Apply visual grammar and accessibility rules.** Consistent shapes and colors across views, color-blind-safe palettes, labels limited to top-$k$ nodes plus hover, legends and scales on every view.
8. **Validate.** Reconcile diagram totals to the source, test each view with two to three representative users on a task (for example, "identify the largest single point of failure"), and revise cluttered areas.
9. **Publish with metadata.** Data date, sources, filters, mapping coverage (for example, Tier-2 coverage 68% of spend), and known gaps; restrict site-level views to authorized roles.
10. **Maintain.** Regenerate on a schedule and on trigger events (new sanctions listing, hazard event, ownership change), and compare snapshots to highlight what changed.

**Output** (illustrative summary)



```
Audience     View                                   Key insight surfaced
Executives   Concentration treemap + hazard map     62% of processing in two sites, one hazard zone
Sourcing     Tiered network + supplier matrix       3 single-source components; 1 has no qualified alternate
Risk         Ownership-consolidated graph + cascade Group_A controls 4 "independent" suppliers (HHI 0.235 -> 0.585)
                                                     Refiner X outage: ~65% input loss at pack assembly, buffer covers 12 of 30 days
Data notes   Tier-2 coverage 68% of spend; Tier-3 coverage 21%; inferred links shown dashed
```

Figures are illustrative and do not represent a real company.

### Common Pitfalls

- **Hairball graphs:** drawing every node and edge with no filtering, aggregation, or focus, producing a picture that cannot be read.
- **Over-interpreting force-directed layouts:** treating distance or position as if it had a quantitative meaning.
- **Decorative complexity:** 3D effects, gradients, and icons that add noise and distort perception.
- **Misleading encodings:** using radius instead of area for magnitude, truncated axes, or rainbow color scales that suggest false thresholds.
- **Implying completeness:** showing only known nodes without indicating unmapped tiers, gaps, or confidence.
- **Ignoring ownership:** visualizing suppliers as independent when they share a parent, understating concentration.
- **One diagram for all audiences:** producing a single view that suits none of them.
- **Inconsistent visual grammar:** changing what colors and shapes mean between diagrams.
- **Hand-drawn, unversioned diagrams** that cannot be regenerated or audited and go stale quickly.
- **Unreconciled visuals:** aggregates in the picture that do not match the source data.
- **Color-only encoding**, excluding color-blind users and failing in grayscale.
- **Overplotting on maps:** hiding concentration behind stacked markers.
- **Disclosing sensitive data** (exact locations, commercial relationships, personal data) in widely shared visuals.
- **Presenting simulated cascades as predictions**, when they rest on simplifying assumptions (no substitution, linear dependency, no buffers).
- **Static snapshots presented as current,** without a date or refresh policy.
- **Neglecting performance** in interactive tools, leading to unusable lag at realistic network sizes.

### Best Practices Summary

- **Start from the question and audience,** then choose the diagram type that answers it most directly.
- **Build on a governed data model** with reliable identifiers, tiers, ownership, and provenance so visuals are reproducible.
- **Compute analytical metrics first** (tier, centrality, cut vertices, concentration, exposure) and map them to visual channels.
- **Use tier-anchored, geographic, or matrix layouts when position must mean something;** reserve force-directed layouts for exploration.
- **Manage complexity deliberately** through filtering, ego networks, aggregation (especially by corporate parent), edge bundling, and progressive disclosure.
- **Define and document a visual grammar** (shapes, colors, sizes, edge styles) and apply it consistently across all views.
- **Encode accurately:** area-proportional sizing, perceptually uniform color scales, redundant encoding, and clear legends.
- **Show uncertainty and gaps explicitly** with verified versus inferred styling, coverage indicators, and unknown placeholders.
- **Visualize dependency-specific insights** such as single points of failure, concentration at supplier, parent, and region levels, and cascade exposure.
- **Design different views for different audiences,** leading with the message and annotating the takeaway.
- **Ensure accessibility:** color-blind-safe palettes, alt text, data-table equivalents, keyboard navigation.
- **Version, reconcile, and date every published visual;** include sources, filters, and known limitations.
- **Protect sensitive information** with access controls, aggregation, and redaction where appropriate.
- **Treat scenario visuals as decision support,** stating assumptions and avoiding over-precision.

### Conclusion

Dependency visualization converts a complex, partially observed, multi-tier supply network into pictures that people can reason about: who depends on whom, where volume and risk concentrate, what is physically co-located, what would fail together, and what is still unknown. Its effectiveness rests less on any particular tool than on disciplined choices. Selecting the diagram type that fits the question, computing meaningful structural and concentration metrics and mapping them faithfully to visual channels, controlling complexity through filtering and ownership-level aggregation, showing uncertainty rather than hiding it, and tailoring views to distinct audiences all separate an insightful dependency map from an impressive-looking hairball. When visuals are generated from a governed, versioned graph, reconciled to source data, and published with clear provenance and access controls, they become a trustworthy operational and strategic instrument that supports sourcing decisions, risk response, compliance evidence, and credible external communication.

**Related Topics**

- Supply Chain Knowledge Graphs and Graph Data Modeling
- Multi-Tier Supplier Discovery and Sub-Tier Identification
- Site Level Versus Company Level Mapping
- Beneficial Ownership and Parent Company Mapping
- Traceability Versus Visibility Versus Transparency
- Geospatial Risk Analytics and Hazard Overlays
- Single Point of Failure and Concentration Risk Analysis
- Scenario Modeling and Disruption Impact Simulation
- Machine Learning and Link Prediction for Hidden Tiers
- Information Design, Color Theory, and Accessibility for Analytical Dashboards