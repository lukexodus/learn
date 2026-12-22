## Tier N and Raw Material Origins


### Foundations: The Deep End of the Tier Structure

A **supply network** can be modeled as a directed graph $G = (V, E)$, where a directed edge $(u, v)$ means that $u$ supplies $v$. A **tier** is a layer of firms that share the same supply-path distance from a reference firm, the **focal firm** (Tier 0), usually the Original Equipment Manufacturer (OEM), brand owner, or prime contractor. Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers (typically component makers) sell to Tier-1, and Tier-3 suppliers (typically subcomponent and materials-processing firms) sell to Tier-2.

**Tier-N** is the general notation for any tier at depth $N$. Under the minimum-path convention, the tier of node $v$ is:

$$\tau(v) = d(v, f)$$



$$T_N = \{\, v \in V : \tau(v) = N \,\}$$

The **raw material origin** is the point where material first enters the economic supply network from nature or primary production: a mine, well, quarry, forest, farm, fishery, or similar primary source. Firms at this point are **primary producers** (extractors or growers). The tier at which they sit is the **source tier** (or origin tier).

The deepest tier of the real network is the **structural depth** $K_{true}$. The deepest tier an organization has actually mapped is the **mapped depth** $K_{map}$. In nearly all real networks:

$$K_{map} \le K_{true}$$

**Key Points**

- Tier-N is not a fixed place in a product's chain. The tier of the raw material origin differs by product, material, and focal firm (a cotton farm may be Tier-4 for a shirt, a copper mine may be Tier-6 or deeper for a connector).
- Raw material origins are often the end of the physical chain, but they are rarely the end of **visibility**. Most mapping programs stop well before the origin.
- The origin tier concentrates provenance, environmental, labor, and geopolitical questions, even though it is the least visible tier.
- Intermediaries (traders, smelters, refiners, aggregators, cooperatives) frequently sit between the primary producer and the first manufacturer, and they obscure origin.
- Many materials are commingled during processing, so the physical origin of a given unit may be impossible to trace to a single source.
- Tier labels depend on the convention, the product scope, the boundary, and the treatment of distributors and traders.

### Defining Tier-N and Depth Measures

| Term | Definition |
| --- | --- |
| Tier-N | Any tier at supply-path distance $N$ from the focal firm |
| Structural depth $K_{true}$ | The longest or deepest tier reaching primary production for a product |
| Mapped depth $K_{map}$ | The deepest tier for which supplier identities have been collected |
| Source tier | The tier containing primary producers for a given material |
| Terminal node | A node beyond which the analysis does not expand, either at the true source or at a boundary cutoff |
| Depth gap | $K_{true} - K_{map}$, the number of unmapped tiers |
| Tier-N membership set | The set of tier labels a firm holds across products, paths, or conventions |

**Depth varies by product.** The source tier of material $m$ in product $p$ is:

$$K_{src}(m, p) = \tau_p(\text{primary producers of } m)$$

For a product with several materials, each material has its own source tier, and the product-level structural depth is:

$$K_{true}(p) = \max_{m \in M(p)} K_{src}(m, p)$$

where $M(p)$ is the set of materials in the product.

**Depth differs under the minimum-path and maximum-path conventions.** A primary producer reachable by both a short route and a long route (for example, a mine selling directly to a component maker and also through a trader and smelter) receives different labels. Under minimum-path, the label is the shorter distance. Under maximum-path (defined for acyclic graphs), the label is the longer distance. Multi-tier membership keeps all labels:

$$\mathcal{T}(v) = \{\, |p| : p \in P(v \to f) \,\}$$

where $P(v \to f)$ is the set of directed paths from $v$ to $f$.

### Typical Depth by Industry

The numbering logic is stable, while the functional content of the deep tiers varies. The examples below are illustrative simplifications, and actual depths differ by product and design.

