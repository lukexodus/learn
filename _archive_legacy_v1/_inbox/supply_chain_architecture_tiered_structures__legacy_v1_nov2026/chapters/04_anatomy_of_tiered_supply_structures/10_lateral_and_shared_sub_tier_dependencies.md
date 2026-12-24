## Lateral and Shared Sub Tier Dependencies


### Overview

A **tiered supply structure** numbers suppliers by distance from a **focal firm**, the organization from whose perspective the network is described. A **direct supplier** (Tier 1) sells to the focal firm under its own contract. **Indirect suppliers** (Tier 2 and deeper) sell to the focal firm only through other suppliers. A simple tier diagram draws this as a tree, where each supplier feeds exactly one buyer one level above it.

Real supply networks are not trees. Two structural features break the tree assumption:

- **Shared sub-tier dependency:** one indirect supplier (a *shared node*) feeds two or more suppliers on the same or different branches. Its failure, capacity limit, or compliance breach propagates to every buyer that depends on it.
- **Lateral dependency:** a relationship between two firms at the same tier (or between branches that a tier diagram treats as separate), such as a Tier 2 supplier buying from another Tier 2 supplier, co-manufacturing, toll processing, component exchange, or shared ownership.

Together these create a **supply network** (a directed graph with cycles and merges) rather than a **supply chain** (a linear sequence) or a **supply tree** (a hierarchy without merges). Tier labels alone then hide where risk concentrates.

**Key Points**

- Tier is a property of a *relationship path*. A shared node can sit at several tier values at once, so a single integer tier label misrepresents it.
- Shared sub-tier nodes create **hidden concentration**: Tier 1 spend can look diversified while all Tier 1 suppliers depend on the same Tier 3 site.
- Lateral links create **tier-crossing** and sometimes **cycles**, which make longest-path tiers undefined and require graph-based handling.
- Shared dependencies come in several kinds: the same legal entity, the same site, the same region, the same raw material, the same technology or process, the same logistics node, the same owner, and the same sub-tier sub-supplier for software or data.
- Visibility, not contracts, is the main limiting factor. The focal firm has no contract with the shared node, so detection depends on mapping, cascade disclosure, and third-party data.
- Mitigation targets the shared node directly (direct engagement, buffers, qualified alternates) rather than only managing Tier 1.
- Quantitative methods (dependency counts, concentration indices, centrality, and cascade simulation) rank shared nodes by exposure, but results depend on data quality and assumptions.

### Tree View Versus Network View

| Aspect | Tree (hierarchical) view | Network (graph) view |
| --- | --- | --- |
| Each supplier has | One buyer | One or more buyers |
| Tier label | One integer | A set of path-based values ($T_{\min}$, $T_{\max}$) |
| Same-tier links | Not represented | Lateral edges |
| Cycles | Impossible | Possible (for example, mutual toll processing) |
| Concentration visible? | Only at each parent | Across branches and tiers |
| Typical data store | Hierarchical table, org chart | Graph model or edge list |
| Failure analysis | Sum of independent branches | Cascade through shared nodes |

### Taxonomy of Dependency Types

