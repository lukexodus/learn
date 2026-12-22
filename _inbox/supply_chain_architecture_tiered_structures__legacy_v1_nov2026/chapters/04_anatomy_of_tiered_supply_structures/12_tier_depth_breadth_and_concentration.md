## Tier Depth, Breadth and Concentration


### Overview

A **tiered supply structure** describes a supply network from the perspective of a **focal firm**, the organization from whose viewpoint the network is mapped (a manufacturer, brand owner, or retailer). A **direct supplier** (Tier 1) sells to the focal firm under its own contract. **Indirect suppliers** (Tier 2 and deeper) sell to the focal firm only through other suppliers. The **structural tier** of a supplier is its distance from the focal firm along buyer-to-supplier relationships.

Three structural dimensions characterize the shape of such a network:

- **Depth:** how many tiers the network has, and how far the focal firm can see or reach upstream. Depth is a vertical measure.
- **Breadth:** how many suppliers (or sites) exist at each tier, and how many suppliers each firm uses. Breadth is a horizontal measure. It has two common variants: *horizontal complexity* (count of nodes per tier) and *fan-out* (number of suppliers per buyer).
- **Concentration:** how unevenly volume, spend, or dependency is distributed across the nodes of a tier, a region, a technology, or an owner. Concentration measures dependence on few nodes.

Together, depth, breadth, and concentration are often described as the *structural complexity* of a supply network (horizontal, vertical, and spatial complexity are the terms used in the supply network literature). They determine how hard the network is to map, how fast disruption propagates, where chokepoints sit, and how much management effort each tier requires.

**Key Points**

- Depth, breadth, and concentration are independent. A network can be deep but narrow, shallow but broad, or deep and broad yet highly concentrated at a few sub-tier nodes.
- Breadth tends to grow geometrically with depth, which is why complete mapping becomes impractical beyond a few tiers.
- Concentration is not the opposite of breadth. A tier with 500 suppliers can be dominated by three of them.
- Concentration must be measured at each tier (and through-tier, using look-through exposure), because a diversified Tier 1 can hide a concentrated Tier 3.
- Depth should be defined with a stated rule: the shortest path ($T_{\min}$), the longest path ($T_{\max}$), or per-flow depth. Multi-path networks give one supplier several depths.
- Visibility generally falls as depth increases, so measured depth is bounded by what the focal firm can observe, not by the true network depth.
- Metrics describe structure only. They do not capture inventory, substitutability, lead time, or recovery time, which are needed for risk conclusions.

### Three Dimensions at a Glance

| Dimension | Question answered | Typical measures | Failure mode when ignored |
| --- | --- | --- | --- |
| **Depth** | How many tiers deep does the network go, and how far can we see? | Maximum tier, average path length, mapped depth, visibility ratio by tier | Risk hides in unmapped sub-tiers |
| **Breadth** | How many suppliers or sites exist at each tier? | Node count per tier, fan-out, fan-in, supplier base size | Unmanageable supplier count, mapping cost explosion |
| **Concentration** | How unevenly is volume or dependency distributed? | Top-$k$ share, HHI, Gini coefficient, effective number of suppliers, geographic and process concentration | Single points of failure, hidden dependency |