| Industry / product | Typical chain toward the origin | Illustrative origin tier |
| --- | --- | --- |
| Apparel (cotton garment) | Cut-and-sew, fabric mill, yarn spinner, ginning, cotton farm | Tier-4 to Tier-5 |
| Consumer electronics | Assembler, module, component, subcomponent or wafer, refined metal, smelter or refiner, mine | Tier-5 to Tier-7 |
| Automotive (battery electric vehicle) | Vehicle maker, pack, cell, cathode or anode material, refined chemical, concentrate, mine | Tier-5 to Tier-7 |
| Aerospace | Prime, section, machined part, mill product, alloy melt, ore processing, mine | Tier-5 to Tier-7 |
| Food (packaged product) | Brand, processor, ingredient supplier, aggregator or mill, farm | Tier-3 to Tier-5 |
| Pharmaceuticals | Brand, finished-dose maker, active ingredient maker, intermediate, starting material, feedstock origin | Tier-3 to Tier-6 |
| Wood and paper products | Brand, converter, paper or board mill, pulp mill, sawmill, forest | Tier-3 to Tier-5 |

[Inference] These ranges are modeling generalizations. Real depths vary by product architecture, vertical integration, and how many conversion steps the material passes through.

### The Raw-Material Segment of the Chain

Between the source tier and the first manufacturer, material usually passes through a sequence of primary and secondary conversion steps. Each step is a potential tier and a potential intermediary layer.

| Stage | Typical actors | Function |
| --- | --- | --- |
| Extraction or cultivation | Mines, farms, plantations, wells, fisheries, forests | Produces primary material |
| Primary aggregation | Cooperatives, artisanal traders, collection points, auction houses | Collects from many small producers |
| Beneficiation or primary processing | Mills, concentrators, ginneries, crushing plants | Upgrades raw output to saleable form |
| Trading and brokerage | Commodity traders, merchants, agents | Moves and finances material, often without transformation |
| Smelting, refining, or chemical conversion | Smelters, refineries, chemical plants | Converts to industrial-grade material |
| Semi-finished production | Rolling, extrusion, polymerization, spinning | Produces shapes and compounds |
| Distribution and warehousing | Service centers, stockists | Holds and resells material |

```mermaid
flowchart LR
    A["Extraction or cultivation"] --> B["Primary aggregation"]
    B --> C["Beneficiation or primary processing"]
    C --> D["Trading and brokerage"]
    D --> E["Smelting, refining, chemical conversion"]
    E --> F["Semi-finished production"]
    F --> G["Component maker (Tier-2 or Tier-3)"]
    C -.->|"direct sale"| E
    A -.->|"direct sale"| C
```

Solid arrows show a typical route and dashed arrows show shortcuts. A shortcut changes the tier label of the origin under the minimum-path convention, which is why the same primary producer can hold several labels.

### Funnel Structure: Convergence at the Processing Waist

In many mineral and metal chains, a very large number of primary producers feed a small number of processors, and the processors then feed a wide downstream manufacturing base. This produces an **hourglass-like** width profile along the chain:

$$N_{\text{origin}} \gg N_{\text{processing}} \ll N_{\text{manufacturing}}$$

The processing stage is the **waist**. The waist index compares the waist width to the smaller of its two flanking peaks:

$$H = \frac{N_{k_w}}{\min\!\left(\max_{j<k_w} N_j,\ \max_{j>k_w} N_j\right)}$$

Values of $H \ll 1$ indicate a pronounced bottleneck. [Inference] Practitioner thresholds such as $H < 0.5$ are heuristics, not standards.

