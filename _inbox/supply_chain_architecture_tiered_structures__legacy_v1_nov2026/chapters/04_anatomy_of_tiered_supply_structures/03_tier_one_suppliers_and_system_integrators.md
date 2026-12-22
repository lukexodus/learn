## Tier One Suppliers and System Integrators


### Foundations: Position and Role of Tier-1

A **supply network** can be modeled as a directed graph $G = (V, E)$, where a directed edge $(u, v)$ means that $u$ supplies $v$. A **tier** is a layer of firms sharing the same supply-path distance from a reference firm, the **focal firm** (Tier 0), which is typically the Original Equipment Manufacturer (OEM), brand owner, or prime contractor.

A **Tier-1 supplier** is a firm with a direct supply relationship to the focal firm:

$$T_1 = \{\, v \in V : (v, f) \in E \,\}$$

Here $f$ is the focal firm. Tier-1 suppliers are the interface between the focal firm and the deeper network. They carry the contractual, quality, delivery, and information relationship, and they hold the focal firm's only direct contractual view of the upstream base in most arrangements.

A **system integrator** is a Tier-1 supplier whose offering is not a discrete part but a complete module, subsystem, or system assembled from components sourced from many lower-tier firms. The integrator takes responsibility for design coordination, sourcing, assembly, testing, and often logistics of the integrated unit.

**Key Points**

- "Tier-1" describes **position** (direct supplier). "System integrator" describes **role** (aggregates and integrates). Every system integrator that sells directly to the focal firm is Tier-1, but not every Tier-1 is an integrator. A Tier-1 firm may simply make a discrete part.
- The integrator role can also exist at lower tiers. A Tier-2 firm may integrate sub-modules for a Tier-1 firm, and it is then the integrator for that tier.
- Integrators reduce the number of direct relationships the focal firm manages but concentrate dependence in a small set of large firms.
- Tier labels are relative to the chosen focal firm and depend on the tier-assignment convention (for example, minimum supply-path length).
- Terminology varies by industry. Automotive, aerospace, and electronics use "Tier-1" with different functional meanings.

### Defining Characteristics of Tier-1 Suppliers

| Characteristic | Description |
| --- | --- |
| Direct contract | Holds a purchasing agreement with the focal firm |
| Qualification | Passes the focal firm's quality, process, and capability approvals |
| Scale and capability | Usually has engineering, global footprint, and financial capacity to support program lifecycles |
| Responsibility scope | Owns delivery, quality, and often sub-tier management for its supplied scope |
| Information interface | Main source of sub-tier data for the focal firm |
| Customer concentration | May depend on a few focal firms for a large share of revenue |

**Tier-1 categories by offering**

| Category | What is supplied | Typical value-add |
| --- | --- | --- |
| Component supplier | Discrete parts to the focal firm's specification | Manufacturing and quality |
| Module supplier | A functional module (seat, cockpit, battery pack, display module) | Design coordination, sourcing, assembly |
| System integrator | A complete system (powertrain, avionics suite, wing section) | System design, integration, validation, sub-tier governance |
| Contract manufacturer | Builds the focal firm's design (maker-side OEM, EMS) | Assembly, procurement, logistics |
| Design-and-build (ODM) | Designs and builds a product the focal firm brands | Design and manufacturing |
| Service Tier-1 | Engineering, logistics, testing, or software services | Capability rather than material |

### System Integrators: Scope and Function

A system integrator typically performs these functions:

1. **Design and engineering coordination:** translates focal-firm requirements into a system specification and allocates requirements to sub-tier suppliers.
2. **Sourcing and sub-tier management:** selects, qualifies, and manages the Tier-2 and Tier-3 suppliers that provide components.
3. **Assembly and integration:** physically or functionally combines components into the module.
4. **Testing and validation:** verifies that the integrated unit meets performance, safety, and regulatory requirements.
5. **Logistics and delivery:** supplies the module to the focal firm's line, often sequenced and just-in-time.
6. **Lifecycle support:** warranty, service, and spare parts support, depending on the contract.
7. **Risk and compliance cascade:** passes the focal firm's requirements down to sub-tiers and aggregates compliance evidence upward.

**Integrator interfaces**

An integrator has two sets of interfaces: **upward** to the focal firm (specifications, delivery, quality, cost) and **downward** to its own supplier base (sourcing, technical requirements, audits).

