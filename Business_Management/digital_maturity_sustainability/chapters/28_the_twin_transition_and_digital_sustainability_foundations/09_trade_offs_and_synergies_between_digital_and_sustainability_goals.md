## Trade Offs and Synergies between Digital and Sustainability Goals


### Overview and Context

The **twin transition** is the strategic idea, prominent in European Union policy, that digital transformation and ecological transformation should be pursued together. Its optimistic reading is that digital goals (connectivity, automation, data, artificial intelligence) and sustainability goals (decarbonization, resource efficiency, biodiversity, social equity) reinforce each other. In practice the two sets of goals interact in three ways:

- **Synergy:** progress on one goal helps the other.
- **Trade-off:** progress on one goal costs the other, at least in the short term or under particular conditions.
- **Neutral or independent:** no significant interaction.

Most real interventions are mixed. A single decision can be synergistic on one impact category, such as GHG emissions, and a trade-off on another, such as water, materials, or equity.

Several background concepts are used throughout:

- **Enabling effects** are changes in other sectors' emissions caused by applying digital technology.
- **Rebound effects** are the portion of expected savings lost when savings trigger extra consumption.
- **Embodied impact** is the environmental burden of manufacturing, transporting, and disposing of equipment, as opposed to its use-phase electricity.
- **Burden shifting** is the movement of an impact between life-cycle stages, regions, impact categories, or time periods, so that an apparent improvement is offset elsewhere.

**Key Points**

- Digital and sustainability goals are neither inherently aligned nor inherently opposed. Interactions are conditional on design, scale, energy mix, governance, and system boundary.
- A trade-off often appears only when more than one impact category is assessed. Carbon-only analysis can hide water, materials, biodiversity, and social effects.
- Efficiency-based synergies are fragile because rebound can absorb them. Absolute budgets and demand-side measures make synergies durable.
- Some of the most reliable synergies are "no-regret" practices: lean software, long device life, right-sized infrastructure, and data minimization usually reduce cost and environmental impact together.
- Some trade-offs are structural, for example high-availability redundancy versus resource use, or water-saving versus energy-saving cooling. These need explicit decisions with stated criteria, not optimization claims.
- Digital inclusion is part of the sustainability agenda, so reducing digital consumption indiscriminately can conflict with social goals. Sufficiency should target excess, not access.
- Governance tools (ratings, caps, procurement criteria, siting rules, reporting) shape which side of a trade-off wins by default.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| Interlinkage (interaction) | Causal relationship between two goals or targets, positive, negative, or neutral |
| Synergy | Interaction in which advancing one goal advances another |
| Trade-off | Interaction in which advancing one goal sets back another |
| Co-benefit | Secondary positive effect of an action taken for another primary purpose |
| Pareto improvement | Change that improves at least one objective without worsening any other |
| Pareto frontier | Set of options where no objective can be improved without worsening another |
| Dominated option | Option that is no better on any objective and worse on at least one compared with another option |
| Burden shifting | Displacement of an impact across stages, regions, categories, or time |
| Lock-in | Persistence of a technology, infrastructure, or practice that is costly to reverse |
| Nexus | Set of tightly coupled resource systems (for example energy, water, materials, and digital infrastructure) that must be analyzed jointly |
| Safe and just space | Region between a social floor (minimum standards of well-being) and an ecological ceiling (planetary limits) |
| Sufficiency corridor | Range between a minimum adequate level of service and a maximum level compatible with limits |
| Multi-criteria decision analysis (MCDA) | Family of methods for comparing options against several criteria, often with explicit weights |
| Sustainability rating or label | Standardized grade that makes the environmental performance of a product or facility comparable |
| Impact category | Dimension of environmental damage, such as climate change, water use, resource depletion, or biodiversity loss |

---

### Frameworks for Analyzing Interactions

#### SDG Interaction Scale

A well-known approach to scoring goal interactions (developed for the Sustainable Development Goals by the International Council for Science, 2017) uses a seven-point scale:

| Score | Label | Meaning |
| --- | --- | --- |
| +3 | Indivisible | One goal is inextricably linked to the other |
| +2 | Reinforcing | Progress on one aids the other |
| +1 | Enabling | Progress on one creates conditions for the other |
| 0 | Consistent | No significant interaction |
| −1 | Constraining | Progress on one sets conditions that limit the other |
| −2 | Counteracting | Pursuing one clashes with the other |
| −3 | Cancelling | Pursuing one rules out the other |

Vinuesa and colleagues (*Nature Communications*, 2020) applied an SDG-based assessment to artificial intelligence and reported that AI may enable a large majority of SDG targets (reported as 134 targets, about 79%) while also potentially inhibiting a substantial minority (reported as 59 targets, about 35%). The study also concluded that the evidence base for many of these links is thin and that governance is a key determinant. Figures are expert-assessment results, not measurements.

#### Three Orders of ICT Effects

The framework associated with Hilty and Aebischer classifies information and communication technology (ICT) effects into three orders:

1. **First-order (life-cycle) effects:** footprint of devices, networks, and data centers.
2. **Second-order (enabling) effects:** substitution, optimization, or induction in other sectors.
3. **Third-order (systemic) effects:** long-term structural and behavioral change, including rebound.

Trade-offs commonly arise because first-order effects are immediate and measurable, while second- and third-order effects are uncertain and delayed.

#### Planetary Boundaries and the Safe and Just Space

The doughnut model (Raworth) combines a social foundation and an ecological ceiling. For digital systems it frames two simultaneous constraints:

- a **floor**: adequate access to connectivity, devices, skills, and essential digital services;
- a **ceiling**: absolute limits on energy, materials, water, and emissions attributable to digital systems.

Trade-offs then become questions about *where* within the corridor a decision places the system, and for whom.

#### Types of Burden Shifting

| Shift | Example in digital systems |
| --- | --- |
| Across life-cycle stages | Efficient hardware reduces use-phase energy but raises embodied emissions from replacement |
| Across impact categories | Evaporative cooling lowers electricity use but increases water consumption |
| Across regions | Routing workloads to low-carbon grids moves water, land, and grid-stress effects to other places |
| Across time | Short-term efficiency now locks in infrastructure that is hard to decommission later |
| Across actors | Optimizing a service shifts cost and energy to users' devices or to suppliers |
| Across sectors | Optimization helps a fossil fuel producer's economics and raises emissions elsewhere |

---

### Mathematical Foundations

#### Multi-Impact Net Effect

For impact category $k$ (climate change, water use, materials, and so on), the net change from a digital intervention is:

$$\Delta I_k=\Delta I_k^{op}+\Delta I_k^{emb}+\Delta I_k^{enable}+\Delta I_k^{sys}$$

where the terms are operational, embodied, enabling, and systemic effects. A **trade-off exists whenever $\Delta I_k$ has opposite signs across categories**, and a **synergy** exists when all categories improve. Evaluating a single category can therefore misclassify a trade-off as a synergy.

#### Multi-Objective Formulation

Let a decision vector $x$ be evaluated by objectives $f_1(x),\dots,f_m(x)$ to be minimized (for example carbon, water, cost, latency). Option $a$ **dominates** option $b$ if:

$$f_i(a)\le f_i(b)\ \ \forall i\quad\text{and}\quad f_j(a)<f_j(b)\ \text{for at least one } j$$

The Pareto frontier is the set of non-dominated options. Choosing among them requires value judgments such as weights or thresholds, which cannot be derived from the data alone.

Two common scalarizations are:

$$\min_x \sum_{i}w_i\,f_i(x)\quad\text{(weighted sum)}$$



$$\min_x f_1(x)\ \ \text{subject to}\ \ f_i(x)\le \varepsilon_i\ \ \forall i\ne1\quad(\varepsilon\text{-constraint})$$

The $\varepsilon$-constraint form fits sustainability well because ecological ceilings can be expressed as hard constraints, rather than being traded away against other objectives through weights.

#### Compatibility of a Digital Goal with an Absolute Budget

Let $S$ be service volume, $\iota$ resource use per unit of service, and $B$ an absolute resource budget. A digital goal requires $S\ge S_{min}$, and a sustainability goal requires $S\iota\le B$. The two goals are compatible only if:

$$\iota\le\frac{B}{S_{min}}$$

For a target service growth ratio $\sigma=S_1/S_0$ and a target budget ratio $\beta=B_1/B_0$ (where $\beta<1$ means a reduction), the required change in intensity over $n$ years is:

$$\frac{\iota_1}{\iota_0}=\frac{\beta}{\sigma},\qquad g_\iota=\left(\frac{\beta}{\sigma}\right)^{1/n}-1$$

**Example (hypothetical numbers):** If service volume must double ($\sigma=2$) while resource use falls 10% ($\beta=0.9$) over 6 years, intensity must fall by 55% in total, about 12.5% per year. Whether sustained improvement at that rate is achievable depends on technical limits and is not guaranteed.

#### Embodied versus Operational Trade-off

For a device with embodied impact $M$, service life $L$ years, and annual use-phase impact $U$, annualized footprint is:

$$F(L)=\frac{M}{L}+U$$

Replacing a working device with a more efficient one pays off only if:

$$U_{old}-U_{new}>\frac{M_{new}}{L_{new}}$$

For equipment dominated by manufacturing (many consumer devices), the condition is rarely met on efficiency grounds. For high-load, always-on equipment, replacement can pay back sooner.

#### Cooling: Carbon and Water Together

Let $E_{IT}$ be IT energy, $PUE$ the Power Usage Effectiveness (ratio of total facility energy to IT energy), $WUE_{site}$ the on-site water use per unit of IT energy, $EWIF$ the electricity water intensity factor (litres consumed per kWh of electricity generated), and $CI$ the grid carbon intensity. Then:

$$C=E_{IT}\cdot PUE\cdot CI$$



$$W=E_{IT}\cdot WUE_{site}+E_{IT}\cdot PUE\cdot EWIF$$