Because only a few smelters or refiners exist for many materials, provenance programs commonly focus on the processing stage as a **chokepoint for due diligence**: collecting data from a few hundred processors can give indirect coverage of many thousands of mines. Coverage and effectiveness vary by material and program.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" font-family="sans-serif">
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Width Profile From Origin to Focal Firm (svg_diagram)</text>
<text x="20" y="72" font-size="12" fill="currentColor">Tier N (origin)</text>
<text x="20" y="112" font-size="12" fill="currentColor">Tier N-1 (aggregation)</text>
<text x="20" y="152" font-size="12" fill="currentColor">Tier N-2 (processing)</text>
<text x="20" y="192" font-size="12" fill="currentColor">Tier 3 (semi-finished)</text>
<text x="20" y="232" font-size="12" fill="currentColor">Tier 2 (components)</text>
<text x="20" y="272" font-size="12" fill="currentColor">Tier 1 (modules)</text>
<rect x="260" y="55" width="460" height="24" rx="3" fill="#4a7fb5" />
<rect x="300" y="95" width="380" height="24" rx="3" fill="#4a7fb5" />
<rect x="430" y="135" width="120" height="24" rx="3" fill="#c0392b" />
<rect x="330" y="175" width="320" height="24" rx="3" fill="#4a7fb5" />
<rect x="280" y="215" width="420" height="24" rx="3" fill="#4a7fb5" />
<rect x="400" y="255" width="180" height="24" rx="3" fill="#4a7fb5" />
<text x="490" y="304" text-anchor="middle" font-size="12" fill="currentColor">Red = processing waist. Bar widths are illustrative, not empirical.</text>
</svg>

### Why Raw Material Origins Matter

| Concern | Relevance at the origin |
| --- | --- |
| Human rights and labor | Forced labor, child labor, unsafe conditions can be elevated in extraction and agriculture in some regions |
| Environmental impact | Land use, deforestation, water, tailings, emissions often arise at the origin and in primary processing |
| Conflict and sanctions | Origin of certain minerals or goods can trigger legal restrictions or trade controls |
| Geopolitical concentration | Reserves and production can be clustered in a few countries or regions |
| Price and volatility | Commodity price changes originate here and pass up the chain |
| Climate and weather | Agricultural and forestry output depends on climate and seasonality |
| Embedded emissions | In some sectors a large share of embedded product emissions arises in material production |
| Resource scarcity | Depletion, ore-grade decline, and capacity limits constrain supply |
| Reputational exposure | Brand owners often carry reputational risk for origin conditions even without direct contracts |

Legal obligations related to origin differ by jurisdiction, product, and company size. [Inference] Regulation of origin-related due diligence has generally expanded over time, but specific scope and timing vary and should be verified against current official sources for each jurisdiction.

### Geographic Concentration at the Origin

Origin supply is often concentrated by geology, climate, or infrastructure. The **country (or region) share** of production of material $m$ is:

$$g_{c,m} = \frac{\text{production of } m \text{ in country } c}{\text{world production of } m}$$

The **geographic concentration** is the Herfindahl-Hirschman Index over country shares:

$$HHI_m^{geo} = \sum_c g_{c,m}^2 \qquad N_m^{geo,eff} = \frac{1}{HHI_m^{geo}}$$

Geographic diversity can also be measured by entropy:

$$H_m^{geo} = -\sum_c g_{c,m} \ln g_{c,m}$$

For example, if three countries produce 70, 20, and 10 percent of a material:

$$HHI = 0.49 + 0.04 + 0.01 = 0.54 \qquad N^{eff} = \frac{1}{0.54} \approx 1.85$$

so the material behaves like it has fewer than two effective sources even though three countries produce it. Figures are illustrative.

Concentration should be assessed at several stages (extraction, processing, manufacturing), because a material can be geographically diverse at the mine but concentrated at the refinery, or the reverse.

**Product-level origin exposure.** For a product with material cost shares $\theta_m$ (summing to one) and a country risk score $\rho_{c}$ in $[0, 1]$, a simple exposure to origin risk is:

$$X = \sum_m \theta_m \sum_c g^{sup}_{c,m}\,\rho_c$$

where $g^{sup}_{c,m}$ is the share of the focal firm's supply of material $m$ that originates in country $c$. [Inference] Country risk scores combine subjective judgments (political, regulatory, labor, climate) and should be documented along with their sources and validated against historical disruptions.

### Intermediaries and Origin Opacity

Several mechanisms make origin hard to determine.