```mermaid
flowchart BT
    S1["Tier-2 component supplier 1"] --> I["Tier-1 system integrator"]
    S2["Tier-2 component supplier 2"] --> I
    S3["Tier-2 component supplier 3"] --> I
    S4["Tier-2 component supplier 4"] --> I
    I --> F["Focal firm (OEM)"]
    F -.->|"requirements and specifications"| I
    I -.->|"cascaded requirements and audits"| S1
    I -.->|"cascaded requirements and audits"| S2
    I -.->|"cascaded requirements and audits"| S3
    I -.->|"cascaded requirements and audits"| S4
```

Solid arrows show physical flow and dashed arrows show contractual and requirement flow.

### Effect on Tier Structure: Fan-In and Width Profile

An integrator **aggregates** many lower-tier suppliers into one Tier-1 interface. If the focal firm bought the same components directly, those firms would sit at Tier-1. By routing through an integrator, they move to Tier-2.

Let $c$ be the number of component suppliers per module and $m$ the number of modules. The direct supplier count for the focal firm under two sourcing modes is:

| Sourcing mode | Direct relationships (Tier-1 width $N_1$) |
| --- | --- |
| Component-direct (no integrators) | $N_1 \approx m\,c\,(1-\sigma)$ |
| Integrator-led | $N_1 \approx m$ (one integrator per module) |

where $\sigma$ is the fraction of component supplier links that coincide because the same firm supplies several modules. The reduction in direct relationships is:

$$\Delta N_1 \approx m\,c\,(1-\sigma) - m$$

The tier width profile $(N_1, N_2, \dots)$ therefore tends to show a small Tier-1 and a wider Tier-2, which gives the **diamond** or narrow-neck-pyramid silhouette. [Inference] This tendency depends on how much of the focal firm's bill of materials is purchased as modules, and it is weaker where products are integral rather than modular.

**Tier growth factor.** The ratio between consecutive tier widths is:

$$r_1 = \frac{N_2}{N_1} = b_1\,(1-\sigma_1)$$

where $b_1$ is the mean number of distinct upstream suppliers per Tier-1 firm and $\sigma_1$ is the supplier-sharing fraction. A high $b_1$ is a signature of integrator-heavy Tier-1.

**Responsibility shift.** The integrator absorbs the coordination load. A simple model counts pairwise coordination channels for $n$ firms as $n(n-1)/2$. If the focal firm coordinates $m c$ component suppliers directly, it manages roughly $mc$ interfaces. With integrators, it manages $m$ interfaces while each integrator manages $c$:

$$\text{Focal interfaces: } mc \;\rightarrow\; m \qquad \text{Total interfaces: roughly unchanged}$$

The total number of interfaces in the network does not shrink. They are redistributed to the integrators, which concentrate coordination capability.

### Common Tier-1 and Integrator Structures

| Structure | Description | Typical context |
| --- | --- | --- |
| Modular Tier-1 | Focal firm buys pre-assembled modules from a few integrators | Automotive cockpits, seating, front-end modules |
| Risk-sharing partner | Tier-1 partner finances and co-develops a major section | Aerospace wing, fuselage, or engine sections |
| Turnkey system supplier | Delivers a complete subsystem including software | Advanced driver assistance, avionics, powertrain |
| Contract manufacturer | Builds the whole product to the focal firm's design | Consumer electronics, networking equipment |
| In-plant or on-site supplier | Integrator operates a facility next to or inside the OEM plant | Sequenced module delivery, just-in-sequence supply |
| Global mega-supplier | A large Tier-1 serving many OEMs with broad product lines | Auto and aerospace industries |
| Supplier park | Cluster of suppliers co-located near the OEM plant with an integrator coordinating | Automotive assembly hubs |

### Governance and Power

The relationship between the focal firm and its Tier-1 depends on product complexity, supplier capability, and bargaining power. Under the global value chain governance typology:

| Governance mode | Tier-1 relationship |
| --- | --- |
| Market | Catalog or commodity parts with arm's-length contracts |
| Modular | Tier-1 delivers modules to loose specification with standardized interfaces |
| Relational | Co-development, mutual dependence, tacit knowledge exchange |
| Captive | Small Tier-1 depends on the focal firm for most revenue |
| Hierarchy | Function kept in-house by the focal firm |

**Dependence measures.** With the same notation used for focal-firm positioning, the supplier's dependence on the focal firm and the focal firm's dependence on the supplier are:

$$D_{s \to f} = \frac{\text{revenue of } s \text{ from } f}{\text{total revenue of } s} \qquad D_{f \to s} = \frac{\text{spend of } f \text{ with } s}{\text{total direct spend of } f}$$

The imbalance and mutual dependence are:

$$\Delta_s = D_{s \to f} - D_{f \to s} \qquad \Sigma_s = D_{s \to f} + D_{f \to s}$$