The diagram shows a focal firm with three Tier 1 suppliers, a node shared by two branches, a node shared across different tiers, and a lateral link.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" width="900" height="480" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Shared and Lateral Sub-Tier Dependencies (svg_diagram)</title>
<rect x="0" y="0" width="900" height="480" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Shared and Lateral Sub-Tier Dependencies (svg_diagram)</text>
<rect x="10" y="40" width="880" height="56" fill="#e3f2fd" stroke="#90caf9" />
<rect x="10" y="110" width="880" height="64" fill="#e8f5e9" stroke="#a5d6a7" />
<rect x="10" y="190" width="880" height="64" fill="#fff3e0" stroke="#ffcc80" />
<rect x="10" y="270" width="880" height="64" fill="#fbe9e7" stroke="#ffab91" />
<text x="20" y="58" font-size="11" font-weight="bold" fill="#0d47a1">TIER 0</text>
<text x="20" y="128" font-size="11" font-weight="bold" fill="#1b5e20">TIER 1 (direct)</text>
<text x="20" y="208" font-size="11" font-weight="bold" fill="#e65100">TIER 2 (indirect)</text>
<text x="20" y="288" font-size="11" font-weight="bold" fill="#bf360c">TIER 3 (indirect)</text>
<line x1="450" y1="86" x2="220" y2="124" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="450" y1="86" x2="450" y2="124" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="450" y1="86" x2="680" y2="124" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="220" y1="164" x2="170" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="220" y1="164" x2="340" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="450" y1="164" x2="340" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="450" y1="164" x2="560" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="680" y1="164" x2="790" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="680" y1="164" x2="560" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="340" y1="244" x2="450" y2="284" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="560" y1="244" x2="450" y2="284" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="790" y1="244" x2="450" y2="284" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="170" y1="244" x2="230" y2="284" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<line x1="395" y1="224" x2="505" y2="224" stroke="#6a1b9a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arLat)" />
<line x1="450" y1="164" x2="450" y2="284" stroke="#c62828" stroke-width="2" stroke-dasharray="2,3" />
<rect x="380" y="48" width="140" height="40" rx="6" fill="#ffffff" stroke="#0d47a1" stroke-width="3" />
<text x="450" y="73" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Focal Firm</text>
<rect x="150" y="124" width="140" height="40" rx="6" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="220" y="149" text-anchor="middle" font-size="12" fill="#111111">Supplier A</text>
<rect x="380" y="124" width="140" height="40" rx="6" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="450" y="149" text-anchor="middle" font-size="12" fill="#111111">Supplier B</text>
<rect x="610" y="124" width="140" height="40" rx="6" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="680" y="149" text-anchor="middle" font-size="12" fill="#111111">Supplier C</text>
<rect x="115" y="204" width="110" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="170" y="229" text-anchor="middle" font-size="12" fill="#111111">S2-a</text>
<rect x="285" y="204" width="110" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="3" />
<text x="340" y="229" text-anchor="middle" font-size="12" fill="#111111">S2-b (shared)</text>
<rect x="505" y="204" width="110" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="3" />
<text x="560" y="229" text-anchor="middle" font-size="12" fill="#111111">S2-c (shared)</text>
<rect x="735" y="204" width="110" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="790" y="229" text-anchor="middle" font-size="12" fill="#111111">S2-d</text>
<rect x="175" y="284" width="110" height="40" rx="6" fill="#ffffff" stroke="#bf360c" stroke-width="2" />
<text x="230" y="309" text-anchor="middle" font-size="12" fill="#111111">S3-a</text>
<rect x="385" y="284" width="130" height="40" rx="6" fill="#ffffff" stroke="#c62828" stroke-width="3" />
<text x="450" y="309" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">S3-x (chokepoint)</text>
<text x="450" y="195" text-anchor="middle" font-size="10" fill="#6a1b9a">lateral</text>
<text x="458" y="262" font-size="10" fill="#c62828">S3-x is also a direct</text>
<text x="458" y="274" font-size="10" fill="#c62828">supplier of B (skip-tier)</text>
<line x1="30" y1="360" x2="80" y2="360" stroke="#37474f" stroke-width="2" marker-end="url(#arSolid)" />
<text x="90" y="364" font-size="12" fill="#111111">Supply relationship (seller to buyer direction is upward; arrow points to the supplier)</text>
<line x1="30" y1="384" x2="80" y2="384" stroke="#6a1b9a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arLat)" />
<text x="90" y="388" font-size="12" fill="#111111">Lateral link between nodes at the same tier</text>
<line x1="30" y1="408" x2="80" y2="408" stroke="#c62828" stroke-width="2" stroke-dasharray="2,3" />
<text x="90" y="412" font-size="12" fill="#111111">Skip-tier relationship (a deep node also supplies a shallower tier directly)</text>
<text x="450" y="448" text-anchor="middle" font-size="12" fill="#111111">S2-b feeds A and B. S2-c feeds B and C. S3-x feeds S2-b, S2-c, and S2-d, so one site reaches all three Tier 1 suppliers.</text>
<text x="450" y="466" text-anchor="middle" font-size="11" fill="#111111">A tier-by-tier tree view would show the three Tier 1 branches as independent. The graph shows they converge.</text>
</svg>

| Dependency type | Definition | Example | Why it matters |
| --- | --- | --- | --- |
| **Shared node (convergent)** | One supplier sells to several buyers on different branches | A specialty-chemical plant supplying three coating suppliers | One event hits many branches at once |
| **Shared node across tiers (skip-tier)** | A supplier appears at different depths on different paths | A chip maker sells directly to the focal firm and also through a module maker | Tier label is ambiguous; control and visibility differ per path |
| **Lateral link (same-tier)** | Two firms at the same tier trade with each other | One stamping supplier buys sub-assemblies from another Tier 2 | Creates cross-branch coupling and sometimes cycles |
| **Common-cause dependency** | Different legal entities share one underlying exposure | Two suppliers in one flood plain, on one power grid, or at one port | Not visible in the buyer-seller graph at all |
| **Common-ownership dependency** | Different firms belong to the same parent or investor | Two "independent" suppliers owned by one conglomerate | Management decisions, financial distress, and sanctions can hit both |
| **Common-input dependency** | Many suppliers consume the same scarce material or component | Several module makers using one rare-earth magnet | Shortage appears everywhere at once |
| **Common-process dependency** | A specialized process step is done by few providers | Heat treatment, plating, wafer packaging, forging | Few qualified sites serve many buyers |
| **Shared infrastructure** | Common logistics, utility, or software platform | One container terminal or one ERP or EDI provider | Disruption crosses unrelated supply paths |
| **Hub or concentrator** | A distributor, consolidator, or contract manufacturer handling many suppliers' flows | An electronics distributor or EMS provider | Aggregates many lines through one legal entity |