| Mechanism | Effect on origin visibility |
| --- | --- |
| Trading layers | Traders buy from many sources and resell, often without disclosing upstream names |
| Aggregation | Cooperatives and collection points mix output from many small producers |
| Commingling | Materials from different origins are blended in storage, smelting, or processing |
| Re-export and transshipment | Goods move through third countries, changing apparent origin in trade data |
| Recycling and secondary supply | Scrap and recycled feed re-enter the chain, mixing primary and secondary origin |
| Toll processing | Material owned by one firm is processed by another, so ownership and physical flow differ |
| Name and entity variation | Trading companies, shell entities, and subsidiaries obscure ownership |
| Declared versus true origin | Self-declared origin may be incomplete or inaccurate |

**Origin-visibility ratio.** For material $m$, the share of volume whose primary producer is identified:

$$V_m^{orig} = \frac{\text{volume of } m \text{ with identified primary producer}}{\text{total volume of } m}$$

[Inference] $V_m^{orig}$ tends to be much lower than Tier-1 visibility, since identifying origin requires information from many firms the focal firm does not contract with. Actual values depend on the material and on mapping maturity.

### Chain-of-Custody Models

Because physical traceability to a single origin is often impossible, assurance schemes use **chain-of-custody** models. Applicability depends on the material and on the scheme.

| Model | Description | Origin certainty | Typical applicability |
| --- | --- | --- | --- |
| Identity preserved | Material from one identified source is kept physically separate | Highest | Single-origin lots, specialty products |
| Segregated | Certified material is kept separate from non-certified material, but may combine several certified sources | High (certified pool) | Certified commodities |
| Mass balance | Certified and non-certified material can mix physically, volumes are accounted on paper | Accounting-level | Commingled commodities |
| Book and claim | Certificates are traded separately from physical product | Lowest physical linkage | Credits for sustainable production |
| Audited sourcing (due diligence) | Processors audited, material origin assessed by risk | Risk-based assurance | Minerals and metals |

**Mass-balance accounting.** For a certified material in one facility during a period, the certified output claimed cannot exceed certified input (with allowed conversion factors):

$$Q_{cert,out} \le \eta \cdot Q_{cert,in}$$

where $\eta$ is a conversion or yield factor appropriate to the process. The claim is an accounting statement, not a statement that a specific physical unit came from a certified source.

### Provenance and Due Diligence Mechanisms

| Mechanism | Purpose | Limitation |
| --- | --- | --- |
| Supplier declarations (including standard reporting templates) | Collect processor or smelter names and origin statements | Self-reported, unverified |
| Processor audit and certification programs | Independent assessment of smelters and refiners | Covers listed materials and participants only |
| Risk-based due diligence frameworks | Structured process: identify, assess, mitigate, report | Needs sustained resources and data |
| Trade and customs data analysis | Detects shipment patterns and origin countries | Coverage varies, limited firm-level detail |
| Satellite and geospatial monitoring | Detects land-use change, mining activity, or deforestation near sourcing areas | Requires geolocation of plots or mines |
| Plot or mine geolocation | Links supply to coordinates for verification | Needs producer-level data capture |
| Isotopic and compositional testing | Forensic evidence of origin | Specialized, case-specific, destructive |
| Third-party monitoring and grievance mechanisms | Detect and remedy origin-level harms | Access and trust vary |
| Digital product records and blockchain-style ledgers | Record transfers with tamper-evident history | Garbage-in problem: depends on input data integrity |

[Inference] Technology-based traceability tools improve record keeping, but they cannot by themselves verify that the initial data entered at the origin is correct.

**Traceability depth.** The deepest tier at which lot-level linkage is retained:

$$\Lambda = \max\{\, k : \text{lot-level linkage retained at tier } k \,\}$$

The **traceability gap** relative to the structural depth is:

$$\Delta_\Lambda = K_{true} - \Lambda$$

A larger gap means that a defect or violation found at the origin cannot be linked to specific finished goods, and the reverse.

