## Tier Concept and Definitions


### Foundations: What a Tier Is

A **tier** is a layer of firms (or sites) in a supply network that share the same **supply-path distance** from a reference firm. The reference firm is the **focal firm**, usually the brand owner, original equipment manufacturer (OEM), or the organization whose perspective defines the analysis.

A supply network is modeled as a directed graph $G = (V, E)$. Each node $v \in V$ is a firm, facility, or site. A directed edge $(u, v) \in E$ means that $u$ supplies $v$ with material, components, or services.

The **tier of a node** relative to focal firm $f$ is a function of path distance:

$$\tau(v) = d(v, f)$$

where $d(v, f)$ is the number of supply edges on the shortest directed path from $v$ to $f$, with $\tau(f) = 0$.

The set of firms at tier $k$ is:

$$T_k = \{\, v \in V : \tau(v) = k \,\}$$

The **tier width** is $N_k = |T_k|$, and the sequence $(N_1, N_2, \dots, N_K)$ is the **width profile**, where $K$ is the deepest mapped tier.

**Key Points**

- A tier is a relative concept. It exists only with respect to a chosen focal firm, and the same firm can be Tier-1 for one customer and Tier-3 for another.
- Tier numbering counts upstream from the focal firm. Tier-1 is the closest to the focal firm and higher numbers move toward raw materials.
- The tier label depends on the assignment convention (see the convention section), the boundary of the analysis, and the product scope.
- A tier describes position in the network, not size, importance, or spend. A small Tier-3 firm can be more critical than a large Tier-1 firm.

### Tier Terminology

| Term | Definition | Typical example |
| --- | --- | --- |
| Focal firm (Tier 0) | The reference organization from whose perspective tiers are numbered | OEM, brand owner, retailer |
| Tier-1 supplier | Supplies directly to the focal firm | Module or system maker, contract manufacturer |
| Tier-2 supplier | Supplies to Tier-1 suppliers | Component or sub-assembly maker |
| Tier-3 supplier | Supplies to Tier-2 suppliers | Part, material processor |
| Tier-$n$ supplier | Supplies to Tier-$(n-1)$ suppliers | Deeper material and extraction firms |
| Sub-tier supplier | Any supplier at Tier-2 or deeper; sometimes any supplier not directly contracted by the focal firm | Collective term in compliance contexts |
| Lower tier / upper tier | Lower tier = deeper (farther from the focal firm); upper tier = closer to the focal firm | Usage varies between organizations |
| Direct supplier | Supplier with a contractual relationship with the focal firm | Tier-1 |
| Indirect supplier | Supplier with no direct contract with the focal firm | Tier-2 and deeper |
| Raw material (source) tier | The terminal upstream tier, where materials are extracted or produced from primary resources | Mines, farms, refineries |
| Terminal node | A node beyond which the analysis does not expand | Raw material producer or boundary cutoff |

**Usage caution.** The phrases "upper tier" and "lower tier" are used inconsistently across organizations. Some practitioners call Tier-1 the "top" tier, others the "first" or "lowest-numbered" tier. Documents should state the convention explicitly.

### Upstream and Downstream Tiers

Tiers extend in both directions from the focal firm.

| Direction | Positions | Naming |
| --- | --- | --- |
| Upstream | Suppliers, suppliers' suppliers, and so on | Supplier tiers: Tier-1, Tier-2, ... |
| Downstream | Distributors, retailers, end customers | Customer tiers: Customer Tier-1, Tier-2, ... |

Downstream tiers are often labeled with a distinct scheme (for example, "Customer Tier-1" for direct customers) or with negative indices ($-1, -2, \dots$) in formal models. [Inference] There is no universal standard for downstream notation, so analyses should declare the scheme they use.

A complete, end-to-end view places the focal firm at the center with supplier tiers on one side and customer tiers on the other. This note concentrates on upstream supplier tiers, which is the common usage of the term.

```mermaid
flowchart LR
    S3["Tier-3 suppliers"] --> S2["Tier-2 suppliers"]
    S2 --> S1["Tier-1 suppliers"]
    S1 --> F["Focal firm (Tier 0)"]
    F --> C1["Customer Tier-1: distributors, retailers"]
    C1 --> C2["Customer Tier-2: end customers"]
```

### Tier Assignment Conventions

Because a firm can be reached by several supply paths of different lengths, the tier label requires a convention. The main options are:

| Convention | Rule | Strength | Weakness |
| --- | --- | --- | --- |
| Minimum path (shortest path) | $\tau(v) = \min$ path length to $f$ | Simple, unique, computable by breadth-first search | Hides longer paths through the same firm |
| Maximum path (longest path) | $\tau(v) = \max$ path length to $f$ | Reflects the deepest dependency; defined for acyclic graphs | Undefined or unbounded in graphs with cycles |
| Product-specific tier | Tier computed on the bill of materials (BOM) of one product | Matches real flows; a firm may hold different tiers for different products | Many labels per firm |
| Contractual tier | Tier = number of contractual hand-offs from the focal firm | Matches compliance and liability chains | Ignores physical routing and intermediaries such as distributors |
| Value-added tier | Tier by transformation stage (extraction, processing, fabrication, assembly) | Aligns with industry functional roles | Subjective stage boundaries |
| Multi-tier set | Keep the full set of tier labels per firm | Lossless | More complex to report and aggregate |

For minimum-path assignment, the tier can be computed by reverse breadth-first search from the focal firm:

$$\tau(v) = \min_{p \in P(v \to f)} |p|$$

where $P(v \to f)$ is the set of directed paths from $v$ to $f$.

**Multi-tier membership.** A firm $v$ that appears at several depths has a label set:

$$\mathcal{T}(v) = \{\, |p| : p \in P(v \to f) \,\}$$

Multi-tier membership is common. For example, a chemical producer can supply a Tier-1 coating firm and a Tier-3 materials firm for the same final product, so it appears at both depths.

**Example**

Reverse breadth-first search that assigns minimum-path tiers and reports multi-tier membership via full path enumeration:

```python
from collections import defaultdict, deque


def min_tiers(edges, focal):
    """edges: iterable of (supplier, customer). Returns {node: min tier}."""
    suppliers_of = defaultdict(set)
    for s, c in edges:
        suppliers_of[c].add(s)
    tier = {focal: 0}
    q = deque([focal])
    while q:
        n = q.popleft()
        for s in suppliers_of[n]:
            if s not in tier:
                tier[s] = tier[n] + 1
                q.append(s)
    return tier


def all_tier_labels(edges, focal, max_depth=6):
    """Enumerate path lengths from every node to the focal firm (DAG assumed)."""
    suppliers_of = defaultdict(set)
    for s, c in edges:
        suppliers_of[c].add(s)
    labels = defaultdict(set)

    def walk(node, depth):
        if depth >= max_depth:
            return
        for s in suppliers_of[node]:
            labels[s].add(depth + 1)
            walk(s, depth + 1)

    walk(focal, 0)
    return labels


edges = [
    ("A1", "OEM"), ("A2", "OEM"),
    ("B1", "A1"), ("B2", "A2"),
    ("C1", "B1"), ("C1", "B2"),
    ("C1", "A2"),           # C1 also supplies A2 directly -> multiple depths
    ("D1", "C1"),
]

print("min tiers  :", dict(sorted(min_tiers(edges, "OEM").items())))
print("all labels :", {k: sorted(v) for k, v in sorted(all_tier_labels(edges, "OEM").items())})
```

**Output**

```text
min tiers  : {'A1': 1, 'A2': 1, 'B1': 2, 'B2': 2, 'C1': 2, 'D1': 3, 'OEM': 0}
all labels : {'A1': [1], 'A2': [1], 'B1': [2], 'B2': [2], 'C1': [2, 3], 'D1': [3, 4]}
```

Here `C1` has minimum tier 2 (through its direct link to `A2`) and also tier 3 (through `B1` and `B2`). Results depend on the convention and on the completeness of the input data.

### Types of Tier Relationships

Given tier labels, each supply link can be classified by how it crosses tiers.

| Link type | Condition for edge $u \to v$ | Meaning |
| --- | --- | --- |
| Adjacent link | $\tau(u) = \tau(v) + 1$ | Standard tier-to-tier supply |
| Skip link | $\tau(u) \ge \tau(v) + 2$ | A deeper-tier firm supplies a shallower tier directly, bypassing intermediate tiers |
| Lateral link | $\tau(u) = \tau(v)$ | Same-tier exchange (for example, one Tier-2 firm supplying another) |
| Back link | $\tau(u) < \tau(v)$ | Flow against the nominal direction (returns, rework, recycling, co-development) |

The share of adjacent links indicates how closely a network follows a clean layered hierarchy:

$$H_c = \frac{M_{adj}}{M}$$

where $M_{adj}$ is the number of adjacent links and $M$ the total number of links.

### Types of Supplier Roles Within a Tier

A tier label says where a firm sits. Role labels say what it does. Roles are independent of tier number.

| Role | Description |
| --- | --- |
| System integrator | Combines many components into a complete module or subsystem, usually Tier-1 |
| Component or part manufacturer | Produces discrete parts to specification |
| Materials processor | Converts raw material into industrial inputs (metals, resins, chemicals) |
| Raw material producer | Extracts or grows primary resources |
| Contract manufacturer | Builds to the buyer's design and specification |
| Distributor | Holds and resells inventory without transformation |
| Logistics service provider | Moves and stores goods without owning them |
| Service supplier | Provides non-material inputs such as engineering, testing, or software |
| Sole-source supplier | Only qualified supplier for a part or material |
| Strategic or key supplier | Supplier designated as critical by spend, capability, or risk |

