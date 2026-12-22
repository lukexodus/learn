## Network and Link Analysis


### Purpose and Scope

Network (graph) analysis models a body of evidence as **nodes** (people, companies, bank accounts, addresses, phones, invoices) and **edges** (relationships such as "shares a bank account with", "approved payment to", "is an officer of", "transferred funds to"). Link analysis then searches that structure for hidden connections, concentrated influence, tightly knit groups, and unusual flow patterns that table-by-table queries miss.

Forensic accountants use it to answer questions such as:

- Who is connected to whom, directly or through intermediaries, and through what evidence?
- Which cluster of vendors, accounts, or companies behaves as one controlled group?
- Where does money enter, pass through, and leave a set of accounts?
- Who sits at the center of an approval or payment network?

**Key Points**

- A link means a **shared attribute or interaction**, not proof of a relationship or of wrongdoing. Legitimate connections (family, shared accountants, registered agents, landlords) are common.
- Link strength should reflect **how rare the shared value is**. A shared bank account is strong evidence, while a shared registered-agent address is nearly meaningless.
- **Hub nodes** (values shared by many entities) can chain unrelated entities into giant, misleading clusters. Control them explicitly.
- Network results depend on upstream **entity resolution** (deciding whether two records refer to the same real-world entity) and on data quality.
- Every edge should carry **provenance** (source record, extraction date, match method) so the evidence trail can be reproduced and defended.
- Associations among people carry privacy, fairness, and "guilt by association" risks. Use results as investigative leads, under legal direction.

---

### Core Concepts

| Concept | Meaning | Forensic example |
| --- | --- | --- |
| Node (vertex) | An entity or attribute | Employee, vendor, bank account, address |
| Edge (link) | A relationship or interaction | "Shares phone", "approved invoice for", "paid" |
| Weighted edge | Edge with strength (evidence weight, amount, frequency) | Bank-account match weighted higher than address match |
| Directed edge | Edge with direction | Fund transfer from account A to account B |
| Unipartite graph | One node type | Vendor-to-vendor links through shared attributes |
| Bipartite graph | Two node types, edges only between types | Entity-to-attribute graph (vendor connects to its bank account) |
| Projection | Collapse a bipartite graph into links among one node type | Two vendors linked because they share an attribute node |
| Multigraph | Several edges allowed between the same pair | One edge per shared attribute type |
| Temporal graph | Edges carry timestamps or validity intervals | Account shared only during 2025 |
| Connected component | A maximal set of nodes reachable from each other | A shell-company cluster |
| Path | A sequence of edges connecting two nodes | Employee to bank account to vendor |
| Ego network | A node plus its neighbors within $k$ hops | An employee's two-hop neighborhood |
| Property graph | Nodes and edges with typed labels and attributes | Graph database model (Neo4j and similar) |

---

### Forensic Use Cases

| Scenario | Graph construction | Signals |
| --- | --- | --- |
| Undisclosed related parties (employee-to-vendor) | Entities linked through shared bank, address, phone, email, tax ID | Employee connected to a vendor within one to three hops; approvals by that employee |
| Shell-company clusters | Vendors or companies linked by shared attributes and directors | Many entities sharing a phone or bank account but no operating footprint |
| Beneficial ownership chains | Directed ownership edges (person to company to company) | Hidden ultimate owner; circular or layered ownership |
| Money laundering and layering | Directed fund-flow graph among accounts | Fan-in and fan-out, pass-through accounts, cycles, near-threshold deposits |
| Collusion in approvals | Bipartite approver-to-vendor or requester-to-supplier graph | One approver handling most of a vendor's invoices; reciprocal approvals |
| Procurement bid rigging | Bidder co-bidding network, shared contacts and addresses | Bidders that never compete or rotate wins |
| Expense and card fraud rings | Cardholder, merchant, and device graphs | Many cards sharing one device, address, or merchant |
| Communications metadata review (where legally permitted) | Sender-to-recipient graph | Unusual contacts between insiders and counterparties; timing around events |
| Insurance and claims fraud | Claimant, provider, attorney, and vehicle graph | Dense groups repeating the same parties |

---

### Data Sources and Graph Modeling

| Source | Node and edge contributions |
| --- | --- |
| HR and payroll | Employee nodes; bank account, home address, phone, emergency contact attributes |
| Vendor master | Vendor nodes; bank accounts (with change history), addresses, phones, emails, tax IDs |
| Accounts payable and procurement | Payment edges; approver, requester, and bid-participation edges |
| Bank and payment files | Directed fund-flow edges with amounts and dates |
| Corporate registries | Company-to-officer, shareholder, and registered-agent edges |
| Beneficial ownership registers | Ownership percentages and control links |
| System logs | Device, IP address, and user-session edges |
| Open-source and public data | Domains, social profiles, litigation records, property records |

**Modeling choices**