The second term of $W$ is indirect water use embedded in electricity. Evaporative cooling typically lowers $PUE$ while raising $WUE_{site}$, so carbon and water can move in opposite directions. The relative size of the effect depends strongly on $CI$ and $EWIF$, which differ by region and grid mix. Coefficients here are illustrative.

---

### Synergies: Where Digital Goals Support Sustainability

| Domain | Synergy | Mechanism | Conditions for realization |
| --- | --- | --- | --- |
| Energy systems | Integration of variable renewables, demand response, grid optimization | Sensing, forecasting, and control improve balancing | Grid regulation, storage, market design; added devices must not outweigh savings |
| Buildings and industry | Lower energy use per unit of service | Building management, process control, predictive maintenance | Measured savings, capacity retirement, avoidance of comfort and output take-back |
| Circular economy | Longer product life, reuse, and recycling | Product tracking, digital product passports, repair information, resale platforms | Open data standards, design for repair, adoption by actors |
| Environmental monitoring | Better detection and enforcement | Remote sensing, sensors, and analytics for deforestation, methane leaks, water quality | Action must follow detection; data quality and access |
| Water management | Lower losses | Smart metering, leak detection, irrigation optimization | Savings are sensitive to pricing and use patterns |
| Adaptation and resilience | Earlier warning and better planning | Weather and climate modeling, early-warning systems | Last-mile delivery and trust |
| Social inclusion | Wider access to health, education, finance, and public services | Connectivity, e-government, telehealth, digital public infrastructure | Affordability, accessibility, skills, and trust |
| Transparency and accountability | Verifiable claims and supply-chain traceability | Reporting platforms, open data, traceability | Standardized methods and independent assurance |
| Science and innovation | Faster discovery of low-carbon materials and designs | Machine learning, simulation | Compute footprint must be counted; discovery must be deployed |

#### Intra-Digital Co-benefits

Several sustainability practices also improve conventional digital quality attributes, which makes them synergies within the digital domain itself:

| Practice | Sustainability benefit | Co-benefit for digital goals |
| --- | --- | --- |
| Lean front-end and smaller page weight | Lower data transfer and device load | Faster loading, better accessibility on weak networks, lower cost |
| Data minimization and retention limits | Less storage and processing | Lower breach exposure, simpler compliance, better privacy |
| Right-sizing and removing idle resources | Lower energy and embodied impact | Lower cloud cost, simpler operations |
| Long software support and backward compatibility | Longer device life | Lower cost for users, wider device compatibility |
| Efficient algorithms and caching | Less compute | Lower latency, higher throughput |
| Fiber instead of copper or mobile for fixed access, where feasible | Often lower energy per transferred byte | Higher capacity and reliability (energy-per-byte comparisons vary by technology and context) |

---

### Trade-offs: Where Digital and Sustainability Goals Conflict

| Trade-off | Digital goal | Sustainability goal | Mechanism of conflict | Typical mitigation |
| --- | --- | --- | --- | --- |
| Compute growth versus energy and carbon | Scale AI and cloud services | Absolute emissions and energy reduction | Demand growth can exceed efficiency gains | Absolute budgets, smallest adequate model, demand management, clean power additionality |
| Cooling: energy versus water | High-density compute | Low water use and low energy use | Evaporative cooling saves electricity and uses water | Siting by water stress, closed-loop or dry cooling, reclaimed water, reporting of both metrics |
| Hardware refresh versus embodied emissions | Performance and efficiency | Lower lifecycle emissions and e-waste | New hardware carries embodied burdens | Life extension, refurbishment, replace only when the lifecycle balance favors it |
| Connectivity and device expansion versus materials | Universal access, IoT | Resource conservation, human rights and biodiversity in mining | More devices and networks need critical raw materials | Shared devices, repairability, recycling, responsible sourcing |
| High availability versus resource use | Near-continuous uptime | Resource sufficiency | Redundancy and replication multiply capacity | Tiered availability targets matched to actual need |
| Performance and rich media versus bandwidth | Low latency, high resolution | Lower data transfer and energy | Defaults drive traffic | Lean defaults with opt-up, performance budgets |
| Data abundance versus minimization | Analytics, AI training, personalization | Lower storage and compute, privacy | Collecting more data raises storage, transfer, and processing | Necessity tests, retention limits, synthetic or sampled data where valid |
| Security and compliance versus storage | Long log retention, forensics, auditability | Smaller data footprint | Retention duties and security logging increase stored volume | Tiered retention, compression, cold storage, aligning policies with legal minimums |
| Sovereignty and localization versus scale efficiency | Data residency, regional capacity | Efficient utilization | Fragmented capacity lowers utilization and multiplies facilities | Federated models, shared infrastructure, residency only where required |
| Carbon-aware geographic shifting versus latency and local effects | Fast response, locality | Lower marginal emissions | Workloads move away from users and may stress grids or water elsewhere | Shift only flexible workloads, consider marginal emissions and local constraints |
| Edge computing versus device proliferation | Low latency, less backhaul | Fewer devices, high utilization | Many small nodes with low utilization have embodied impacts | Selective edge deployment, shared edge platforms |
| Blockchain and consensus design versus energy | Trustless transparency | Low energy | Proof-of-work consensus uses energy tied to reward value | Choose energy-light consensus or avoid distributed ledgers when unnecessary |
| Automation and optimization versus rebound | Efficiency and cost reduction | Absolute reduction | Cheaper operation increases volume | Pair optimization with caps and capacity retirement |
| Data center growth versus local environment | Digital capacity | Land, grid stability, heat, noise, community acceptance | Large facilities strain grids, water, and land | Siting rules, grid-connection conditions, waste heat reuse, community engagement |
| Speed to market versus life-cycle thinking | Fast release cycles | Durable design | Short cycles discourage repairability and long support | Ecodesign requirements, support-duration commitments |

