## Concentration Risk by Geography, Supplier and Material


**Concentration risk** is the exposure created when a large share of supply, spend or production continuity depends on a small number of geographies, suppliers or materials, so that a single event causes disproportionate loss. A **multitier network** is a supply network organized into dependency layers: the original equipment manufacturer (OEM, Tier 0) buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on down to raw-material sources. Concentration is hard to detect in such networks because it often sits several tiers below the buyer's contracts, where it is invisible in spend data.

### Core Concepts

| Term | Definition |
| --- | --- |
| Concentration | Unequal distribution of dependency across nodes, measured as share of spend, volume or revenue at risk. |
| Single source | One qualified supplier is used, with no alternate by design. |
| Sole source | Only one supplier exists in the market for the item. |
| Single point of failure (SPOF) | A node whose loss stops a product line, regardless of its spend share. |
| Common-cause node | An upstream node (site, port, material origin, utility, software platform) shared by suppliers that appear independent. |
| Look-through | Propagating Tier 1 shares down to deeper-tier nodes to find the true exposure. |
| Effective number ($N_{\text{eff}}$) | The number of equally sized nodes that would produce the same concentration. |
| Time-to-survive (TTS) | How long operations continue after an input is lost, given buffers. |
| Time-to-recover (TTR) | How long the lost node or an alternate takes to restore supply. |
| Hazard correlation | The tendency of disruption events at different nodes to occur together (shared climate, geology, politics, grid). |

**Key Points**

- Concentration must be measured on at least three axes (geography, supplier, material), because a supplier base can look diversified on one axis and be highly concentrated on another.
- Concentration typically increases with depth: Tier 1 is often diversified, while Tier 3 materials and processing steps are often concentrated.
- Diversification only reduces risk when the diversified nodes do not share a common-cause node or a correlated hazard.
- Share-based metrics tell you how much is exposed. Loss estimation needs the buffer (TTS), the recovery time (TTR) and the event probability as well.

### Dimensions of Concentration

#### Geographic Concentration

Geography matters at several resolutions, and the right one depends on the hazard being assessed.

| Resolution | Typical hazard | Example exposure |
| --- | --- | --- |
| Country | Trade policy, sanctions, export controls, political instability | Most supply of a component originates in one country |
| Region or province | Regulatory regime, power-grid events, labor action | Several suppliers in one industrial province |
| Hazard zone | Earthquake, flood, typhoon, wildfire, drought | Facilities on the same fault, floodplain or storm track |
| Industrial park or cluster | Fire, utility outage, local infrastructure failure | Tier 1 and Tier 2 suppliers co-located in one estate |
| Logistics corridor | Canal, strait, port or rail-hub closure | All lanes routed through one chokepoint |
| Single site | Fire, explosion, contamination, strike | One fabrication plant produces the entire part family |

A country-level view alone can mislead in both directions. Two suppliers in different countries may share one seismic zone or one port, while two suppliers in the same country may sit in unrelated hazard zones.

#### Supplier Concentration

| Pattern | Description | Hidden-risk question |
| --- | --- | --- |
| Spend concentration | A few suppliers hold most of the spend. | Is spend a good proxy for operational criticality? |
| Criticality concentration | A low-spend supplier provides an irreplaceable part. | Which parts have no qualified alternate? |
| Ownership concentration | Nominally independent suppliers share an ultimate parent. | What does the corporate ownership tree show? |
| Dependency concentration | The supplier depends heavily on a single customer or input. | Is the supplier financially fragile or capacity-constrained? |
| Capability concentration | Only one supplier holds a process, tool, license or certification. | How long would requalification take? |
| Platform concentration | Suppliers share an ERP, EDI network, cloud service or logistics provider. | What is the common digital dependency? |

**Aggregate by ultimate parent, not legal entity.** A merger, a holding structure or a shared owner can turn four suppliers into one decision-maker and one balance sheet.

#### Material Concentration