1. **Attributes as nodes or as edges.** Representing an attribute (a bank account, an address) as its own node preserves the evidence trail (entity to attribute to entity) and exposes hubs by node degree. Collapsing straight into entity-to-entity edges is more compact but hides why entities are linked.
2. **Edge typing.** Keep edge types distinct (shared bank, shared address, approved-by, paid) so weights and filters can differ by type.
3. **Edge attributes.** Store weight, first-seen and last-seen dates, amounts, count of events, source system, and extraction batch.
4. **Temporal validity.** An address shared in 2019 differs from one shared this year. Build graphs by period or give edges validity intervals.
5. **Provenance and versioning.** Record source rows and extract hashes so any edge can be traced and reproduced.

---

### Analytic Workflow

```mermaid
flowchart TD
    A["Define hypotheses and scope: related parties, shells, laundering, collusion"] --> B["Collect entity, attribute, transaction, and approval data"]
    B --> C["Resolve entities and standardize attributes"]
    C --> D["Model graph: node and edge types, weights, timestamps, provenance"]
    D --> E["Control hubs and weak links: degree caps, damping, evidence thresholds"]
    E --> F["Analyze: components, paths, centrality, communities, motifs, link prediction"]
    F --> G["Score clusters by evidence strength and financial exposure"]
    G --> H["Validate with documents, registries, and interviews under counsel direction"]
    H --> I["Visualize, document the evidence trail, record dispositions"]
    I --> C
```

---

### Graph Construction and Link Strength

**Hub control.** Suppose an address is shared by $n_a$ entities. Pairwise projection creates $\binom{n_a}{2}$ links, so a registered-agent address shared by 1,000 vendors creates nearly half a million spurious edges and collapses the graph into one cluster. Standard safeguards:

- Cap attribute degree (for example, exclude attributes shared by more than 10 entities) and review the excluded list.
- Maintain exclusion lists for known generic values: registered agents, co-working or virtual offices, payroll-provider bank accounts, post office boxes, free-mail domains, placeholder values.
- Down-weight common values with inverse-frequency weighting rather than a hard cutoff.

**Evidence weighting.** One common design assigns each attribute type a base weight $\omega_t$ (bank account high, address medium, phone lower), and optionally damps by rarity. For entities $i$ and $j$ sharing attribute set $S_{ij}$, with $N$ entities in total and $n_a$ entities holding attribute $a$:

$$w_{ij} = \sum_{a\in S_{ij}} \omega_{t(a)}\,\ln\frac{N}{n_a}$$

The demonstration script below uses a simpler fixed-weight sum with a hard hub cutoff, and the inverse-frequency form is a design option.

**Thresholds.** Requiring a minimum edge weight keeps stronger evidence but fragments real clusters, because analysts see fewer low-weight bridging links. Test several thresholds and report sensitivity.

**Complexity.** Pairwise projection costs about $\sum_a n_a^2$ operations. Hub caps keep this tractable. For very large graphs, use a graph database or distributed engine and limit traversal depth.

---

### Network Measures

For a graph with $n$ nodes and $m$ edges, with adjacency $A_{ij}$ (or weights $w_{ij}$):

| Measure | Formula | Forensic reading |
| --- | --- | --- |
| Degree / strength | $k_i=\sum_j A_{ij}$, $\;s_i=\sum_j w_{ij}$ | Number and total strength of a node's links |
| Density | $\rho=\dfrac{2m}{n(n-1)}$ | How interconnected a cluster is; shell clusters are often very dense |
| Local clustering coefficient | $C_i=\dfrac{2T_i}{k_i(k_i-1)}$ | Share of a node's neighbors that are also linked; $T_i$ is the number of triangles through $i$ |
| Betweenness centrality | $g(v)=\sum_{s\neq v\neq t}\dfrac{\sigma_{st}(v)}{\sigma_{st}}$ | Brokers and bridges that connect otherwise separate parts |
| Closeness centrality | $C(v)=\dfrac{n-1}{\sum_{u}d(v,u)}$ | How quickly a node reaches the rest of the network |
| PageRank | $PR(i)=\dfrac{1-d}{n}+d\sum_{j\to i}\dfrac{PR(j)}{k_j^{out}}$ | Influence that accounts for the importance of linking nodes; $d$ is the damping factor |
| k-core | Maximal subgraph where every node has degree at least $k$ | Dense cores of heavily interconnected entities |
| Component size | Number of nodes in a connected component | Cluster scale and chaining risk |

Here $\sigma_{st}$ is the number of shortest paths between $s$ and $t$, and $\sigma_{st}(v)$ counts those passing through $v$.

**Interpretation cautions.** A central node is not necessarily guilty, since legitimate hubs such as a shared payroll provider or a large supplier are central by design. Centrality also depends on how much data was collected about each node, because heavily investigated entities appear better connected. Different measures can rank the same node very differently, so report the measure used and why.

---

### Components and Community Detection

