## Geographic Concentration and Chokepoints


### Overview

Geographic concentration describes the degree to which a supply chain stage, capability, or input is performed in a small number of places. A **chokepoint** is a node, route, or resource whose disruption, restriction, or loss would impair a disproportionate share of downstream output, and for which fast substitution is difficult. In semiconductor and electronics supply chains, the two ideas reinforce each other: a stage that is geographically clustered is more likely to be a chokepoint, and a chokepoint located in a single region inherits that region's physical, political, and infrastructure risks.

The structure arises from several forces: economies of scale, learning-curve advantages, deep local ecosystems of suppliers and skilled labor, government incentives, and the extreme capital and know-how requirements of leading-edge manufacturing. These are the same forces that make the industry efficient. The result is a network that is highly productive in normal conditions and fragile to correlated shocks.

This reference covers the types of concentration, how to measure it, where it appears across the electronics value chain, the hazard categories that turn concentration into realized risk, analytical methods for identifying and quantifying chokepoints, and mitigation architectures.

**Key Points**

- Concentration appears at multiple levels: country, region, city or industrial cluster, individual site, and individual machine or process line.
- Chokepoints are defined by the combination of **concentration**, **criticality**, and **substitution difficulty**, not by concentration alone.
- Correlated hazards (earthquake, drought, power failure, export control, conflict) turn site-level concentration into system-level exposure.
- Specific market shares and locations change over time, so any figure used in analysis must be verified against current data.
- Mitigation works through diversification, buffering, redundancy, design flexibility, and visibility, and each carries cost and has limits.

### Terminology Refresher

| Term | Concise Definition |
| --- | --- |
| Geographic concentration | The share of global capacity, output, or reserves located in a small set of countries, regions, or sites. |
| Chokepoint | A node or flow whose disruption has outsized downstream impact and for which substitution is slow or costly. |
| Single point of failure (SPOF) | A component whose failure stops the whole system, with no redundancy. |
| Single source / sole source | One qualified supplier is used (single source by choice) or only one supplier exists (sole source). |
| Cluster | A geographic agglomeration of interconnected firms, suppliers, and institutions. |
| Common-cause failure | A single event that disables multiple nominally independent elements at once. |
| Correlated risk | Risks whose occurrence probabilities move together because of a shared driver. |
| Herfindahl-Hirschman Index (HHI) | A concentration measure equal to the sum of squared market shares. |
| Time to recover (TTR) | The time a node needs to return to full function after disruption. |
| Time to survive (TTS) | The time the network can keep serving demand without that node, using buffers and alternatives. |
| Exposure | The share of a firm's spend, output, or revenue that depends on a given location or node. |
| Substitutability | The ease, cost, and speed with which an input or source can be replaced. |
| Export control | A government restriction on the transfer of specified goods, technology, or services across borders. |
| Maritime chokepoint | A narrow strait or canal through which a large share of seaborne trade passes. |

### Dimensions of Concentration

Concentration should be analyzed along several dimensions simultaneously, because a diversified portfolio at one level may hide concentration at another.

| Dimension | Question | Example of Hidden Concentration |
| --- | --- | --- |
| Country | How much capacity sits in one country? | Several suppliers headquartered in different countries all operate plants in the same country. |
| Region within a country | Are sites in the same seismic zone, grid, or watershed? | Multiple fabs in one island or one river basin. |
| Site | Is output tied to a single facility? | A single plant producing a specific resin, gas, or substrate. |
| Process step or tool | Is a step dependent on one machine type or one vendor? | A lithography class available from only one equipment maker. |
| Company | Is supply controlled by one firm? | One firm supplies a material qualified for an entire process node. |
| Logistics route | Do flows pass through one hub, port, or strait? | Air cargo for finished chips routed through a small number of airports. |
| Input upstream | Do many suppliers share the same raw-material or sub-tier source? | Different resist makers purchasing a key monomer from one chemical plant. |
| Knowledge and labor | Does the capability depend on a small talent pool? | Process engineering expertise concentrated in a few organizations and cities. |
| Energy and utilities | Do sites share a grid, water source, or gas supply? | Fabs fed by the same power grid and reservoir. |

