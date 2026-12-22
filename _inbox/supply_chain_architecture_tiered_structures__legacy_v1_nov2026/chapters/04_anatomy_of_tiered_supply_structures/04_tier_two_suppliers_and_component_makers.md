## Tier Two Suppliers and Component Makers


### Foundations: Position and Role of Tier-2

A **supply network** can be modeled as a directed graph $G = (V, E)$, where a directed edge $(u, v)$ means that $u$ supplies $v$. A **tier** is a layer of firms that share the same supply-path distance from a reference firm, the **focal firm** (Tier 0), usually the Original Equipment Manufacturer (OEM), brand owner, or prime contractor. A **Tier-1 supplier** sells directly to the focal firm. A **system integrator** is a Tier-1 supplier that assembles components from many lower-tier firms into a module or subsystem.

A **Tier-2 supplier** sells to Tier-1 firms and has no direct supply edge to the focal firm. Under the minimum-path convention, the tier of a node $v$ is its shortest directed path length to the focal firm $f$:

$$\tau(v) = d(v, f)$$



$$T_2 = \{\, v \in V : \tau(v) = 2 \,\}$$

A **component maker** is a role, not a tier. It is a firm that manufactures discrete parts, sub-assemblies, or devices that are incorporated into a larger module or product. Component makers most often sit at Tier-2 because integrators buy their parts and assemble them into modules, but a component maker can also sit at Tier-1 (when selling parts directly to the focal firm) or at Tier-3 (when selling to another component maker or through a distributor).

**Key Points**

- "Tier-2" is a **position** (two supply steps from the focal firm). "Component maker" is a **function** (manufacturing discrete parts). The two overlap heavily but are not synonyms.
- Tier-2 firms usually have no contract with the focal firm. The focal firm sees them only through Tier-1 disclosure, specifications, approved-vendor lists, or special arrangements such as directed-buy.
- Tier-2 is typically the **widest tier** in integrator-led networks, where a few Tier-1 integrators draw on many specialist component makers.
- A Tier-2 firm can supply several Tier-1 firms, so Tier-2 is where hidden shared dependencies between apparently independent Tier-1 branches usually appear.
- Tier labels depend on the focal firm, the tier-assignment convention, the product scope, and whether intermediaries such as distributors count as tiers.

### Terminology and Role Taxonomy

| Term | Definition | Tier relationship |
| --- | --- | --- |
| Tier-2 supplier | Supplies a Tier-1 firm | Position: two steps from the focal firm |
| Component maker | Manufactures discrete parts or devices | Role: usually Tier-2, possible at any tier |
| Sub-assembly maker | Combines several parts into a unit sold to a Tier-1 firm | Usually Tier-2 |
| Materials processor | Converts raw material into industrial inputs such as metals, resins, and chemicals | Usually Tier-3 or deeper, sometimes Tier-2 |
| Contract manufacturer (at Tier-2) | Builds parts to a Tier-1 firm's design | Tier-2 from the focal firm's view |
| Specialty process supplier | Performs a single process such as plating, heat treatment, forging, or casting | Tier-2 or Tier-3 |
| Distributor | Holds and resells parts without transforming them | Counted as a tier or not, depending on convention |
| Sub-tier supplier | Collective term for Tier-2 and deeper | Common in compliance contexts |
| Sole-source supplier | The only qualified supplier for a part | Can be at any tier |

**Tier-1 versus Tier-2 at a glance**

| Dimension | Tier-1 supplier | Tier-2 supplier |
| --- | --- | --- |
| Contract with focal firm | Direct | Usually none |
| Typical offering | Modules, systems, assembled units | Components, sub-assemblies, specialized processes |
| Number of firms | Fewer | Usually more |
| Design responsibility | Often system-level | Often part-level, or build-to-print |
| Visibility to focal firm | High | Partial, often via Tier-1 disclosure |
| Customer base | Often a few focal firms | Often several Tier-1 firms and several industries |
| Firm size | Often large | Wide range, from very large to small and medium enterprises |