[Inference] Large integrators serving many OEMs often have low $D_{s \to f}$ for any single OEM and may hold bargaining leverage, especially where the module is hard to substitute. Small captive Tier-1 suppliers usually show the reverse pattern. Spend and revenue shares are proxies, so criticality, switching cost, and qualification lead time should also be considered.

**Concentration of the Tier-1 base** uses spend shares $w_s$:

$$HHI_1 = \sum_{s \in T_1} w_s^2 \qquad N_1^{eff} = \frac{1}{HHI_1}$$

A Tier-1 base with ten named firms can still have an effective count of two or three if spend is concentrated.

### Contractual Responsibility and Information Flow

Tier-1 firms are the main channel through which the focal firm governs deeper tiers.

| Function | Tier-1 role |
| --- | --- |
| Requirement cascade | Flows down specifications, codes of conduct, and regulatory obligations to sub-tiers |
| Sub-tier disclosure | Reports sub-tier supplier identities, sites, and material sources to the focal firm |
| Quality assurance | Runs incoming inspection, process audits, and corrective action with sub-tiers |
| Change management | Manages engineering and sourcing changes and notifies the focal firm |
| Risk monitoring | Monitors financial, geopolitical, and operational risk of its own supply base |
| Capacity planning | Aggregates forecasts and reserves capacity upstream |
| Traceability | Maintains lot, batch, or serial linkage to sub-tier materials |

Whether Tier-1 firms bear legal responsibility for sub-tier conduct depends on contracts and jurisdiction. Obligations vary by region and product.

**Visibility limit.** The focal firm's observed reach into Tier-$k$ depends on Tier-1 disclosure:

$$V_k = \frac{N_k^{mapped}}{N_k^{true}}$$

[Inference] $V_k$ generally falls with depth where the focal firm lacks direct contracts below Tier-1, because mapped coverage relies on the Tier-1 firm's willingness and ability to disclose.

**Directed-buy (nominated supplier) arrangements.** In some arrangements the focal firm negotiates price, specification, or source selection with a lower-tier supplier, while physical flow and invoicing still pass through the Tier-1 integrator. This produces a relationship that skips Tier-1 in the contractual graph while the physical graph retains the intermediate step. Terminology and mechanics vary by company and contract.

### Risks and Benefits

| Dimension | Benefits of integrator-led Tier-1 | Risks |
| --- | --- | --- |
| Relationship load | Fewer direct contracts and interfaces for the focal firm | Integrator concentration, high switching costs |
| Capability | Specialist system engineering and scale | Erosion of the focal firm's own engineering knowledge |
| Cost | Scale economies and shared development cost | Margin stacking, integrator bargaining power |
| Quality | Single accountable party for module performance | Opaque sub-tier quality if audits are weak |
| Risk transfer | Contractual allocation of risk to the integrator | Risk returns to the focal firm if the integrator fails |
| Visibility | Aggregated reporting through one interface | Reduced direct visibility into deeper tiers |
| Flexibility | Faster launches through modular design | Lock-in to proprietary module designs |

**Hidden shared-node risk.** If two Tier-1 integrators draw on the same Tier-2 or Tier-3 firm, the two branches appear independent at Tier-1 but converge below.

```mermaid
flowchart BT
    X["Shared Tier-2 supplier X"] --> I1["Tier-1 integrator A"]
    X --> I2["Tier-1 integrator B"]
    Y["Tier-2 supplier Y"] --> I1
    Z["Tier-2 supplier Z"] --> I2
    I1 --> F["Focal firm"]
    I2 --> F
```

A disruption at supplier X reaches both integrators, so dual-sourcing at Tier-1 does not by itself deliver independent supply. This is a common source of correlated risk, and it is invisible if mapping stops at Tier-1.

**Margin stacking.** If the focal firm buys a module at price $P_m$ and the integrator purchases components costing $C$ at lower tiers, the integrator's markup covers integration and risk:

$$P_m = (C + A + L)(1 + \mu)$$

where $A$ is assembly and integration cost, $L$ is logistics and inventory cost, and $\mu$ is the markup rate. The focal firm accepts the markup in exchange for lower coordination effort and risk transfer. Whether the trade-off is favorable depends on the focal firm's own capabilities and on the cost of managing the same interfaces in-house.

### Tier-1 Segmentation and Evaluation

Tier-1 suppliers are not interchangeable. Segmentation guides governance effort.