```mermaid
flowchart TD
    A["Concentration analysis"] --> B["Geography: country, region, site"]
    A --> C["Organization: company, vendor"]
    A --> D["Technology: process step, tool class, material"]
    A --> E["Infrastructure: power, water, logistics"]
    A --> F["Policy: export controls, subsidies, trade measures"]
    A --> G["Knowledge: talent, IP, qualification data"]
    B --> H["Combine into node criticality score"]
    C --> H
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I["Chokepoint register and mitigation plan"]
```

### Where Concentration Appears Across the Electronics Value Chain

The table summarizes typical concentration patterns by stage. Patterns are described qualitatively because shares and site locations shift as capacity is built, subsidized, and restructured. Verify current data before using any quantitative claim.

| Stage | Concentration Pattern | Why It Persists | Primary Risk Pathway |
| --- | --- | --- | --- |
| Leading-edge logic fabrication | A very small number of firms and sites worldwide can manufacture the most advanced nodes | Capital intensity, process know-how, yield learning, ecosystem depth | Natural hazard, conflict, export control, power or water interruption |
| Memory fabrication | A few large producers in a few countries | Scale economies and process co-development | Fab outage, regional shocks, cyclical overcapacity |
| Mature-node and specialty fabrication | More dispersed, but with significant capacity in a limited set of regions | Depreciated assets, broad demand | Allocation during shortages, uneven qualification options |
| Advanced packaging (2.5D, 3D, fan-out) | Concentrated at a few providers and sites | Rapid demand growth, specialized tools and substrates | Capacity shortfall, substrate availability |
| Assembly and test (OSAT) | Large clusters in several Asian economies | Labor, supplier ecosystems, proximity to wafer fabs | Regional disruption, logistics, pandemic-style closures |
| EDA and IP | A few dominant firms with global design teams | Software network effects, PDK integration | License access, export controls |
| Lithography and other critical tools | Highly concentrated vendors, with extreme single-source cases at the leading edge | Technological barriers, long development cycles | Vendor disruption, sub-tier optics or light-source failure, export control |
| Silicon wafers, polysilicon, mask blanks, resists | Few qualified suppliers, often in a few countries | Purity requirements and qualification lock-in | Site incident, regulatory action |
| Specialty gases and chemicals | Production tied to larger industrial streams and a limited number of plants | Co-production with other industries, hazardous handling | Upstream industrial outage, transport restrictions |
| Critical minerals and metals (for example gallium, germanium, tungsten, rare earths) | Mining and, especially, **processing and refining** concentrated in limited countries | Processing economics, environmental cost, earlier investment history | Export restrictions, trade measures, price volatility |
| Package substrates and laminates | Specialized capacity in a few regions | Technology and capital requirements | Shortage during demand surges |
| Passive components (MLCCs, resistors, inductors) | Several large producers concentrated in a few countries | Scale and process know-how | Plant disruptions, allocation |
| PCB fabrication and EMS | Large clusters in a few regions, with growing diversification | Cost, logistics, supply base proximity | Regional shutdowns, tariffs |
| Final product assembly | Concentrated in major manufacturing hubs | Ecosystem and labor depth | Policy, labor, logistics |

[Inference] Concentration in processing and refining stages is often more severe than concentration in raw ore extraction, because refining capacity requires different investments and permitting. The degree varies by material and period.

### Mapping Concentration Across Tiers

A focal firm often sees only Tier 1. Concentration risk frequently lives deeper:

```mermaid
flowchart TD
    OEM["Focal firm: OEM or chip company"]
    T1A["Tier 1: Foundry A"]
    T1B["Tier 1: OSAT B"]
    T1C["Tier 1: Substrate maker C"]
    T2A["Tier 2: Wafer supplier"]
    T2B["Tier 2: Resist supplier"]
    T2C["Tier 2: Equipment vendor"]
    T2D["Tier 2: Laminate and copper foil"]
    T3A["Tier 3: High-purity quartz mine and refinery"]
    T3B["Tier 3: Specialty monomer plant"]
    T3C["Tier 3: Gas production site"]
    OEM --> T1A
    OEM --> T1B
    OEM --> T1C
    T1A --> T2A
    T1A --> T2B
    T1A --> T2C
    T1C --> T2D
    T1B --> T2D
    T2A --> T3A
    T2B --> T3B
    T2C --> T3C
    T2B --> T3C
    T3A -.->|"shared regional exposure"| T3B
```