### Why Tier Labels Break Down

**Multiple depths for one node.** If supplier $v$ appears on paths of different lengths from the focal firm $f$, its tier depends on the multi-path rule. Let $\mathcal{P}(f,v)$ be the set of directed buyer-to-supplier paths and $\ell(p)$ the number of edges on path $p$:

$$T_{\min}(v)=\min_{p\in\mathcal{P}(f,v)}\ell(p)\qquad T_{\max}(v)=\max_{p\in\mathcal{P}(f,v)}\ell(p)$$



$$\Delta(v)=T_{\max}(v)-T_{\min}(v)$$

When $\Delta(v)>0$, the node is a skip-tier or shared node. In the diagram, S3-x has $T_{\min}=2$ (through Supplier B directly, if B buys from it) and $T_{\max}=3$ (through S2-b, S2-c, or S2-d).

**Number of paths.** The count of distinct paths measures how many routes link a node to the focal firm. For an acyclic network with $\operatorname{pred}(v)$ the buyers of $v$:

$$N_{\text{paths}}(v)=\sum_{u\in\operatorname{pred}(v)}N_{\text{paths}}(u),\qquad N_{\text{paths}}(f)=1$$

A high path count means that many routes converge on $v$. It is a screening signal, not a risk score.

**Cycles.** Lateral links can form cycles, for example when two firms toll-process materials for each other, or when a recycler supplies material that its own customer later resells to it. $T_{\max}$ is undefined on cyclic graphs, and shortest-path tiers remain defined but may hide the loop. A common treatment is to condense strongly connected components into single super-nodes before assigning tiers.

**Tier of a lateral link.** A relationship between two nodes of equal shortest-path tier $T_{\min}(u)=T_{\min}(w)$ is lateral by this definition. A relationship that jumps more than one tier in one edge (a Tier 3 supplier selling directly to Tier 1) is a skip-tier link.

### Why Shared Sub-Tier Dependencies Matter

**Hidden concentration.** Spend or volume concentration at Tier 1 is easy to measure, but the same measure applied to deeper tiers often shows far higher concentration. Let $q_{ij}$ be the volume of an item that Tier 1 supplier $i$ sources from sub-tier node $j$. The focal firm's **look-through exposure** to $j$ is:

$$E_j=\sum_{i}\omega_i\,\frac{q_{ij}}{\sum_k q_{ik}}$$

where $\omega_i$ is the share of the focal firm's relevant volume handled by Tier 1 supplier $i$. $E_j\in[0,1]$ is the fraction of the focal firm's item volume that traces to node $j$ under the given data. A diversified Tier 1 base can show $E_j$ close to 1 for a single sub-tier site.

**Look-through concentration (HHI).** A sub-tier version of the Herfindahl-Hirschman Index (a standard concentration measure) applies to the exposures:

$$HHI_{\text{look-through}}=\sum_j\left(100\,E_j\right)^2$$

**Example (illustrative):** Suppose the focal firm buys equally from three Tier 1 suppliers ($\omega_i=1/3$), so Tier 1 HHI is $3\times(33.3)^2\approx3333$. Each Tier 1 supplier buys 60, 70, and 80 percent of a critical input from the same Tier 3 site. Then $E_{\text{site}}=\tfrac{1}{3}(0.6+0.7+0.8)=0.70$, a 70 percent look-through exposure to one site, whose contribution to $HHI_{\text{look-through}}$ is $70^2=4900$ alone. The Tier 1 view alone would not reveal it.

**Correlated failure.** Failure probability across branches is not independent when they share a node. Let $X_A$ and $X_B$ indicate that Supplier A and Supplier B fail to deliver. If they fail only through independent causes with probabilities $p_A$ and $p_B$, the chance of both failing is $p_Ap_B$. If both depend on a shared node that fails with probability $p_s$ (and failure of the node is sufficient to fail both), then:

$$P(X_A\cap X_B)\ge p_s+(1-p_s)\,p_Ap_B$$

**Example (illustrative):** With $p_A=p_B=0.05$ and $p_s=0.02$, independence implies $P(\text{both})=0.0025$, while the shared node alone contributes at least $0.02+0.98\times0.0025\approx0.0225$, about nine times higher. This is a simplified model that treats the shared node's failure as sufficient to disrupt both buyers, whereas real impact depends on inventory, alternate sources, and duration.

**Amplified impact.** One disruption at a shared node affects several Tier 1 suppliers simultaneously, which also drives them to compete for the same alternate sources and the same remaining supply, so impact is typically broader than the sum of independent branch effects [Inference: depends on the market and the degree of substitutability].

### Illustrative Cases

