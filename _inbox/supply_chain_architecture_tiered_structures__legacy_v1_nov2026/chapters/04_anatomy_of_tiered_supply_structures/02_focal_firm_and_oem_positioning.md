## Focal Firm and OEM Positioning


### Foundations: Reference Points in a Tiered Network

A **supply network** can be modeled as a directed graph $G = (V, E)$. Each node is a firm or site, and a directed edge $(u, v)$ means that $u$ supplies $v$. A **tier** is a layer of firms that share the same supply-path distance from a reference firm. Tier-1 suppliers sell directly to that reference firm, Tier-2 suppliers sell to Tier-1, and so on upstream.

The reference firm is the **focal firm**, and its tier is Tier 0. The **tier of a node** relative to focal firm $f$ is:

$$\tau_f(v) = d(v, f)$$

where $d(v, f)$ is the number of supply edges on the shortest directed path from $v$ to $f$.

An **Original Equipment Manufacturer (OEM)** is the firm that typically occupies the focal position in industrial supply networks, such as vehicle makers, aircraft makers, and computer or appliance brands. Because the tier numbering is defined entirely by the choice of focal firm, positioning the focal firm and the OEM correctly is the first step in any tiered analysis.

**Key Points**

- Tier labels are relative. A firm is Tier-1 only with respect to a chosen focal firm, and the same firm can be Tier-0 in its own network.
- "Focal firm" is an analytical role. "OEM" is an industry role. They often coincide but are not synonyms.
- "OEM" has two common meanings that nearly contradict each other (see the terminology section), so documents should define it explicitly.
- Positioning is multidimensional: vertical integration depth, power and dependence, governance mode, product architecture, and network position all shape what the tier structure looks like.
- The focal firm's position determines which relationships it controls by contract, which it only influences, and which it cannot see.

### Focal Firm Concept

The **focal firm** is the organization from whose perspective a supply network is described and managed. It defines the origin of the tier numbering, the boundary of the **ego network** (the subgraph reachable from the focal firm within a chosen depth), and the accountability perspective for risk, compliance, and cost.

**Core properties**

| Property | Meaning |
| --- | --- |
| Perspective-relative | The label belongs to the analysis, not to the firm. Changing the focal firm re-labels every tier. |
| Product-relative | A firm can be focal for one product line and a supplier for another. |
| Boundary-defining | The focal firm anchors depth cutoffs, materiality cutoffs, and the terminal (source) tier. |
| Accountability anchor | The focal firm usually carries the brand, regulatory, and reputational exposure for its network. Legal obligations differ by jurisdiction. |
| Orchestration candidate | A focal firm often coordinates other firms, but not every focal firm has the power to do so. |

**Types of focal firms**

| Focal firm type | Typical position | Example context |
| --- | --- | --- |
| Vehicle or equipment OEM | Final design and system assembly, buys modules from Tier-1 | Automotive, agricultural and construction equipment |
| Prime contractor | Program integrator for a large system, often delegating major sections | Aerospace and defense |
| Brand owner | Owns design and brand, outsources most manufacturing | Apparel, consumer electronics, fabless semiconductor companies |
| Retailer or private-label owner | Specifies products made by others under its own label | Grocery, general merchandise |
| Contract manufacturer as focal | Manages its own supplier base for components | Electronics manufacturing services |
| Platform or ecosystem leader | Sets interface standards others build to | Hardware platforms, software-defined products |
| Public buyer | Procures complex systems under regulation | Government and health-system procurement |

[Inference] Which firm should be the focal firm for a given study depends on the purpose of the analysis. A compliance study usually centers on the brand owner or importer of record, while a manufacturing risk study may center on the final assembler.

### OEM: Definitions and Terminology

The term OEM carries two different usages that practitioners need to distinguish.

| Usage | Definition | Typical context |
| --- | --- | --- |
| Buyer-side OEM | The firm whose branded end product incorporates components made by others; the buyer of parts | Automotive, aerospace, computer and machinery industries |
| Maker-side OEM | A firm that manufactures goods to another company's design or specification, which the other company sells under its own brand | Contract manufacturing in Asian electronics and apparel supply chains |