[Inference] Practices differ on whether distributors and logistics providers are counted as tiers. Some analyses count them as nodes in the tier structure, while others treat them as edges or as part of the relationship, so the convention should be stated.

### Tier Boundaries and Scope

Tier structure depends on how the analysis is scoped.

| Scope dimension | Effect on tier assignment |
| --- | --- |
| Product scope | A firm's tier differs between products; tiers are best defined per BOM |
| Depth cutoff | The analysis stops at tier $K$, so deeper firms are not labeled |
| Materiality cutoff | Low-spend relationships may be excluded, which can change minimum paths |
| Time window | Supplier relationships change, so tier labels are snapshots |
| Legal-entity level | Subsidiaries of one parent may appear as separate nodes unless entities are resolved |

**Terminal tier.** A typical stopping rule is the **raw-material or source tier**, where the network reaches primary producers. Some contexts define the terminal tier by regulation, for example upstream smelters or refiners in minerals due-diligence programs. Practical visibility often ends well before the true source.

### Tier Width, Visibility and Contract Reach

Three notions are often confused and should be separated:

| Concept | Definition | Typical pattern |
| --- | --- | --- |
| Structural reach | Tiers that exist in the real network | Extends to raw materials |
| Contractual reach | Tiers with which the focal firm holds contracts | Usually Tier-1 only |
| Visibility (observed reach) | Tiers the focal firm has actually mapped | Often Tier-1, partially Tier-2, sparse beyond |

The **visibility ratio** for a tier can be defined as:

$$V_k = \frac{N_k^{mapped}}{N_k^{true}}$$

Since $N_k^{true}$ is unknown, $V_k$ is typically estimated through sampling, audits, or comparison with independent datasets. [Inference] Visibility generally declines with depth because the focal firm lacks contracts with lower-tier firms, though the rate of decline varies by industry and by the maturity of mapping programs.

### Tier Growth Factor

The **inter-tier growth factor** relates consecutive tier widths:

$$r_k = \frac{N_{k+1}}{N_k}$$

It decomposes into the mean suppliers per firm and the overlap among them:

$$r_k = b_k\,(1 - \sigma_k)$$

- $b_k$ is the mean number of distinct upstream suppliers per tier-$k$ firm (branching factor).
- $\sigma_k$ is the fraction of those links that point to firms already counted at that tier (supplier sharing).

When $r_k > 1$ the structure widens with depth; when $r_k < 1$ it narrows. The sign pattern of $r_k$ across tiers gives the overall tier shape (pyramid, diamond, hourglass, and so on).

### Tier Definitions Across Industries

Tier vocabulary is borrowed across industries, but meanings are domain-specific.

| Industry | Typical tier meaning |
| --- | --- |
| Automotive | Tier-1 supplies systems or modules directly to the vehicle maker; Tier-2 supplies components to Tier-1; Tier-3 supplies materials or basic parts |
| Aerospace | Tier-1 are major risk-sharing structure and systems partners; lower tiers are machined parts, castings, and materials |
| Electronics | Tier-1 includes contract manufacturers and module makers; deeper tiers include component makers, fabrication, and materials |
| Apparel and textiles | Tier-1 cut-and-sew factories; Tier-2 fabric mills; Tier-3 yarn spinners; Tier-4 fiber and raw material producers |
| Food and agriculture | Tier-1 processors or packers; deeper tiers include ingredient suppliers, farms, and input providers |
| Pharmaceuticals | Finished-dose manufacturers, active ingredient manufacturers, and starting-material or intermediate suppliers |

The numbering logic (distance from the focal firm) is stable, while the functional content of each tier varies. For example, the apparel Tier-1 (assembly) and the automotive Tier-1 (system integration) play different functional roles.

### Related Terms Often Confused With Tier

| Term | Distinction from tier |
| --- | --- |
| Echelon | Operations-research term for a stage in a multi-stage inventory system; often counted from the customer, not the focal firm's supplier base |
| Stage | A step in the transformation process (for example, fabrication, assembly), not a supply-distance layer |
| Level (BOM level) | Depth of a part in the bill of materials, which is a product-structure measure, not a firm-to-firm distance |
| Layer | General synonym; sometimes used for tier in network visualization |
| Rank | Ordering by importance or spend, not by position |
| Segment | Grouping by category, not by distance |

**BOM level vs. tier.** BOM level $\ell$ describes where a part sits in the product structure. Tier describes where the supplying firm sits in the supply path. The two often correlate but are not equal, because one firm may supply parts at several BOM levels, and one BOM level may be supplied by several tiers.

### Why Tier Definitions Matter