[Inference] Many of these trade-offs are not purely technical. They reflect different priorities (reliability, speed, privacy, environmental limits), so the right balance is a governance decision informed by data.

---

### Illustrative Interaction Matrix

The matrix below is **illustrative expert judgment** and not an empirical result. Ratings use the −3 to +3 scale, where a range reflects conditionality: the lower value applies to poorly governed or unconstrained deployment and the higher value to well-designed deployment with limits.

| Digital goal | Climate | Energy | Resources and circularity | Water | Biodiversity and land | Equity and inclusion |
| --- | --- | --- | --- | --- | --- | --- |
| Universal connectivity | −1 to +1 | −1 to +1 | −1 to +1 | 0 | −1 to 0 | +1 to +3 |
| Digital skills and public digital services | 0 to +1 | 0 | 0 to +1 | 0 | 0 | +2 to +3 |
| Cloud adoption and consolidation | −1 to +2 | −1 to +2 | −1 to +1 | −2 to 0 | −1 to 0 | 0 to +1 |
| Large-scale AI deployment | −2 to +2 | −2 to +1 | −2 to +1 | −2 to 0 | −2 to +1 | −2 to +2 |
| Open data and interoperability | 0 to +2 | 0 to +1 | 0 to +2 | 0 to +1 | 0 to +2 | 0 to +2 |
| Industrial digitalization and automation | −1 to +2 | −1 to +2 | −1 to +2 | 0 to +1 | −1 to +1 | −2 to +1 |
| Cybersecurity and resilience | 0 | −1 to 0 | −1 to 0 | 0 | 0 | 0 to +2 |
| Data sovereignty and localization | −1 to 0 | −1 to 0 | −1 to 0 | −1 to 0 | −1 to 0 | 0 to +1 |

The ranges are wide on purpose. They signal that governance and design, not the technology label, determine the outcome.

---

### Policy and Regulatory Context

Specific obligations, thresholds, and dates change over time and vary by jurisdiction, so consult current legal texts.

#### European Union