The diagram shows a network with a narrow top, a widening middle, and a sharply concentrated deep tier.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Depth, Breadth and Concentration of a Tiered Network (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Depth, Breadth and Concentration of a Tiered Network (svg_diagram)</text>
<rect x="10" y="40" width="780" height="56" fill="#e3f2fd" stroke="#90caf9" />
<rect x="10" y="104" width="780" height="76" fill="#e8f5e9" stroke="#a5d6a7" />
<rect x="10" y="188" width="780" height="76" fill="#fff3e0" stroke="#ffcc80" />
<rect x="10" y="272" width="780" height="76" fill="#fbe9e7" stroke="#ffab91" />
<text x="20" y="58" font-size="11" font-weight="bold" fill="#0d47a1">TIER 0</text>
<text x="20" y="122" font-size="11" font-weight="bold" fill="#1b5e20">TIER 1: 3 nodes</text>
<text x="20" y="206" font-size="11" font-weight="bold" fill="#e65100">TIER 2: 6 nodes</text>
<text x="20" y="290" font-size="11" font-weight="bold" fill="#bf360c">TIER 3: 12 nodes</text>
<line x1="400" y1="88" x2="200" y2="120" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="400" y1="88" x2="400" y2="120" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="400" y1="88" x2="600" y2="120" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="200" y1="168" x2="130" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="200" y1="168" x2="260" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="400" y1="168" x2="360" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="400" y1="168" x2="460" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="600" y1="168" x2="560" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="600" y1="168" x2="680" y2="204" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<line x1="130" y1="252" x2="330" y2="294" stroke="#c62828" stroke-width="2" marker-end="url(#arD)" />
<line x1="260" y1="252" x2="330" y2="294" stroke="#c62828" stroke-width="2" marker-end="url(#arD)" />
<line x1="360" y1="252" x2="330" y2="294" stroke="#c62828" stroke-width="2" marker-end="url(#arD)" />
<line x1="460" y1="252" x2="330" y2="294" stroke="#c62828" stroke-width="2" marker-end="url(#arD)" />
<line x1="560" y1="252" x2="330" y2="294" stroke="#c62828" stroke-width="2" marker-end="url(#arD)" />
<line x1="680" y1="252" x2="330" y2="294" stroke="#c62828" stroke-width="2" marker-end="url(#arD)" />
<rect x="340" y="48" width="120" height="40" rx="6" fill="#ffffff" stroke="#0d47a1" stroke-width="3" />
<text x="400" y="73" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Focal Firm</text>
<rect x="150" y="128" width="100" height="40" rx="6" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="200" y="153" text-anchor="middle" font-size="12" fill="#111111">S1-a</text>
<rect x="350" y="128" width="100" height="40" rx="6" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="400" y="153" text-anchor="middle" font-size="12" fill="#111111">S1-b</text>
<rect x="550" y="128" width="100" height="40" rx="6" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="600" y="153" text-anchor="middle" font-size="12" fill="#111111">S1-c</text>
<rect x="85" y="212" width="90" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="130" y="237" text-anchor="middle" font-size="12" fill="#111111">S2-a</text>
<rect x="215" y="212" width="90" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="260" y="237" text-anchor="middle" font-size="12" fill="#111111">S2-b</text>
<rect x="315" y="212" width="90" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="360" y="237" text-anchor="middle" font-size="12" fill="#111111">S2-c</text>
<rect x="415" y="212" width="90" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="460" y="237" text-anchor="middle" font-size="12" fill="#111111">S2-d</text>
<rect x="515" y="212" width="90" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="560" y="237" text-anchor="middle" font-size="12" fill="#111111">S2-e</text>
<rect x="635" y="212" width="90" height="40" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="680" y="237" text-anchor="middle" font-size="12" fill="#111111">S2-f</text>
<rect x="270" y="294" width="120" height="44" rx="6" fill="#ffffff" stroke="#c62828" stroke-width="3" />
<text x="330" y="313" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">S3-x (chokepoint)</text>
<text x="330" y="328" text-anchor="middle" font-size="10" fill="#111111">holds 70% of volume</text>
<rect x="420" y="298" width="46" height="34" rx="4" fill="#ffffff" stroke="#bf360c" stroke-width="1.5" />
<text x="443" y="319" text-anchor="middle" font-size="10" fill="#111111">S3</text>
<rect x="472" y="298" width="46" height="34" rx="4" fill="#ffffff" stroke="#bf360c" stroke-width="1.5" />
<text x="495" y="319" text-anchor="middle" font-size="10" fill="#111111">S3</text>
<rect x="524" y="298" width="46" height="34" rx="4" fill="#ffffff" stroke="#bf360c" stroke-width="1.5" />
<text x="547" y="319" text-anchor="middle" font-size="10" fill="#111111">S3</text>
<rect x="576" y="298" width="46" height="34" rx="4" fill="#ffffff" stroke="#bf360c" stroke-width="1.5" />
<text x="599" y="319" text-anchor="middle" font-size="10" fill="#111111">S3</text>
<rect x="628" y="298" width="46" height="34" rx="4" fill="#ffffff" stroke="#bf360c" stroke-width="1.5" />
<text x="651" y="319" text-anchor="middle" font-size="10" fill="#111111">S3</text>
<rect x="680" y="298" width="46" height="34" rx="4" fill="#ffffff" stroke="#bf360c" stroke-width="1.5" />
<text x="703" y="319" text-anchor="middle" font-size="10" fill="#111111">S3</text>
<rect x="732" y="298" width="46" height="34" rx="4" fill="#ffffff" stroke="#bf360c" stroke-width="1.5" />
<text x="755" y="319" text-anchor="middle" font-size="10" fill="#111111">S3</text>
<text x="450" y="365" text-anchor="middle" font-size="11" fill="#111111">(additional Tier 3 nodes omitted for space; the tier is labeled with 12 nodes in total)</text>
<line x1="820" y1="60" x2="820" y2="340" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<text x="845" y="200" font-size="12" font-weight="bold" fill="#111111" transform="rotate(90 845 200)">DEPTH</text>
<line x1="30" y1="390" x2="770" y2="390" stroke="#37474f" stroke-width="2" marker-end="url(#arD)" />
<text x="400" y="408" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">BREADTH (nodes per tier)</text>
<text x="450" y="436" text-anchor="middle" font-size="12" fill="#111111">Breadth grows from 3 to 6 to 12 nodes, yet the red edges show all Tier 2 suppliers converging on one Tier 3 chokepoint.</text>
<text x="450" y="456" text-anchor="middle" font-size="11" fill="#111111">Illustrative network. Concentration is invisible in a node count alone.</text>
</svg>

### Depth

**Definition.** Depth is the number of tiers between the focal firm and the most distant supplier of interest. Two distinct meanings exist and must be kept apart:

- **True (structural) depth:** the length of the longest relevant upstream path in the real network.
- **Mapped (observed) depth:** the deepest tier for which the focal firm holds identified suppliers. Mapped depth is at most true depth and is usually much smaller.

**Computation.** Let $\mathcal{P}(f,v)$ be the set of directed buyer-to-supplier paths from the focal firm $f$ to supplier $v$ and $\ell(p)$ the number of edges on path $p$.

$$T_{\min}(v)=\min_{p\in\mathcal{P}(f,v)}\ell(p)\qquad T_{\max}(v)=\max_{p\in\mathcal{P}(f,v)}\ell(p)$$

The network's depth for an item or program can then be stated in several ways:

| Depth measure | Formula | Reading |
| --- | --- | --- |
| **Maximum depth (longest path)** | $D_{\max}=\max_{v}T_{\max}(v)$ | Longest chain from focal firm to a raw-material node. Defined only for acyclic networks. |
| **Maximum shortest-path depth** | $D_{\min\text{-}\max}=\max_{v}T_{\min}(v)$ | Furthest node when every node is counted by its shortest route. Defined on cyclic networks as well. |
| **Average depth** | $\bar{D}=\frac{1}{|V|}\sum_{v}T_{\min}(v)$ | Typical distance from the focal firm. |
| **Flow-weighted depth** | $\bar{D}_w=\dfrac{\sum_{v}x_v\,T_{\min}(v)}{\sum_{v}x_v}$ | Average depth weighted by volume or spend $x_v$. |
| **Per-item depth** | Depth along the bill-of-materials (BOM) path of a single product | Different products of one firm can have very different depths. |

The flow-weighted and average measures are analytical conventions, not industry standards [Inference].

**Depth by industry.** Depth varies widely. Commodity-intensive chains with materials processing stages (electronics, batteries, apparel, food) are typically deep, while engineered-to-order assembly of locally sourced modules can be shallow. Depth is also item-specific: a single firm can run a shallow chain for one product and a deep chain for another. Specific tier counts for any industry depend on the product and on how stages are defined, so they should be treated as illustrations.

**Visibility by depth.** Define the visibility ratio of tier $k$ as:

$$V_k=\frac{|S_k^{\text{known}}|}{|S_k|}$$

where $S_k^{\text{known}}$ is the set of identified suppliers and $S_k$ is the (partly unknown) complete set. $V_1\approx1$ for direct suppliers because the focal firm holds their contracts. $V_k$ generally falls as $k$ increases, and the denominators for deep tiers are estimates, so these ratios are approximations. A frequently reported pattern in supply chain surveys is that many firms have little visibility beyond Tier 1 or Tier 2 [Inference: the degree varies by industry and survey].

**Effective depth of control.** Beyond mapped depth, a firm also has an *influence depth*, the number of tiers to which its requirements actually reach (for example, through flow-down clauses and audits). Influence depth is typically shorter than mapped depth, which in turn is shorter than true depth:

$$D_{\text{influence}}\le D_{\text{mapped}}\le D_{\text{true}}$$

**Implications of depth.**

- Each added tier increases lead time, since the end-to-end replenishment time is the sum of stage lead times: $L_{\text{chain}}=\sum_{k}L_k$.
- Each added tier increases the number of handoffs through which information can be distorted (bullwhip effect, the amplification of order variability as it moves upstream).
- Each added tier reduces the focal firm's leverage and visibility.
- Deep tiers often contain extraction and processing stages, where environmental and labor risks, and few-producer concentration, are most common [Inference: varies by commodity].

### Breadth

**Definition.** Breadth is the number of suppliers, sites, or relationships at a given tier, and the width of the supplier base used by each firm. Several related quantities apply:

| Measure | Symbol | Definition |
| --- | --- | --- |
| **Tier size** | $N_k$ | Number of unique suppliers (or sites) at tier $k$ |
| **Fan-out** | $b_v$ | Number of distinct suppliers a firm $v$ buys from for the item or overall |
| **Fan-in** | $a_v$ | Number of distinct buyers that purchase from node $v$ |
| **Average branching factor** | $\bar b$ | Mean fan-out across nodes at a tier |
| **Total network size** | $N=\sum_k N_k$ | Total unique nodes across all mapped tiers |

**Geometric growth bound.** If each firm at tier $k$ has an average of $b$ suppliers and there were no sharing, then:

$$N_k\approx N_1\,b^{\,k-1}$$



$$N\approx N_1\sum_{k=1}^{D}b^{\,k-1}=N_1\,\frac{b^{D}-1}{b-1}\qquad(b\ne1)$$

**Example (illustrative):** With $N_1=100$, $b=5$, and $D=3$, the bound gives $100+500+2500=3100$ nodes. This is an upper bound under no sharing. Real networks contain shared suppliers (a supplier with fan-in $a_v>1$), so the unique count is lower. A more realistic expression accounts for sharing with an overlap factor $\rho_k\in(0,1]$ that represents the fraction of supplier relationships at tier $k$ that point to unique nodes:

$$N_k\approx\rho_k\,N_{k-1}\,b$$

Estimating $\rho_k$ requires mapped data, and its value depends on the industry and on how concentrated the sub-tier is. Low $\rho_k$ (heavy sharing) signals concentration even when $N_k$ looks large.

**Relationship count versus node count.** Edges $E$ (relationships) and nodes $N$ differ. The average relationships per node, $E/N$, measures network density. For a tier pair $(k,k+1)$ with $E_{k,k+1}$ edges:

$$\text{Sharing ratio}_{k+1}=\frac{E_{k,k+1}}{N_{k+1}}$$

A ratio above 1 means that, on average, each Tier $k+1$ node serves more than one Tier $k$ buyer, which is direct evidence of shared sub-tier dependencies.

**Breadth versus manageability.** A supplier base that is too broad is costly to govern (contracts, audits, quality systems, master data). A supplier base that is too narrow is fragile. Many procurement programs pursue **supplier base rationalization**, reducing the count of suppliers while concentrating volume with fewer, stronger partners. This trades lower administrative cost and stronger leverage against higher dependency, which is why breadth and concentration must be analyzed together.

**Breadth at the site level.** A single legal entity can operate several sites in different regions. For physical risk analysis, count sites rather than companies, because two firms may share one site and one firm may span several.

### Concentration

**Definition.** Concentration measures how unevenly a quantity (spend, volume, dependency) is distributed across suppliers, sites, regions, technologies, or owners. High concentration means a small number of nodes carry a large share of the total.

**Dimensions of concentration.**

| Dimension | What is concentrated | Example |
| --- | --- | --- |
| **Supplier concentration** | Share of volume with few suppliers | One module maker supplies 60% of a component |
| **Site concentration** | Production at few physical sites | Two plants make most of a part |
| **Geographic concentration** | Production in one country, region, or hazard zone | Most volume from one flood-prone region |
| **Process or technology concentration** | Few providers of a specialized process | Few firms capable of a given plating or forging step |
| **Material or input concentration** | Reliance on one scarce input or source | One refiner for a specialty chemical |
| **Ownership concentration** | Multiple suppliers under one parent | Several "independent" suppliers owned by one group |
| **Logistics concentration** | Reliance on one port, carrier, or corridor | One container terminal for all inbound flow |
| **Customer-side concentration** | Few buyers account for most sales | Revenue dominated by two accounts |

**Core metrics.** Let $s_i$ denote supplier $i$'s share of total volume or spend within a tier, with $\sum_i s_i=1$ and $i=1,\dots,n$.

*Top-$k$ concentration ratio:*

$$CR_k=\sum_{i=1}^{k}s_{(i)}$$

where $s_{(1)}\ge s_{(2)}\ge\dots$ are the shares sorted in descending order. For example, $CR_3$ is the combined share of the three largest suppliers.

*Herfindahl-Hirschman Index (HHI), a standard concentration measure:*

$$HHI=\sum_{i=1}^{n}\left(100\,s_i\right)^2$$

HHI ranges from near 0 (many tiny suppliers) to 10,000 (a single supplier holds 100%). Antitrust agencies commonly use HHI thresholds for market analysis, but those thresholds apply to markets and change over time, so they should not be transplanted onto supplier portfolios without justification. For supplier portfolios, organizations usually set their own internal thresholds.

*Normalized HHI:*

$$HHI^{*}=\frac{\sum_i s_i^2-1/n}{1-1/n}\qquad(n>1)$$

$HHI^{*}$ ranges from 0 to 1, so portfolios with different numbers of suppliers can be compared.

*Effective number of suppliers:*

$$N_{\text{eff}}=\frac{1}{\sum_i s_i^2}$$

$N_{\text{eff}}$ is the number of equally sized suppliers that would give the same HHI. It translates concentration into a count that is easy to communicate.

**Example (illustrative):** Four suppliers hold shares of 50, 30, 15, and 5 percent. Then $CR_1=0.50$, $CR_2=0.80$, and $\sum s_i^2=0.25+0.09+0.0225+0.0025=0.365$. So $HHI=3650$ and $N_{\text{eff}}=1/0.365\approx2.74$. The firm has four suppliers on paper but behaves as if it had fewer than three equal ones. Normalized, $HHI^{*}=(0.365-0.25)/(1-0.25)\approx0.153$.

*Shannon entropy-based diversity:*

$$H=-\sum_i s_i\ln s_i\qquad N_{\text{eff}}^{(H)}=e^{H}$$

Entropy treats small suppliers more generously than HHI, so $N_{\text{eff}}^{(H)}\ge N_{\text{eff}}$ in general. The choice of index should be recorded.

*Gini coefficient:*

$$G=\frac{\sum_{i=1}^{n}\sum_{j=1}^{n}|x_i-x_j|}{2\,n^{2}\,\bar{x}}$$

where $x_i$ is supplier $i$'s volume and $\bar{x}$ is the mean. $G=0$ means perfect equality, and values near 1 mean extreme inequality. It is useful for describing the shape of the distribution, though it does not identify which supplier is the problem.

*Lorenz curve view:* Plot cumulative share of volume against cumulative share of suppliers (sorted from smallest to largest). The deviation from the diagonal represents inequality, and the Gini coefficient equals twice the area between the curve and the diagonal.

**Pareto pattern.** Many supplier portfolios show a skewed distribution in which a small share of suppliers accounts for most of the spend (the often-cited 80/20 pattern). The exact ratio varies, and the pattern is an empirical regularity rather than a law.

**Look-through concentration (through tiers).** Concentration measured at Tier 1 can understate dependence if Tier 1 suppliers share sub-tier nodes. Let $\omega_i$ be the share of the focal firm's item volume handled by Tier 1 supplier $i$, and $q_{ij}$ the volume of the item that supplier $i$ sources from sub-tier node $j$. The focal firm's look-through exposure to node $j$ is:

$$E_j=\sum_{i}\omega_i\,\frac{q_{ij}}{\sum_k q_{ik}}$$

Applying the same indices to the exposures yields look-through measures:

$$HHI_{LT}=\sum_j\left(100\,E_j\right)^2\qquad N_{\text{eff}}^{LT}=\frac{1}{\sum_j E_j^{2}}$$

(Here the $E_j$ for a given tier sum to 1 when shares are complete and each unit of volume traces to exactly one node at that tier.)

**Example (illustrative):** Tier 1 volume is split among three suppliers at 40, 35, and 25 percent, so $HHI_{T1}\approx 3450$ and $N_{\text{eff}}\approx2.9$. If all three source 80, 60, and 70 percent of a critical input from one Tier 3 site, the look-through exposure is $E_{\text{site}}=0.40(0.8)+0.35(0.6)+0.25(0.7)=0.705$, so at least 70% of the input traces to one node. The Tier 1 diversification disappears at depth. The values assume that the supplier-reported shares are accurate.

**Interpreting results.** Concentration is a screening signal, not a verdict. High concentration is acceptable, even desirable, when the supplier is reliable, qualified, financially sound, backed by contracts, and when alternates and buffers exist. It is a risk when it combines with low substitutability, long qualification times, or exposure to a common hazard.

### Interactions Among the Three Dimensions

| Pattern | Description | Typical implication |
| --- | --- | --- |
| **Shallow and narrow** | Few tiers, few suppliers | Simple to manage; may be fragile if concentrated |
| **Shallow and broad** | Many direct suppliers, little depth | High administrative load; easy to map; risk mostly in Tier 1 |
| **Deep and narrow** | Long chain, few nodes per tier | Long lead time; each tier a potential single point of failure |
| **Deep and broad** | Many tiers and many suppliers | High mapping cost; hidden shared nodes likely; strong bullwhip exposure |
| **Broad at top, concentrated at depth** | Diversified Tier 1 converging on few Tier 3 or 4 nodes | Hidden concentration; the "hourglass" pattern |
| **Narrow at top, broad at depth** | Few Tier 1 aggregators over a fragmented base | Strong leverage through aggregators; sub-tier compliance risk |

The "hourglass" or "bow-tie" pattern is common in manufacturing networks with specialized upstream stages: many downstream suppliers and many raw-material sources, with a narrow middle of specialized processors or concentrated producers. Where that middle is narrow, a small number of nodes carry the entire network's flow, which makes them the highest-value targets for mapping and risk management.

```mermaid
flowchart TD
    A[Network mapped for a focal firm] --> B[Measure depth: T_min, T_max, mapped depth]
    A --> C[Measure breadth: N_k, fan-out, fan-in per tier]
    A --> D[Measure concentration: CR_k, HHI, N_eff per tier]
    B --> E{Visibility ratio V_k low at deep tiers?}
    E -- Yes --> F[Extend mapping on critical branches]
    E -- No --> G[Depth data adequate]
    C --> H{Sharing ratio above 1 at any tier?}
    H -- Yes --> I[Identify shared sub-tier nodes]
    H -- No --> J[Branches largely independent]
    D --> K{Tier-level or look-through concentration high?}
    K -- Yes --> L[Flag concentrated nodes, regions, processes, owners]
    K -- No --> M[Concentration within policy]
    I --> N[Combine with criticality and substitutability]
    L --> N
    F --> N
    N --> O[Prioritize mitigation: engage, buffer, qualify alternates, redesign]
```

### Growth, Mapping Cost, and Prioritization

**Mapping cost.** Because breadth grows roughly geometrically with depth, complete mapping at equal depth for every product is rarely practical. If $c$ is the average effort to identify and validate one relationship, a rough total effort is:

$$\text{Effort}\approx c\,E_{\text{total}}\approx c\sum_{k=1}^{D}N_k\,b_k$$

where $b_k$ is the average fan-out at tier $k$. The constant $c$ varies with data availability, supplier cooperation, and language and regulatory barriers [Inference].

**Risk-based depth.** A practical approach is *adaptive depth*: map to Tier 1 for all suppliers, then extend depth selectively on branches that meet criteria such as:

- High criticality of the item (safety, revenue, regulatory)
- Long qualification or lead time for alternates
- Known concentration at the tier (high $CR_k$ or $HHI$)
- Commodities with high compliance or geopolitical exposure
- Single-source or sole-qualified status
- Regions with elevated hazard or sanction exposure

**Stopping rule.** Mapping depth can stop on a branch when the node has many credible, independent alternates, low criticality, and low compliance exposure. Document the stopping rule so that reports state what "mapped to Tier 3" actually means.

**Value of information.** The value of extending depth by one tier is highest where concentration is likely and substitutability is low. A node with high fan-in and no qualified alternate deserves more mapping attention than a commodity node with many sellers.

### Practical Example: Measuring Depth, Breadth, and Concentration

The script builds a small supplier graph with volume shares, computes depth ($T_{\min}$, $T_{\max}$), breadth (nodes per tier and sharing ratio), tier-level concentration (HHI and effective number), and look-through concentration at a sub-tier. It then shows the hidden concentration that Tier 1 metrics miss.

**Example**

```python
from collections import defaultdict, deque

FOCAL = "OEM"

# (buyer, supplier, share_of_buyer_input_for_the_item)
edges = [
    ("OEM", "A", 0.40), ("OEM", "B", 0.35), ("OEM", "C", 0.25),
    ("A", "S2a", 0.30), ("A", "S2b", 0.70),
    ("B", "S2b", 0.50), ("B", "S2c", 0.50),
    ("C", "S2c", 0.40), ("C", "S2d", 0.60),
    ("S2a", "S3x", 1.00),
    ("S2b", "S3x", 0.80), ("S2b", "S3y", 0.20),
    ("S2c", "S3x", 1.00),
    ("S2d", "S3x", 0.50), ("S2d", "S3z", 0.50),
]

graph = defaultdict(list)
for b, s, w in edges:
    graph[b].append((s, w))

# Shortest-path tier via BFS
t_min = {FOCAL: 0}
q = deque([FOCAL])
while q:
    n = q.popleft()
    for s, _ in graph.get(n, []):
        if s not in t_min:
            t_min[s] = t_min[n] + 1
            q.append(s)

# Longest-path tier via topological order (graph is acyclic)
indeg = defaultdict(int)
for b, s, _ in edges:
    indeg[s] += 1
order, queue = [], deque([FOCAL])
tmp = dict(indeg)
while queue:
    n = queue.popleft()
    order.append(n)
    for s, _ in graph.get(n, []):
        tmp[s] -= 1
        if tmp[s] == 0:
            queue.append(s)
t_max = {FOCAL: 0}
for n in order:
    for s, _ in graph.get(n, []):
        t_max[s] = max(t_max.get(s, 0), t_max[n] + 1)

# Flow-weighted exposure of each node to the OEM's item volume
exposure = defaultdict(float)
exposure[FOCAL] = 1.0
for n in order:
    for s, w in graph.get(n, []):
        exposure[s] += exposure[n] * w

# Group nodes by shortest-path tier
tiers = defaultdict(list)
for n, t in t_min.items():
    if n != FOCAL:
        tiers[t].append(n)

def hhi(shares):
    tot = sum(shares)
    s = [x / tot for x in shares]
    return sum((100 * x) ** 2 for x in s), 1 / sum(x * x for x in s)

# Sharing ratio: edges into a tier divided by nodes in that tier
edges_into = defaultdict(int)
for b, s, _ in edges:
    if b != FOCAL:
        edges_into[t_min[s]] += 1
    else:
        edges_into[1] += 1

print(f"Depth: max shortest-path tier = {max(t_min.values())}, "
      f"max longest-path tier = {max(t_max.values())}")
print(f"\n{'tier':<6}{'nodes':>6}{'edges_in':>9}{'sharing':>9}{'HHI':>8}{'N_eff':>7}{'CR1':>6}")
for t in sorted(tiers):
    nodes = tiers[t]
    shares = [exposure[n] for n in nodes]
    H, neff = hhi(shares)
    cr1 = max(shares) / sum(shares)
    sharing = edges_into[t] / len(nodes)
    print(f"{t:<6}{len(nodes):>6}{edges_into[t]:>9}{sharing:>9.2f}{H:>8.0f}{neff:>7.2f}{cr1:>6.2f}")

print("\nLook-through exposure of the OEM to each Tier 3 node (share of Tier 3 volume):")
t3 = tiers[3]
tot3 = sum(exposure[n] for n in t3)
for n in sorted(t3, key=lambda x: -exposure[x]):
    print(f"  {n}: {exposure[n] / tot3:.2%}  t_min={t_min[n]} t_max={t_max[n]}")
H3, neff3 = hhi([exposure[n] for n in t3])
print(f"\nTier 3 look-through HHI = {H3:.0f}, effective suppliers = {neff3:.2f} "
      f"(of {len(t3)} nodes)")
```

**Output**

```text
Depth: max shortest-path tier = 3, max longest-path tier = 3

tier  nodes edges_in  sharing     HHI  N_eff   CR1
1          3        3     1.00    3350   2.99  0.40
2          4        6     1.50    2808   3.56  0.37
3          3        8     2.67    5586   1.79  0.74

Look-through exposure of the OEM to each Tier 3 node (share of Tier 3 volume):
  S3x: 74.38%
  S3y: 8.08%
  S3z: 17.54%

Tier 3 look-through HHI = 5918, effective suppliers = 1.69 (of 3 nodes)
```

**Interpretation**

- Depth is 3 under both rules here because no node appears at two depths. In a network with skip-tier links, $T_{\max}$ would exceed $T_{\min}$ for those nodes.
- Breadth rises from 3 to 4 to 3 nodes across tiers, so the network does not widen indefinitely. The *sharing ratio* (edges into a tier divided by nodes in it) rises from 1.00 at Tier 1 to 2.67 at Tier 3, which shows that sub-tier nodes serve several buyers on average.
- Tier 1 looks diversified ($N_{\text{eff}}\approx3$), but Tier 3 behaves as if it had fewer than two equal suppliers. `S3x` carries roughly three quarters of the Tier 3 flow, and this concentration would be missed by a Tier 1-only review.
- Tier-level shares are computed from flow-weighted exposure, which assumes that the supplier-reported shares are accurate and fixed. The exposure at each tier sums to the focal firm's item volume, so the normalization step expresses each node's share within its tier. Other index definitions (entropy, Gini) would give different numbers, and the metric choice should be recorded.
- The numbers are illustrative. Real analyses add inventory buffers, alternates, lead time, and recovery time before drawing risk conclusions, and results depend on data quality.

### Concentration Risk Quantification

**Probability view.** If $n$ suppliers fail independently with probabilities $p_i$, the probability that all fail simultaneously is the product $\prod_i p_i$, which falls quickly as $n$ rises. Concentration breaks the independence assumption. If a shared node fails with probability $p_s$ and that failure is sufficient to disrupt all dependents:

$$P(\text{all dependents fail})\ge p_s+(1-p_s)\prod_i p_i$$

**Example (illustrative):** Three Tier 1 suppliers each have $p_i=0.05$, so the independent joint probability is $0.05^3=0.000125$. If all three depend on one sub-tier site with $p_s=0.02$, the joint probability is at least $0.02+0.98\times0.000125\approx0.0201$, roughly 160 times higher. This simple model treats the shared node's failure as sufficient to disrupt every dependent, and actual impact depends on inventory, alternates, and duration.

**Expected loss view.** A first-order expected annual loss from a concentrated node $j$ is:

$$EL_j=\lambda_j\cdot E_j\cdot \text{Rev}\cdot\max\left(0,\,\frac{TTR_j-TTS_j}{365}\right)$$

where $\lambda_j$ is the annual disruption frequency of node $j$, $E_j$ its look-through exposure, $\text{Rev}$ the annual revenue tied to the item, $TTR_j$ the time to recover in days, and $TTS_j$ the time to survive (how long inventory and alternates can sustain supply) in days. This is a screening heuristic, not a standard formula, and its inputs are estimates [Inference].

**Time-to-survive versus time-to-recover.** A node is a priority risk when $TTR_j>TTS_j$. Increasing concentration raises both the likelihood that the node is shared and the cost of its failure, while buffers and alternates raise $TTS_j$.

**Capacity-constrained substitution.** When a concentrated node fails, buyers divert demand to alternates. If an alternate has capacity $K_m$, baseline load $\lambda_m$, and redirected load $r_m$, it saturates when:

$$\lambda_m+r_m>K_m$$

Concentrated markets often have little spare capacity, so substitution fails precisely when it is needed. Real behavior depends on contracts, allocation rules, and qualification status.

### Depth, Breadth, and the Bullwhip Effect

Depth increases information distortion because each tier responds to the orders of the tier below. For a single stage using an order-up-to policy with a moving-average forecast over $p$ periods, lead time $L$, and independent and identically distributed demand, the variance of orders $q$ relative to demand $D$ satisfies a lower bound (Chen et al., 2000):

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)}\ge1+\frac{2L}{p}+\frac{2L^{2}}{p^{2}}$$