Material concentration concerns the inputs themselves and where in the processing chain they are produced.

| Aspect | Description |
| --- | --- |
| Stage concentration | Extraction, refining or processing, component manufacturing and assembly each have their own geographic profile. Concentration is often highest at midstream processing rather than at mining. |
| Origin concentration | A small number of mines, wells, fields or farms supply most of a material. |
| By-product dependence | A material is produced mainly as a by-product of another industry, so its supply is governed by that industry's economics, not its own demand. Cobalt (from copper and nickel) and gallium (from alumina refining) are commonly cited examples. |
| Specification lock-in | Qualified grades, purity requirements or certifications limit substitution. |
| Substitutability | Whether design or process changes can use an alternate material, and how long that takes. |
| Secondary supply | Whether recycling or inventory stocks can supplement primary supply. |

#### Hidden and Shared Nodes

Concentration also forms around nodes that appear on no bill of materials.

| Shared node | Example |
| --- | --- |
| Energy and water | Fabs, smelters and chemical plants on one power grid or water source |
| Logistics | One port, canal, carrier or freight-forwarder handling many suppliers |
| Tooling and molds | A single supplier holds the only tooling for multiple parts |
| Intellectual property | A licensed process only one firm can operate |
| Foundry or contract manufacturer | Many designs routed through one contract manufacturer |
| Digital infrastructure | Shared cloud, EDI or payment platforms |

### Measurement Metrics

Let $x_k$ be the amount (spend, volume or revenue-at-risk) attributed to node $k$ along one dimension, and let its share be:

$$s_k = \frac{x_k}{\sum_{j} x_j}$$

**Top-$k$ concentration ratio** sums the $k$ largest shares $s_{(1)} \ge s_{(2)} \ge \dots$:

$$\mathrm{CR}_k = \sum_{i=1}^{k} s_{(i)}$$

**Herfindahl–Hirschman Index (HHI)** sums squared shares, using fractional shares (so $0 < H \le 1$):

$$H = \sum_{k=1}^{n} s_k^{2}$$

Multiplying by 10,000 gives the familiar percentage-point scale. $H$ ranges from $1/n$ (perfectly even across $n$ nodes) to $1$ (a single node).

**Effective number of nodes** converts HHI into an intuitive count:

$$N_{\text{eff}} = \frac{1}{H}$$

**Normalized HHI** removes the dependence on the number of nodes $n>1$:

$$H^{*} = \frac{H - 1/n}{1 - 1/n}$$

**Shannon entropy and its effective number** are an alternative that weights small nodes more than HHI does:

$$E = -\sum_{k} s_k \ln s_k, \qquad N_{\text{eff}}^{E} = e^{E}$$

| Metric | Strength | Weakness |
| --- | --- | --- |
| $\mathrm{CR}_1$, $\mathrm{CR}_3$ | Easy to explain and set limits on | Ignores the tail distribution |
| HHI | Penalizes dominant nodes strongly | Hard to interpret without conversion |
| $N_{\text{eff}}$ | Intuitive ("how many equal sources") | Treats all nodes as independent |
| Entropy | Sensitive to the long tail | Less sensitive to a single dominant node |
| SPOF flag | Captures criticality regardless of spend | Needs engineering input, not just data |

**Important caveat.** Antitrust HHI bands were designed to describe market structure, not sourcing risk, so they should not be adopted directly as supply-risk limits. Calibrate internal limits against TTS, TTR and loss tolerance instead.

### Look-Through Across Tiers

Tier 1 shares must be propagated to deeper nodes. Let $\mathbf{s}$ be the row vector of Tier 1 shares and $F_1$ a row-stochastic matrix (rows sum to 1) where entry $f_{i,g}$ is the fraction of supplier $i$'s critical input that originates from node $g$ at the next tier down. The look-through exposure vector is:

$$\mathbf{e} = \mathbf{s}\,F_1$$

For $m$ tiers of propagation, multiply successive sourcing-fraction matrices:

$$\mathbf{e} = \mathbf{s}\,F_1 F_2 \cdots F_m$$

Because a product of row-stochastic matrices is row-stochastic, the entries of $\mathbf{e}$ still sum to 1 and HHI and $N_{\text{eff}}$ apply unchanged to the result.

**Example**

Four Tier 1 suppliers provide a critical component with spend shares $\mathbf{s} = (0.40,\,0.30,\,0.20,\,0.10)$. Each sources a key material from four origin regions (X, Y, Z, W) with sourcing fractions:

| Supplier | Share | Region X | Region Y | Region Z | Region W |
| --- | --- | --- | --- | --- | --- |
| S1 | 0.40 | 0.90 | 0.10 | 0 | 0 |
| S2 | 0.30 | 0.80 | 0 | 0.20 | 0 |
| S3 | 0.20 | 0.10 | 0 | 0 | 0.90 |
| S4 | 0.10 | 1.00 | 0 | 0 | 0 |

Supplier-level concentration:

$$H_{\text{supplier}} = 0.4^2 + 0.3^2 + 0.2^2 + 0.1^2 = 0.16 + 0.09 + 0.04 + 0.01 = 0.30, \qquad N_{\text{eff}} = \frac{1}{0.30} \approx 3.33$$

Look-through exposure to Region X is $0.4(0.9) + 0.3(0.8) + 0.2(0.1) + 0.1(1.0) = 0.36 + 0.24 + 0.02 + 0.10 = 0.72$. The other regions are $e_Y = 0.04$, $e_Z = 0.06$ and $e_W = 0.18$, which sum with $e_X$ to 1.00.

$$H_{\text{origin}} = 0.72^2 + 0.18^2 + 0.06^2 + 0.04^2 = 0.5184 + 0.0324 + 0.0036 + 0.0016 = 0.556, \qquad N_{\text{eff}} \approx 1.80$$

**Output**

The supplier base appears to offer about 3.3 effective sources, but at the material-origin level it offers about 1.8 effective origins. A disruption in Region X would affect 72% of supply even though no single supplier holds more than 40% of spend.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>Look-Through Concentration Example (svg_diagram)</title>
<rect width="760" height="330" fill="#f7f7f7" />
<g font-family="Arial, Helvetica, sans-serif" fill="#222222" text-anchor="middle">
<text x="210" y="34" font-size="13" font-weight="bold">Tier 1 supplier share</text>
<text x="210" y="52" font-size="11">HHI 0.300, effective sources 3.33</text>
<text x="570" y="34" font-size="13" font-weight="bold">Look-through origin share</text>
<text x="570" y="52" font-size="11">HHI 0.556, effective origins 1.80</text>
</g>
<g stroke="#666666" stroke-width="1">
<line x1="90" y1="70" x2="90" y2="230" />
<line x1="450" y1="70" x2="450" y2="230" />
</g>
<g>
<rect x="90" y="76" width="96" height="28" fill="#3b6ea8" />
<rect x="90" y="116" width="72" height="28" fill="#3b6ea8" />
<rect x="90" y="156" width="48" height="28" fill="#3b6ea8" />
<rect x="90" y="196" width="24" height="28" fill="#3b6ea8" />
<rect x="450" y="76" width="172.8" height="28" fill="#b3261e" />
<rect x="450" y="116" width="43.2" height="28" fill="#7a8fa6" />
<rect x="450" y="156" width="14.4" height="28" fill="#7a8fa6" />
<rect x="450" y="196" width="9.6" height="28" fill="#7a8fa6" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">
<g text-anchor="end">
<text x="80" y="95">S1</text>
<text x="80" y="135">S2</text>
<text x="80" y="175">S3</text>
<text x="80" y="215">S4</text>
<text x="440" y="95">Region X</text>
<text x="440" y="135">Region W</text>
<text x="440" y="175">Region Z</text>
<text x="440" y="215">Region Y</text>
</g>
<text x="194" y="95">40%</text>
<text x="170" y="135">30%</text>
<text x="146" y="175">20%</text>
<text x="122" y="215">10%</text>
<text x="631" y="95">72%</text>
<text x="501" y="135">18%</text>
<text x="472" y="175">6%</text>
<text x="468" y="215">4%</text>
</g>
<g font-family="Arial, Helvetica, sans-serif" fill="#222222" text-anchor="middle">
<text x="380" y="266" font-size="11">Same four suppliers: about 3.3 apparent sources collapse to about 1.8 effective origins.</text>
<text x="380" y="300" font-size="13" font-weight="bold">Look-Through Concentration Example (svg_diagram)</text>
</g>
</svg>