### Component Maker Categories

Component makers can be classified along two axes: how customized the part is, and what the part does.

**By customization**

| Category | Description | Substitution | Typical sourcing |
| --- | --- | --- | --- |
| Catalog (standard) parts | Sold from a published catalog to many customers | Easy among qualified equivalents | Market-based, often through distributors |
| Build-to-specification | Supplier designs to the buyer's functional requirements | Moderate | Relationship-based, qualification required |
| Build-to-print | Supplier manufactures to the buyer's drawing | Moderate to hard, depends on tooling | Contract-based, tooling often buyer-owned |
| Co-designed or engineered-to-order | Joint development, specialized to the product | Hard | Relational, long-term agreements |
| Sole-source proprietary | Unique technology or licensed design | Very hard | Strategic partnership or dependence |

**By function (illustrative)**

| Function | Examples |
| --- | --- |
| Electrical and electronic | Semiconductors, capacitors, resistors, connectors, sensors, printed circuit boards |
| Mechanical | Bearings, gears, fasteners, springs, seals, valves |
| Formed and shaped metal | Castings, forgings, stampings, machined parts, extrusions |
| Polymer and composite | Injection-molded parts, gaskets, composite panels |
| Electromechanical | Motors, relays, switches, actuators |
| Wiring and interconnect | Cables, wire harness components, terminals |
| Surface and process | Coating, plating, heat treatment, testing |

Typical component categories vary by industry, product architecture, and design choices.

### Position in the Network: Fan-In, Fan-Out and Width

Tier-2 is shaped by two structural quantities.

The **branching factor** $b_k$ is the mean number of distinct upstream suppliers per tier-$k$ firm. The **supplier-sharing fraction** $\sigma_k$ is the share of supply links at tier $k+1$ that land on firms already counted. The **inter-tier growth factor** is:

$$r_1 = \frac{N_2}{N_1} = b_1\,(1 - \sigma_1)$$

where $N_k = |T_k|$ is the tier width. When integrators draw on many specialists and sharing is limited, $r_1 > 1$ and Tier-2 is wider than Tier-1.

**Out-degree of a Tier-2 firm.** For Tier-2 firm $v$, the number of Tier-1 customers is:

$$k_v^{out} = |\{\, u \in T_1 : (v, u) \in E \,\}|$$

A firm with $k_v^{out} \ge 2$ is a **shared Tier-2 node** (it serves several Tier-1 firms). The **shared fraction** of Tier-2 is:

$$\phi_2 = \frac{|\{\, v \in T_2 : k_v^{out} \ge 2 \,\}|}{N_2}$$