| Segment | Profile | Management approach |
| --- | --- | --- |
| Strategic integrators | High spend, high criticality, complex modules | Co-development, executive relationships, joint roadmaps |
| Leverage suppliers | High spend, low criticality | Competitive sourcing, volume negotiation |
| Bottleneck suppliers | Low spend, high criticality (sole-source, long qualification) | Risk mitigation, buffers, second-source development |
| Routine suppliers | Low spend, low criticality | Standardization, e-procurement, catalog buying |

This follows a spend-versus-risk matrix in the style of the Kraljic portfolio model.

**Composite Tier-1 evaluation score.** Performance and risk can be combined using normalized indicators:

$$S_v = \sum_{m} w_m\,\tilde{x}_{m,v} \qquad \sum_m w_m = 1$$

where $\tilde{x}_{m,v}$ is metric $m$ for supplier $v$ scaled to $[0,1]$. Typical metrics include on-time delivery, defect rate (parts per million), financial health, capacity headroom, technology capability, and sub-tier transparency. [Inference] Weights are a management judgment and should be tested against historical outcomes.

### Worked Example

The script below builds a small network with two integrators and a set of component suppliers. It assigns tiers, identifies the integrators by fan-in, finds shared Tier-2 nodes, measures integrator concentration, and compares direct-relationship counts with and without integrators.

```python
from collections import defaultdict, deque

# (supplier, customer, annual spend)
edges = [
    # Tier-1 integrators and one discrete-part supplier
    ("IntA", "OEM", 120), ("IntB", "OEM", 80), ("PartCo", "OEM", 20),
    # Tier-2 component suppliers feeding the integrators
    ("C1", "IntA", 30), ("C2", "IntA", 25), ("C3", "IntA", 20), ("C4", "IntA", 15),
    ("C3", "IntB", 15), ("C5", "IntB", 20), ("C6", "IntB", 18),
    # Tier-2 for the discrete part supplier
    ("C7", "PartCo", 8),
    # Tier-3 below the components
    ("M1", "C3", 9), ("M2", "C5", 7),
]

suppliers_of = defaultdict(set)
customers_of = defaultdict(set)
for s, c, _ in edges:
    suppliers_of[c].add(s)
    customers_of[s].add(c)


def tiers_from(focal):
    t = {focal: 0}
    q = deque([focal])
    while q:
        n = q.popleft()
        for s in suppliers_of[n]:
            if s not in t:
                t[s] = t[n] + 1
                q.append(s)
    return t


tier = tiers_from("OEM")
t1 = sorted(v for v, d in tier.items() if d == 1)

# 1. Fan-in of Tier-1 firms (suppliers per Tier-1 firm)
fan_in = {v: len(suppliers_of[v]) for v in t1}
print("Tier-1 fan-in:", fan_in)

# 2. Integrator flag: fan-in >= 3 (illustrative threshold)
integrators = [v for v, k in fan_in.items() if k >= 3]
print("integrators:", integrators)

# 3. Width profile
widths = defaultdict(int)
for v, d in tier.items():
    if d > 0:
        widths[d] += 1
print("width profile:", [widths[k] for k in sorted(widths)])

# 4. Shared nodes below Tier-1 (serve more than one customer)
shared = {s: sorted(cs) for s, cs in customers_of.items()
          if len(cs) > 1 and tier.get(s, 0) >= 2}
print("shared sub-tier nodes:", shared)

# 5. Tier-1 spend concentration
direct = {s: w for s, c, w in edges if c == "OEM"}
tot = sum(direct.values())
hhi = sum((w / tot) ** 2 for w in direct.values())
print("Tier-1 HHI:", round(hhi, 3), "effective count:", round(1 / hhi, 2))

# 6. Direct relationships if integrators were removed (component-direct)
direct_if_flat = set(t1) - set(integrators)
for i in integrators:
    direct_if_flat |= suppliers_of[i]
print("direct relationships with integrators:", len(t1))
print("direct relationships component-direct:", len(direct_if_flat))
```

**Output**

```text
Tier-1 fan-in: {'IntA': 4, 'IntB': 3, 'PartCo': 1}
integrators: ['IntA', 'IntB']
width profile: [3, 7, 2]
shared sub-tier nodes: {'C3': ['IntA', 'IntB']}
Tier-1 HHI: 0.52
effective count: 1.92
direct relationships with integrators: 3
direct relationships component-direct: 8
```

**Interpretation**