For $k$ stages with decentralized information (each seeing only its customer's orders) and stage lead times $L_1,\dots,L_k$:

$$\frac{\operatorname{Var}(q^{k})}{\operatorname{Var}(D)}\ge\prod_{i=1}^{k}\left(1+\frac{2L_i}{p}+\frac{2L_i^{2}}{p^{2}}\right)$$

**Example (illustrative):** With $p=5$ and $L_i=2$ for each stage, one stage gives $2.12$, three stages give about $9.53$, and four stages give about $20.2$. The compounding illustrates why deeper networks tend to experience larger upstream variability. These values follow from the model's assumptions, and real systems depend on demand patterns, ordering policies, batching, and information sharing. Sharing end-customer demand across tiers is a standard mitigation.

Breadth affects variability differently. Risk pooling means that a supplier serving many buyers sees aggregated demand with lower relative variability, provided buyers' demands are not perfectly correlated. For $n$ identical buyers with independent demand of standard deviation $\sigma$, the aggregate standard deviation is $\sigma\sqrt{n}$ against a mean that scales with $n$, so the coefficient of variation falls as $1/\sqrt{n}$. Shared sub-tier nodes can therefore benefit from pooling, which is one reason they emerge, while also creating the concentration risk described above.

### Design Trade-offs

| Design lever | Effect on depth | Effect on breadth | Effect on concentration | Trade-off |
| --- | --- | --- | --- | --- |
| **Supplier base rationalization** | Neutral | Decreases | Increases | Lower cost and stronger leverage vs. higher dependency |
| **Dual or multi-sourcing** | Neutral | Increases | Decreases (if sources are independent) | Resilience vs. qualification and volume-discount cost |
| **Vertical integration** | Decreases | Neutral | May increase internal concentration | Control vs. capital and flexibility |
| **Use of distributors or aggregators** | Adds a tier | Reduces direct count | Concentrates volume in the aggregator | Convenience vs. visibility loss |
| **Directed buy or nominated supplier** | May shorten the path to a deep node | Neutral | Can increase focus on a chokepoint | Control vs. split commercial responsibility |
| **Regionalization (nearshoring)** | May shorten | May reduce | Can shift geographic concentration | Proximity vs. cost and capacity limits |
| **Modular or standardized design** | Neutral | Increases the pool of qualified sources | Decreases | Engineering investment |
| **Buffer inventory at critical nodes** | Neutral | Neutral | Does not reduce concentration but raises $TTS$ | Working capital |
| **Long-term capacity agreements** | Neutral | Neutral | Maintains concentration by choice, reduces volatility | Commitment vs. flexibility |

**Independence check.** Increasing breadth reduces concentration only when additional suppliers are independent at the relevant level. Two suppliers that share a sub-tier site, an owner, a region, or a critical input add to the node count while leaving look-through concentration unchanged.

### Measurement Challenges and Data Quality

| Challenge | Effect on the metrics | Handling |
| --- | --- | --- |
| **Incomplete maps** | Understates breadth and depth; overstates diversity | Report visibility ratio $V_k$ with every metric; label confidence |
| **Entity resolution errors** | Same firm counted as several nodes, which understates concentration | Canonical legal entity and site identifiers |
| **Level of aggregation** | Parent-level vs. site-level counts give different results | State the unit (legal entity, site, parent) |
| **Missing flow data** | Share estimates fall back on counts or assumptions | Use `confirmed`, `reported`, `inferred` evidence labels |
| **Item scope** | Concentration differs by item and by product | Compute per item or commodity, not only for the whole firm |
| **Time variation** | Structure shifts with sourcing changes | Date-stamp the data and refresh on a schedule |
| **Non-contractual links** | Common owner, region, or utility is invisible in the buyer-seller graph | Add ownership and geocode data |
| **Self-reported data bias** | Suppliers may over- or under-report sub-tier shares | Triangulate with customs and third-party data |
| **Metric choice** | HHI, entropy, and Gini rank portfolios differently | Document the index and keep a consistent method |

### Canonical Data Model

| Field | Type | Purpose |
| --- | --- | --- |
| `focal_firm_id` | identifier | Reference point |
| `supplier_id` | identifier | Node |
| `legal_entity_id` | identifier | Legal entity grouping |
| `ultimate_parent_id` | identifier | Common-ownership detection |
| `site_id` | identifier | Physical site for geographic concentration |
| `region_code` | string | Country or hazard zone |
| `item_id` | string | Item, commodity, or process scope |
| `structural_tier_min` | integer | $T_{\min}$ |
| `structural_tier_max` | integer or null | $T_{\max}$; null in cycles |
| `path_count` | integer | Number of distinct paths from the focal firm |
| `fan_out` | integer | Distinct suppliers used by this node for the item |
| `fan_in` | integer | Distinct buyers of this node |
| `tier1_fan_in` | integer | Tier 1 suppliers whose supply passes through the node |
| `flow_share_of_buyer` | decimal | Edge share of the buyer's input |
| `look_through_exposure` | decimal | $E_j$ for the item |
| `tier_hhi` | decimal | HHI of the node's tier for the item |
| `tier_n_eff` | decimal | Effective number of suppliers at the tier |
| `visibility_ratio_tier` | decimal | Estimated $V_k$ for the tier |
| `alternate_qualified` | boolean | Whether a qualified alternate exists |
| `inventory_cover_days` | decimal | Buffer for the item |
| `ttr_days` | decimal | Estimated time to recover |
| `confidence` | enum | `confirmed`, `reported`, `inferred` |
| `as_of_date` | date | Validity date |

### Practical Workflow

1. **Scope.** Select products, items, and programs, and define the unit (legal entity, site, or parent).
2. **Collect.** Gather BOMs, purchasing data, Tier 1 cascade survey responses, customs records, and third-party mapping data.
3. **Resolve.** Match entities, link sites to legal entities and parents, and geocode sites.
4. **Build.** Create the graph with edge shares and evidence labels.
5. **Measure depth.** Compute $T_{\min}$, $T_{\max}$, mapped depth, and visibility ratios by tier.
6. **Measure breadth.** Count nodes per tier, fan-out, fan-in, and sharing ratios.
7. **Measure concentration.** Calculate $CR_k$, HHI, $N_{\text{eff}}$, and look-through exposure for suppliers, sites, regions, processes, and owners.
8. **Prioritize.** Combine concentration with criticality, substitutability, and $TTR$ versus $TTS$.
9. **Mitigate.** Engage, buffer, qualify alternates, redesign, or accept with sign-off.
10. **Monitor.** Refresh the map on a schedule and after events such as mergers, plant closures, sanctions, or disruptions.

### Pitfalls and Best Practices

**Pitfalls**

- Reporting a single "number of tiers" without stating whether it is true depth, mapped depth, or influence depth.
- Treating node count as diversity. A long tail of small suppliers can coexist with extreme concentration.
- Measuring concentration only at Tier 1, where it is most visible and often least critical.
- Counting legal entities when sites, owners, or regions are the real concentration unit.
- Assuming that more suppliers means more resilience without checking independence at the sub-tier.
- Applying market antitrust HHI thresholds to supplier portfolios without justification.
- Averaging across items. Concentration for one critical item can be hidden in a firm-wide average.
- Ignoring that low visibility at depth biases every metric toward apparent diversity.
- Treating concentration as inherently bad. Deliberate concentration with strong contracts, buffers, and alternates can be a sound strategy.
- Using structural metrics alone. Without volume, inventory, substitutability, and recovery time, they only screen.

**Best practices**

1. State the unit, item scope, depth rule, and index definition with every metric.
2. Report visibility ratio next to depth, breadth, and concentration values.
3. Compute concentration at several levels: supplier, site, region, process, owner, and logistics node.
4. Use look-through exposure to expose hidden concentration beyond Tier 1.
5. Apply adaptive depth. Map deeper on critical, concentrated, or high-exposure branches.
6. Keep a documented stopping rule and review it periodically.
7. Pair structural metrics with $TTR$, $TTS$, and substitutability before ranking risk.
8. Version-control methods and refresh the data on a schedule and after disruption events.
9. Validate independence before counting a second supplier as an alternate.
10. Share anonymized or aggregated findings with suppliers, and seek legal advice on antitrust and confidentiality before sharing sub-tier data across competitors.

**Conclusion**

Depth, breadth, and concentration describe different aspects of a tiered supply structure. Depth measures how far upstream the network extends and how much of it the focal firm can see. Breadth measures how many suppliers and sites exist at each tier and how widely they are shared. Concentration measures how unevenly volume and dependency are distributed across nodes, regions, processes, and owners. The dimensions are independent, so a firm can have a broad and diversified Tier 1 while depending on a handful of nodes at deeper tiers. Reliable analysis therefore requires stating the unit and depth rule, measuring concentration at every tier with look-through exposure, tracking visibility, and combining the structural results with criticality, substitutability, inventory, and recovery time. Mapping effort should follow risk, extending depth where concentration and consequence are highest.

**Related Topics**

- Supply network complexity: horizontal, vertical, and spatial dimensions
- Look-through exposure and sub-tier concentration analysis
- Herfindahl-Hirschman Index, Gini coefficient, and diversity indices
- Shared and lateral sub-tier dependencies and chokepoints
- Supplier base rationalization and dual-sourcing strategy
- Visibility, traceability, and multi-tier mapping methods
- Time-to-recover, time-to-survive, and resilience metrics
- Geographic and common-cause concentration analysis
- Bullwhip effect and information sharing across tiers
- Graph models, centrality, and cascade simulation for supply networks