| Method | Idea | Use | Caution |
| --- | --- | --- | --- |
| Connected components | Group nodes reachable from one another | First-pass clusters | Chains through hubs or weak links |
| Strong or weak components (directed) | Reachability respecting direction | Fund-flow loops | Direction semantics matter |
| k-core decomposition | Peel low-degree nodes | Find dense cores | Ignores weights |
| Louvain / Leiden | Maximize modularity | Split large connected clusters into groups | Resolution limit; stochastic; results depend on seed |
| Label propagation | Nodes adopt the majority label of neighbors | Very large graphs | Unstable across runs |
| Cliques and dense subgraphs | Fully or nearly fully connected sets | Small collusion groups | Combinatorial cost |

**Modularity**, which community methods maximize, compares observed within-community edges with the number expected by chance, where $k_i$ is node degree, $c_i$ the community of node $i$, and $\delta$ equals 1 when both nodes are in the same community:

$$Q=\frac{1}{2m}\sum_{i,j}\left[A_{ij}-\frac{k_ik_j}{2m}\right]\delta(c_i,c_j)$$

Components are already separated when the graph is built with strict hub control, and community detection adds the most value *inside* large connected components.

---

### Transaction Network Patterns

Directed fund-flow graphs support pattern searches that mirror laundering and diversion typologies.

| Pattern | Structure | Detection approach |
| --- | --- | --- |
| Round-tripping (cycle) | Funds return to origin through $k$ hops | Bounded simple-cycle search; compare amounts around the loop |
| Fan-in (collection) | Many sources feed one account | In-degree threshold; low out-degree; distribution of inbound amounts |
| Fan-out (dispersal) | One account distributes to many | Out-degree threshold with similar amounts |
| Layering or pass-through chain | Account forwards nearly everything received | Inflow and outflow ratio near one; short dwell time |
| Structuring | Many amounts just below a reporting or approval threshold | Share of edges within a band below the limit |
| Star and broker | One node mediates between groups | Betweenness; removal changes connectivity |
| Reciprocal and circular approvals | A approves B's items and B approves A's | Mutual edges in approval graph |
| Bipartite core | Same group of buyers and sellers repeatedly transact | Dense bipartite subgraph; repeated co-occurrence |
| Temporal bursts | Many edges created in a short window | Time-windowed motif counts |

**Beneficial ownership chains.** Effective ownership along a directed path is the product of stakes, and a person's total effective ownership of a company is the sum over all paths.

**Example.** A person owns 60% of Company X, and Company X owns 50% of Company Y, so the effective stake in Y through that path is $0.60 \times 0.50 = 30\%$. If the same person also owns 10% of Y directly, total effective ownership is $30\% + 10\% = 40\%$. Control can exist without majority ownership, so record voting rights and board control as separate edge types.

---

### Link Prediction and Implied Relationships

Link prediction scores *unobserved* pairs by how much of their neighborhoods they share, producing candidate relationships to verify. For nodes $x$ and $y$ with neighbor sets $N(\cdot)$ and degree $k_z$:

$$\text{Common neighbors}=|N(x)\cap N(y)| \qquad \text{Jaccard}=\frac{|N(x)\cap N(y)|}{|N(x)\cup N(y)|}$$



$$\text{Adamic-Adar}(x,y)=\sum_{z\in N(x)\cap N(y)}\frac{1}{\ln k_z} \qquad \text{Preferential attachment}=k_x\,k_y$$

Adamic-Adar weights shared neighbors by rarity, so connection through a low-degree intermediary counts for more than connection through a hub. Graph embeddings and graph neural networks can learn richer patterns but need labeled data and are harder to explain.

Predicted links are **hypotheses**. They point to pairs that merit a documentary check (do these two parties actually know each other?), and they are not findings.

---

### Scoring and Prioritization

Rank clusters by combining evidence strength, structural features, and financial exposure.

| Factor | Examples of scoring signals |
| --- | --- |
| Evidence strength | Strongest edge type (bank or tax ID versus phone), number of independent shared attributes |
| Insider involvement | Cluster contains an employee and a vendor; employee approved the vendor's payments |
| Structure | Cluster size, density, presence of a broker node |
| Exposure | Total and recent payments to cluster members; share approved by cluster employees |
| Behavior | Near-threshold amounts, sole-source awards, new vendor shortly before first payment |
| Mitigation | Disclosed related parties and approved conflicts of interest suppress the alert |

Tiers (for example Critical, High, Medium, Low) and capacity limits keep the review queue workable, and low-scoring clusters with large spend can still be sampled.

---

### Tools and Query Examples

| Category | Examples | Notes |
| --- | --- | --- |
| Python libraries | NetworkX, igraph, graph-tool | NetworkX suits prototyping and moderate graphs; igraph and graph-tool scale further |
| Graph databases | Neo4j (Cypher), Amazon Neptune, TigerGraph | Persistent storage, traversal queries, large graphs |
| Visual analysis | Gephi, Linkurious, i2 Analyst's Notebook, Maltego | Layouts, filtering, investigator-friendly views |
| Relational databases | SQL self-joins and recursive queries | Adequate for one- to two-hop shared-attribute searches |