- **Risk management:** disruptions, financial distress, and geopolitical exposure often originate in deeper tiers.
- **Compliance and due diligence:** regulations on forced labor, conflict minerals, deforestation, and emissions often require awareness beyond direct suppliers. Requirements vary by jurisdiction.
- **Cost and sourcing:** price drivers can sit in raw-material tiers.
- **Governance:** the tier determines whether control is direct (contract) or indirect (cascade through Tier-1).
- **Mapping effort:** the width profile determines the cost of visibility programs.
- **Emissions accounting:** the Scope 3 upstream category relies on supply-chain structure, and tier depth influences data availability. [Inference] The proportion of emissions in deeper tiers varies widely by sector.

### Worked Example: Defining Tiers for a Product

Consider a consumer electronics device assembled by the focal firm.

| Tier | Firm type | Example role |
| --- | --- | --- |
| 0 | Focal firm | Final design, brand, system assembly |
| 1 | Display module maker, battery pack maker, contract assembler | Modules delivered directly |
| 2 | Cell manufacturer, display panel maker, PCB fabricator | Components for the modules |
| 3 | Cathode and anode material producers, glass maker, copper foil rolling | Processed materials |
| 4 | Mining and refining firms | Lithium, cobalt, nickel, rare-earth and metal extraction |

```mermaid
flowchart BT
    M1["Tier-4: Mining and refining"] --> P1["Tier-3: Cathode and anode materials"]
    M1 --> P2["Tier-3: Glass and foil producers"]
    P1 --> C1["Tier-2: Battery cell manufacturer"]
    P2 --> C2["Tier-2: Display panel maker"]
    C1 --> B1["Tier-1: Battery pack maker"]
    C2 --> B2["Tier-1: Display module maker"]
    B1 --> F["Focal firm (Tier 0)"]
    B2 --> F
```

This is an illustrative structure. Actual tier assignments vary by product design, supplier base, and mapping convention.

### Practical Workflow for Defining and Documenting Tiers

1. Define the focal firm and the purpose of the analysis (risk, compliance, cost, design).
2. Fix the product scope, at the BOM or product-family level.
3. Select and document the tier-assignment convention (minimum path, maximum path, contractual, or multi-label).
4. Set boundary rules: depth cutoff, materiality threshold, and terminal tier definition.
5. Gather data from ERP and procurement records, supplier declarations, customs and trade data, and commercial multi-tier datasets.
6. Resolve entities (parent-subsidiary relationships, name variants) before assigning tiers.
7. Assign tiers, record multi-tier memberships, and classify links as adjacent, skip, lateral, or back.
8. Compute width profile, growth factors, and visibility ratio.
9. Review exceptions and re-run on a regular cycle, because supply relationships change.

```mermaid
flowchart TD
    A["Define focal firm and purpose"] --> B["Set product scope and BOM"]
    B --> C["Choose tier convention and boundary rules"]
    C --> D["Collect and reconcile supplier data"]
    D --> E["Resolve entities"]
    E --> F["Assign tiers and classify links"]
    F --> G["Compute width profile and visibility ratio"]
    G --> H["Review exceptions and publish tier map"]
    H --> I["Refresh on a scheduled cycle"]
    I --> D
```

### Common Pitfalls

- Treating the tier number as a proxy for spend, importance, or risk.
- Mixing tier conventions across product lines or business units.
- Using the same firm name without entity resolution, which splits or merges nodes incorrectly.
- Assuming tiers form a clean hierarchy when skip links, lateral links, and back links are present.
- Assuming only one tier label per firm and ignoring multi-tier membership.
- Equating contractual reach with structural reach, which overstates control and visibility.
- Stopping the mapping too shallow and mistaking truncation for the true extent of the network.
- Ignoring distributors and logistics providers without declaring that they were excluded.
- Using undirected graphs, which erases the supply direction that defines tiers.
- Treating tier maps as static, although relationships change over time.

**Conclusion**

A tier is a relative position in a supply network defined by supply-path distance from a focal firm. The concept supports a shared vocabulary (Tier-1, Tier-2, sub-tier, upstream, downstream) and a measurable structure (tier width, growth factor, link types). Reliable use requires an explicit convention for assigning tiers, a documented boundary, and recognition that real networks include multi-tier membership, skip and lateral links, and incomplete visibility. Clear definitions are the base on which tier shapes, risk analysis, and governance practices are built.

**Related Topics**

- Tier shapes: pyramid, diamond, and hourglass width profiles
- Tier-1 system integrators and modular sourcing models
- Multi-tier visibility and sub-tier mapping techniques
- Bill of materials structure and product-specific supply networks
- Upstream and downstream supply chain directionality
- Direct versus indirect supplier governance and cascade contracts
- Network boundaries and structural complexity metrics
- Entity resolution and supplier master data quality
- Sub-tier compliance and due diligence regimes
- Supplier roles and relationship types across industries