In this illustration, several nominally independent Tier 1 and Tier 2 suppliers converge on a small number of Tier 3 nodes. The focal firm's diversification at Tier 1 gives less protection than it appears to.

### Hazard Taxonomy: How Concentration Becomes Disruption

| Hazard Category | Examples | Typical Time Scale | Correlation Mechanism |
| --- | --- | --- | --- |
| Geophysical | Earthquake, tsunami, volcanic eruption | Seconds to months of recovery | Regional seismic zones affect all sites in an area |
| Climate and weather | Typhoon, flood, drought, extreme heat, wildfire | Days to seasons | Shared water basin, shared coastline, shared grid |
| Utilities | Power outage, grid instability, water scarcity, gas supply interruption | Hours to months | Common utility dependence |
| Industrial accidents | Fire, explosion, chemical leak, contamination event | Days to months | Single-site, single-plant production |
| Geopolitical | Conflict, blockade, sanctions, diplomatic dispute | Months to years | Shared political jurisdiction or shared route |
| Trade policy | Export controls, tariffs, licensing requirements, local-content rules | Weeks to years | Policy applies to all firms in a jurisdiction or to all items in a category |
| Health | Pandemic, plant outbreaks, quarantine | Weeks to years | Workforce and logistics restrictions across a region |
| Cyber | Ransomware, industrial control compromise, supply-chain malware | Hours to months | Shared software, vendors, and networks |
| Logistics | Port closure, airport disruption, strait blockage, container shortage | Days to months | Shared hub or route |
| Labor | Strikes, shortages of skilled workers | Days to years | Local labor markets |
| Economic and financial | Currency shocks, supplier insolvency | Months to years | Shared financial conditions |

Hazard likelihood and impact are uncertain and change over time. [Inference] Low-probability, high-impact events dominate tail risk for highly concentrated nodes, but exact probabilities are not reliably knowable.

### Chokepoint Taxonomy

| Chokepoint Type | Description | Example Pattern |
| --- | --- | --- |
| Capacity chokepoint | A stage has few facilities, and total capacity is limited | Advanced packaging or leading-edge wafer capacity |
| Technology chokepoint | Only one or two firms can produce a critical tool or process | A lithography class with a single vendor |
| Material chokepoint | A key input has few producers or refiners | Specialty gases, high-purity quartz, certain metals |
| Knowledge chokepoint | Qualified expertise or qualification data is held by few organizations | Process-of-record data, yield learning |
| Logistics chokepoint | A route or hub carries disproportionate flow | Strait, major air cargo hub, container port |
| Regulatory chokepoint | A single regulator or regime controls access | Export licensing for tools or technologies |
| Infrastructure chokepoint | Shared utility or facility limits many nodes | Regional grid, water treatment, cleanroom suppliers |
| Qualification chokepoint | Switching sources requires long requalification | Process-of-record locked materials, automotive-qualified parts |
| Financial chokepoint | A critical supplier is financially fragile | Sole-source supplier with weak balance sheet |
| Digital chokepoint | Dependence on a common software or data platform | EDA flow, foundry design portal, manufacturing execution software |

### Quantitative Analysis

#### Concentration Measures

The Herfindahl-Hirschman Index for shares $s_i$ (as fractions) of $n$ suppliers or locations is:

$$HHI = \sum_{i=1}^{n} s_i^2$$

On a 0 to 1 scale, 1 means a single source and $1/n$ means equal shares. Many analysts multiply by 10,000 to use a 0 to 10,000 scale. The **effective number of sources** is:

$$N_{eff} = \frac{1}{HHI}$$

The **top-k concentration ratio** is $CR_k = \sum_{i=1}^{k} s_{(i)}$, where $s_{(i)}$ are the shares sorted in descending order.

#### Risk-Weighted Exposure

A firm can combine concentration with substitutability and impact:

$$R_j = e_j \cdot c_j \cdot (1 - a_j)$$

where $e_j$ is the firm's exposure share to node $j$, $c_j$ is the criticality (impact on output if the node is absent, 0 to 1), and $a_j$ is the fraction of node $j$'s function that could be replaced by alternatives within the time that matters. Scores are structured judgment, so use them for ranking, not as precise probabilities.