Both usages describe a firm making something that is incorporated into or sold as another firm's product, but the firm called "OEM" sits on opposite sides of that relationship. Tier analysis that uses the buyer-side meaning places the OEM at Tier 0. The maker-side meaning places the OEM at Tier 1 or deeper from the brand owner's perspective.

**Related role vocabulary**

| Term | Definition | Tier relationship |
| --- | --- | --- |
| OEM (buyer-side) | Designs, brands, and assembles the end product | Usually Tier 0 |
| OEM (maker-side) | Builds to the customer's design | Tier 1 or deeper from the brand owner |
| ODM (Original Design Manufacturer) | Designs and manufactures a product that the customer rebrands | Tier 1 from the brand owner |
| OBM (Original Brand Manufacturer) | Manufactures and sells under its own brand | Tier 0 for its own products |
| EMS / CM (electronics manufacturing services, contract manufacturer) | Builds to the customer's design, often with component procurement | Tier 1 |
| System integrator | Combines components into a module or subsystem for the OEM | Tier 1 |
| Prime contractor | Leads an integrated program and contracts major sub-system partners | Tier 0 for the program |
| Tier-1 supplier | Supplies directly to the focal firm | Tier 1 |
| OES (original equipment supplier) | A supplier that also supplies parts through the OEM's service channel | Tier 1 for OEM parts, may be Tier 0 in the aftermarket |
| Aftermarket supplier | Supplies replacement parts outside the OEM's contracts | Often outside the OEM's tier map |

**Key Points**

- Always state whether "OEM" means the buyer of components or the manufacturer to another's design.
- Industry vocabulary differs. Automotive and aerospace use the buyer-side meaning almost exclusively, while the maker-side meaning is common in consumer electronics sourcing.
- A single company can be an OEM, an ODM, and an OBM for different products at the same time.

### Dimensions of Positioning

The focal firm's position can be described along several independent dimensions. Together they predict the shape, governance, and risk profile of the supply network.

| Dimension | Guiding question | Representative measures |
| --- | --- | --- |
| Value-chain position | What fraction of the value is created in-house? | Value-added ratio, outsourcing ratio, make share of BOM cost |
| Tier-structure position | Where does the firm sit relative to other firms in the chain? | Tier labels, nested focal perspective |
| Power and dependence | Who depends on whom, and by how much? | Revenue share, spend share, switching cost, dependence imbalance |
| Governance mode | How are suppliers coordinated? | Market, modular, relational, captive, hierarchy |
| Product architecture | How modular is the product and its interfaces? | Modularity of the bill of materials, interface standardization |
| Network position | How central or bridging is the focal firm? | Degree, betweenness, brokerage across otherwise separate suppliers |
| Competitive position | How many rivals share its suppliers? | Shared-supplier overlap with competitors |

### Nested and Multi-Focal Perspectives