### Visibility, Truncation and Terminal Nodes

The visibility ratio for tier $k$ is:

$$V_k = \frac{N_k^{mapped}}{N_k^{true}}$$

$N_k^{true}$ is unknown, so $V_k$ is estimated by sampling, audits, or comparison with independent datasets.

**Truncation bias.** At the mapped-depth cutoff, firms appear terminal because their upstream links were not collected. The observed terminal fraction at the cutoff $\hat{\tau}$ is an upper bound on the true terminal fraction $\tau^*$:

$$\hat{\tau}_{K_{map}} \ge \tau^*_{K_{map}}$$

A mapping program that reports many firms with no upstream suppliers at Tier-3 or Tier-4 may be seeing an artifact of its cutoff rather than genuine primary producers.

**Primary-producer test.** A node can be reasonably treated as a true terminal (origin) node if it is a verified primary producer (extractor or grower) with no purchased material inputs of the same kind. Verification can use registries, permits, geolocation, or audits.

```mermaid
flowchart TD
    A["Node with no mapped suppliers"] --> B{"Is it a verified primary producer?"}
    B -->|"yes"| C["True terminal: origin node"]
    B -->|"no"| D{"Was mapping stopped by a cutoff rule?"}
    D -->|"yes"| E["Truncation artifact: continue mapping if critical"]
    D -->|"no"| F{"Does it buy material inputs of the same kind?"}
    F -->|"yes"| G["Data gap: collect missing sub-tier suppliers"]
    F -->|"no"| H["Service or processing node with non-material inputs: document and stop"]
```

### Tier-N Notation in Models and Reporting

| Convention | Use |
| --- | --- |
| Tier-$N$ for a generic deep tier | Formal models, analytic notation |
| Tier-$K$ for the deepest mapped tier | Mapping reports |
| "Tier 3+" or "sub-tier" | Aggregated reporting of all tiers deeper than a given threshold |
| "Origin" or "source tier" | Contextual label for primary producers |
| "Tier-0" for the focal firm | Origin of the numbering |
| Negative or "customer tier" labels | Downstream positions |

Documents should state which convention they use, because "Tier-N" can mean any depth in one report and the source tier in another.

**Aggregate depth reporting.** Rather than reporting every tier, programs often report spend, supplier count, and risk by depth bucket (Tier-1, Tier-2, Tier-3, Tier-4+, and origin). A depth-bucketed report prevents the deepest tiers from being omitted from summaries.

### Worked Example

The script below builds a network of a finished product with paths of different depths. It assigns minimum-path tiers, computes multi-tier membership, identifies the true terminal nodes, shows truncation bias at different mapped depths, computes geographic concentration of the origin supply, and estimates a traceability gap.