#### Time to Survive versus Time to Recover

A node is dangerous when the time to recover exceeds the time to survive:

$$TTS_j = \frac{I_j + \sum_k B_{jk}}{d_j} \qquad \text{vs.} \qquad TTR_j$$

where $I_j$ is on-hand inventory of items depending on node $j$, $B_{jk}$ is the output available from alternative source $k$ within the horizon, and $d_j$ is daily demand dependent on the node. If $TTR_j > TTS_j$, there is a **gap** of $TTR_j - TTS_j$ during which output is lost.

#### Expected Loss from Concentrated Sites

If a site fails with annual probability $p$, causes downtime of $T$ days, and each day of lost output costs $L$, the expected annual loss is:

$$E[Loss] = p \cdot T \cdot L$$

When $m$ sites share a common hazard, the probability that all are affected in one event is governed by the common cause. For $m$ sites each with independent failure probability $p$:

$$P_{all} = p^m$$

If a fraction $\beta$ of failures are common-cause (a beta-factor model), a more realistic approximation is:

$$P_{all} \approx \beta p + (1-\beta)^m p^m$$

The first term usually dominates for moderate $\beta$, which shows why adding co-located sources barely improves resilience.

**Example**

```python
def hhi(shares):
    return sum(s * s for s in shares)

def cr_k(shares, k):
    return sum(sorted(shares, reverse=True)[:k])

def p_all_fail(p, m, beta):
    return beta * p + ((1 - beta) ** m) * (p ** m)

# Illustrative supplier shares for a material (fractions, sum to 1)
shares = [0.55, 0.25, 0.10, 0.06, 0.04]
H = hhi(shares)
print(f"HHI (0-1)        : {H:.4f}")
print(f"HHI (0-10,000)   : {H * 10000:,.0f}")
print(f"Effective sources: {1 / H:.2f}")
print(f"CR2              : {cr_k(shares, 2):.2%}")

# Expected loss from a single concentrated site
p, T, L = 0.02, 45, 2_000_000   # annual prob, downtime days, loss per day (USD)
print(f"\nExpected annual loss (1 site): ${p * T * L:,.0f}")

# Benefit of adding sources with and without common-cause failure
p = 0.02
print("\nProbability that all sources fail in a year")
print("sources | independent | beta=0.20 | beta=0.50")
for m in (1, 2, 3, 4):
    ind = p ** m
    b20 = p_all_fail(p, m, 0.20)
    b50 = p_all_fail(p, m, 0.50)
    print(f"{m:>7} | {ind:>11.6f} | {b20:>9.6f} | {b50:>9.6f}")

# Time to survive vs time to recover
inventory_days = 35
alt_supply_days = 20     # days of demand coverable from alternate sources
ttr = 120                # days to recover
tts = inventory_days + alt_supply_days
print(f"\nTTS = {tts} days, TTR = {ttr} days, gap = {max(0, ttr - tts)} days")
```

**Output**

```plaintext
HHI (0-1)        : 0.3994
HHI (0-10,000)   : 3,994
Effective sources: 2.50
CR2              : 80.00%

Expected annual loss (1 site): $1,800,000

Probability that all sources fail in a year
sources | independent | beta=0.20 | beta=0.50
      1 |    0.020000 |  0.020000 |  0.020000
      2 |    0.000400 |  0.004256 |  0.010100
      3 |    0.000008 |  0.004010 |  0.010003
      4 |    0.000000 |  0.004000 |  0.010000
```

Although five suppliers exist, the effective number of sources is about 2.5 because shares are skewed. The beta-factor results show that if 20% of failures stem from a shared cause, going from two to four co-exposed sources barely changes the probability that all fail (0.4256% to 0.4000%), while the independence assumption would suggest a reduction of several orders of magnitude. The numbers are illustrative.

### Case Pattern Illustrations

The patterns below are generalized from publicly discussed events. Details of individual incidents should be verified before citing them.