### Hazard Overlay and Correlation

Spreading volume across nodes helps only if the nodes do not fail together. For two nodes whose disruption indicators are Bernoulli variables with the same annual probability $p$ and correlation $\rho$, the probability that both are disrupted in the same year is:

$$P(\text{both}) = p^{2} + \rho\,p\,(1-p)$$

**Example**

With $p = 0.05$:

| Correlation $\rho$ | $P(\text{both})$ |
| --- | --- |
| 0 (independent) | $0.0025$ |
| 0.6 (shared hazard) | $0.0025 + 0.6(0.05)(0.95) = 0.031$ |

Under strong correlation, simultaneous disruption is about 12.4 times more likely than independence would imply, so a nominal "dual source" can lose most of its protective value.

Practical sources of correlation to examine include:

- Shared seismic, flood or storm exposure
- A shared power grid or water basin
- A common regulator or trade regime
- Common logistics routes
- A shared sub-tier supplier or material origin
- Common ownership or financing

For portfolio-level assessment, the variance of total disruption loss across nodes is:

$$\mathrm{Var}(L) = \sum_{i}\sum_{j} \rho_{ij}\,\sigma_i\,\sigma_j$$

Here $\sigma_i$ is the standard deviation of loss attributable to node $i$ and $\rho_{ij}$ is the correlation between nodes $i$ and $j$. Concentrating on correlated nodes inflates the sum.

### Loss Quantification

A simplified expected annual loss attributable to node $k$ is:

$$\mathrm{EAL}_k = p_k \cdot s_k \cdot (1 - m_k) \cdot \max(0,\; \mathrm{TTR}_k - \mathrm{TTS}) \cdot r$$

| Symbol | Meaning |
| --- | --- |
| $p_k$ | Estimated annual probability of a disruptive event at node $k$ |
| $s_k$ | Look-through share of supply passing through node $k$ |
| $m_k$ | Fraction of the affected volume that can be re-sourced during the outage |
| $\mathrm{TTR}_k$ | Time to recover node $k$ or qualify an alternate (days) |
| $\mathrm{TTS}$ | Time the operation can survive on buffers (days) |
| $r$ | Revenue (or margin) per day that depends on the input (currency per day) |

**Example**

For Region X from the look-through example: $p = 0.05$, $s = 0.72$, $m = 0.25$, $\mathrm{TTR} = 60$ days, $\mathrm{TTS} = 20$ days and $r = 2{,}000{,}000$ USD per day.

$$\mathrm{EAL}_X = 0.05 \times 0.72 \times 0.75 \times 40 \times 2{,}000{,}000 = 2{,}160{,}000 \text{ USD}$$

**Output**

The expected annual loss attributable to Region X is about 2.16 million USD under these assumptions. This is a linear, single-event simplification: it ignores partial degradation, demand loss after the outage, multiple simultaneous events and tail severity. [Inference] Event probabilities and TTR values for deep-tier nodes are rarely observable, so in practice they are estimated from supplier surveys, historical events and expert judgment, and the result is better used to rank nodes than as a precise budget figure.

### Worked Multi-Dimension Assessment