Syntax and functions vary by product and version.

**Cypher (graph database): employees linked to vendors through non-hub shared attributes**

```cypher
MATCH (e:Employee)-[:HAS]->(a:Attribute)<-[:HAS]-(v:Vendor)
WHERE size([(a)<-[:HAS]-(x) | x]) <= 10
RETURN e.id AS employee, v.id AS vendor,
       collect(DISTINCT a.type) AS shared_types,
       count(DISTINCT a) AS shared_count
ORDER BY shared_count DESC;

// Evidence trail: shortest path through attribute nodes, up to six relationships
MATCH p = shortestPath((e:Employee {id:'E007'})-[:HAS*..6]-(v:Vendor {id:'V0103'}))
RETURN p;
```

Remove or flag hub attribute nodes in the projected graph before path searches, because path predicates may be applied after the path is found.

**SQL (PostgreSQL-style): shared-attribute edges with hub filtering**

```sql
WITH attr AS (
    SELECT entity_id, 'bank'    AS atype, bank_n    AS val FROM entity_norm WHERE bank_n    <> ''
    UNION ALL
    SELECT entity_id, 'phone'   AS atype, phone_n   AS val FROM entity_norm WHERE phone_n   <> ''
    UNION ALL
    SELECT entity_id, 'address' AS atype, address_n AS val FROM entity_norm WHERE address_n <> ''
),
non_hub AS (
    SELECT atype, val
    FROM attr
    GROUP BY atype, val
    HAVING COUNT(DISTINCT entity_id) BETWEEN 2 AND 10
)
SELECT a.entity_id AS u, b.entity_id AS v, a.atype, a.val
FROM attr a
JOIN attr b  ON a.atype = b.atype AND a.val = b.val AND a.entity_id < b.entity_id
JOIN non_hub h ON h.atype = a.atype AND h.val = a.val;
```

---

### Practical Implementation (Python)

The script builds synthetic master data with planted patterns (an employee-linked vendor cluster, a vendor-only shell cluster, a registered-agent hub shared by 40 vendors, and benign coincidences), then runs hub control, projection, ranked cluster scoring, centrality, community detection, evidence trails, link prediction, and fund-flow pattern detection. Dependencies: `pip install numpy pandas networkx`. Library behavior may vary by version.