| Pattern | Typical Sequence | Lesson |
| --- | --- | --- |
| Regional natural hazard at a cluster | An earthquake or flood affects a region with several fabs, chemical plants, or component makers. Output drops for days to months. | Site-level diversification within one hazard zone gives limited protection. |
| Single-plant material incident | A fire or contamination at a plant supplying a specialty material interrupts downstream production worldwide. | Sole-source materials need buffer stock and a qualified alternate. |
| Utility interruption | Drought, grid failure, or gas supply interruption limits fab operations. | Utilities are part of the supply chain and belong in the risk map. |
| Trade policy shock | New export controls or licensing requirements restrict tools, materials, or technology flows. | Regulatory exposure can arrive suddenly and affect installed-base service and spares. |
| Demand shock into concentrated supply | A demand surge (for example from a new application) collides with limited advanced-packaging or substrate capacity. | Concentration plus long expansion lead times produces prolonged shortages. |
| Logistics blockage | A strait, canal, or port is blocked or congested, delaying shipments. | Routes are chokepoints even when production sites are diversified. |
| Pandemic-style closure | Workforce restrictions reduce output at labor-intensive stages such as assembly and test. | Labor-intensive stages carry location risk even when equipment is automated. |

### Logistics and Maritime Chokepoints

Electronics move by air and sea. High-value, low-weight semiconductors are often air-freighted, while bulkier products, materials, and equipment move by sea. Typical logistics exposures:

- **Air cargo hubs.** A limited number of airports handle a large share of high-value electronics flows. Airspace closures or hub disruptions reroute cargo with delay and cost.
- **Seaborne chokepoints.** Narrow straits and canals through which a large fraction of container traffic passes can interrupt Asia-Europe and Asia-Americas flows. Rerouting adds transit time and cost.
- **Port congestion.** Port labor action, equipment shortages, or customs delays can create multi-week backlogs.
- **Specialized transport.** Chemicals, gases, and lithium batteries have dangerous-goods transport rules, and fewer carriers and routes are certified.
- **Temperature and shock sensitivity.** Photoresists and some equipment require controlled conditions, which narrows acceptable routes.

[Inference] Because the logistics layer is shared by many industries, a logistics disruption will often coincide with competing demand for alternative capacity, which reduces the effectiveness of re-routing.

### Policy-Driven Concentration and Fragmentation

Governments influence geographic structure through:

- **Subsidies and incentives** for local fabs, packaging, and materials (for example national semiconductor industrial programs in several regions). These aim to diversify capacity but take years to realize, and facility ramp-up depends on workforce, utilities, and supplier ecosystem availability.
- **Export controls and licensing** on advanced tools, certain materials, design software, and technical data. These can fragment the supply base by restricting who may buy or service what.
- **Local-content and localization rules** that favor in-region manufacturing.
- **Tariffs and trade remedies** that change landed cost and can shift sourcing.
- **Trusted-supplier and security requirements** in defense, critical infrastructure, and telecommunications.
- **Environmental and chemical regulation** that can constrain particular materials or processes.

Policy changes frequently and differs by jurisdiction. [Inference] Policy-driven diversification may reduce some chokepoints while creating duplicated, higher-cost supply chains and new compliance complexity. The net resilience effect depends on implementation and is uncertain.

### Chokepoint Identification Method

```mermaid
flowchart TD
    S1["1. Map the multi-tier network from BOM and supplier data"] --> S2["2. Attach location data: country, region, site, utility, route"]
    S2 --> S3["3. Compute concentration: HHI, effective sources, top-k"]
    S3 --> S4["4. Score criticality: share of revenue or output dependent on node"]
    S4 --> S5["5. Score substitutability: time and cost to qualify alternatives"]
    S5 --> S6["6. Overlay hazards: seismic, climate, geopolitical, policy"]
    S6 --> S7["7. Estimate TTS and TTR, identify gaps"]
    S7 --> S8["8. Rank nodes and build chokepoint register"]
    S8 --> S9["9. Assign mitigation owners and review cadence"]
    S9 --> S2
```

**Step guidance**