The script below assigns every spend record five attributes (supplier, ultimate parent, country, hazard zone and material origin) and computes HHI, effective number and the top node per dimension. It then reports how much spend one shock to a single node would affect. The data is fictional.

**Example**

```python
from collections import defaultdict

RECORDS = [
    {"supplier": "Alpha",   "parent": "HoldCo1", "country": "CountryA", "zone": "Zone1", "material": "Ore1", "spend": 30},
    {"supplier": "Beta",    "parent": "HoldCo1", "country": "CountryB", "zone": "Zone2", "material": "Ore1", "spend": 20},
    {"supplier": "Gamma",   "parent": "GammaCo", "country": "CountryA", "zone": "Zone1", "material": "Ore1", "spend": 20},
    {"supplier": "Delta",   "parent": "DeltaCo", "country": "CountryC", "zone": "Zone2", "material": "Ore2", "spend": 15},
    {"supplier": "Epsilon", "parent": "EpsCo",   "country": "CountryC", "zone": "Zone3", "material": "Ore1", "spend": 10},
    {"supplier": "Zeta",    "parent": "ZetaCo",  "country": "CountryD", "zone": "Zone4", "material": "Ore3", "spend": 5},
]

DIMENSIONS = ["supplier", "parent", "country", "zone", "material"]


def shares_by(records, dim):
    totals = defaultdict(float)
    for r in records:
        totals[r[dim]] += r["spend"]
    grand = sum(totals.values())
    return {name: amount / grand for name, amount in totals.items()}


def hhi(shares):
    return sum(s * s for s in shares.values())


def exposed(records, dim, value):
    total = sum(r["spend"] for r in records)
    hit = sum(r["spend"] for r in records if r[dim] == value)
    return hit / total


if __name__ == "__main__":
    print("Concentration by dimension")
    for dim in DIMENSIONS:
        sh = shares_by(RECORDS, dim)
        top_name, top_share = max(sh.items(), key=lambda kv: kv[1])
        h = hhi(sh)
        print(f"{dim:<9} HHI={h:.3f} N_eff={1 / h:.2f} top={top_name} ({top_share:.0%})")

    print("Single-node shock scenarios")
    for dim, value in [("supplier", "Alpha"), ("parent", "HoldCo1"),
                       ("zone", "Zone1"), ("material", "Ore1")]:
        print(f"shock {dim}={value}: {exposed(RECORDS, dim, value):.0%} of spend affected")
```

**Output**

```text
Concentration by dimension
supplier  HHI=0.205 N_eff=4.88 top=Alpha (30%)
parent    HHI=0.325 N_eff=3.08 top=HoldCo1 (50%)
country   HHI=0.355 N_eff=2.82 top=CountryA (50%)
zone      HHI=0.385 N_eff=2.60 top=Zone1 (50%)
material  HHI=0.665 N_eff=1.50 top=Ore1 (80%)
Single-node shock scenarios
shock supplier=Alpha: 30% of spend affected
shock parent=HoldCo1: 50% of spend affected
shock zone=Zone1: 50% of spend affected
shock material=Ore1: 80% of spend affected
```

**Interpretation**

- **Apparent diversity.** At the legal-entity level the base looks diversified, with about 4.9 effective suppliers and a largest share of 30%.
- **Ownership aggregation.** Aggregating by ultimate parent raises the largest node to 50%, because Alpha and Beta share HoldCo1.
- **Geographic and hazard concentration.** Half of spend sits in one country and one hazard zone, so a single regional event has a comparable impact to losing the dominant parent.
- **Material dominance.** One ore origin feeds 80% of spend, giving only 1.5 effective origins. This is the binding constraint, and it is invisible in a Tier 1 spend report.
- **Model limits.** The script assumes each supplier draws its material from a single origin and treats spend as the measure of exposure. Results depend on these assumptions, and real networks require sourcing fractions and criticality weights.

### Assessment Workflow