Every firm in the network is itself the focal firm of its own upstream network. This produces **nested perspectives**: the OEM's Tier-1 supplier has its own Tier-1, which is the OEM's Tier-2. The same chain therefore carries different tier labels depending on which firm is chosen as Tier 0.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" font-family="sans-serif">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Same Chain, Two Focal Perspectives (svg_diagram)</text>
<text x="20" y="54" font-size="13" font-weight="bold" fill="#e08a2c">Perspective A: focal firm = OEM</text>
<text x="100" y="88" text-anchor="middle" font-size="12" fill="currentColor">Tier 3</text>
<text x="280" y="88" text-anchor="middle" font-size="12" fill="currentColor">Tier 2</text>
<text x="460" y="88" text-anchor="middle" font-size="12" fill="currentColor">Tier 1</text>
<text x="640" y="88" text-anchor="middle" font-size="12" fill="currentColor">Tier 0 (focal)</text>
<text x="820" y="88" text-anchor="middle" font-size="12" fill="currentColor">Customer Tier 1</text>
<rect x="40" y="100" width="120" height="50" rx="6" fill="#4a7fb5" />
<rect x="220" y="100" width="120" height="50" rx="6" fill="#4a7fb5" />
<rect x="400" y="100" width="120" height="50" rx="6" fill="#4a7fb5" stroke="#8e44ad" stroke-width="3" />
<rect x="580" y="100" width="120" height="50" rx="6" fill="#4a7fb5" stroke="#e08a2c" stroke-width="3" />
<rect x="760" y="100" width="120" height="50" rx="6" fill="#4a7fb5" />
<text x="100" y="130" text-anchor="middle" font-size="12" fill="#ffffff">Raw Material Co</text>
<text x="280" y="130" text-anchor="middle" font-size="12" fill="#ffffff">Component Co</text>
<text x="460" y="130" text-anchor="middle" font-size="12" fill="#ffffff">Module Co</text>
<text x="640" y="130" text-anchor="middle" font-size="12" fill="#ffffff">OEM</text>
<text x="820" y="130" text-anchor="middle" font-size="12" fill="#ffffff">Dealer</text>
<line x1="162" y1="125" x2="218" y2="125" stroke="#888" stroke-width="2" marker-end="url(#arrow)" />
<line x1="342" y1="125" x2="398" y2="125" stroke="#888" stroke-width="2" marker-end="url(#arrow)" />
<line x1="522" y1="125" x2="578" y2="125" stroke="#888" stroke-width="2" marker-end="url(#arrow)" />
<line x1="702" y1="125" x2="758" y2="125" stroke="#888" stroke-width="2" marker-end="url(#arrow)" />
<text x="100" y="176" text-anchor="middle" font-size="12" fill="currentColor">Tier 2</text>
<text x="280" y="176" text-anchor="middle" font-size="12" fill="currentColor">Tier 1</text>
<text x="460" y="176" text-anchor="middle" font-size="12" fill="currentColor">Tier 0 (focal)</text>
<text x="640" y="176" text-anchor="middle" font-size="12" fill="currentColor">Customer Tier 1</text>
<text x="820" y="176" text-anchor="middle" font-size="12" fill="currentColor">Customer Tier 2</text>
<text x="20" y="208" font-size="13" font-weight="bold" fill="#8e44ad">Perspective B: focal firm = Module Co</text>
<text x="450" y="240" text-anchor="middle" font-size="11" fill="currentColor">Orange outline = focal firm in A. Purple outline = focal firm in B. Flow runs left to right (supplier to customer).</text>
</svg>