1. **Map.** Start from the bill of materials and approved supplier list, then extend to sub-tier suppliers through supplier surveys, contractual disclosure, shipment data, and public information. Mapping depth is limited by what suppliers will disclose.
2. **Geocode.** Attach the physical location of each production site, not only the supplier's headquarters. Include logistics routes and utility dependence.
3. **Quantify concentration.** Use HHI and effective-source counts at each tier and for each material class, at country, region, and site levels.
4. **Assess criticality.** Determine which end products and revenue depend on each node, using BOM explosion.
5. **Assess substitutability.** Estimate time to qualify an alternate source, including requalification, customer notification, and tool qualification.
6. **Overlay hazards.** Combine location data with hazard maps and policy watchlists.
7. **Stress test.** Simulate node loss and estimate TTS, TTR, and the resulting output gap.
8. **Register and prioritize.** Rank by risk-weighted exposure and by the gap between TTR and TTS.
9. **Review.** Revisit regularly, since footprints and policies change.

### Mitigation Architecture

| Strategy | Mechanism | Strengths | Limits |
| --- | --- | --- | --- |
| Geographic diversification | Add qualified sources in different regions and hazard zones | Reduces correlated risk if truly independent | High cost, qualification time, may not be available at leading edge |
| Dual or multi-sourcing | Qualify more than one supplier per critical input | Reduces supplier-specific risk | Ineffective if suppliers share sub-tier or location |
| Strategic inventory | Hold buffer of long-lead or single-source items | Buys time during TTR | Capital cost, shelf-life and obsolescence limits |
| Capacity reservation and co-investment | Prepay or invest to secure capacity or build new sites | Priority access | Fixed commitments and utilization risk |
| Design-for-supply | Choose parts, processes, and packages with multiple viable sources | Reduces dependence at design time | Constrains performance options |
| Process portability | Develop designs and processes transferable across fabs or suppliers | Speeds switching | Porting still requires effort and requalification |
| Regional manufacturing footprints | Build or use "in-region for in-region" production | Reduces cross-border exposure | Duplicated cost and possible subscale facilities |
| Supplier hardening | Require business-continuity plans, backup power, seismic design, secondary utilities | Lowers site failure probability | Suppliers bear cost, which may be passed on |
| Visibility and monitoring | Sub-tier mapping, event monitoring, early-warning systems | Faster response | Data availability and accuracy limits |
| Contractual protections | Force-majeure terms, priority supply clauses, notification obligations, last-time-buy rights | Clarifies obligations | Cannot create supply that does not exist |
| Substitution and redesign | Qualify alternate materials or chip functions | Removes dependence on a chokepoint | Long lead time and engineering cost |
| Recycling and reclaim | Recover materials from scrap and end-of-life products | Adds secondary supply for some materials | Limited volume and purity constraints |
| Insurance and financial hedging | Contingent business interruption insurance, commodity hedges | Transfers financial loss | Does not restore physical supply, with coverage exclusions |
| Industry collaboration | Shared stockpiles, information sharing, joint qualification | Spreads cost | Antitrust, confidentiality, and coordination concerns |

#### Trade-Off: Resilience versus Efficiency

Each mitigation raises cost, so the objective is to select the cheapest set of measures that brings expected loss and tail loss to an acceptable level. A simple framing is:

$$\min_{x} \; C_{mit}(x) + E[Loss(x)] \quad \text{subject to} \quad TTS(x) \ge TTR_{target}$$

where $x$ is the vector of mitigation decisions. Tail-risk constraints are often more important than expected-loss minimization because rare, severe events dominate the downside.

### Worked Scenario: Regional Event Affecting a Substrate and Material Cluster

A hypothetical electronics manufacturer builds a networking product that uses an advanced flip-chip BGA package.

1. **Map.** The chip company uses two OSATs, but both source substrates from suppliers in the same coastal industrial region. Both substrate makers buy a key laminate material from the same producer.
2. **Quantify.** Tier 1 shows two sources. At the laminate level, one producer supplies 70% of the volume, so the effective number of sources at that level is far lower than at Tier 1.
3. **Hazard overlay.** The region is exposed to typhoon and seismic hazard, and shares a regional power grid.
4. **Stress test.** Simulating loss of the region yields a TTR of several months. Inventory plus alternate supply covers about two months, leaving a gap.
5. **Mitigation.**
   - Qualify a substrate source in a second region and a second laminate producer.
   - Build buffer stock of substrates sized to the gap, subject to shelf-life limits.
   - Negotiate priority allocation clauses and sub-tier visibility with the OSATs.
   - Where possible, design a second package option that uses a different substrate class.
6. **Monitor.** Track weather alerts, supplier site status, and lead-time indicators, and revisit the map every quarter.