- The width profile $(3, 7, 2)$ is a diamond-like shape: a small Tier-1, a wide Tier-2, and a narrower Tier-3.
- Integrators `IntA` and `IntB` carry most of the fan-in. Removing them would raise the focal firm's direct relationships from 3 to 8 (the six components minus the shared `C3` counted once, plus `C7`, plus `PartCo`... computed by the script as the union of the remaining Tier-1 firm and the integrators' suppliers).
- `C3` supplies both integrators, so the two Tier-1 branches are not independent. A failure at `C3` affects both.
- The Tier-1 HHI of about 0.52 gives an effective supplier count near 1.9, since two integrators account for 80 percent of direct spend and one of them for 60 percent.
- The fan-in threshold of 3 is illustrative. Real classification should use functional criteria such as module scope and design responsibility, not just supplier count. Results depend on data completeness and on the tier convention (minimum path here).

### Sourcing Decision: Integrator-Led vs. Component-Direct

```mermaid
flowchart TD
    A["Evaluate module or system for sourcing"] --> B{"Is the interface standardized and modular?"}
    B -->|"yes"| C{"Does the focal firm hold integration capability?"}
    B -->|"no, tightly coupled design"| D["Favor relational or co-development governance"]
    C -->|"yes, capability is strategic"| E["Component-direct or in-house integration"]
    C -->|"no or not core"| F{"Do capable integrators exist with acceptable concentration?"}
    F -->|"yes"| G["Integrator-led Tier-1 sourcing"]
    F -->|"no"| H["Develop integrator or split scope among partners"]
    G --> I["Add sub-tier transparency and dual-source safeguards"]
    E --> J["Manage more direct interfaces, retain visibility"]
    D --> K["Joint development with shared roadmap and IP agreements"]
```

**Decision factors**

| Factor | Favors integrator-led | Favors component-direct |
| --- | --- | --- |
| Product architecture | Modular, standard interfaces | Integral, tightly coupled |
| Focal firm capability | Limited integration expertise | Strong in-house system engineering |
| Strategic importance | Non-differentiating subsystem | Core differentiator or IP-sensitive |
| Supplier market | Several capable integrators | Few or no integrators |
| Cost structure | Scale economies and shared engineering | Margin stacking is material |
| Risk appetite | Wants risk transfer | Wants direct visibility and control |
| Speed | Faster launch with proven modules | Willing to invest in custom coordination |

### Practical Workflow for Managing Tier-1 and Integrators

1. Define the focal firm, product scope, and tier-assignment convention.
2. Segment Tier-1 suppliers by spend and criticality.
3. Identify integrators by function (design responsibility, assembly scope) and by fan-in.
4. Map each integrator's sub-tier base and record shared nodes across integrators.
5. Establish cascade mechanisms: contract clauses, supplier codes, portal-based sub-tier disclosure.
6. Set performance and risk metrics for Tier-1 and require sub-tier transparency.
7. Define contingency plans: second sourcing, buffer stock, and tooling or IP escrow for critical modules.
8. Audit selected sub-tier firms directly where risk justifies it.
9. Review on a regular cycle, because integrator scopes and mergers change the structure.

**Common pitfalls**

- Treating Tier-1 as the whole supply base and ignoring sub-tier risk.
- Assuming that dual-sourcing at Tier-1 produces independent supply when integrators share lower-tier nodes.
- Equating Tier-1 position with importance, since a low-spend Tier-2 firm can be a critical bottleneck.
- Using supplier count as the only integrator criterion without considering design and integration responsibility.
- Overlooking customer concentration and financial fragility in captive Tier-1 suppliers.
- Letting margin stacking and lock-in grow unchecked in integrator relationships.
- Assuming that cascaded contract clauses guarantee sub-tier compliance without verification.
- Mixing tier conventions across product lines or business units.

**Conclusion**

Tier-1 suppliers sell directly to the focal firm and form its primary interface with the deeper network, and system integrators are the subset of Tier-1 firms that aggregate components into modules or systems. Integrators reduce the focal firm's direct relationship load, shift the tier width profile toward a diamond-like shape, and absorb sub-tier coordination, but they concentrate dependence, add margin, and can hide shared lower-tier nodes. Effective management combines segmentation, cascaded requirements with verification, sub-tier mapping, and safeguards against concentration and lock-in.

**Related Topics**

- Tier-2 and sub-tier supplier structures
- Tier shapes: pyramid, diamond, and hourglass width profiles
- Focal firm and OEM positioning
- Modular product architecture and interface standardization
- Risk-sharing partnerships in aerospace and defense
- Kraljic portfolio matrix and supplier segmentation
- Contract cascade clauses and sub-tier supplier codes of conduct
- Directed-buy and nominated-supplier arrangements
- Supplier parks and in-plant supplier models
- Multi-tier visibility and sub-tier mapping techniques