```mermaid
flowchart TD
    A["Select critical products and parts"] --> B["Expand BOM across tiers"]
    B --> C["Tag each node: supplier, parent, site, hazard zone, route, material origin"]
    C --> D["Compute shares, HHI and N_eff per dimension"]
    D --> E["Look-through: propagate shares to deeper tiers"]
    E --> F["Overlay hazard and correlation data"]
    F --> G["Estimate TTS, TTR and expected loss"]
    G --> H{"Exceeds risk appetite limit?"}
    H -->|"Yes"| I["Mitigate: diversify, buffer, redesign, contract"]
    H -->|"No"| J["Monitor and refresh"]
    I --> J
    J --> B
```

### Risk Appetite and Limits

Concentration limits translate measurement into governance. The thresholds below are illustrative design heuristics, not industry standards. [Inference] Appropriate values depend on each firm's TTS, TTR, margin structure and risk tolerance.

| Dimension | Illustrative limit for critical parts | Escalation trigger |
| --- | --- | --- |
| Single supplier (by ultimate parent) | At most 50% of spend, with at least one pre-qualified alternate | Share above limit, or no qualified alternate |
| Single country | At most 40–50% of critical-part volume | Rising geopolitical or policy risk |
| Single hazard zone | At most 40% of volume without validated mitigation | New hazard data or a nearby event |
| Single material origin | At most 50% of volume, or a documented substitution plan | Origin has no secondary or alternate source |
| Single logistics chokepoint | At most 40% of inbound volume | Chokepoint disruption or capacity cuts |
| Effective number ($N_{\text{eff}}$) | At least 3 on any dimension | $N_{\text{eff}}$ below 2 on any dimension |
| SPOF parts | Zero unmitigated SPOFs on critical product lines | Any SPOF without a funded mitigation plan |

Limits are usually tiered by part criticality, so a commodity item may tolerate higher concentration than a safety-critical or long-lead component.

### Historical Cases

| Case | Concentration type | Pattern | Lesson |
| --- | --- | --- | --- |
| 2011 Thailand floods | Geographic and cluster | Flooding of industrial estates disrupted hard-disk-drive production, with Thailand widely reported to hold roughly a quarter of global output. | Clusters and hazard zones concentrate risk across suppliers. |
| 2021 Renesas Naka fire | Supplier and site | A fire at one microcontroller plant constrained automotive supply, and the plant was reported to hold a large share of automotive microcontroller capacity. | A single site can be a SPOF for an entire industry segment. |
| 2021 Texas winter storm | Geographic and shared utility | Power and petrochemical outages in one region halted several fabs and resin supply. | Shared grids and feedstocks link otherwise independent suppliers. |
| 2022 neon supply concerns | Material origin | Ukraine was widely reported to supply a large share of semiconductor-grade neon. Most chipmakers reported limited output impact, attributed to inventories and alternate sources. | Buffers and pre-qualified alternates can absorb origin shocks. |
| 2023–2024 Panama Canal restrictions | Logistics chokepoint | Drought limited transits and forced rerouting or delay. | Chokepoint dependence is a form of geographic concentration. |
| 2023–2024 Red Sea diversions | Logistics chokepoint | Carriers diverted around Africa, lengthening transit times and tightening capacity. | Route concentration affects lead time and cost across many suppliers. |
| Critical-mineral supply chains (ongoing) | Material stage and origin | Mining and especially refining of several critical minerals are reported to be dominated by a small number of countries. | Concentration often peaks at midstream processing. |

Case details are summarized at the level generally reported in public sources. Specific figures vary by source and year, so verify current values before using them in an assessment.

### Mitigation Architecture