- **Semiconductor fab fire (March 2021).** A fire at a Renesas semiconductor facility in Japan is widely cited as an example of a deep-tier node that served many automotive Tier 1 suppliers and OEMs, so one site affected many branches. The broader automotive chip shortage of that period had multiple causes, and the fire was one contributing event.
- **Thailand floods (2011).** Flooding of industrial estates in Thailand disrupted hard disk drive production and also affected automotive and electronics supply chains, an example of a common-cause geographic dependency that crossed otherwise unrelated branches.
- **Tohoku earthquake and tsunami (2011).** Disruption of Japanese producers of specialty materials and components affected many downstream manufacturers worldwide, which is often cited in the literature on sub-tier concentration. Details of which products were affected varied by company.
- **Conflict minerals smelters.** A small number of smelters and refiners process materials such as tin, tantalum, tungsten, and gold for very large numbers of downstream buyers, which is why industry audit programs focus on those shared nodes.

The magnitude of effect in each case depends on source and on the company affected, so treat these as illustrations of the pattern rather than as measured benchmarks.

### Classifying Shared and Lateral Relationships

```mermaid
flowchart TD
    A[Pair or node of interest] --> B{Does one node have two or more buyers in the network?}
    B -- Yes --> C{Do the buyers sit on different Tier 1 branches?}
    B -- No --> L{Are the two firms trading at the same T_min tier?}
    C -- Yes --> D[Convergent shared node across branches]
    C -- No --> E[Shared node within one branch]
    D --> F{Does the node appear at different depths?}
    F -- Yes --> G[Skip-tier shared node: store T_min and T_max]
    F -- No --> H[Same-depth shared node]
    L -- Yes --> M{Does the link form a cycle?}
    L -- No --> N[Standard tier link]
    M -- Yes --> O[Cyclic lateral link: condense to one super-node]
    M -- No --> P[Acyclic lateral link: record as lateral edge]
    A --> Q{Same site, region, owner, input, or process with no buyer-seller edge?}
    Q -- Yes --> R[Common-cause dependency: record as a non-contractual link]
```

### Detecting Shared and Lateral Dependencies

| Method | What it reveals | Strengths | Limitations |
| --- | --- | --- | --- |
| **Tier 1 cascade surveys** | Names of sub-tier suppliers and sites, by item | Uses existing relationships | Relies on willingness and accuracy; Tier 1 may hold the information as confidential |
| **BOM drill-down** | Components and their sources | Structured around products | BOMs rarely name deeper suppliers; high manual effort |
| **Site and geocode matching** | Co-location of different suppliers | Reveals hidden geographic coupling | Needs accurate addresses; site-level data is often missing |
| **Entity resolution** | Same company under different names or IDs | Resolves duplicates and corporate families | Imperfect matching; false positives and negatives |
| **Ownership and corporate-structure data** | Parents, subsidiaries, shareholders | Finds common-ownership links | Data coverage and freshness vary |
| **Trade and customs records** | Shipment links between exporters and importers | Objective evidence of actual flows | Coverage varies by country and goods |
| **Third-party mapping platforms** | Inferred multi-tier relationships | Broad coverage and speed | Accuracy varies by provider [Inference: depends on sector and provider] |
| **Industry registries and shared audit programs** | Common nodes such as smelters and refiners | Efficient for well-known chokepoints | Limited sector scope |
| **Disruption event retrospectives** | Dependencies revealed after events | Realistic evidence | Reactive, not predictive |
| **Stress testing with suppliers** | Which suppliers rely on the same source in practice | Active, scenario-based | Requires cooperation and time |

**Entity resolution is a prerequisite.** If the same site appears under three spellings in three suppliers' disclosures, the shared node stays invisible. A canonical identity (for example, a legal entity identifier such as the Legal Entity Identifier where available, plus a site identifier) allows matches across sources. Matching on name alone gives false results.

### Quantitative Methods

**Dependency counts.** For node $v$, the number of distinct Tier 1 suppliers whose supply passes through $v$ is the **Tier 1 fan-in**:

$$F_1(v)=\left|\{\,i\in S_1 : v\in\operatorname{Anc}(i)\,\}\right|$$

where $S_1$ is the set of Tier 1 suppliers and $\operatorname{Anc}(i)$ is the set of upstream suppliers reachable from $i$. A node with $F_1(v)\ge2$ is a shared sub-tier node.

**Weighted criticality.** A heuristic (not a standardized metric) weights each dependent Tier 1 supplier by its importance $w_i$ (for example, spend share or output volume) and by the share $a_{iv}\in[0,1]$ of its supply that depends on $v$:

$$C_v=\sum_{i\in D(v)}w_i\,a_{iv}$$

Here $D(v)$ is the set of Tier 1 suppliers that depend on $v$. A high $C_v$ indicates a shared chokepoint even if the focal firm has no contract with $v$.

**Centrality measures.** Network science provides measures that flag structurally important nodes:

| Measure | Idea | Reading in a supply network |
| --- | --- | --- |
| **In-degree** (number of buyers) | How many firms buy from the node | Many buyers indicate a broadly shared supplier |
| **Betweenness centrality** | Share of shortest paths that pass through the node | Nodes that many flows must cross |
| **PageRank-style influence** | Importance that accumulates from important buyers | Nodes that feed important buyers |
| **K-core or coreness** | Membership in densely interconnected subgraphs | Tightly coupled clusters of lateral links |
| **Articulation point** | Removal disconnects part of the graph | A true single point of failure for some subgraph |

Centrality scores describe topology only. They ignore volume, inventory, substitutability, and lead time, so they work best as a screening step before a flow-weighted analysis.

**Cascade impact on a node's removal.** A first-order impact measure asks what fraction of the focal firm's volume is lost if node $v$ fails, assuming no substitution:

$$L_v=\sum_{i\in S_1}\omega_i\left(1-\prod_{k}\left(1-\phi_{ik}\right)\right)\quad\text{where terms depend on the path structure}$$

For practical use, simulation is more reliable than a closed form: remove node $v$ from the graph, propagate the loss of each input through bill-of-materials ratios, and sum the lost output. Results depend strongly on the assumed inventory buffers and alternate sources.

**Time-to-recover and time-to-survive.** Two time measures describe resilience for each critical node. **Time to recover** (TTR) is how long the node takes to resume supply after a disruption. **Time to survive** (TTS) is how long the network can keep supplying with inventory and alternates before output falls. A node is a priority risk when:

$$TTR_v>TTS_v$$

TTS and TTR are estimates, usually gathered from suppliers or derived from scenarios, and their accuracy limits the conclusion.

**Cascading failure and load shedding.** When a shared node fails, buyers may redirect demand to alternates, which can overload those alternates. A simple capacity-propagation model for node $j$ with capacity $K_j$, baseline load $\lambda_j$, and redirected load $r_j$ marks $j$ as failing when:

$$\lambda_j+r_j>K_j$$

Iterating until no further nodes fail yields a cascade size. Real behavior depends on contracts, allocation rules, and substitution constraints, so treat model output as scenario evidence.

### Practical Example: Finding Shared Nodes, Skip-Tier Links, and Lateral Links

The script builds a small network, computes $T_{\min}$ and $T_{\max}$, flags lateral and skip-tier edges, finds shared sub-tier nodes (those serving two or more Tier 1 branches), reports look-through exposure, and simulates the loss of each shared node.

**Example**

```python
from collections import defaultdict, deque

FOCAL = "OEM"

# (buyer, supplier, share_of_buyer_input) edges.
# S3X also sells directly to B (skip-tier). S2B <-> S2C is a lateral link
# (S2B buys a sub-assembly from S2C).
edges = [
    ("OEM", "A", 0.30), ("OEM", "B", 0.40), ("OEM", "C", 0.30),
    ("A", "S2A", 0.40), ("A", "S2B", 0.60),
    ("B", "S2B", 0.50), ("B", "S2C", 0.30), ("B", "S3X", 0.20),
    ("C", "S2C", 0.70), ("C", "S2D", 0.30),
    ("S2A", "S3A", 1.00),
    ("S2B", "S3X", 0.80), ("S2B", "S2C", 0.20),   # lateral: S2B -> S2C
    ("S2C", "S3X", 1.00),
    ("S2D", "S3X", 1.00),
]

graph = defaultdict(list)       # buyer -> [(supplier, share)]
buyers = defaultdict(set)       # supplier -> {buyers}
nodes = set()
for b, s, w in edges:
    graph[b].append((s, w))
    buyers[s].add(b)
    nodes.update((b, s))

# Shortest-path tier by BFS
t_min = {FOCAL: 0}
queue = deque([FOCAL])
while queue:
    n = queue.popleft()
    for s, _ in graph.get(n, []):
        if s not in t_min:
            t_min[s] = t_min[n] + 1
            queue.append(s)

# Longest-path tier and path count via memoized DFS (requires an acyclic graph)
def check_acyclic():
    state = {}
    def visit(n):
        if state.get(n) == 1:
            raise ValueError("Cycle detected")
        if state.get(n) == 2:
            return
        state[n] = 1
        for s, _ in graph.get(n, []):
            visit(s)
        state[n] = 2
    visit(FOCAL)
check_acyclic()

order, seen = [], set()
def topo(n):
    if n in seen:
        return
    seen.add(n)
    for s, _ in graph.get(n, []):
        topo(s)
    order.append(n)
topo(FOCAL)
order.reverse()

t_max = {FOCAL: 0}
paths = {FOCAL: 1}
for n in order:
    for s, _ in graph.get(n, []):
        t_max[s] = max(t_max.get(s, 0), t_max[n] + 1)
        paths[s] = paths.get(s, 0) + paths[n]

print(f"{'node':<6}{'t_min':>6}{'t_max':>6}{'paths':>6}{'buyers':>7}")
for n in sorted(t_min, key=lambda x: (t_min[x], x)):
    if n == FOCAL:
        continue
    flag = " skip-tier" if t_min[n] != t_max[n] else ""
    print(f"{n:<6}{t_min[n]:>6}{t_max[n]:>6}{paths[n]:>6}{len(buyers[n]):>7}{flag}")

# Lateral and skip-tier edges
print("\nEdges of interest:")
for b, s, w in edges:
    if b == FOCAL:
        continue
    if t_min[b] == t_min[s]:
        print(f"  lateral   : {b} -> {s}")
    elif t_min[s] - t_min[b] > 1:
        print(f"  skip-tier : {b} -> {s}")

# Look-through exposure: share of OEM volume that traces to each node
exposure = defaultdict(float)
def propagate(node, weight):
    for s, share in graph.get(node, []):
        exposure[s] += weight * share
        propagate(s, weight * share)
propagate(FOCAL, 1.0)

tier1 = [s for s, _ in graph[FOCAL]]

def tier1_reach(t1):
    seen_, stack = set(), [t1]
    while stack:
        cur = stack.pop()
        for s, _ in graph.get(cur, []):
            if s not in seen_:
                seen_.add(s)
                stack.append(s)
    return seen_

reach = {t1: tier1_reach(t1) for t1 in tier1}
shared = {n: [t for t in tier1 if n in reach[t]] for n in t_min if n != FOCAL and n not in tier1}
print("\nShared sub-tier nodes (reach 2+ Tier 1 suppliers):")
for n, ts in sorted(shared.items(), key=lambda kv: (-len(kv[1]), kv[0])):
    if len(ts) >= 2:
        print(f"  {n:<5} feeds {sorted(ts)}  flow-weighted exposure={exposure[n]:.2f}")

# Loss simulation: remove one node, recompute surviving volume to OEM
def surviving_volume(removed):
    memo = {}
    def avail(node):
        if node == removed:
            return 0.0
        if node in memo:
            return memo[node]
        kids = graph.get(node, [])
        if not kids:
            memo[node] = 1.0
        else:
            memo[node] = sum(share * avail(s) for s, share in kids)
        return memo[node]
    return avail(FOCAL)

print("\nSimulated output if the node is lost (no buffers, no substitution):")
for n in ["S2B", "S2C", "S3X"]:
    print(f"  lose {n:<4}: {surviving_volume(n):.2f} of baseline")
```