**Tier-shift relationship.** For a firm $v$, a focal firm $f$, and an intermediate firm $g$ (for example, an OEM's Tier-1 supplier), the triangle inequality for shortest paths gives:

$$\tau_f(v) \le \tau_g(v) + \tau_f(g)$$

Equality holds when $g$ lies on a shortest supply path from $v$ to $f$. When the supplier's network is purely nested under it, the OEM's tier for a deep firm equals the Tier-1 supplier's tier for that firm plus the supplier's own tier. When $v$ reaches $f$ through a shorter path that bypasses $g$ (a skip link), the inequality is strict.

**Multi-focal implications**

- A firm that is a Tier-1 supplier to the OEM is also the focal firm of its own sourcing organization and may apply its own tier conventions, data standards, and supplier-code requirements.
- Cascading requirements (for example, a code of conduct) rely on each nested focal firm passing obligations to the tier below it.
- A firm can be Tier-1 to one OEM and Tier-2 to another through a different customer, which is common for shared component makers.

### Vertical Integration and Outsourcing Depth

**Vertical integration** is the share of value-creating activities that the focal firm performs in-house. A widely used accounting proxy is the value-added to sales ratio:

$$VI = \frac{VA}{S} = 1 - \frac{P}{S}$$

where $S$ is sales, $P$ is the cost of purchased materials and services, and $VA = S - P$ is value added. The complement is the **outsourcing ratio**:

$$OR = \frac{P}{S} = 1 - VI$$

At the product level, a **make share** weights each bill-of-materials (BOM) item by cost:

$$MS = \frac{\sum_{i \in \text{make}} c_i}{\sum_{i \in \text{all}} c_i}$$

[Inference] The value-added ratio is also affected by margins, pricing power, and product mix, so it is best compared within an industry and over time rather than across industries.

**Effects of integration depth on the supplier base**

| Position | Focal firm characteristic | Typical effect on the tier structure |
| --- | --- | --- |
| High vertical integration | Makes most components in-house | Few Tier-1 suppliers, shallow mapped depth for in-house items |
| Assembler-integrator | Designs and assembles, buys modules | Moderate Tier-1 count, concentrated module integrators |
| Asset-light brand owner | Outsources most manufacturing | Dependence on a small number of contract manufacturers, deeper reliance on their sub-tiers |
| Pure orchestrator | Outsources manufacturing, logistics, often design | Visibility depends heavily on partners |

The **tier shape** of a network is the silhouette of its width profile $N_k$, the number of firms at tier $k$, across tiers: a pyramid widens with depth, a diamond bulges at an interior tier, and an hourglass narrows at an interior waist. [Inference] Outsourcing modular sub-systems to a small group of Tier-1 integrators tends to produce diamond-like profiles, while heavy outsourcing of many discrete parts tends to produce pyramid-like profiles. The strength of these tendencies depends on product architecture and sourcing policy.

### Power and Dependence Positioning

Positioning also reflects who holds bargaining leverage. **Resource dependence theory** and **power-dependence relations** state that the power of a firm A over a firm B grows with B's dependence on A. A practical decomposition uses two directional dependence measures for each supplier $s$ and focal firm $f$:

- $D_{s \to f}$: how dependent the supplier is on the focal firm, commonly proxied by the share of the supplier's revenue that comes from $f$:

$$D_{s \to f} = \frac{\text{revenue of } s \text{ from } f}{\text{total revenue of } s}$$

- $D_{f \to s}$: how dependent the focal firm is on the supplier, commonly proxied by the spend share, the criticality of the item, or switching cost. With the spend share:

$$D_{f \to s} = \frac{\text{spend of } f \text{ with } s}{\text{total direct spend of } f}$$

**Imbalance and mutual dependence:**

$$\Delta_s = D_{s \to f} - D_{f \to s} \qquad \Sigma_s = D_{s \to f} + D_{f \to s}$$

A positive $\Delta_s$ suggests that the focal firm holds relative power over supplier $s$. A negative $\Delta_s$ suggests that the supplier holds relative power. A high $\Sigma_s$ indicates a tightly coupled relationship in which both sides have strong incentives to preserve it.

[Inference] Spend share and revenue share are crude proxies. A low-spend sole-source part can make the focal firm highly dependent, so criticality, switching cost, and qualification lead time should be added to the spend-based measure whenever data is available.

**Supplier concentration of the direct base** uses the spend shares $w_s$ of the Tier-1 suppliers:

$$HHI_1 = \sum_s w_s^2 \qquad N_1^{eff} = \frac{1}{HHI_1}$$

A direct base of many named suppliers can still have a small effective supplier count if one or two dominate spend.

### Governance Positioning

The **global value chain governance** typology classifies the coordination between a lead firm and its suppliers according to three drivers: the complexity of the information exchanged, how codifiable that information is, and the capabilities of the suppliers.

| Governance type | Characteristics | Typical OEM positioning |
| --- | --- | --- |
| Market | Arm's-length transactions, low coordination, price-driven | Catalog and commodity parts |
| Modular | Suppliers deliver complete modules to the buyer's loose specification, with standardized interfaces | Focal firm relies on capable turnkey suppliers |
| Relational | Complex, tacit exchange, mutual dependence, trust | Co-development with specialized suppliers |
| Captive | Small suppliers depend on the dominant focal firm, which controls and monitors them | Focal firm holds high power over dependent suppliers |
| Hierarchy | Vertical integration within one firm | Manufacturing done in-house |

The OEM often uses several of these modes at once, assigning each item or supplier to the mode that matches its transaction characteristics. [Inference] This pattern is typically observed in practice, but the actual distribution varies widely across industries and companies.

### Control Reach: Contractual, Physical and Directed Relationships

A focal firm's **contractual graph** and the **physical flow graph** are not identical. Three layers should be distinguished:

| Layer | What it covers |
| --- | --- |
| Contractual reach | The firms with which the focal firm holds contracts, usually Tier-1 only |
| Influence reach | Firms whose behavior the focal firm shapes through specifications, standards, audits, or cascaded requirements |
| Physical or structural reach | Every firm that actually participates in the flow of material, to the raw material source |

Some OEMs use **directed-buy** (also called nominated-supplier or buy-sell) arrangements. In these arrangements, the OEM selects or negotiates with a lower-tier supplier but the physical flow and invoicing still pass through the Tier-1 supplier. [Inference] Terminology and mechanics differ across companies and contracts.

```mermaid
flowchart BT
    T3["Tier-3 supplier"] --> T2["Tier-2 supplier (nominated)"]
    T2 --> T1["Tier-1 supplier"]
    T1 --> F["Focal firm (OEM)"]
    F -.->|"specification and price agreed directly"| T2
    F -.->|"code of conduct cascade"| T1
    T1 -.->|"cascaded requirements"| T2
```

In the diagram, solid arrows show physical supply flow and dashed arrows show contractual or influence relationships. A directed-buy relationship creates an influence edge that skips Tier-1 even though the physical flow does not.

**Mechanisms for extending control beyond Tier-1**

- Contract cascade clauses requiring Tier-1 firms to impose obligations on their own suppliers.
- Approved or nominated supplier lists for critical items.
- Direct qualification and audit of selected sub-tier firms.
- Common data standards and supplier portals that collect sub-tier disclosures.
- Joint development or tooling ownership that creates direct ties.

### Positioning Archetypes

```mermaid
flowchart TD
    A["Does the firm sell an end product under its own brand?"] -->|"yes"| B{"Does it manufacture most of the product in-house?"}
    A -->|"no"| C{"Does it build to another firm's design or specification?"}
    B -->|"yes"| D["Vertically integrated OEM or OBM"]
    B -->|"no, assembles bought-in modules"| E["Assembler-integrator OEM"]
    B -->|"no, outsources manufacturing"| F["Asset-light brand owner"]
    C -->|"yes, to a customer design"| G["Contract manufacturer (maker-side OEM, EMS)"]
    C -->|"yes, and also designs it"| H["ODM"]
    C -->|"no"| I{"Does it combine components into modules for an OEM?"}
    I -->|"yes"| J["Tier-1 system integrator"]
    I -->|"no"| K["Component, material, distribution or logistics supplier"]
```

| Archetype | Focal position | Typical tier-structure signature | Principal risk |
| --- | --- | --- | --- |
| Vertically integrated OEM | Tier 0 with deep internal capability | Narrow Tier-1, internal sites carry many functions | Capital intensity, concentration of internal sites |
| Assembler-integrator OEM | Tier 0, buys modules | Concentrated module integrators, wide specialist tier behind them | Integrator dependence, hidden shared sub-tier firms |
| Asset-light brand owner | Tier 0 with minimal manufacturing | Few contract manufacturers carry most flow | Limited visibility into sub-tiers, dependence on contract manufacturers |
| Prime contractor | Tier 0 for a program | Risk-sharing partners lead sections | Program-level concentration, technology transfer |
| Contract manufacturer | Tier 1 from the brand owner, Tier 0 for its own suppliers | Many component suppliers, often catalog parts | Customer concentration, pass-through of shortages |
| Retailer or private-label owner | Tier 0 with large customer-facing reach | Very wide Tier-1 across product categories | Many relationships, uneven control |
| Platform leader | Tier 0 for interface standards | Ecosystem of complementors and suppliers | Dependence on ecosystem adoption |

### Implications for Tier Structure

The focal firm's positioning affects the measurable features of the tier structure.

| Positioning choice | Effect on measurable structure |
| --- | --- |
| Higher outsourcing ratio | Larger $N_1$ and deeper mapped network, since more of the BOM is bought |
| Modular product architecture | Fewer direct interfaces for the OEM, more weight on Tier-1 integrators |
| Integral (tightly coupled) architecture | More co-development, more relational or hierarchical governance, closer supplier ties |
| Sole-source or single-region sourcing | Narrow waist, high dependence |
| Platform commonality across products | Higher supplier overlap across products, more shared sub-tier firms |
| Competing OEMs buying from the same suppliers | Shared Tier-2 firms across competitor networks, correlated disruption risk |

**Risk and visibility consequences**

- The focal firm usually has contractual reach to Tier-1 only, so risk in deeper tiers is observed indirectly.
- Regulatory expectations about sub-tier due diligence often attach to the brand owner or importer, but the specific obligations vary by jurisdiction and by product.
- If rival OEMs share a sub-tier supplier, a disruption there can affect all of them at the same time, which weakens competitive advantage from sourcing alone.
- A focal firm that brokers between suppliers who do not trade with each other holds a bridging (structural hole) position, which gives it information and coordination advantages but also makes it the single integrator whose failure disconnects the network.

### Worked Example

The following script builds a small network around an OEM, computes tier labels from two different focal perspectives, evaluates dependence imbalance for the direct suppliers, and identifies shared suppliers.

```python
from collections import defaultdict, deque

# (supplier, customer, annual spend)
edges = [
    ("T1a", "OEM", 100), ("T1b", "OEM", 60), ("T1c", "OEM", 40),
    ("T2a", "T1a", 50), ("T2b", "T1a", 20), ("T2b", "T1b", 30),
    ("T2c", "T1c", 15),
    ("T3a", "T2a", 20), ("T3a", "T2b", 10), ("T3b", "T2c", 5),
]
# total annual revenue of each Tier-1 supplier
revenue = {"T1a": 400, "T1b": 90, "T1c": 400}


def tiers_from(root, edges):
    """Minimum supply-path distance to the chosen focal firm."""
    suppliers_of = defaultdict(set)
    for s, c, _ in edges:
        suppliers_of[c].add(s)
    tier = {root: 0}
    q = deque([root])
    while q:
        n = q.popleft()
        for s in suppliers_of[n]:
            if s not in tier:
                tier[s] = tier[n] + 1
                q.append(s)
    return tier


# 1. Same network, two focal perspectives
oem_tiers = tiers_from("OEM", edges)
t1a_tiers = tiers_from("T1a", edges)
print("tiers rooted at OEM:", dict(sorted(oem_tiers.items())))
print("tiers rooted at T1a:", dict(sorted(t1a_tiers.items())))

# 2. Upstream flow grouped by the supplier's tier (OEM perspective)
flow_by_tier = defaultdict(int)
for s, c, w in edges:
    flow_by_tier[oem_tiers[s]] += w
print("upstream flow by supplier tier:", dict(sorted(flow_by_tier.items())))

# 3. Dependence and concentration of the direct supplier base
direct = {s: w for s, c, w in edges if c == "OEM"}
total_direct = sum(direct.values())
print("direct spend:", total_direct)
hhi = 0.0
for s in sorted(direct):
    d_f_on_s = direct[s] / total_direct     # focal dependence proxy
    d_s_on_f = direct[s] / revenue[s]       # supplier dependence
    hhi += d_f_on_s ** 2
    print(f"{s}: D_f_on_s={round(d_f_on_s, 2)} "
          f"D_s_on_f={round(d_s_on_f, 2)} "
          f"imbalance={round(d_s_on_f - d_f_on_s, 2)}")
print("HHI:", round(hhi, 2), "effective supplier count:", round(1 / hhi, 2))

# 4. Shared suppliers (more than one customer in the network)
customers_of = defaultdict(set)
for s, c, _ in edges:
    customers_of[s].add(c)
shared = {s: sorted(cs) for s, cs in customers_of.items() if len(cs) > 1}
print("shared suppliers:", dict(sorted(shared.items())))
```

**Output**

```text
tiers rooted at OEM: {'OEM': 0, 'T1a': 1, 'T1b': 1, 'T1c': 1, 'T2a': 2, 'T2b': 2, 'T2c': 2, 'T3a': 3, 'T3b': 3}
tiers rooted at T1a: {'T1a': 0, 'T2a': 1, 'T2b': 1, 'T3a': 2}
upstream flow by supplier tier: {1: 200, 2: 115, 3: 35}
direct spend: 200
T1a: D_f_on_s=0.5 D_s_on_f=0.25 imbalance=-0.25
T1b: D_f_on_s=0.3 D_s_on_f=0.67 imbalance=0.37
T1c: D_f_on_s=0.2 D_s_on_f=0.1 imbalance=-0.1
HHI: 0.38 effective supplier count: 2.63
shared suppliers: {'T2b': ['T1a', 'T1b'], 'T3a': ['T2a', 'T2b']}
```

**Interpretation**

- Rooting the same graph at `T1a` relabels `T2a` and `T2b` as Tier 1 and `T3a` as Tier 2, which demonstrates the tier-shift relationship. For `T3a`, the tier from the OEM (3) equals its tier from `T1a` (2) plus `T1a`'s tier from the OEM (1).
- `T1b` has positive imbalance: it depends heavily on the OEM (about two thirds of its revenue) while the OEM spends only 30 percent of its direct budget there, so the OEM holds relative power. `T1a` has negative imbalance, since the OEM sends half of its direct spend there while it is only 25 percent of that supplier's revenue.
- The direct base of three suppliers has an effective count of about 2.6 because spend is unevenly distributed.
- `T2b` and `T3a` serve several customers in the network. A failure at `T2b` would hit both `T1a` and `T1b`, a shared sub-tier dependency that is invisible from Tier-1 alone.
- The spend share is only a proxy for focal-firm dependence. Results depend on the data, the tier convention (minimum path here), and the completeness of the mapped network.

### Positioning Assessment Workflow

```mermaid
flowchart TD
    A["Define analysis purpose: risk, compliance, cost, design"] --> B["Select focal firm and legal entity level"]
    B --> C["Define OEM usage: buyer-side or maker-side"]
    C --> D["Scope product family and BOM"]
    D --> E["Measure vertical integration: VI, OR, make share"]
    E --> F["Map direct and indirect suppliers and tier labels"]
    F --> G["Compute dependence, imbalance, HHI, effective count"]
    G --> H["Classify governance mode per item or supplier"]
    H --> I["Identify nested focal firms and cascade mechanisms"]
    I --> J["Compare contractual, influence, and physical reach"]
    J --> K["Document position and refresh on a cycle"]
```

**Step-by-step guidance**

1. State the purpose of the analysis, since it decides which firm is the focal firm.
2. Define the entity level (group parent or individual site) to avoid mixing subsidiaries with independent firms.
3. Define which meaning of OEM applies and record it in the tier-assignment convention.
4. Scope the product at the BOM or product-family level, because positioning can differ between products.
5. Measure integration depth with $VI$, $OR$, and $MS$.
6. Build the tier map and compute spend and flow by tier.
7. Evaluate dependence imbalance and concentration for the direct suppliers, and add criticality and switching cost for critical items.
8. Classify each supplier relationship by governance mode.
9. Identify nested focal firms and the contractual cascade used to reach sub-tiers.
10. Compare contractual, influence, and physical reach to reveal the visibility gap.
11. Review on a regular cycle, since positioning changes with make-or-buy decisions, mergers, and new products.

### Common Pitfalls

- Treating "OEM" as having a single meaning and mixing buyer-side and maker-side usages in the same dataset.
- Assuming the focal firm is always the largest or most powerful firm in the network.
- Assuming the tier numbering is intrinsic to a firm instead of relative to a chosen focal firm.
- Comparing tier counts from analyses that used different focal firms or conventions.
- Equating contractual reach with the focal firm's real control or visibility.
- Using spend share alone to represent dependence and ignoring sole-source and switching-cost factors.
- Ignoring directed-buy and nominated-supplier relationships, which create contractual links that skip tiers.
- Overlooking suppliers shared with competitors, which creates correlated risk.
- Treating a single OEM position as constant across all products when different product lines have different architectures and make-or-buy decisions.
- Ignoring the value of nested focal perspectives, which are needed to design effective cascade programs.

**Conclusion**

The focal firm is the reference point from which tiers are counted, and the OEM is the industry role that most often fills it. Positioning the focal firm means specifying its perspective, its vertical integration depth, its power and dependence relationships, its governance modes, its product architecture, and its reach beyond Tier-1. Each choice shapes the tier structure, the visibility gap, and the risk profile of the network. Because every supplier is also the focal firm of its own network, effective governance relies on nested perspectives and cascading mechanisms. A rigorous analysis documents the focal-firm choice, the meaning of OEM used, the tier convention, and the product scope.

**Related Topics**

- Tier concept, numbering conventions, and multi-tier membership
- Tier shapes: pyramid, diamond, and hourglass width profiles
- Tier-1 system integrators and modular sourcing models
- Make-or-buy decisions and vertical integration economics
- Resource dependence theory and supplier power analysis
- Global value chain governance typologies
- Directed-buy and nominated-supplier arrangements
- Contract cascade clauses and sub-tier supplier codes of conduct
- Multi-tier visibility and sub-tier mapping techniques
- Shared-supplier risk across competing OEMs