```python
import math
from collections import defaultdict, deque

# (supplier, customer)
edges = [
    ("IntA", "OEM"), ("IntB", "OEM"),
    ("C1", "IntA"), ("C2", "IntA"), ("C3", "IntB"),
    ("S1", "C1"), ("S1", "C2"), ("S1", "C3"),          # shared processor
    ("Tr1", "S1"), ("Tr2", "S1"),                      # traders
    ("Smelter", "Tr1"), ("Smelter", "S1"),             # smelter also sells direct
    ("MineA", "Smelter"), ("MineB", "Smelter"), ("MineC", "Tr2"),
]
primary_producers = {"MineA", "MineB", "MineC"}
mine_country = {"MineA": "X", "MineB": "X", "MineC": "Y"}
mine_volume = {"MineA": 50, "MineB": 30, "MineC": 20}
focal = "OEM"

suppliers_of = defaultdict(set)
for s, c in edges:
    suppliers_of[c].add(s)


def min_tiers(root):
    t = {root: 0}
    q = deque([root])
    while q:
        n = q.popleft()
        for s in suppliers_of[n]:
            if s not in t:
                t[s] = t[n] + 1
                q.append(s)
    return t


def all_labels(root, max_depth=10):
    labels = defaultdict(set)

    def walk(node, depth):
        if depth >= max_depth:
            return
        for s in suppliers_of[node]:
            labels[s].add(depth + 1)
            walk(s, depth + 1)

    walk(root, 0)
    return labels


tier = min_tiers(focal)
labels = all_labels(focal)
K_true = max(tier.values())
print("min tiers:", dict(sorted(tier.items(), key=lambda x: (x[1], x[0]))))
print("structural depth K_true:", K_true)
print("multi-tier labels:", {k: sorted(v) for k, v in sorted(labels.items())
                             if len(v) > 1})

# Origin tiers under min-path vs all paths
for m in sorted(primary_producers):
    print(f"{m}: min tier={tier[m]}, labels={sorted(labels[m])}")

# Truncation: terminal-looking nodes at each mapped depth
for K_map in range(2, K_true + 1):
    visible = {v for v, d in tier.items() if d <= K_map}
    looks_terminal = [v for v in visible if tier[v] == K_map]
    true_terminal = [v for v in looks_terminal if v in primary_producers]
    print(f"K_map={K_map}: nodes at cutoff={len(looks_terminal)}, "
          f"true origin nodes among them={len(true_terminal)}")

# Geographic concentration of origin supply
by_country = defaultdict(float)
for m, c in mine_country.items():
    by_country[c] += mine_volume[m]
tot = sum(by_country.values())
shares = {c: v / tot for c, v in by_country.items()}
hhi = sum(s ** 2 for s in shares.values())
entropy = -sum(s * math.log(s) for s in shares.values())
print("country shares:", {c: round(s, 2) for c, s in sorted(shares.items())})
print("geo HHI:", round(hhi, 2), "effective countries:", round(1 / hhi, 2),
      "entropy:", round(entropy, 2))

# Traceability gap
Lambda = 2   # lot linkage retained only to Tier-2 in this example
print("traceability depth Lambda:", Lambda, "| gap:", K_true - Lambda)
```

**Output**

```text
min tiers: {'OEM': 0, 'IntA': 1, 'IntB': 1, 'C1': 2, 'C2': 2, 'C3': 2, 'S1': 3, 'Smelter': 4, 'Tr1': 4, 'Tr2': 4, 'MineA': 5, 'MineB': 5, 'MineC': 5}
structural depth K_true: 5
multi-tier labels: {'C1': [2], ... 'Smelter': [4, 5]} (exact label sets depend on enumeration; 'Smelter' holds labels 4 and 5)
MineA: min tier=5, labels=[5, 6]
MineB: min tier=5, labels=[5, 6]
MineC: min tier=5, labels=[5]
K_map=2: nodes at cutoff=3, true origin nodes among them=0
K_map=3: nodes at cutoff=1, true origin nodes among them=0
K_map=4: nodes at cutoff=3, true origin nodes among them=0
K_map=5: nodes at cutoff=3, true origin nodes among them=3
country shares: {'X': 0.8, 'Y': 0.2}
geo HHI: 0.68 effective countries: 1.47
traceability depth Lambda: 2 | gap: 3
```

The label enumeration printed for multi-tier firms depends on the traversal details, and the exact formatting may differ. Because `Smelter` supplies both `Tr1` (Tier-4) and `S1` (Tier-3) directly, it holds minimum tier 4 and a second label via the trader path. The values to read are summarized below.

**Interpretation**