| Instrument | Relevance to trade-offs and synergies |
| --- | --- |
| Digital Decade Policy Programme 2030 (Decision (EU) 2022/2481) | Sets digital targets such as basic digital skills for most adults, gigabit connectivity, 5G coverage, and deployment of climate-neutral edge nodes; digital expansion goals sit alongside climate objectives |
| Recast Energy Efficiency Directive (Directive (EU) 2023/1791) and data center reporting | Requires larger data centers to report energy, water, and related indicators |
| Draft Delegated Regulation on a data center rating scheme | On 2 July 2026 the European Commission published a revised draft establishing a mandatory EU-wide sustainability rating scheme and electronic label for data centres, supplementing the recast Energy Efficiency Directive. The proposal grades each reporting data centre from A to G on separate energy and water scales. The scheme is expected to apply from 15 August 2027, when the first labels would be generated. |
| Minimum performance rules | The Commission stopped short of imposing hard ceilings on energy or water use for now, with minimum performance rules expected only from 2027, and enforcement largely rests with Member States. |
| Proposed Cloud and AI Development Act | It is reported to aim at tripling EU data centre capacity within five to seven years through simpler permitting and possible state aid conditioned on energy and water efficiency. The Commission says it will use the ratings to assess sustainability under that act. |
| Ecodesign for Sustainable Products Regulation (Regulation (EU) 2024/1781) and Right to Repair Directive (Directive (EU) 2024/1799) | Durability, repairability, and lifetime requirements that act on hardware trade-offs |
| Critical Raw Materials Act (Regulation (EU) 2024/1252) | Addresses supply and sourcing of materials used in digital hardware |
| EU Taxonomy, Corporate Sustainability Reporting Directive | Classification and disclosure frameworks that touch data centers and digital activities [sustainability labelling for european data centres +5](https://sustainablefutures.linklaters.com/post/102ne37/sustainability-labelling-for-european-data-centres) |

The EU data center case shows a typical tension: the same package pursues capacity growth for digital competitiveness and conditions or ratings for sustainability. Data quality is a practical constraint, since only about one third of operators had submitted complete data on energy, water, renewable sourcing, and heat reuse. Heat reuse is a concrete untapped synergy: a July 2025 Commission technical report found that only about 1.9% of data centre heat in the EU is reused. [dig](https://dig.watch/updates/cloud-and-ai-growth-fuels-eu-push-for-greener-data-centres)[jonesday](https://www.jonesday.com/en/insights/2026/06/green-data-centers-pioneering-energy-efficiency-and-sustainability-in-the-eu)

#### Global

- The **UN Global Digital Compact** (2024) includes commitments that touch on environmentally sustainable digital technologies, e-waste, and digital inclusion alongside connectivity goals. Check the current text for specific wording.
- The **International Telecommunication Union** reports that billions of people remain offline (approximately 2.6 billion in 2024) [Unverified for current edition], which anchors the inclusion side of the corridor.
- Other jurisdictions are adopting their own data center siting, reporting, and grid-connection rules, with differing weight on energy, water, and growth.

---

### Visual Models

#### Classifying and Resolving an Interaction

```mermaid
flowchart TD
    A["Digital intervention or goal"] --> B["Assess across impact categories<br/>(climate, energy, water, materials, biodiversity, equity)"]
    B --> C["Assess across life-cycle stages, regions, and time"]
    C --> D{"All categories improve?"}
    D -- "Yes" --> E["Synergy<br/>(verify rebound and scale)"]
    D -- "No, some worsen" --> F["Trade-off"]
    D -- "No significant change" --> G["Neutral"]
    F --> H{"Can design change<br/>make it a Pareto improvement?"}
    H -- "Yes" --> I["Redesign<br/>(heat reuse, dry cooling, lean defaults)"]
    H -- "No" --> J["Explicit decision with<br/>hard limits and stated weights"]
    I --> K["Monitor absolute outcomes"]
    J --> K
    E --> K
```

#### Navigating a Trade-off in an Organization

```mermaid
flowchart LR
    A["Define digital goal<br/>and minimum service level"] --> B["Define ecological ceilings<br/>(energy, carbon, water, materials)"]
    B --> C["Generate options"]
    C --> D["Quantify options on all criteria<br/>(multi-impact life cycle view)"]
    D --> E["Remove dominated options"]
    E --> F["Apply hard constraints<br/>(epsilon-constraints)"]
    F --> G["Choose among remaining options<br/>with documented weights"]
    G --> H["Mitigate residual harms<br/>and record the decision"]
    H --> I["Review outcomes on a schedule"]
    I --> C
```

#### Cooling Trade-off Across Grids

The chart shows evaporative cooling relative to dry cooling (index, dry cooling = 100) using the hypothetical parameters from the worked example.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 430" width="680" height="430" role="img" aria-labelledby="ct_title ct_desc">
<title id="ct_title">Evaporative versus Dry Cooling: Carbon and Water Trade-off (svg_diagram)</title>
<desc id="ct_desc">Grouped bar chart of evaporative cooling relative to dry cooling, index 100. Fossil-heavy grid: carbon 85.2, water 146.4. Low-carbon grid: carbon 85.2, water 306.5.</desc>
<text x="340" y="28" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">Evaporative versus Dry Cooling: Carbon and Water Trade-off (svg_diagram)</text>
<rect x="190" y="44" width="12" height="12" fill="#2e9e6b" />
<text x="208" y="54" font-size="12" font-family="sans-serif" fill="currentColor">Carbon (kg CO2e)</text>
<rect x="370" y="44" width="12" height="12" fill="#3b82c4" />
<text x="388" y="54" font-size="12" font-family="sans-serif" fill="currentColor">Water (litres)</text>
<line x1="60" y1="330" x2="640" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="260" x2="640" y2="260" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<text x="636" y="254" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">Dry cooling = 100</text>
<rect x="110" y="270.36" width="60" height="59.64" fill="#2e9e6b" />
<rect x="180" y="227.52" width="60" height="102.48" fill="#3b82c4" />
<rect x="370" y="270.36" width="60" height="59.64" fill="#2e9e6b" />
<rect x="440" y="115.45" width="60" height="214.55" fill="#3b82c4" />
<text x="140" y="346" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Carbon</text>
<text x="140" y="360" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">85.2</text>
<text x="210" y="346" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Water</text>
<text x="210" y="360" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">146.4</text>
<text x="400" y="346" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Carbon</text>
<text x="400" y="360" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">85.2</text>
<text x="470" y="346" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Water</text>
<text x="470" y="360" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">306.5</text>
<text x="175" y="382" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Fossil-heavy grid</text>
<text x="175" y="396" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(CI 0.40, EWIF 2.0)</text>
<text x="435" y="382" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Low-carbon grid</text>
<text x="435" y="396" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(CI 0.05, EWIF 0.5)</text>
<text x="340" y="420" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Hypothetical parameters: evaporative PUE 1.15, WUE 1.8; dry PUE 1.35, WUE 0.1</text>
</svg>

---

### Worked Example: Cooling Trade-off, Compatibility Requirement, and Pareto Screening

The script uses hypothetical coefficients. It computes carbon and water for two cooling designs on two grids, calculates the intensity improvement required to reconcile service growth with an absolute budget, and screens options for Pareto dominance.

**Example**

```python
def site_metrics(pue, wue_site, ewif, ci, it_kwh=1000.0):
    """Returns (facility kWh, kg CO2e, litres of water) for it_kwh of IT energy."""
    energy = it_kwh * pue
    carbon = energy * ci
    water = it_kwh * wue_site + energy * ewif
    return energy, carbon, water


def required_intensity_change(service_ratio, budget_ratio, years):
    ratio = budget_ratio / service_ratio
    return ratio - 1, ratio ** (1 / years) - 1


def pareto_front(options):
    """options: name -> tuple of objectives to minimise. Returns (front, dominated)."""
    front, dominated = [], []
    for name, vals in options.items():
        is_dominated = any(
            all(o <= v for o, v in zip(other, vals)) and any(o < v for o, v in zip(other, vals))
            for other_name, other in options.items() if other_name != name
        )
        (dominated if is_dominated else front).append(name)
    return front, dominated


if __name__ == "__main__":
    grids = {"fossil-heavy grid": (0.40, 2.0), "low-carbon grid": (0.05, 0.5)}
    designs = {"evaporative": (1.15, 1.8), "dry": (1.35, 0.1)}

    print(f"{'grid':<18}{'design':<13}{'kWh':>8}{'kgCO2e':>9}{'water_L':>9}")
    for g, (ci, ewif) in grids.items():
        res = {}
        for d, (pue, wue) in designs.items():
            res[d] = site_metrics(pue, wue, ewif, ci)
            e, c, w = res[d]
            print(f"{g:<18}{d:<13}{e:>8.0f}{c:>9.1f}{w:>9.0f}")
        saved = res["dry"][1] - res["evaporative"][1]
        extra = res["evaporative"][2] - res["dry"][2]
        print(f"{g}: evaporative saves {saved:.1f} kg CO2e ({saved / res['dry'][1]:.1%}) "
              f"but uses {extra:.0f} L more water ({extra / res['dry'][2]:+.1%}); "
              f"{extra / saved:.0f} L per kg CO2e")

    print()
    print(f"{'service x':>12}{'intensity':>14}{'per year':>14}")
    for sr in (1.5, 2.0, 3.0):
        total, annual = required_intensity_change(sr, 0.9, 6)
        print(f"{sr:>12.1f}{total:>14.1%}{annual:>14.1%}")

    # objectives: (kg CO2e, litres of water, latency in ms)
    options = {
        "A": (460.0, 4100.0, 20.0),
        "B": (540.0, 2800.0, 20.0),
        "C": (57.5, 2375.0, 80.0),
        "D": (67.5, 775.0, 80.0),
        "E": (520.0, 4600.0, 20.0),
    }
    front, dominated = pareto_front(options)
    print()
    print("Non-dominated:", ", ".join(front))
    print("Dominated:", ", ".join(dominated))
```

**Output**

Values are approximate and formatting may differ slightly.



```
grid              design            kWh   kgCO2e  water_L
fossil-heavy grid evaporative      1150    460.0     4100
fossil-heavy grid dry              1350    540.0     2800
fossil-heavy grid: evaporative saves 80.0 kg CO2e (14.8%) but uses 1300 L more water (+46.4%); 16 L per kg CO2e
low-carbon grid   evaporative      1150     57.5     2375
low-carbon grid   dry              1350     67.5      775
low-carbon grid: evaporative saves 10.0 kg CO2e (14.8%) but uses 1600 L more water (+206.5%); 160 L per kg CO2e

   service x     intensity      per year
         1.5        -40.0%         -8.2%
         2.0        -55.0%        -12.5%
         3.0        -70.0%        -18.2%

Non-dominated: A, B, C, D
Dominated: E
```

**Interpretation.** In both grids evaporative cooling cuts carbon by the same relative amount (about 15%) because the difference comes from PUE. Water behaves very differently. On the low-carbon grid, indirect water per kWh is lower, so the on-site water term dominates and the relative water penalty is much larger. The absolute carbon saving also shrinks, so the water cost per kilogram of avoided CO2e rises from about 16 L to about 160 L. A carbon-only analysis would favor evaporative cooling in both cases, and a water-only analysis would favor dry cooling in both. Neither is a Pareto improvement, so the choice depends on local water stress and carbon priorities. In the required-intensity calculation, doubling service volume while cutting resource use by 10% over six years needs intensity to fall by about 12.5% per year, and tripling it needs about 18.2% per year. In the screening step, option E is dominated by option A, while options A through D each win on at least one objective and remain on the frontier. All inputs are hypothetical and illustrative.

---

### Patterns That Convert Trade-offs into Synergies

| Pattern | How it works | Caveat |
| --- | --- | --- |
| Waste heat reuse | Data center heat supplies district heating or industrial processes, turning a waste stream into a resource | Needs nearby heat demand, suitable temperature, and investment; EU reuse rates remain low |
| Flexible, grid-supportive load | Shiftable workloads follow renewable supply and can support grid balancing | Shifting is not reduction; marginal emissions, latency, and local grid effects matter |
| Clean power with additionality | Procuring new low-carbon supply matched closely in time and place | Annual matching can hide hourly gaps; quality of claims varies |
| Hardware life extension and second life | Refurbish, redeploy, and repair before buying new | Security and performance limits for very old equipment |
| Right-sizing and consolidation | Higher utilization lowers energy and embodied burden per unit of work | Keep headroom for resilience |
| Frugal-by-design products | Lean software and data practices lower footprint and improve speed and access | Requires product ownership of budgets |
| Water-aware siting and cooling choice | Pick cooling technology and location by local water stress and grid mix | Requires site-level data on water and carbon |
| Tiered reliability | Match availability targets to the criticality of each service | Needs honest classification of services |
| Shared and open infrastructure | Shared platforms and open standards avoid duplicate systems | Governance and trust requirements |
| Capacity retirement after optimization | Remove freed capacity instead of reallocating it by default | Requires organizational commitment |
| Procurement criteria | Repairability, support duration, efficiency, and reporting are required of suppliers | Needs verification mechanisms |

---

### Methods and Tools for Navigating Trade-offs

| Method | Purpose | Strength | Limitation |
| --- | --- | --- | --- |
| Multi-impact life cycle assessment (LCA) | Quantify several impact categories across life-cycle stages | Reveals burden shifting | Data intensive; boundaries and allocation affect results |
| Prospective or consequential LCA | Model future technology and market-mediated effects | Captures system responses | Assumption heavy |
| Multi-criteria decision analysis | Compare options against several criteria and weights | Makes value judgments explicit | Results depend on weights; need sensitivity testing |
| Pareto analysis | Identify non-dominated options | Does not require weights | Does not choose among frontier options |
| Epsilon-constraint or threshold approach | Treat ecological limits as hard constraints | Prevents trading away ceilings | Requires defensible thresholds |
| SDG interaction mapping | Score synergies and trade-offs between goals | Broad, structured view | Expert judgment; context dependence |
| Scenario analysis | Explore pathways under different adoption and policy assumptions | Handles uncertainty | Scenarios are not forecasts |
| Planetary boundary and local carrying-capacity assessment | Relate impacts to limits | Anchors decisions in absolute terms | Boundary values and downscaling are contested |
| Participatory and stakeholder processes | Surface local concerns such as siting, equity, and access | Improves legitimacy | Time and facilitation cost |
| Technology assessment and impact assessments | Anticipate systemic consequences | Considers non-technical effects | Qualitative; resource intensive |

#### Design Principles

1. **Assess more than one impact category** before declaring a synergy.
2. **Use absolute ceilings as constraints**, and keep weights for choices within them.
3. **Test for burden shifting** across stages, regions, actors, and time.
4. **Protect the floor.** Preserve adequate access and participation when limiting excess.
5. **Prefer reversible choices** where uncertainty is high, to limit lock-in.
6. **Document decisions** with criteria, weights, assumptions, and review dates.
7. **Verify with measured outcomes** after deployment and revise.

#### Illustrative Trade-off Decision Record

The structure below is illustrative. All values are placeholders.

```yaml
tradeoff_decision_record:
  id: "dc-cooling-001"
  decision: "Select cooling design for a new compute hall"
  digital_goal: {metric: "capacity_kw", minimum: 2000, availability_target: "99.9%"}
  hard_constraints:
    water_litres_per_kwh_it_max: 1.0     # example ceiling, set from local water stress
    carbon_kg_per_year_max: "set from site budget"
  options:
    - {name: "evaporative", pue: 1.15, wue_site: 1.8}
    - {name: "dry", pue: 1.35, wue_site: 0.1}
    - {name: "closed-loop hybrid", pue: 1.25, wue_site: 0.5}
  criteria_weights: {carbon: 0.4, water: 0.4, cost: 0.2}   # documented and sensitivity-tested
  burden_shifting_check: ["indirect water in electricity", "embodied emissions of chillers", "local grid stress"]
  residual_harms_and_mitigation: ["reclaimed water use", "waste heat offtake agreement"]
  reporting: ["PUE", "WUE", "energy reuse factor", "carbon usage effectiveness"]
  review_date: "12 months after commissioning"
```

---

### Metrics for Digital Sustainability Interactions

Intensity metrics should be paired with absolute metrics and with a service-level or access metric, so a gain on one dimension cannot hide a loss on another.

| Dimension | Intensity metric | Paired absolute or service metric |
| --- | --- | --- |
| Facility energy | Power Usage Effectiveness (PUE) | Total facility energy and IT load |
| Facility water | Water Usage Effectiveness (WUE) | Total water withdrawal and consumption; local water stress |
| Carbon | Carbon Usage Effectiveness (CUE); emissions per request | Total emissions (location-based and market-based) |
| Heat reuse | Energy reuse factor (ERF) | Heat delivered in absolute terms |
| Hardware | Embodied emissions per device-year | Devices purchased per year; median device age |
| Software service | Energy per request; Software Carbon Intensity | Total requests and total energy |
| AI | Energy per inference | Total inferences and accelerator-hours |
| Reliability | Availability and latency | Provisioned capacity and redundancy overhead |
| Inclusion | Share of population with affordable access | Number of people offline; device affordability |
| Data | Cost per GB stored | Total stored volume and share unused |

The ISO/IEC 30134 series defines several facility metrics (PUE, WUE, ERF, CUE and others). Check the current editions for definitions and boundaries.

---

### Illustrative Cases

| Case | Apparent synergy | Hidden trade-off | Resolution pattern |
| --- | --- | --- | --- |
| Cloud migration | Higher utilization and efficient hyperscale facilities | Sprawl, zombie resources, workload growth | Inventory and ownership tags, quotas, decommissioning |
| Streaming default resolution | Better user experience | Higher data transfer and larger screens | Lean defaults with opt-up; device-aware defaults |
| Remote work | Fewer commutes | Home energy, longer-distance housing, extra leisure travel | Measure net effects; support local services and transit |
| AI-assisted building control | Lower energy per square meter | Added sensors and compute; comfort take-back | Measure savings; right-size models; include device embodied impact |
| Data center in a cold climate | Lower cooling energy | Local grid stress; heat not reused; community impact | Grid conditions, heat offtake, transparent reporting |
| Data center in a water-stressed region with solar supply | Low-carbon power | High local water use if evaporative cooling is used | Dry or closed-loop cooling, reclaimed water |
| Universal connectivity program | Inclusion benefits | Device manufacturing and e-waste | Shared access, durable and repairable devices, take-back |
| Always-on high availability for non-critical services | Fewer outages | Duplicate capacity | Tiered availability targets |

---

### Limitations and Uncertainty

- Interaction scores and matrices rely on expert judgment and context, so they are structured hypotheses, not measurements.
- Quantities such as electricity water intensity, carbon intensity, and PUE vary by site, season, and grid mix. Values in the examples are hypothetical.
- Estimates of ICT sector emissions, data center demand, and e-waste differ across studies and are revised periodically.
- Policy instruments in this area are changing quickly. Some details above come from draft texts and secondary legal summaries, so verify against current official publications.
- Measuring synergies requires counterfactuals that are not observed, so reported benefits often carry large uncertainty.
- Behavior of production systems under trade-off mitigations may vary with architecture, regulation, user population, and organizational incentives.
- Weights in multi-criteria methods encode value judgments. Different stakeholders can reasonably reach different rankings.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Digital and green goals automatically reinforce each other." | Interactions are conditional. Synergies need design, limits, and measurement |
| "If carbon falls, the intervention is sustainable." | Water, materials, biodiversity, and social effects can move the other way |
| "A more efficient system is always a net win." | Efficiency can induce more demand, and new hardware has embodied impact |
| "Trade-offs mean we must choose between digital progress and the environment." | Many options are Pareto improvements, and the frontier is often wider than assumed |
| "Reducing digital use is always the sustainable choice." | Excess and waste should be reduced, while adequate access supports social goals |
| "Renewable-powered data centers remove the trade-off." | Embodied impacts, water, land, grid stress, and demand growth remain |
| "Moving workloads to low-carbon regions is purely beneficial." | It can shift water, land, and grid effects, and may add latency and data transfer |
| "Ratings and labels solve the problem." | Labels improve transparency, but outcomes depend on thresholds, enforcement, and data quality |

---

**Conclusion**

Digital and sustainability goals interact through both synergies and trade-offs, and the sign of the interaction depends on the impact category, life-cycle stage, region, scale, and governance. Credible practice assesses several impact categories at once, tests for burden shifting, treats ecological ceilings as constraints and social access as a floor, and records value judgments openly. Many trade-offs can be softened by design patterns such as heat reuse, lean defaults, hardware longevity, right-sizing, tiered reliability, and water-aware siting. Others are structural and require explicit decisions backed by measured outcomes. Policy tools such as ratings, minimum performance rules, procurement criteria, and reporting shape which side prevails by default, so their design and enforcement are central to making the twin transition deliver on both goals.

**Related Topics**

- Rebound effects and the Jevons Paradox in digital systems
- Dematerialization, decoupling, and digital sufficiency
- Digital sobriety and frugal computing
- Enabling effects and avoided emissions in ICT
- Life cycle assessment of ICT and embodied emissions
- Data center sustainability metrics (PUE, WUE, ERF, CUE) and rating schemes
- Water-energy-carbon nexus in cloud and AI infrastructure
- Carbon-aware computing and marginal versus average emissions
- Critical raw materials, e-waste, and circular electronics
- Digital inclusion and sustainable consumption corridors
- Multi-criteria decision analysis and Pareto analysis for technology choices
- SDG interlinkages and AI governance