```python
import itertools
import numpy as np
import pandas as pd
import networkx as nx
from networkx.algorithms import community

print("networkx", nx.__version__)
rng = np.random.default_rng(11)

# ---------- 0. Synthetic master data with planted patterns ----------
employees = [f"E{i:03d}" for i in range(1, 61)]
vendors = [f"V{i:04d}" for i in range(1, 301)]
attrs = {e: {"bank": f"BANK-{e}", "address": f"ADDR-{e}", "phone": f"PHONE-{e}"}
         for e in employees + vendors}

# Pattern A: employee E007 reaches four vendors through shared attributes
attrs["V0101"]["bank"] = attrs["E007"]["bank"]
attrs["V0101"]["phone"] = attrs["V0102"]["phone"] = "PHONE-RING-A"
attrs["V0102"]["address"] = attrs["V0103"]["address"] = "ADDR-RING-A"
attrs["V0104"]["address"] = attrs["E007"]["address"]
# Pattern B: vendor-only shell cluster
for v in ["V0201", "V0202", "V0203", "V0204", "V0205"]:
    attrs[v]["phone"] = "PHONE-SHELL"
attrs["V0201"]["bank"] = attrs["V0202"]["bank"] = "BANK-SHELL-1"
attrs["V0203"]["bank"] = attrs["V0204"]["bank"] = "BANK-SHELL-2"
# Hub: registered-agent address shared by 40 unrelated vendors
for i in range(1, 41):
    attrs[f"V{i:04d}"]["address"] = "ADDR-REGISTERED-AGENT"
# Coincidences: two vendors sharing a phone, two employees sharing a home address
attrs["V0250"]["phone"] = attrs["V0251"]["phone"] = "PHONE-COINC"
attrs["E020"]["address"] = attrs["E021"]["address"] = "ADDR-FAMILY"

ring_a = {"V0101", "V0102", "V0103", "V0104"}
pay_rows = []
for v in vendors:
    approver = "E007" if v in ring_a else str(rng.choice(employees))
    n_pay = 20 if v in ring_a else int(rng.integers(3, 15))
    for _ in range(n_pay):
        pay_rows.append((v, approver, float(np.round(rng.lognormal(8.0, 0.8), 2))))
pay = pd.DataFrame(pay_rows, columns=["vendor", "approver", "amount"])

# ---------- 1. Entity-attribute graph and hub handling ----------
B = nx.Graph()
for ent, d in attrs.items():
    B.add_node(ent, kind="employee" if ent.startswith("E") else "vendor")
    for t, val in d.items():
        a = f"{t}:{val}"
        B.add_node(a, kind="attribute", atype=t)
        B.add_edge(ent, a)

HUB_MAX = 10
hubs = [a for a, d in B.nodes(data=True)
        if d["kind"] == "attribute" and B.degree(a) > HUB_MAX]
print("\n== 1. Hubs and chaining ==")
print("hub attributes", [(h, B.degree(h)) for h in hubs])

WEIGHT = {"bank": 60, "address": 20, "phone": 15}


def project(B, exclude=()):
    G = nx.Graph()
    G.add_nodes_from(n for n, d in B.nodes(data=True) if d["kind"] != "attribute")
    for a, d in B.nodes(data=True):
        if d["kind"] != "attribute" or a in exclude:
            continue
        for u, v in itertools.combinations(sorted(B.neighbors(a)), 2):
            w = WEIGHT[d["atype"]]
            if G.has_edge(u, v):
                G[u][v]["weight"] += w
                G[u][v]["via"].append(a)
            else:
                G.add_edge(u, v, weight=w, via=[a])
    return G


def comps(G, min_w=0):
    H = nx.Graph()
    H.add_nodes_from(G.nodes)
    H.add_edges_from((u, v) for u, v, w in G.edges(data="weight") if w >= min_w)
    return [sorted(c) for c in nx.connected_components(H) if len(c) >= 2]


G_all = project(B)
G = project(B, exclude=hubs)
ca, cg = comps(G_all), comps(G)
print("hubs kept   : components", len(ca), "largest", max(map(len, ca)))
print("hubs removed: components", len(cg), "largest", max(map(len, cg)))
print("V0001-V0002 connected with hubs:", nx.has_path(G_all, "V0001", "V0002"),
      "| without hubs:", nx.has_path(G, "V0001", "V0002"))

print("\nEdge-weight threshold sensitivity (hubs removed)")
rows = []
for mw in [15, 20, 60]:
    cs = comps(G, mw)
    rows.append((mw, len(cs), max(map(len, cs)) if cs else 0))
print(pd.DataFrame(rows, columns=["min_edge_weight", "components", "largest"]).to_string(index=False))

# ---------- 2. Component risk table ----------
print("\n== 2. Ranked components ==")
rows = []
for c in cg:
    sub = G.subgraph(c)
    emps = [n for n in c if n.startswith("E")]
    vens = [n for n in c if n.startswith("V")]
    maxw = max(w for _, _, w in sub.edges(data="weight"))
    paid = pay[pay.vendor.isin(vens)]
    own = paid[paid.approver.isin(emps)].amount.sum() if emps else 0.0
    score = (30 * bool(emps and vens) + 20 * (maxw >= 60)
             + 10 * min(len(c) - 2, 3) + 20 * (own > 0))
    rows.append(dict(members=",".join(c), size=len(c), emps=len(emps), vendors=len(vens),
                     max_edge=maxw, paid=round(paid.amount.sum()),
                     paid_on_member_approval=round(own), score=score))
print(pd.DataFrame(rows).sort_values(["score", "paid"], ascending=False).to_string(index=False))

# ---------- 3. Centrality and communities ----------
print("\n== 3. Centrality in the employee-linked cluster ==")
ringA = G.subgraph(next(c for c in cg if "E007" in c))
cent = pd.DataFrame({
    "strength": dict(ringA.degree(weight="weight")),
    "betweenness": nx.betweenness_centrality(ringA),
    "pagerank": nx.pagerank(ringA, weight="weight"),
}).round(3).sort_values("betweenness", ascending=False)
print(cent)

nodes = [n for c in cg for n in c]
comms = community.louvain_communities(G.subgraph(nodes), weight="weight", seed=1)
print("\nLouvain communities (size>=2):")
for cm in sorted(comms, key=len, reverse=True):
    if len(cm) >= 2:
        print(sorted(cm))
print("modularity", round(community.modularity(G.subgraph(nodes), comms, weight="weight"), 3))

# ---------- 4. Evidence trail and degrees of separation ----------
print("\n== 4. Evidence trail E007 -> V0103 ==")
B_nh = B.copy()
B_nh.remove_nodes_from(hubs)
print(" -> ".join(nx.shortest_path(B_nh, "E007", "V0103")))
print("entity hops:", nx.shortest_path_length(G, "E007", "V0103"))

# ---------- 5. Link prediction ----------
print("\n== 5. Implied but unobserved relationships (Adamic-Adar) ==")
H = G.subgraph(nodes)
aa = [(u, v, s) for u, v, s in nx.adamic_adar_index(H) if s > 0]
jc = {(u, v): s for u, v, s in nx.jaccard_coefficient(H, [(u, v) for u, v, _ in aa])}
tbl = pd.DataFrame([(u, v, s, jc[(u, v)]) for u, v, s in aa],
                   columns=["u", "v", "adamic_adar", "jaccard"])
print(tbl.sort_values("adamic_adar", ascending=False).head(6).round(3).to_string(index=False))

# ---------- 6. Fund-flow patterns (directed) ----------
print("\n== 6. Fund-flow graph ==")
D = nx.DiGraph()
accs = [f"ACC-{i:03d}" for i in range(1, 81)]
for _ in range(160):
    i, j = sorted(rng.choice(80, 2, replace=False))
    D.add_edge(accs[i], accs[j], amount=float(np.round(rng.lognormal(9, 1), 2)))
for a, b, amt in [("ACC-901", "ACC-902", 49000.0), ("ACC-902", "ACC-903", 48500.0),
                  ("ACC-903", "ACC-901", 48000.0)]:
    D.add_edge(a, b, amount=amt)
for k in range(15):
    D.add_edge(f"ACC-{101 + k}", "ACC-950", amount=9500.0)
for a, b, amt in [("ACC-950", "ACC-951", 142000.0), ("ACC-951", "ACC-952", 140500.0),
                  ("ACC-952", "ACC-OUT", 139000.0)]:
    D.add_edge(a, b, amount=amt)
print("nodes", D.number_of_nodes(), "edges", D.number_of_edges())

for cyc in nx.simple_cycles(D, length_bound=4):
    amts = [D[cyc[i]][cyc[(i + 1) % len(cyc)]]["amount"] for i in range(len(cyc))]
    print("cycle", cyc, "amounts", amts, "min/max", round(min(amts) / max(amts), 3))

for n in D:
    ind, outd = D.in_degree(n), D.out_degree(n)
    inflow, outflow = D.in_degree(n, weight="amount"), D.out_degree(n, weight="amount")
    if ind >= 10 and outd <= 2:
        near = np.mean([9000 <= D[u][n]["amount"] < 10000 for u in D.predecessors(n)])
        print(f"fan-in {n}: in-degree {ind}, out-degree {outd}, inflow {inflow:,.0f}, "
              f"outflow {outflow:,.0f}, share of inflows 9,000-9,999: {near:.2f}")
    elif inflow > 50000 and 0.9 <= outflow / inflow <= 1.0 and outd <= 2:
        print(f"pass-through {n}: inflow {inflow:,.0f}, outflow {outflow:,.0f}, "
              f"retention {1 - outflow / inflow:.3f}")
```