**Vertical integration at the integrator.** If a Tier-1 integrator makes part of its content in-house, those parts do not create Tier-2 nodes. With make share $MS_u$ (the cost-weighted share of the Tier-1 firm's bill of materials made in-house), the expected Tier-2 width shrinks as $MS_u$ rises. [Inference] The size of this effect varies by company and product, so in-house share should be recorded along with Tier-2 counts.

**Distributor intermediation and tier labels.** When a distributor sits between a component maker and a Tier-1 firm, the tier label of the component maker depends on the convention.

| Convention | Distributor | Component maker |
| --- | --- | --- |
| Physical-flow path (every firm that handles goods counts) | Tier-2 | Tier-3 |
| Functional (distributors excluded as pass-through) | Not a tier | Tier-2 |
| Contractual (counts contractual hand-offs) | Tier-2 if the Tier-1 firm contracts with it | Tier-3 |

```mermaid
flowchart LR
    CM["Component maker"] --> D["Distributor"]
    D --> T1["Tier-1 firm"]
    CM -.->|"direct sale"| T1
    T1 --> F["Focal firm (Tier 0)"]
```

Solid arrows show the physical route through the distributor and the dashed arrow shows a direct sale for the same part. Because the same component maker can reach a Tier-1 firm by both routes, it can hold more than one tier label under a physical-flow convention.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" font-family="sans-serif">
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Tier-2 Fan-Out and a Shared Node (svg_diagram)</text>
<text x="90" y="62" text-anchor="middle" font-size="13" fill="currentColor">Tier 3</text>
<text x="310" y="62" text-anchor="middle" font-size="13" fill="currentColor">Tier 2</text>
<text x="530" y="62" text-anchor="middle" font-size="13" fill="currentColor">Tier 1</text>
<text x="750" y="62" text-anchor="middle" font-size="13" fill="currentColor">Tier 0</text>
<rect x="30" y="160" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="90" y="187" text-anchor="middle" font-size="13" fill="#ffffff">Material M1</text>
<rect x="250" y="80" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="310" y="107" text-anchor="middle" font-size="13" fill="#ffffff">Component C1</text>
<rect x="250" y="160" width="120" height="44" rx="6" fill="#c0392b" />
<text x="310" y="187" text-anchor="middle" font-size="13" fill="#ffffff">Component C3</text>
<rect x="250" y="240" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="310" y="267" text-anchor="middle" font-size="13" fill="#ffffff">Component C4</text>
<rect x="470" y="120" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="530" y="147" text-anchor="middle" font-size="13" fill="#ffffff">Integrator A</text>
<rect x="470" y="200" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="530" y="227" text-anchor="middle" font-size="13" fill="#ffffff">Integrator B</text>
<rect x="690" y="160" width="120" height="44" rx="6" fill="#e08a2c" />
<text x="750" y="187" text-anchor="middle" font-size="13" fill="#ffffff">OEM</text>
<line x1="152" y1="182" x2="248" y2="182" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="372" y1="102" x2="468" y2="142" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="372" y1="182" x2="468" y2="142" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="372" y1="182" x2="468" y2="222" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="372" y1="262" x2="468" y2="222" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="592" y1="142" x2="688" y2="182" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<line x1="592" y1="222" x2="688" y2="182" stroke="#888" stroke-width="2" marker-end="url(#arr)" />
<text x="450" y="314" text-anchor="middle" font-size="12" fill="currentColor">Red = shared Tier-2 node supplying both integrators. Orange = focal firm. Flow runs left to right (supplier to customer).</text>
</svg>

### Tier-2 and Tier-1 Relationship Modes

The way a Tier-2 firm is selected and governed depends on who owns the design and who controls source selection.

| Mode | Source selection | Design ownership | Focal firm involvement | Typical Tier-2 profile |
| --- | --- | --- | --- | --- |
| Catalog purchase | Tier-1 buys from a catalog | Supplier | None | Standard-part manufacturers, distributors |
| Build-to-print | Tier-1 selects | Tier-1 or focal firm | Drawing authority sometimes the focal firm's | Machining, stamping, casting shops |
| Build-to-specification | Tier-1 selects | Supplier | Approval of the specification | Engineering-capable component makers |
| Co-design | Joint | Shared | May join design reviews | Specialist or technology partners |
| Directed-buy (nominated supplier) | Focal firm selects or negotiates | Varies | Sets price, specification, or source | Strategic or sole-source components |
| Approved-vendor list | Tier-1 selects from a list set by the focal firm | Varies | Maintains the list | Qualified, audited suppliers |

**Directed-buy refresher.** In a directed-buy (also called nominated-supplier) arrangement, the focal firm selects or negotiates terms with a lower-tier supplier, while physical flow and invoicing still pass through the Tier-1 firm. This creates an influence or contractual link from the focal firm to Tier-2 that skips Tier-1, even though the physical flow stays layered. Terminology and mechanics vary by company and contract.

```mermaid
flowchart TD
    A["Part needed by Tier-1 firm"] --> B{"Standard catalog item?"}
    B -->|"yes"| C["Catalog purchase, market governance"]
    B -->|"no"| D{"Who owns the design?"}
    D -->|"Tier-1 or focal firm"| E["Build-to-print, tooling often buyer-owned"]
    D -->|"supplier"| F["Build-to-specification"]
    D -->|"shared"| G["Co-design, relational governance"]
    E --> H{"Did the focal firm nominate the supplier?"}
    F --> H
    G --> H
    H -->|"yes"| I["Directed-buy: focal firm sets terms, Tier-1 handles flow"]
    H -->|"no"| J["Tier-1 selects from approved-vendor list or open market"]
```

### Multi-Homing and Shared Tier-2 Nodes

Tier-2 firms often **multi-home**, meaning they supply several Tier-1 firms, and sometimes several focal firms in the same or different industries. Multi-homing creates scale economies for the Tier-2 firm but links otherwise independent Tier-1 branches.

**Jaccard overlap between two Tier-1 firms.** With Tier-2 supplier sets $S_a$ and $S_b$ of Tier-1 firms $a$ and $b$:

$$J(a, b) = \frac{|S_a \cap S_b|}{|S_a \cup S_b|}$$

A value near 0 indicates independent branches. A value near 1 indicates that the two Tier-1 firms depend on nearly the same Tier-2 firms.

**Exposure of a Tier-2 firm.** For Tier-2 firm $v$ with Tier-1 customers $C_v$, and with $w_{uf}$ the focal firm's annual spend with Tier-1 firm $u$:

$$E(v) = \frac{\sum_{u \in C_v} w_{uf}}{\sum_{u \in T_1} w_{uf}}$$

$E(v)$ is the share of direct Tier-1 spend that flows through Tier-1 firms drawing on $v$. It is an **upper bound on dependence**, because a Tier-1 firm may hold alternate sources for the part, and a Tier-2 firm may supply only a minor part of a Tier-1 firm's content.

**Shared across competitors.** A Tier-2 firm can also supply Tier-1 firms of competing focal firms. A disruption then hits several competitors at once, so correlated risk exists across firms as well as across branches. Visibility into this overlap usually requires external datasets.

**Redundancy view.** For a source firm $s$ and the focal firm $f$, the number of node-disjoint paths between them is $\text{Red}(s, f)$. A value of 1 means every path from $s$ to $f$ shares at least one intermediate firm, which is a single point of failure for that source. By Menger's theorem, the maximum number of node-disjoint paths equals the minimum number of nodes whose removal disconnects $s$ from $f$.

```mermaid
flowchart BT
    X["Shared Tier-2 component maker X"] --> A["Tier-1 integrator A"]
    X --> B["Tier-1 integrator B"]
    Y["Tier-2 maker Y"] --> A
    Z["Tier-2 maker Z"] --> B
    A --> F["Focal firm"]
    B --> F
```

Dual-sourcing at Tier-1 does not yield independent supply here, because the two integrators converge on X. This convergence is invisible if the mapping stops at Tier-1.

### Operating Characteristics and Economics

**Scale and capacity.** Component makers often serve many customers and rely on scale economies. Capacity is added in discrete steps, such as a new line, press, or fabrication tool, so a rapid demand increase can exceed available capacity. During shortages, suppliers may **allocate** capacity among customers, often favoring larger or strategic buyers. Practice varies by company.

**Lead time and the time-to-survive test.** For a Tier-2 part, the **time to recover** $TTR_v$ is how long it takes to restore the supply of that part after a disruption. The **time to survive** $TTS_v$ is how long the network can operate on inventory or alternate supply. A simple exposure proxy is:

$$\text{Exposure}_v \propto \max(0,\ TTR_v - TTS_v)$$

[Inference] The proportionality constant (financial impact per unit of unsupported time) must be calibrated to each firm.

**Minimum order quantities and tooling.** Tier-2 firms commonly require minimum order quantities or dedicated tooling. Tooling ownership (supplier-owned or buyer-owned) affects how easily the buyer can move production to another supplier.

**Demand amplification.** Tier-2 firms see demand after it has passed through the focal firm and Tier-1 firms, with each stage forecasting and batching. A classic stylized result for a single stage using an order-up-to policy with a moving-average forecast over $p$ periods, lead time $L$, and independent and identically distributed demand is the lower bound on the variance ratio:

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

where $q$ is the order quantity placed and $D$ is the demand observed. This is the **bullwhip effect**, the amplification of order variability moving upstream. [Inference] In multi-stage chains the amplification can compound across stages, so Tier-2 firms may face greater order variability than final demand shows. The magnitude depends on forecasting rules, information sharing, and batching, and varies by industry.

**Obsolescence and lifecycle.** Component makers can end production of parts (discontinuation or end-of-life), which forces redesign or last-time buys by the Tier-1 firm and the focal firm. Electronics and long-lifecycle programs such as aerospace and defense are especially exposed to this issue.

### Quality, Compliance and Traceability Flow-Down

Requirements originate at the focal firm and pass through Tier-1 to Tier-2 by contract. Common mechanisms include the following, noting that specific obligations vary by industry, customer, and jurisdiction.

| Area | Typical flow-down mechanism |
| --- | --- |
| Quality management | Certification to sector standards, such as IATF 16949 in automotive and AS9100 in aerospace |
| Part approval | Production part approval (PPAP) in automotive, first article inspection (such as AS9102) in aerospace |
| Change control | Notification and approval of process, material, site, or sub-tier changes |
| Traceability | Lot, batch, or serial linkage between components and finished modules |
| Counterfeit and authenticity control | Buying from authorized sources, incoming inspection, documented provenance |
| Mineral and materials due diligence | Disclosure of smelter or refiner sources, for example via the Conflict Minerals Reporting Template (CMRT) used under responsible-minerals programs |
| Environmental and chemical compliance | Declarations of regulated substances in parts and materials |
| Labor and ethics | Supplier code of conduct cascaded by contract clauses |

**Cascade versus verification.** A contract clause that requires Tier-1 firms to impose obligations on Tier-2 firms does not by itself confirm compliance. Verification requires sampling audits, document checks, or third-party data. [Inference] Weak verification at Tier-2 is a common reason why deep-tier compliance failures are discovered late.

### Visibility and Mapping of Tier-2

The **visibility ratio** for tier $k$ is:

$$V_k = \frac{N_k^{mapped}}{N_k^{true}}$$

Because $N_k^{true}$ is unknown, $V_k$ is estimated by sampling, audit, or comparison with independent datasets. Tier-2 visibility depends mostly on Tier-1 disclosure.

| Data source | What it provides | Limitations |
| --- | --- | --- |
| Bill of materials and approved-vendor lists | Parts and nominated suppliers | Often stops at part or Tier-1 level |
| Tier-1 declarations and portals | Self-reported Tier-2 identities and sites | Incomplete, inconsistent, and unverified |
| Purchase records of Tier-1 (shared by agreement) | Spend and part flows | Needs agreement and data standards |
| Trade and customs data | Shipments between firms and countries | Coverage and detail vary by country |
| Commercial multi-tier datasets | Modeled or reported supplier links | Coverage and accuracy vary |
| Site audits | Verified facts for chosen suppliers | Costly, limited sample |
| Certification and registry databases | Site and standard certifications | Do not show customer relationships |

[Inference] Mapping coverage tends to fall sharply from Tier-1 to Tier-2 and further at Tier-3, because the focal firm lacks direct contracts below Tier-1, though the rate differs by industry and maturity of mapping programs.

**Entity resolution.** Tier-2 data often contains name variants, parent and subsidiary overlaps, and site-level duplicates. Duplicate legal entities inflate node counts and distort sharing, concentration, and redundancy estimates, so entity resolution precedes tier analysis.

### Risk Profile of Tier-2

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Hidden shared node | Several Tier-1 firms rely on the same Tier-2 firm | Map to Tier-2, compute shared fraction and exposure, dual-source below the shared node |
| Single-source component | One qualified supplier of a critical part | Second-source qualification, last-time buys, design for substitution |
| Category concentration | Few makers dominate a component category | Track category-level effective supplier count, develop alternates |
| Capacity shortage and allocation | Demand exceeds capacity, priority goes to others | Long-term agreements, capacity reservation, buffer stock |
| Financial fragility | Small or captive Tier-2 firms depend on few customers | Financial monitoring, supply-chain finance programs |
| Quality escape | Defective or counterfeit parts enter the module | Incoming inspection, authorized-source buying, traceability |
| Geographic concentration | Many makers located in one region or cluster | Regional diversification, geographic mapping |
| Compliance exposure | Sub-tier labor, environmental, or sanctions issues | Cascade clauses, audits, disclosure requirements |
| Obsolescence | Component end-of-life | Lifecycle monitoring, last-time buy, redesign planning |
| Weak visibility | Tier-1 cannot or will not disclose | Contractual disclosure duty, third-party data |

### Segmentation and Metrics for Tier-2

**Effective supplier count by category.** Mixing non-substitutable components into one concentration figure hides concentration. For component category $g$ with Tier-2 spend shares $s_{i,g}$ among suppliers $i$ in that category:

$$HHI_g = \sum_{i \in g} s_{i,g}^2 \qquad N_g^{eff} = \frac{1}{HHI_g}$$

**Captive-like indicator.** A Tier-2 firm's dependence on the mapped network is the share of its revenue coming from it:

$$D_{v \to net} = \frac{\text{revenue of } v \text{ from mapped Tier-1 customers}}{\text{total revenue of } v}$$

A high value suggests a small firm whose survival depends on a few buyers. [Inference] A cut-off such as 0.5 for "captive-like" is a heuristic, not a standard.

**Spend and risk segmentation.** The Kraljic-style spend-versus-risk matrix is applied to Tier-2 components.

| Segment | Profile | Approach |
| --- | --- | --- |
| Strategic | High spend, high risk | Co-development, direct relationship, directed-buy if justified |
| Leverage | High spend, low risk | Competitive sourcing, volume negotiation |
| Bottleneck | Low spend, high risk | Second sourcing, buffers, long-term agreements |
| Routine | Low spend, low risk | Catalog buying, standardization |

**Composite Tier-2 criticality score.** One practical form combines normalized indicators scaled to $[0,1]$:

$$R_v = \alpha\,\tilde{E}(v) + \beta\,\big(1 - \tilde{N}^{eff}_{g(v)}\big) + \delta\,\tilde{L}_v + \eta\,\tilde{F}_v$$

where $\tilde{E}(v)$ is exposure, $\tilde{N}^{eff}_{g(v)}$ is the normalized effective supplier count of $v$'s category, $\tilde{L}_v$ is normalized recovery or lead time, and $\tilde{F}_v$ is a financial-fragility score. [Inference] The weights $\alpha, \beta, \delta, \eta$ are management judgments and should be tested against historical disruptions.

### Worked Example

The script builds a small network with three Tier-1 firms and six Tier-2 component makers, finds the Tier-2 set, shared nodes, Jaccard overlap, concentration (overall and by category), exposure, and captive-like firms.

```python
from collections import defaultdict, deque

# (supplier, customer, annual spend)
edges = [
    ("IntA", "OEM", 100), ("IntB", "OEM", 60), ("PartCo", "OEM", 40),
    ("C1", "IntA", 30), ("C2", "IntA", 25), ("C3", "IntA", 20),
    ("C3", "IntB", 15), ("C4", "IntB", 25), ("C5", "IntB", 10),
    ("C6", "PartCo", 12),
    ("M1", "C3", 8), ("M2", "C4", 10),
]
category = {"C1": "ic", "C2": "connector", "C3": "housing",
            "C4": "ic", "C5": "connector", "C6": "housing"}
revenue = {"C1": 300, "C2": 250, "C3": 175, "C4": 50, "C5": 100, "C6": 24}
focal = "OEM"

suppliers_of = defaultdict(set)
customers_of = defaultdict(set)
spend = {}
for s, c, w in edges:
    suppliers_of[c].add(s)
    customers_of[s].add(c)
    spend[(s, c)] = w


def tiers_from(root):
    """Minimum supply-path distance to the focal firm (reverse BFS)."""
    t = {root: 0}
    q = deque([root])
    while q:
        n = q.popleft()
        for s in suppliers_of[n]:
            if s not in t:
                t[s] = t[n] + 1
                q.append(s)
    return t


def hhi(values):
    values = list(values)
    tot = sum(values)
    return sum((v / tot) ** 2 for v in values)


tier = tiers_from(focal)
t1 = sorted(v for v, d in tier.items() if d == 1)
t2 = sorted(v for v, d in tier.items() if d == 2)
widths = [sum(1 for d in tier.values() if d == k)
          for k in range(1, max(tier.values()) + 1)]
print("Tier-1:", t1)
print("Tier-2:", t2)
print("width profile:", widths)

# 1. Shared Tier-2 nodes and overlap between the integrators
shared = {s: sorted(customers_of[s]) for s in t2 if len(customers_of[s]) > 1}
print("shared Tier-2:", shared)
a, b = suppliers_of["IntA"], suppliers_of["IntB"]
print("Jaccard(IntA, IntB):", round(len(a & b) / len(a | b), 2))

# 2. Tier-2 spend concentration, overall and per component category
t2_spend = {s: sum(spend[(s, c)] for c in customers_of[s]) for s in t2}
h = hhi(t2_spend.values())
print("Tier-2 spend:", t2_spend)
print("Tier-2 HHI:", round(h, 3), "effective count:", round(1 / h, 2))

by_cat = defaultdict(dict)
for s, w in t2_spend.items():
    by_cat[category[s]][s] = w
for cat in sorted(by_cat):
    hc = hhi(by_cat[cat].values())
    print(f"{cat}: HHI={round(hc, 3)} effective suppliers={round(1 / hc, 2)}")

# 3. Exposure: share of direct spend flowing through Tier-1 customers of each Tier-2 firm
direct = {s: spend[(s, focal)] for s in t1}
total_direct = sum(direct.values())
for s in t2:
    exposed = sum(direct[c] for c in customers_of[s] if c in direct)
    print(f"{s}: exposure={round(exposed / total_direct, 2)}")

# 4. Captive-like Tier-2 firms (network spend as share of own revenue)
for s in t2:
    d = t2_spend[s] / revenue[s]
    flag = "  captive-like" if d >= 0.5 else ""
    print(f"{s}: network share of revenue={round(d, 2)}{flag}")
```

**Output**

```text
Tier-1: ['IntA', 'IntB', 'PartCo']
Tier-2: ['C1', 'C2', 'C3', 'C4', 'C5', 'C6']
width profile: [3, 6, 2]
shared Tier-2: {'C3': ['IntA', 'IntB']}
Jaccard(IntA, IntB): 0.2
Tier-2 spend: {'C1': 30, 'C2': 25, 'C3': 35, 'C4': 25, 'C5': 10, 'C6': 12}
Tier-2 HHI: 0.193 effective count: 5.19
connector: HHI=0.592 effective suppliers=1.69
housing: HHI=0.62 effective suppliers=1.61
ic: HHI=0.504 effective suppliers=1.98
C1: exposure=0.5
C2: exposure=0.5
C3: exposure=0.8
C4: exposure=0.3
C5: exposure=0.3
C6: exposure=0.2
C1: network share of revenue=0.1
C2: network share of revenue=0.1
C3: network share of revenue=0.2
C4: network share of revenue=0.5  captive-like
C5: network share of revenue=0.1
C6: network share of revenue=0.5  captive-like
```

**Interpretation**

- The width profile $(3, 6, 2)$ shows Tier-2 as the widest tier, a diamond-like shape typical of integrator-led networks.
- `C3` serves both `IntA` and `IntB`, so the shared fraction is $\phi_2 = 1/6 \approx 0.17$. The Jaccard overlap of the two integrators is 0.2, which looks low, yet the single shared node carries an exposure of 0.8 because both integrators together account for 80 percent of direct spend.
- The overall Tier-2 effective count of 5.19 suggests healthy diversity, but the per-category effective counts of about 1.6 to 2.0 show that each component category is served by only one or two effective suppliers. Categories such as integrated circuits, connectors, and housings are not substitutes for each other, so category-level concentration is the relevant measure.
- `C4` and `C6` depend on the mapped network for half of their revenue, which flags possible financial fragility and bargaining weakness.
- Exposure measures spend flowing through affected Tier-1 firms and is an upper bound on dependence, because alternates may exist. Results depend on the tier convention (minimum path here), data completeness, and entity resolution.

### Practical Workflow for Managing Tier-2

```mermaid
flowchart TD
    A["Define focal firm, product scope, and tier convention"] --> B["Collect Tier-1 bills of materials and sub-tier disclosures"]
    B --> C["Resolve entities and deduplicate sites and subsidiaries"]
    C --> D["Assign tiers and list Tier-2 firms by component category"]
    D --> E["Compute shared fraction, overlap, exposure, category effective count"]
    E --> F["Segment by spend and risk, flag captive-like and sole-source firms"]
    F --> G["Set flow-down: quality, compliance, traceability, change control"]
    G --> H["Verify through audits, sampling, and independent data"]
    H --> I["Mitigate: second sources, buffers, directed-buy, financial support"]
    I --> J["Refresh on a scheduled cycle"]
    J --> D
```

**Step-by-step guidance**

1. Fix the focal firm, product scope, and tier-assignment convention, and state how distributors are treated.
2. Obtain bills of materials and Tier-1 declarations, and request Tier-2 identities and sites for critical modules first.
3. Resolve entities before computing any counts or overlaps.
4. List Tier-2 firms by component category and record the Tier-1 customers of each.
5. Compute the shared fraction $\phi_2$, Jaccard overlap, exposure $E(v)$, and category-level effective supplier counts.
6. Segment components using the spend-and-risk matrix and flag sole-source, shared, and captive-like firms.
7. Define flow-down obligations and the evidence required (certifications, traceability, disclosures).
8. Verify selected Tier-2 firms through audits and independent data, prioritizing by risk rather than by completeness.
9. Apply mitigations and re-measure on a regular cycle, since supplier relationships, mergers, and designs change.

### Common Pitfalls

- Treating the Tier-1 list as the whole supply base and assuming Tier-2 risk is managed by Tier-1.
- Assuming that dual-sourcing at Tier-1 yields independent supply while a shared Tier-2 firm sits beneath both branches.
- Reporting one overall Tier-2 concentration figure and ignoring category-level concentration.
- Equating Tier-2 position with low importance, since a low-spend Tier-2 part can stop the whole module.
- Mixing tier conventions, especially the treatment of distributors, across product lines.
- Using exposure as if it were certain dependency without checking for alternate sources.
- Assuming cascaded contract clauses guarantee compliance without verification.
- Counting subsidiaries or sites of the same parent as independent suppliers, which overstates redundancy.
- Ignoring Tier-2 firms that also serve competing focal firms, which creates correlated disruption risk.
- Overlooking financial fragility and customer concentration at small Tier-2 firms.

**Conclusion**

Tier-2 suppliers sell to Tier-1 firms and form the widest and least visible layer in integrator-led networks, and component makers are the firms that most often occupy it. Their structural importance comes from fan-out (many specialists per integrator) and multi-homing (the same specialist serving several integrators), which together create hidden shared dependencies invisible from Tier-1. Sound management pairs category-level concentration and exposure analysis with explicit flow-down requirements, verification beyond contract clauses, directed-buy or second-sourcing where criticality justifies it, and regular remapping.

**Related Topics**

- Tier-1 suppliers and system integrators
- Tier-3 and raw material suppliers
- Tier shapes: pyramid, diamond, and hourglass width profiles
- Hubs, bottlenecks, and scale-free properties
- Directed-buy and nominated-supplier arrangements
- Kraljic portfolio matrix and supplier segmentation
- Distributors, brokers, and intermediaries in tier structures
- Multi-tier visibility and sub-tier mapping techniques
- Bullwhip effect and demand amplification across tiers
- Component obsolescence and lifecycle management