**Output**

```text
node   t_min t_max paths buyers
A          1     1     1      1
B          1     1     1      1
C          1     1     1      1
S2A        2     2     1      1
S2B        2     2     2      2
S2C        2     3     4      3
S2D        2     2     1      1
S3A        3     3     1      1
S3X        2     4     7      4 skip-tier

Edges of interest:
  lateral   : S2B -> S2C
  skip-tier : S2B -> S2C

Shared sub-tier nodes (reach 2+ Tier 1 suppliers):
  S2C   feeds ['A', 'B', 'C']  flow-weighted exposure=0.68
  S3X   feeds ['A', 'B', 'C']  flow-weighted exposure=0.57
  S2B   feeds ['A', 'B']  flow-weighted exposure=0.46

Simulated output if the node is lost (no buffers, no substitution):
  lose S2B : 0.54 of baseline
  lose S2C : 0.32 of baseline
  lose S3X : 0.43 of baseline
```

**Interpretation**

- The graph is acyclic as drawn, so $T_{\max}$ is defined. If `S2C` also bought from `S2B`, the two would form a cycle and the script would stop. Real data with such loops requires condensing the loop into one node before assigning tiers.
- `S3X` has $T_{\min}=2$ because it sells directly to Tier 1 supplier `B`, but $T_{\max}=4$ through the longer lateral route (`A` to `S2B` to `S2C` to `S3X`). Its path count of 7 shows heavy convergence, and storing only one tier value would hide the spread.
- `S2C` reaches all three Tier 1 suppliers (`A` through the lateral link from `S2B`, `B` directly, `C` directly), so a Tier 1-only review would miss that a single Tier 2 node touches the whole network.
- Flow-weighted exposure and simulated loss rank nodes differently. `S2C` has the highest exposure (0.68) and the lowest surviving output when lost (0.32), while `S3X` exposure (0.57) leaves 0.43. The measures agree on direction here, but they need not in general, and both ignore inventory, alternates, and recovery time.
- The simulation is a first-order static model. It assumes shares are fixed, no inventory buffers exist, no substitute is available, and lateral shares apply to the buyer's total input. Actual impact will vary with these assumptions and data quality.

### Treating Lateral Links

**Types of lateral relationships:**