**Output**

Console output from one run (networkx 3.7). Values can differ with library versions and platforms.

```text
networkx 3.7

== 1. Hubs and chaining ==
hub attributes [('address:ADDR-REGISTERED-AGENT', 40)]
hubs kept   : components 5 largest 40
hubs removed: components 4 largest 5
V0001-V0002 connected with hubs: True | without hubs: False

Edge-weight threshold sensitivity (hubs removed)
 min_edge_weight  components  largest
              15           4        5
              20           5        3
              60           3        2

== 2. Ranked components ==
                      members  size  emps  vendors  max_edge   paid  paid_on_member_approval  score
 E007,V0101,V0102,V0103,V0104     5     1        4        60 331105                   331105    100
V0201,V0202,V0203,V0204,V0205     5     0        5        75 121509                        0     50
                  V0250,V0251     2     0        2        15  72701                        0      0
                    E020,E021     2     2        0        20      0                        0      0

== 3. Centrality in the employee-linked cluster ==
       strength  betweenness  pagerank
V0101        75        0.667     0.294
E007         80        0.500     0.312
V0102        35        0.500     0.180
V0104        20        0.000     0.096
V0103        20        0.000     0.117

Louvain communities (size>=2):
['V0201', 'V0202', 'V0203', 'V0204', 'V0205']
['E007', 'V0101', 'V0102', 'V0103', 'V0104']
['V0250', 'V0251']
['E020', 'E021']
modularity 0.508

== 4. Evidence trail E007 -> V0103 ==
E007 -> bank:BANK-E007 -> V0101 -> phone:PHONE-RING-A -> V0102 -> address:ADDR-RING-A -> V0103
entity hops: 3

== 5. Implied but unobserved relationships (Adamic-Adar) ==
    u     v  adamic_adar  jaccard
V0104 V0101        1.443    0.500
V0101 V0103        1.443    0.500
V0102  E007        1.443    0.333

== 6. Fund-flow graph ==
nodes 100 edges 179
cycle ['ACC-902', 'ACC-903', 'ACC-901'] amounts [48500.0, 48000.0, 49000.0] min/max 0.98
fan-in ACC-950: in-degree 15, out-degree 1, inflow 142,500, outflow 142,000, share of inflows 9,000-9,999: 1.00
pass-through ACC-951: inflow 142,000, outflow 140,500, retention 0.011
pass-through ACC-952: inflow 140,500, outflow 139,000, retention 0.011
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-labelledby="t d">
<title id="t">Employee-Linked Vendor Cluster (svg_diagram)</title>
<desc id="d">Employee E007 connects to vendor V0101 through a shared bank account, V0101 to V0102 through a shared phone, V0102 to V0103 through a shared address, and E007 to V0104 through a shared address. Dashed arcs show relationships predicted by link prediction.</desc>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Employee-Linked Vendor Cluster (svg_diagram)</text>
<line x1="130" y1="150" x2="210" y2="150" stroke="#c0392b" stroke-width="4" />
<line x1="310" y1="150" x2="390" y2="150" stroke="#c0392b" stroke-width="2" />
<line x1="490" y1="150" x2="570" y2="150" stroke="#c0392b" stroke-width="3" />
<line x1="80" y1="178" x2="80" y2="242" stroke="#c0392b" stroke-width="3" />
<path d="M80,122 Q260,50 440,122" fill="none" stroke="#7f8c8d" stroke-width="2" stroke-dasharray="7 5" />
<path d="M260,178 Q440,260 620,178" fill="none" stroke="#7f8c8d" stroke-width="2" stroke-dasharray="7 5" />
<line x1="130" y1="262" x2="236" y2="178" stroke="#7f8c8d" stroke-width="2" stroke-dasharray="7 5" />
<rect x="30" y="122" width="100" height="56" rx="8" fill="#d6eaf8" stroke="#1b4f72" stroke-width="2" />
<text x="80" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">E007</text>
<text x="80" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">employee</text>
<rect x="210" y="122" width="100" height="56" rx="8" fill="#fadbd8" stroke="#922b21" stroke-width="2" />
<text x="260" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">V0101</text>
<text x="260" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">vendor</text>
<rect x="390" y="122" width="100" height="56" rx="8" fill="#fadbd8" stroke="#922b21" stroke-width="2" />
<text x="440" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">V0102</text>
<text x="440" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">vendor</text>
<rect x="570" y="122" width="100" height="56" rx="8" fill="#fadbd8" stroke="#922b21" stroke-width="2" />
<text x="620" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">V0103</text>
<text x="620" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">vendor</text>
<rect x="30" y="242" width="100" height="56" rx="8" fill="#fadbd8" stroke="#922b21" stroke-width="2" />
<text x="80" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">V0104</text>
<text x="80" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">vendor</text>
<text x="170" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">bank (60)</text>
<text x="350" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">phone (15)</text>
<text x="530" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">address (20)</text>
<text x="90" y="215" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#111111">address (20)</text>
<text x="260" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">predicted E007-V0102 (AA 1.44)</text>
<text x="440" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">predicted V0101-V0103 (AA 1.44)</text>
<text x="215" y="266" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#555555">predicted V0104-V0101 (AA 1.44)</text>
<text x="30" y="326" font-family="Arial, sans-serif" font-size="11" fill="#555555">Solid red = observed shared attribute (evidence weight); dashed grey = predicted link, needs verification.</text>
</svg>

**Reading the results**

| Result | Interpretation |
| --- | --- |
| Hubs kept: largest component 40; hubs removed: largest 5 | The shared registered-agent address chains 40 unrelated vendors into one meaningless component. Removing the hub leaves the real clusters, and V0001 and V0002 are no longer linked |
| Threshold sensitivity: 4, 5, and 3 components at minimum weights 15, 20, and 60 | Raising the threshold fragments the employee-linked cluster. At 20 the phone link (15) disappears, and at 60 only the bank link E007 to V0101 survives. Report which threshold produced which cluster |
| Employee-linked cluster scores 100 with $331,105 paid, all on approval by E007 | The cluster contains an employee and four vendors, a bank-account link, and payments approved by the employee. In this synthetic data E007 approves those vendors' payments by construction |
| Vendor-only shell cluster scores 50 (edge weight 75, $121,509 paid) | Five vendors share a phone and two shared-bank pairs, but no employee is linked. It merits review as a possible controlled group |
| Two vendors sharing one phone score 0 but received $72,701 | A single low-weight link is likely coincidence or benign. The spend is non-trivial, so sampling is reasonable even at a low score |
| Two employees sharing an address score 0 | Family or household relationships are common and carry no vendor exposure here |
| Centrality: V0101 has the highest betweenness (0.667), E007 the highest strength (80) and PageRank (0.312) | V0101 is the bridge between the employee and the remaining vendors, while E007 is the most strongly connected node. The two measures answer different questions |
| Louvain returns four communities with modularity 0.508 | The components were already separated by hub control, so Louvain simply recovers them. Its value appears inside large connected components |
| Evidence trail: E007 → bank → V0101 → phone → V0102 → address → V0103 (3 entity hops) | The path shows exactly which shared attributes connect the employee to the third vendor, and this trail is what gets documented and verified against source records |
| Link prediction scores three unobserved pairs (Adamic-Adar 1.443 each) | Pairs such as V0104 and V0101 share a neighbor but have no direct shared attribute. They are hypotheses for documentary checks, and the cluster of vendor-only shells has no candidates because every pair is already linked |
| Fund flow: one three-account cycle with amounts within about 2% of each other (min/max 0.98) | Near-equal amounts around a loop are consistent with round-tripping |
| Fan-in account with 15 inbound deposits, all between 9,000 and 9,999, inflow 142,500 and outflow 142,000 | Many small near-threshold deposits collected into one account then forwarded is a classic structuring-and-layering shape |
| Two downstream pass-through accounts each keep about 1.1% | Nearly all received funds are forwarded onward. The background random flows are acyclic by construction (edges go from lower to higher index), so the absence of other cycles is a property of the synthetic data, not evidence about real populations |

---

### Visualization and Reporting

- **Avoid the "hairball."** Filter by evidence strength, show ego networks (one to three hops) around a subject, and collapse low-value nodes.
- **Encode meaning.** Use node shape or color for entity type, edge style or thickness for evidence type and weight, and labels that name the shared attribute.
- **Show the evidence trail.** For any claimed connection, display the path through attribute nodes with source references, so a reader can verify it.
- **Add time.** Timelines showing when attributes were created, shared, or changed often matter more than the static picture.
- **State limits.** Document hub exclusions, thresholds, and data gaps beside the chart. A diagram without them overstates certainty.
- **Keep charts reproducible.** Save the data, parameters, and layout seed so a second analyst can regenerate the exhibit.

---

### Legal, Privacy, and Ethical Considerations

- Linking people through addresses, phones, or relatives can expose personal data. Confirm the lawful basis, proportionality, notice, retention, and cross-border transfer rules with legal and privacy officers before collecting or combining data.
- Restrict access by role, mask raw identifiers in working views, and log queries.
- Treat connections as leads. Shared attributes frequently have innocent explanations, and decisions affecting individuals should rest on corroborated evidence and proper process.
- Avoid features or filters that act as proxies for protected characteristics, and review clusters for systematic bias in who gets flagged.
- Follow counsel's direction on privilege, evidence preservation, and any contact with the subjects.
- Auditing standards that address fraud risk and related parties, such as ISA 240, ISA 550, and PCAOB AS 2410, treat analytics as a supplement to professional judgment, so check the current text and applicability.

---

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| Giant false clusters | Hub attributes (registered agents, shared service providers, placeholders) | Degree caps, exclusion lists, inverse-frequency weighting, component size alarms |
| Fragmented real clusters | Duplicate or inconsistent entity records; thresholds too high | Entity resolution first; sensitivity analysis across thresholds |
| Treating a shared attribute as proof of a relationship | Coincidence, landlords, shared accountants | Require corroboration; weight by rarity; verify against documents |
| Misreading centrality | Data-collection bias; legitimate hubs | Report the measure; compare with expected roles; check coverage |
| Stale links | Attributes change over time | Temporal edges and period-specific graphs |
| Computational blow-up | Quadratic pairwise projection | Hub caps; graph database; limit traversal depth |
| Unstable communities | Stochastic algorithms; resolution limits | Fixed seeds; compare algorithms; confirm with domain review |
| Over-trusting link prediction | Scores reflect structure, not truth | Treat as hypotheses; prioritize for documentary checks |
| Unreadable exhibits | Too many nodes and edges | Filtering, ego networks, clear encodings |
| Confirmation bias | Looking only for expected connections | Run neutral searches; document negative results; peer review |
| Unreproducible results | Unrecorded parameters and data versions | Log extracts, hashes, seeds, thresholds, and library versions |

---

**Conclusion**

Network and link analysis converts scattered records into a connected picture of who and what is related. The essential disciplines are to model attributes explicitly, control hubs and weak links, weight evidence by how rare it is, and keep every edge traceable to source data. In the synthetic example, hub control collapsed a 40-vendor false cluster, and the surviving employee-linked cluster scored highest because it combined a strong bank-account link, an insider, and payments approved by that insider. Evidence trails, centrality, and link prediction then turned the cluster into specific, checkable questions, while fund-flow patterns (a cycle, a fan-in of near-threshold deposits, and pass-through chains) showed how directed graphs expose layering. Every result remains a lead for corroboration, and defensibility depends on documentation, legal oversight, and honest reporting of thresholds and limits.

**Related Topics**

- Employee-to-vendor matching and entity resolution
- Beneficial ownership analysis and corporate registry graphs
- Anti-money laundering typologies: structuring, layering, and round-tripping
- Graph databases and query languages (Cypher, Gremlin, SPARQL)
- Community detection algorithms (Louvain, Leiden, label propagation)
- Graph embeddings and graph neural networks for fraud detection
- Temporal and dynamic network analysis
- Related-party transaction identification and testing
- Procurement fraud analytics: bid rigging and collusion networks
- Visualization standards for forensic exhibits and expert reports