The scenario shows that diversification at the visible tier gives limited protection when sub-tier concentration and shared hazards remain.

### Governance and Organization

- **Chokepoint register.** A maintained list of critical nodes, owners, TTS and TTR, mitigations, and status.
- **Cross-functional ownership.** Procurement, engineering, quality, logistics, finance, legal, and compliance share responsibility, since mitigations span design choices, contracts, and inventory.
- **Scenario exercises.** Regular tabletop and simulation exercises test response plans and communication paths.
- **Executive risk appetite.** Define acceptable gaps, inventory carrying levels, and cost premiums for resilience.
- **Supplier engagement.** Share forecasts, co-develop business-continuity plans, and require disclosure of sub-tier dependencies.
- **Event response playbooks.** Pre-define escalation triggers, allocation rules across product lines, and customer communication.

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Share of spend by country and region | Spend concentration at geographic levels |
| HHI and effective number of sources per critical input | Supplier and location concentration |
| Single-source and sole-source share | Portion of BOM lines or materials with one qualified source |
| Sub-tier visibility coverage | Share of critical inputs mapped to Tier 2 and Tier 3 sites |
| Time to survive (TTS) and time to recover (TTR) | Per critical node |
| Resilience gap | Critical nodes where TTR exceeds TTS |
| Time to qualify an alternate | Elapsed time from decision to production approval |
| Days of supply for critical items | Inventory divided by consumption rate |
| Share of critical suppliers with tested continuity plans | Supplier preparedness |
| Hazard-exposed spend | Share of spend located in high-hazard zones |
| Policy-exposed spend | Share of spend subject to export-control or tariff risk |
| Disruption frequency and duration | Realized events and downtime |

### Common Pitfalls

- Counting suppliers at Tier 1 and assuming independence, while sub-tier suppliers share a common source or location.
- Using the headquarters country of a supplier as a proxy for production location.
- Treating "multiple sites" as redundancy when the sites share the same hazard, grid, or water source.
- Underestimating requalification time, which can make an on-paper second source useless in the relevant time window.
- Ignoring logistics routes and ports as chokepoints.
- Overlooking installed-base service, spares, and software updates for equipment affected by export controls.
- Holding buffer stock of shelf-life-limited materials without a rotation policy.
- Using stale concentration data after rapid capacity shifts or policy changes.
- Treating mitigation as one-time, rather than a continuously reviewed program.
- Relying on insurance as a substitute for physical supply continuity.

**Key Points**

- Chokepoints arise where concentration, criticality, and slow substitution combine, and they occur at the levels of country, site, tool, material, route, policy, and knowledge.
- Effective source counts, risk-weighted exposure, and the TTS versus TTR gap give practical, quantitative ways to rank chokepoints.
- Common-cause hazards undermine apparent redundancy, so independence must be tested, not assumed.
- Sub-tier mapping is essential, because the most severe concentration often sits several tiers below the visible supplier.
- Mitigation combines diversification, buffering, design flexibility, contractual protections, and visibility, with explicit trade-offs between cost and resilience.

**Conclusion**

Geographic concentration is a structural feature of semiconductor and electronics supply chains that emerges from scale, specialization, and ecosystem effects. It delivers efficiency and capability, and it also creates chokepoints where a regional hazard, policy decision, or single-site incident can propagate across the network. Managing this exposure requires mapping the multi-tier network to the site and route level, quantifying concentration and recovery gaps, overlaying correlated hazards, and applying a layered portfolio of mitigations proportioned to criticality and risk appetite. Because footprints, policies, and hazards change, the analysis must be continuous and tied to governance, not conducted as a one-time exercise.

**Related Topics**

- Multi-tier supply chain mapping and sub-tier visibility techniques
- Common-cause failure analysis and correlated risk modeling
- Export controls, sanctions, and trade-policy risk in electronics
- Critical minerals processing, refining, and strategic stockpiles
- Fab and facility resilience: seismic design, power, and water management
- Maritime and air logistics chokepoints for electronics
- Regional manufacturing programs and industrial policy
- Business continuity planning and scenario-based stress testing
- Supplier qualification, second-source strategy, and process portability
- Time-to-survive and time-to-recover metrics for supply chain resilience