| Type | Description | Typical risk |
| --- | --- | --- |
| **Component exchange** | Same-tier firms trade parts or sub-assemblies | Coupling of two branches; cross-contamination of quality issues |
| **Toll processing and co-manufacturing** | One firm processes another's material | Possible cycles; shared capacity |
| **Capacity sharing and overflow** | A supplier subcontracts overflow to a peer | Undisclosed subcontracting; unqualified sites |
| **Joint ventures and alliances** | Peer firms jointly own a facility or share technology | Common ownership; shared decisions |
| **Recycling and remanufacturing loops** | Recovered material returns to an earlier tier | Cycles; traceability breaks |
| **Common service provider** | Peers rely on the same lateral service (testing lab, tooling shop) | A hidden shared node |

**Management points:**

- Record lateral edges explicitly and keep the direction (who buys from whom) and the item.
- Detect cycles by testing strongly connected components. Collapse each into a super-node for tier assignment, while keeping the internal structure for risk analysis.
- Treat undisclosed lateral subcontracting as a compliance risk. Contracts can require disclosure and approval of subcontractors, and audit programs can check for it.
- Do not assume that same-tier suppliers are independent. Evaluate lateral links before relying on two "different" suppliers as dual sources.

### Mitigation Strategies

| Strategy | What it does | Trade-off |
| --- | --- | --- |
| **Map and monitor shared nodes** | Maintains a live list of sub-tier nodes with fan-in of two or more | Data effort; needs entity resolution |
| **Disclosure and approval clauses** | Tier 1 contracts require naming and approval of critical sub-tier sources and notification of changes | Relies on supplier honesty and verification |
| **Direct engagement at chokepoints** | Focal firm builds a relationship with the shared node (visits, audits, supply assurance agreements) | Cost; may bypass Tier 1 relationships |
| **Directed buy or tripartite agreement** | Focal firm negotiates with the shared node while Tier 1 handles purchasing | Splits commercial control; complex responsibilities |
| **Dual sourcing with genuine independence** | Qualifies alternates that do not share the same sub-tier node, site, or region | Qualification cost; check that the alternate is truly independent |
| **Buffer inventory at the shared input** | Holds stock of the critical input at the right tier | Working capital; obsolescence |
| **Design flexibility** | Qualifies alternate materials or form-fit-function substitutes | Engineering effort and validation time |
| **Geographic diversification** | Avoids concentrating nodes in one flood plain, grid, or port | Possible cost and lead-time increase |
| **Collaborative planning with shared nodes** | Shares forecasts so that they plan capacity | Needs trust and data-sharing agreements |
| **Industry consortia and shared audits** | Efficient oversight of common nodes such as smelters | Limited to participating sectors |
| **Scenario testing and drills** | Simulates failure of top shared nodes | Time and cooperation needed |
| **Risk transfer** | Contingent business interruption insurance and contract allocation | Coverage limits and exclusions; does not restore supply |

**Check "independence" before relying on dual sourcing.** Two suppliers are independent for a given item only if they do not share a sub-tier site, a scarce material source, a process provider, an owner, a logistics node, or a geographic hazard. A dual-source arrangement whose second source converges on the same sub-tier node provides much less resilience than its label suggests.

### Governance, Contracts, and Regulatory Context

- **Flow-down clauses:** Tier 1 contracts can require suppliers to impose equivalent obligations (quality, code of conduct, traceability) on their own suppliers. A clause does not by itself ensure compliance, so verification mechanisms matter.
- **Sub-tier change notification:** Quality systems such as IATF 16949 (automotive) and AS9100 (aerospace) require control of externally provided products and processes, which in practice leads to approval of sub-tier source changes.
- **Directed buy:** The focal firm names a sub-tier source that the Tier 1 supplier must use. Responsibility for quality and delivery needs explicit allocation in the contract.
- **Due diligence regulation:** The German Supply Chain Due Diligence Act (LkSG) applies fully to direct suppliers and requires action on indirect suppliers when the company has substantiated knowledge of a possible violation. The EU Corporate Sustainability Due Diligence Directive (CSDDD) uses a "chain of activities" concept [Unverified current scope and timelines]. The U.S. Uyghur Forced Labor Prevention Act (UFLPA) creates a rebuttable presumption for goods linked to the Xinjiang region, which in practice requires tracing inputs through deep tiers where shared nodes (for example, polysilicon or cotton processors) often sit. Verify current requirements with legal counsel.
- **Competition and confidentiality:** Sharing sub-tier data across competing suppliers can raise antitrust and trade-secret concerns. Aggregation by a neutral third party or anonymization is a common approach. Seek legal advice before designing data-sharing programs.
- **Sanctions and export controls:** Shared nodes can become sanctioned entities, so screening should extend to sub-tier nodes where data permits.

### Canonical Data Model