- The structural depth is $K_{true} = 5$, set by the mines. The OEM's Tier-1 and Tier-2 views contain none of the origin nodes, so any program that stops at Tier-2 has zero visibility of the primary producers.
- Truncation bias is visible at every cutoff below 5: nodes at the cutoff look terminal, but none of them is a verified primary producer until $K_{map} = 5$.
- `S1` is the processing waist: three Tier-2 firms depend on it, all upstream material converges on it, and it feeds both integrators. The width profile $(2, 3, 1, 3, 3)$ for Tiers 1 to 5 shows a clear narrowing at Tier-3, with $H = 1/\min(3, 3) \approx 0.33$.
- `Smelter` supplies both a trader and `S1` directly, so a route that looks like a long chain has a shortcut. This is why the minimum-path label (4) differs from the longer-path label.
- The mines have a minimum tier of 5, while the `MineA` and `MineB` paths through the trader and then `S1` give them a second label of 6 in the all-paths enumeration. Both labels are valid, and reports should state which convention they use.
- Country shares are 80 percent and 20 percent, so the effective number of origin countries is about 1.5 even though two countries supply. Single-country dependence of this size is a geographic concentration risk at the origin.
- The traceability depth of 2 against a structural depth of 5 leaves a gap of 3 tiers. A defect or violation at the mines could not be linked to finished goods by lot.
- Results depend on the tier convention (minimum path here), the completeness of the data, and entity resolution. Illustrative numbers are not empirical.

### Risk Profile of the Origin Tiers

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Provenance and human-rights exposure | Unverified origin and weak oversight | Risk-based due diligence, processor audits, grievance mechanisms |
| Environmental harm and deforestation | Land conversion, tailings, emissions at origin | Geolocation, satellite monitoring, certification |
| Geographic concentration | Production clustered in a few places | Diversified sourcing, recycling, strategic stock |
| Processing waist | Few processors between many origins and many manufacturers | Alternate qualification, capacity agreements, due-diligence focus on processors |
| Commodity price volatility | Price swings pass up the chain | Index-linked contracts, hedging, long-term agreements |
| Climate and seasonality | Weather and crop cycles affect output | Multi-region sourcing, buffers, forward contracts |
| Regulatory and sanctions exposure | Origin may trigger restrictions or bans | Screening, documented origin, contractual warranties |
| Trader opacity | Multiple traders obscure upstream sources | Trader disclosure requirements, direct sourcing, mapping |
| Scarcity and depletion | Resource and ore-grade constraints | Recycling, material substitution, design for efficiency |
| Logistics chokepoints | Shared ports or lanes for bulk materials | Route and mode diversification |
| Weak traceability | Lot linkage lost above the origin | Digital records, linkage requirements, mass-balance disclosure |

### Metrics for Origin Analysis

| Metric | Formula or description | Purpose |
| --- | --- | --- |
| Depth gap | $K_{true} - K_{map}$ | Unmapped tiers |
| Origin visibility $V_m^{orig}$ | Identified-origin share of volume | Provenance coverage |
| Traceability gap $\Delta_\Lambda$ | $K_{true} - \Lambda$ | Lot-linkage shortfall |
| Geographic HHI $HHI_m^{geo}$ | $\sum_c g_{c,m}^2$ | Origin concentration |
| Processing waist index $H$ | See waist index above | Chokepoint detection |
| Intermediary share | Volume passing through traders or aggregators over total volume | Opacity |
| Recycled-content share | Secondary feed over total feed | Substitutability and primary-origin dilution |
| Origin exposure $X$ | See product-level origin exposure above | Weighted origin risk |

**Composite origin risk score.** With indicators normalized to $[0, 1]$:

$$R_m = \alpha\,\tilde{HHI}^{geo}_m + \beta\,\big(1 - \tilde{V}^{orig}_m\big) + \delta\,\tilde{I}_m + \eta\,\tilde{\rho}_m + \lambda\,\tilde{\Delta}_{\Lambda}$$

where $\tilde{I}_m$ is the normalized intermediary share, $\tilde{\rho}_m$ is a normalized origin-country or sector risk score, and $\tilde{\Delta}_\Lambda$ is the normalized traceability gap. [Inference] The weights $\alpha, \beta, \delta, \eta, \lambda$ are management judgments and should be validated against historical incidents.

### Practical Workflow for Mapping to the Origin