| Lever | What it changes | Limitation |
| --- | --- | --- |
| Multi-sourcing with independence testing | Lowers supplier and ownership concentration | Only effective if alternates share no upstream node |
| Geographic diversification | Lowers country and hazard-zone share | Higher cost, longer qualification, possible quality variance |
| Regional or near-shore sourcing | Shortens lead time and reduces route exposure | May shift risk to local hazards and shrink scale benefits |
| Strategic inventory | Raises TTS for long-lead or SPOF items | Holding cost, obsolescence, working capital |
| Design flexibility and standardization | Allows alternate materials or interchangeable parts | Engineering time and requalification effort |
| Pre-qualified alternate lines | Cuts effective TTR | Qualification cost and idle capacity |
| Long-term contracts and capacity reservation | Secures allocation during shortages | Enforceability at deep tiers |
| Recycling and secondary supply | Adds a non-primary source of materials | Limited volume and quality constraints |
| Ownership stakes or vertical integration | Direct control over critical inputs | Capital intensity and added operational exposure |
| Insurance (for example contingent business interruption) | Transfers part of the financial loss | Coverage limits, exclusions and premiums; does not restore supply |
| Monitoring and early warning | Shortens detection time | Depends on data quality and sub-tier visibility |
| Governance | Embeds limits in sourcing approvals | Needs ownership, review cadence and exception handling |

#### Practical Assessment Checklist

1. Define critical products and rank parts by revenue dependence and substitution difficulty.
2. Expand the bill of materials to at least Tier 3 or the first commodity source for critical parts.
3. Tag each node with supplier, ultimate parent, country, hazard zone, logistics route and material origin.
4. Compute CR, HHI and $N_{\text{eff}}$ on every dimension, then apply look-through.
5. Test every "redundant" pair of suppliers for shared upstream nodes and correlated hazards.
6. Estimate TTS, TTR and expected loss, and rank nodes by loss per unit mitigation cost.
7. Set limits, assign owners and review the data on a fixed cadence.

### Trade-Offs and Common Pitfalls

- **Measuring only Tier 1.** A diversified supplier list can hide a single material origin or processing site.
- **Using legal entities instead of ultimate parents.** Ownership links turn apparent diversity into one decision-maker.
- **Treating country as the only geographic unit.** Hazard zones, clusters and routes often cross borders or sit inside one country.
- **Assuming diversification equals independence.** Correlated hazards and shared sub-tier nodes defeat it.
- **Using spend as a proxy for criticality.** A low-spend, sole-source part can halt an entire line.
- **Over-diversifying.** Splitting volume across too many sources can raise unit cost, dilute supplier leverage and add quality-management burden, and concentration with a strong strategic partner is sometimes the better choice.
- **Static snapshots.** Supplier relationships, sourcing fractions and hazard exposure change, so annual maps go stale.
- **Ignoring the customer side.** A supplier that depends on a single customer can fail financially when that customer's demand shifts.

**Conclusion**

Concentration risk in tiered networks is a multidimensional property. Geography, supplier and material concentration each need their own measurement, and each is amplified by hidden shared nodes and correlated hazards. Share-based metrics such as $\mathrm{CR}_k$, HHI and $N_{\text{eff}}$ show how exposed a firm is, while look-through propagation exposes where the exposure actually sits. Loss estimates built from probability, buffer and recovery time then show which concentrations are worth paying to reduce. Effective control combines deep-tier visibility, independence-tested redundancy, targeted buffers and design flexibility, backed by explicit limits and governance.

**Next Steps**

- Build a five-attribute node table for one critical product and reproduce the dimension-level HHI table.
- Extend the sourcing-fraction matrices to a second tier and compute multi-tier look-through exposure.
- Estimate TTS and TTR for the three most concentrated nodes and rank them by expected annual loss.

**Related Topics**

- Single points of failure and common-cause analysis
- Sub-tier visibility and multi-tier supplier mapping
- Cascading failures in multitier networks
- Hazard modeling and geospatial risk overlays
- Critical minerals and midstream processing risk
- Logistics chokepoints and route risk
- Dual sourcing and supplier qualification strategy
- Strategic inventory and buffer optimization
- Ultimate-parent and ownership mapping
- Supply chain stress testing and scenario analysis