| Field | Type | Purpose |
| --- | --- | --- |
| `focal_firm_id` | identifier | Reference point of tier values |
| `supplier_id` | identifier | Node being described |
| `legal_entity_id` | identifier | Groups sites under one legal owner |
| `ultimate_parent_id` | identifier | Detects common ownership |
| `site_id` | identifier | Physical location, for co-location checks |
| `geo_hazard_zone` | string | Flood, seismic, grid, or port zone for common-cause analysis |
| `buyer_id` | identifier | Edge: who purchases |
| `item_id` | string | Item, commodity, or process the edge covers |
| `edge_type` | enum | `vertical`, `lateral`, `skip_tier`, `intra_group` |
| `share_of_buyer_input` | decimal | Fraction of the buyer's need for the item from this supplier |
| `tier_min` | integer | Shortest-path tier $T_{\min}$ |
| `tier_max` | integer or null | Longest-path tier; null if the node is in a cycle |
| `path_count` | integer | Number of distinct paths from the focal firm |
| `tier1_fan_in` | integer | Number of Tier 1 suppliers reaching the node |
| `scc_id` | string | Strongly connected component identifier for cycles |
| `alternate_qualified` | boolean | Whether a qualified alternate exists |
| `inventory_cover_days` | decimal | Buffer in days for the item at this node |
| `ttr_days` | decimal | Estimated time to recover |
| `evidence_source` | string | Survey, BOM, customs, third-party provider |
| `confidence` | enum | `confirmed`, `reported`, `inferred` |
| `as_of_date` | date | Date the relationship was valid |

Keep the verbatim supplier-reported name alongside the resolved `legal_entity_id`, so identity matches can be audited.

### Practical Workflow

1. **Define scope.** Choose critical products, programs, and items. Mapping every item at full depth is rarely practical, so prioritize by revenue, safety, regulatory, and lead-time impact.
2. **Collect edges.** Combine BOMs, Tier 1 cascade surveys, purchasing data, customs data, and third-party sources. Capture item, share, and site where possible.
3. **Resolve entities.** Merge duplicates, link sites to legal entities and ultimate parents, and geocode facilities.
4. **Build the graph.** Add vertical, lateral, skip-tier, and common-cause links. Condense cycles into super-nodes for tier assignment.
5. **Compute metrics.** Calculate $T_{\min}$, $T_{\max}$, fan-in $F_1$, look-through exposure $E_j$, centrality, and weighted criticality $C_v$.
6. **Rank and validate.** Review the top shared nodes with procurement, engineering, and suppliers. Mark each edge as confirmed, reported, or inferred.
7. **Stress test.** Simulate losses of top nodes, regions, and process providers. Compare TTR with TTS.
8. **Act.** Choose mitigation per node (engage, buffer, qualify an alternate, redesign, or accept the risk with sign-off).
9. **Monitor.** Track events, ownership changes, and supplier disclosures, and refresh the map on a schedule and after disruptions.

### Common Pitfalls

- **Assuming Tier 1 diversity means independence.** Several Tier 1 suppliers can converge on a single sub-tier site, region, or input.
- **Single-integer tier labels.** A skip-tier or shared node needs $T_{\min}$, $T_{\max}$, and path count.
- **Ignoring lateral links.** Peers buying from each other couple branches and may form cycles.
- **Name-based matching.** Without entity resolution, the same shared node appears as several unrelated suppliers.
- **Overlooking non-contractual commonality.** Shared owner, region, power grid, port, software platform, or process provider creates dependence without a buyer-seller edge.
- **Treating centrality as risk.** Topology alone ignores volume, inventory, and substitutability.
- **Counting a paper alternate as an alternate.** A second source that depends on the same sub-tier node is not independent.
- **Stale maps.** Supplier changes quickly invalidate sub-tier data unless it is dated and refreshed.
- **Over-mapping.** Equal-depth mapping of every relationship is expensive. Depth should follow risk and regulatory need.
- **Sharing data without legal review.** Cross-supplier information sharing can create antitrust or confidentiality issues.

**Conclusion**

Lateral and shared sub-tier dependencies turn a seemingly orderly tier diagram into a network in which risk concentrates at nodes that the focal firm does not contract with and often cannot see. Shared nodes make failures correlated, lateral links couple branches and can form cycles, and skip-tier relationships make a single tier number ambiguous. Managing them requires a graph data model, entity resolution, quantification (fan-in, look-through exposure, criticality, and cascade simulation), and mitigation aimed at the shared node itself. Dual sourcing and diversification deliver resilience only when alternates are independent at the sub-tier, site, owner, and regional levels.

**Related Topics**

- Multi-tier supply network mapping and graph data models
- Direct versus indirect supplier classification and tier numbering conventions
- Single points of failure, chokepoints, and articulation points
- Entity resolution and corporate-ownership mapping
- Concentration metrics (HHI) and look-through exposure analysis
- Cascade and ripple-effect simulation, time-to-recover, and time-to-survive
- Directed buy, nominated suppliers, and tripartite agreements
- Dual sourcing, supplier independence testing, and qualification
- Geographic hazard mapping and common-cause failure analysis
- Cycles, toll processing, recycling loops, and closed-loop supply chains