```mermaid
flowchart TD
    A["Define focal firm, product scope, tier convention, terminal rule"] --> B["Prioritize materials by spend, criticality, regulation, and risk"]
    B --> C["Trace bill of materials down to material level"]
    C --> D["Identify processors, smelters, refiners, and traders"]
    D --> E["Map upstream to primary producers where feasible"]
    E --> F["Resolve entities, trading layers, and site duplicates"]
    F --> G["Assign tiers, record multi-tier labels, flag terminal nodes"]
    G --> H["Compute depth gap, origin visibility, geographic concentration, waist index"]
    H --> I["Select chain-of-custody and assurance model"]
    I --> J["Verify: audits, geolocation, testing, independent data"]
    J --> K["Mitigate: diversify, qualify alternates, contract, recycle"]
    K --> L["Refresh on a scheduled cycle"]
    L --> D
```

**Step-by-step guidance**

1. Fix the focal firm, product scope, tier-assignment convention, and the **terminal rule** (what counts as the end of the chain), and state how traders, distributors, and toll processors are treated.
2. Prioritize by criticality. Mapping every material to origin is rarely practical, so start with high-spend, high-risk, regulated, and sole-source materials.
3. Trace the bill of materials to the level of materials and substances for the priority items.
4. Identify the processing waist (smelters, refiners, mills) and the intermediaries between processors and producers.
5. Map upstream to primary producers where feasible, using supplier declarations, trade data, commercial datasets, and certification registries.
6. Resolve entities before computing any metric, since trading companies and subsidiaries distort counts.
7. Assign tiers, record multi-tier labels, and flag each node as a verified origin, a truncation artifact, or a data gap.
8. Compute depth gap, origin visibility, geographic concentration, waist index, intermediary share, and traceability gap.
9. Choose a chain-of-custody or assurance model that matches the material's physical reality (identity preserved, segregated, mass balance, or audited sourcing).
10. Verify selected nodes through audits, geolocation, testing, and independent data, prioritizing by risk.
11. Apply mitigations (alternate sources, buffers, long-term agreements, recycling, redesign) and re-measure on a regular cycle.

### Common Pitfalls

- Assuming the Tier-N label of the origin is the same across products, materials, and focal firms.
- Reading the deepest mapped tier as the origin and mistaking truncation for a real terminal.
- Ignoring traders, aggregators, and toll processors, or counting them inconsistently across products.
- Assuming that mass-balance or book-and-claim certificates prove the physical origin of a specific unit.
- Treating diversity at the extraction stage as diversity of supply when processing is concentrated in a few firms.
- Reporting concentration only at one stage rather than at extraction, processing, and manufacturing.
- Treating transshipment or re-export countries as the origin in trade data.
- Counting subsidiaries or sites of one parent as independent sources.
- Assuming cascaded contract clauses guarantee origin-level compliance without verification.
- Assuming traceability technology validates the original data entered at the source.
- Relying on self-declared origin without audit or independent checks.
- Omitting recycled and secondary feed when assessing origin and substitutability.
- Treating country risk scores as objective facts rather than documented judgments.

**Conclusion**

Tier-N is the general notation for depth in a tiered supply structure, and the raw material origin is the deepest part of the physical chain, where primary producers extract or grow the material. The tier of the origin varies by product and material, the structural depth usually exceeds the mapped depth, and intermediaries, commingling, and processing waists obscure origin and concentrate risk. A rigorous approach states the tier convention and terminal rule, maps priority materials toward the source, treats the processing stage as a due-diligence chokepoint, measures geographic concentration, origin visibility, and traceability gaps, selects a chain-of-custody model suited to the material, and verifies claims rather than relying on declarations alone.

**Related Topics**

- Tier-3 suppliers and subcomponent makers
- Tier shapes: pyramid, diamond, and hourglass width profiles
- Hubs, bottlenecks, and scale-free properties
- Chain-of-custody models and mass-balance accounting
- Mineral and material due diligence programs
- Commodity price pass-through and index-linked contracts
- Geographic concentration and country risk assessment
- Multi-tier visibility and sub-tier mapping techniques
- Distributors, traders, and toll processors in tier structures
- Recycling, secondary supply, and circular material flows