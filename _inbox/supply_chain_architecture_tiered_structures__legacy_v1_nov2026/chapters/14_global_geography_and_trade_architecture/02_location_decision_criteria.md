## Location Decision Criteria


Location decision criteria are the factors, constraints and quantitative measures an organization uses to choose where to place supply chain nodes. These nodes include sourcing bases, manufacturing plants, assembly sites, distribution centers, cross-docks, service-parts hubs and regional headquarters. Location decisions are long-lived and costly to reverse. They fix labor cost, tariff exposure, lead time, risk profile and flexibility for ten to thirty years or more, so a disciplined framework matters.

### Core Concepts and Refreshers

- **Network node:** A physical site that receives, transforms, stores or ships goods. Nodes connect through lanes (transportation links).
- **Tiered supplier structure:** A Tier 1 supplier sells directly to the brand owner or OEM. Tier 2 suppliers sell to Tier 1, and Tier 3 suppliers provide raw materials and basic inputs. Each tier has different location logic.
- **Total landed cost (TLC):** The full delivered cost of a good, including production, freight, duties, taxes, inventory carrying and compliance cost.
- **Hard constraint (knockout):** A condition a location must satisfy to be considered at all, such as legal operability, sanctions clearance or a minimum labor pool.
- **Soft criterion:** A factor that can be traded off against others, usually through weighted scoring or cost modeling.
- **Agglomeration economies:** Benefits firms gain by locating near related firms, suppliers, labor and infrastructure, such as shared suppliers, skills spillovers and thick labor markets.

**Key Points**

- Location choice is a multi-level funnel, from region to country, metro area and site, with different criteria dominating at each level.
- Direct cost (wages, rent) is rarely the whole story. Total landed cost, risk and flexibility often change the ranking.
- The right criteria and weights depend on the facility's role in the network and its position in the tier structure.

### The Decision Funnel

(svg_diagram) The diagram below shows how criteria change as the search narrows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" role="img" aria-labelledby="funnelTitle">
<title id="funnelTitle">Location Decision Funnel and Dominant Criteria by Level (svg_diagram)</title>
<rect width="780" height="320" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Location Decision Funnel and Dominant Criteria (svg_diagram)</text>
<rect x="30" y="50" width="400" height="48" rx="6" fill="#e4e9f7" stroke="#3f51b5" />
<text x="230" y="79" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1: Region and Country</text>
<line x1="432" y1="74" x2="445" y2="74" stroke="#888888" stroke-dasharray="3,3" />
<text x="450" y="70" font-family="Arial, sans-serif" font-size="11" fill="#222222">Market access, trade agreements,</text>
<text x="450" y="86" font-family="Arial, sans-serif" font-size="11" fill="#222222">geopolitical risk, macro cost, supplier base</text>
<rect x="70" y="108" width="320" height="48" rx="6" fill="#e2f4e5" stroke="#2e8b57" />
<text x="230" y="137" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 2: Metro Area</text>
<line x1="392" y1="132" x2="445" y2="132" stroke="#888888" stroke-dasharray="3,3" />
<text x="450" y="128" font-family="Arial, sans-serif" font-size="11" fill="#222222">Labor pool, industrial clusters, infrastructure,</text>
<text x="450" y="144" font-family="Arial, sans-serif" font-size="11" fill="#222222">incentives, natural hazard exposure</text>
<rect x="110" y="166" width="240" height="48" rx="6" fill="#fff4d6" stroke="#d4a017" />
<text x="230" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3: Site</text>
<line x1="352" y1="190" x2="445" y2="190" stroke="#888888" stroke-dasharray="3,3" />
<text x="450" y="186" font-family="Arial, sans-serif" font-size="11" fill="#222222">Land, utilities, zoning, transport links,</text>
<text x="450" y="202" font-family="Arial, sans-serif" font-size="11" fill="#222222">expansion room, permitting</text>
<rect x="150" y="224" width="160" height="48" rx="6" fill="#fde2e2" stroke="#c0392b" />
<text x="230" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 4: Terms</text>
<line x1="312" y1="248" x2="445" y2="248" stroke="#888888" stroke-dasharray="3,3" />
<text x="450" y="244" font-family="Arial, sans-serif" font-size="11" fill="#222222">Lease vs own, incentive terms,</text>
<text x="450" y="260" font-family="Arial, sans-serif" font-size="11" fill="#222222">construction timeline, exit options</text>
<text x="390" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Narrowing the search increases data granularity and evaluation cost per candidate</text>
</svg>

```mermaid
flowchart TD
    A[Define network role and strategic objectives] --> B[Set hard constraints and knockout criteria]
    B --> C[Generate long list of candidate locations]
    C --> D[Screen with weighted factors and quantitative models]
    D --> E[Build short list of 3 to 5 sites]
    E --> F[Detailed TCO, NPV and risk scenario analysis]
    F --> G[Due diligence: site visits, legal, incentives, workforce]
    G --> H{Robust across scenarios and within budget?}
    H -- Yes --> I[Negotiate terms and approve]
    H -- No --> D
    I --> J[Execute, ramp up and monitor KPIs]
    J --> K{Trigger for network review?}
    K -- Yes --> A
    K -- No --> J
```

### Criteria Taxonomy

The data sources below are commonly used, but availability, methodology and coverage change over time, so confirm the current version before relying on them.

| Category | Sub-criteria | Typical metrics | Example data sources |
| --- | --- | --- | --- |
| Cost | Labor, land and building, utilities, local taxes, wage inflation | Fully loaded hourly labor cost, lease rate per area, tariff per kWh | National statistics, real estate brokers, utility tariff schedules |
| Logistics and infrastructure | Ports, airports, rail, roads, customs efficiency, digital infrastructure | Transit time, dwell time, cost per container, reliability | World Bank Logistics Performance Index, port authority data, carrier quotes |
| Market proximity and service | Distance to demand, delivery lead time, service level | Share of demand within a day's or two days' transit, average delivery time | Demand data, carrier transit-time tables |
| Supply base and ecosystem | Supplier availability, cluster depth, material access | Number of qualified suppliers within a radius, local content share | Supplier databases, industry associations |
| Labor | Availability, skills, turnover, labor relations, labor law | Labor pool size, vacancy fill time, attrition, training lead time | Labor force surveys, ILO data, recruiter benchmarks |
| Trade and regulatory | Tariffs, trade agreements, rules of origin, export controls, trade zones | Duty rate by HTS code, preferential eligibility, clearance time | Tariff databases, customs rulings, trade counsel |
| Risk | Political, natural hazard, climate, cyber, currency, IP protection, corruption | Hazard exposure scores, governance indicators, FX volatility | Hazard maps, World Bank governance indicators, INFORM Risk Index, ND-GAIN, Transparency International CPI |
| Sustainability and energy | Grid carbon intensity, renewable access, water stress, emissions regulation | Grid emission factor, water risk score, carbon pricing exposure | IEA, regulatory texts, water risk tools |
| Business environment | Legal system, contract enforcement, profit repatriation, tax treaties | Enforcement quality, capital controls, effective tax rate | World Bank B-READY, legal advisors, tax treaty databases |
| Strategic fit | Flexibility, expansion room, talent, innovation access, customer mandates | Available adjacent land, option cost, customer requirements | Internal strategy, customer contracts |

### Criteria Weighting by Facility Type

Relative importance varies with the node's role. The table gives qualitative tendencies, which will differ by industry and company.

| Criterion | Final assembly plant | Component plant | Raw-material processing | Distribution center | Service-parts hub |
| --- | --- | --- | --- | --- | --- |
| Labor cost and skills | High | Medium | Low | Medium | Medium |
| Supplier proximity | High | High | Medium | Low | Low |
| Market proximity | Medium | Low | Low | Very high | Very high |
| Transportation access | High | High | Very high | Very high | Very high |
| Energy and utilities | Medium | Medium | Very high | Low | Low |
| Trade and tariff position | Very high | High | High | Medium | Medium |
| Risk resilience | High | High | High | High | Very high |
| Expansion flexibility | High | Medium | Medium | High | Medium |

### Location Logic by Tier

| Position | Dominant location logic | Typical pattern |
| --- | --- | --- |
| OEM or brand final assembly | Market access, skilled labor, trade treatment, brand and customer expectations | Near major end markets or in low-cost regions with strong export links |
| Tier 1 module and system suppliers | Proximity to the OEM plant for just-in-time (JIT) or just-in-sequence (JIS) delivery | Often located within hours of the customer, forming a cluster around the OEM |
| Tier 2 component suppliers | Scale economies, proximity to Tier 1 clusters, process specialization | Fewer, larger sites serving several Tier 1 customers |
| Tier 3 and raw materials | Resource location, energy cost, bulk transport | Mines, farms, refineries and smelters near resources or ports |
| Distribution and fulfillment | Demand density, transport hubs, service-level promises | Near population centers and multimodal hubs |

Classical location theory, associated with Alfred Weber, explains part of this pattern. Weight-losing processes (heavy inputs, lighter outputs) tend to locate near raw materials. Weight-gaining or fragile-product processes tend to locate near markets. Real decisions add tariffs, labor, risk and ecosystem effects to that logic.

### Hard Constraints Before Scoring

Apply knockouts first, then compare the survivors. Examples include:

- Legal ability to operate, own or lease, and repatriate profit
- Sanctions or export-control screening outcomes
- Minimum labor pool size and skill availability
- Maximum natural hazard or flood exposure
- Required utility capacity (power, water) available by a deadline
- Customer or regulatory mandates on origin or data residency
- Minimum distance or transit time to key customers

### Quantitative Methods

#### Weighted Factor Scoring

Score each candidate site $j$ on each criterion $i$, then compute:

$$S_j = \sum_{i=1}^{n} w_i \, r_{ij}, \qquad \sum_{i=1}^{n} w_i = 1$$

Here $w_i$ is the weight of criterion $i$ and $r_{ij}$ is the normalized rating of site $j$ on that criterion. Normalize ratings consistently, for example on a 1–5 scale or by min–max scaling, so that higher always means better. Convert cost metrics so lower cost maps to a higher rating.

#### Total Landed Cost with Incentives

$$TLC_j = C^{prod}_j + C^{in}_j + C^{out}_j + C^{duty}_j + C^{inv}_j + C^{tax}_j + C^{risk}_j - I_j$$

The terms are production, inbound logistics, outbound logistics, duties, inventory carrying, local taxes, expected risk cost, and the annualized value of incentives $I_j$. Incentives come with conditions (job counts, investment minimums, clawbacks), so include only the amounts the firm can realistically meet.

#### Net Present Value of a Location

$$NPV_j = -I^{cap}_j + \sum_{t=1}^{T} \frac{CF_{j,t}}{(1+r)^t}$$

$I^{cap}_j$ is the capital investment, $CF_{j,t}$ the after-tax cash flow in year $t$, $r$ the discount rate and $T$ the evaluation horizon. When locations differ mainly in cost, compare the present value of costs instead.

#### Center of Gravity

A center-of-gravity method finds a location that minimizes demand-weighted transport cost. For demand or supply points $i$ at coordinates $(x_i, y_i)$ with weight $w_i = V_i R_i$, where $V_i$ is volume and $R_i$ is the transport rate:

$$x^{*} = \frac{\sum_i w_i x_i}{\sum_i w_i}, \qquad y^{*} = \frac{\sum_i w_i y_i}{\sum_i w_i}$$

This gives the exact optimum only for squared-distance cost. For straight-line distance cost it is a good starting point for the iterative Weiszfeld algorithm. It ignores road networks, borders, ports and land availability, so treat the result as a search region, not a site.

**Example**

Three demand points, with equal transport rates:

| Point | Coordinates $(x, y)$ | Volume |
| --- | --- | --- |
| P1 | (2, 8) | 400 |
| P2 | (6, 2) | 300 |
| P3 | (9, 7) | 300 |

$$x^{*} = \frac{400 \cdot 2 + 300 \cdot 6 + 300 \cdot 9}{1000} = 5.3$$



$$y^{*} = \frac{400 \cdot 8 + 300 \cdot 2 + 300 \cdot 7}{1000} = 5.9$$

The search region is centered near $(5.3, 5.9)$, then narrowed by practical constraints such as roads, ports and available industrial land.

#### Fixed-Cost versus Variable-Cost Break-Even

Locations often trade higher fixed cost for lower variable cost. For two sites $X$ and $Y$:

$$F_X + v_X Q = F_Y + v_Y Q \;\Rightarrow\; Q^{*} = \frac{F_Y - F_X}{v_X - v_Y}$$

**Example**

Site X has fixed cost $4.0M per year and variable cost $18 per unit. Site Y has fixed cost $7.0M per year and variable cost $14 per unit.

$$Q^{*} = \frac{7{,}000{,}000 - 4{,}000{,}000}{18 - 14} = 750{,}000 \text{ units}$$

Below 750,000 units per year, Site X is cheaper. Above it, Site Y is cheaper. At exactly 750,000 units both cost $17.5M per year.

#### Inventory Centralization (Square Root Law)

If demand at each of $n$ locations is independent and identically distributed, and service level is held constant, safety stock scales roughly with $\sqrt{n}$:

$$I_n \approx I_1 \sqrt{n}$$

Consolidating four distribution centers into one cuts safety stock by about $1/\sqrt{4} = 50\%$ under these assumptions. Positively correlated demand reduces the benefit. Longer outbound distance and transit time can offset it. Treat the result as a first approximation.

#### Fixed-Charge Facility Location Model

A standard capacitated formulation chooses which sites to open and how to assign volume:

$$\min \sum_{j} F_j\, y_j + \sum_{i} \sum_{j} c_{ij}\, x_{ij}$$

subject to

$$\sum_{j} x_{ij} = d_i \quad \forall\, i$$



$$\sum_{i} x_{ij} \le K_j\, y_j \quad \forall\, j$$



$$\sum_{j} y_j \le p, \qquad x_{ij} = 0 \text{ if } t_{ij} > T_{max}$$

with $y_j \in \{0,1\}$ and $x_{ij} \ge 0$. Here $F_j$ is the fixed cost of operating site $j$, $c_{ij}$ the unit cost to serve demand point $i$ from site $j$ (including duty and freight), $d_i$ the demand, $K_j$ the capacity, $p$ the maximum number of facilities, $t_{ij}$ the transit time and $T_{max}$ the service-time limit.

#### Multi-Criteria Decision Methods

- **Analytic Hierarchy Process (AHP):** Decision makers compare criteria pairwise on a 1–9 scale. Weights come from the principal eigenvector of the comparison matrix. Check consistency with $CR = CI/RI$, where $CI = (\lambda_{max} - n)/(n-1)$ and $RI$ is a tabulated random index. A $CR$ below about 0.10 is the conventional acceptance threshold.
- **TOPSIS:** Rank alternatives by closeness to an ideal solution and distance from a worst-case solution: $C_j = D_j^{-} / (D_j^{+} + D_j^{-})$, where $D_j^{+}$ and $D_j^{-}$ are weighted distances to the ideal and anti-ideal points.

#### Scenario-Based Robustness

Evaluate each location under scenarios $s$ (tariff changes, demand shifts, disruptions, FX moves). Two common rules are:

$$E[C_j] = \sum_{s} p_s\, C_{j,s}$$



$$\text{Minimax regret: } \min_{j} \max_{s} \left( C_{j,s} - \min_{k} C_{k,s} \right)$$

The first minimizes expected cost, and it needs defensible probabilities. The second chooses the site whose worst-case regret is smallest, which avoids probability estimates and suits deep uncertainty.

### Worked Example: Weighted Scoring and Sensitivity

**Example**

Four candidate sites for an assembly plant are rated 1 to 5 (5 is best). The sites are generic archetypes, and all ratings and weights are illustrative.

| Criterion | Weight (base) | Site A (near-market) | Site B (low-cost) | Site C (balanced) | Site D (high-stability) |
| --- | --- | --- | --- | --- | --- |
| Landed cost | 0.30 | 3 | 5 | 3 | 2 |
| Supply base access | 0.15 | 4 | 3 | 4 | 5 |
| Labor | 0.15 | 3 | 4 | 4 | 3 |
| Infrastructure | 0.10 | 4 | 3 | 5 | 5 |
| Trade and regulatory | 0.10 | 5 | 3 | 4 | 4 |
| Risk | 0.15 | 3 | 3 | 4 | 5 |
| Energy and sustainability | 0.05 | 3 | 2 | 4 | 4 |

Base-case scores $S_j = \sum w_i r_{ij}$:

| Site | Base score | Rank |
| --- | --- | --- |
| A | 3.45 | 4 |
| B | 3.70 | 2 |
| C | 3.80 | 1 |
| D | 3.65 | 3 |

**Sensitivity test.** Shift weight from risk to cost, so landed cost becomes 0.40 and risk becomes 0.05, with all other weights unchanged.

| Site | Revised score | Rank |
| --- | --- | --- |
| A | 3.45 | 3 |
| B | 3.90 | 1 |
| C | 3.70 | 2 |
| D | 3.35 | 4 |

A small reweighting reverses the leader, from Site C to Site B. Close scores should not be treated as decisive. The result tells the team that the decision depends on how much the organization values cost versus risk, which is a strategic question to settle explicitly before choosing a site.

### Special Considerations

#### Incentives and Taxation

- Compare incentives after tax and net of conditions, including job-creation targets, investment minimums, clawback clauses and expiry dates.
- Evaluate the durability of incentives. Many are negotiated and can be modified by later policy.
- For large multinationals, the OECD Pillar Two framework (a 15% global minimum tax) reduces the value of pure tax holidays in jurisdictions that have implemented it. Scope, thresholds and implementation vary by country, so confirm applicability with tax advisors.

#### Trade and Origin Effects

- The duty cost of a location depends on the product's HTS classification, the origin rules that apply, and which trade agreements the location has. Rules change often, so model duty as a scenario variable rather than a fixed input.
- A location that wins on current tariffs but depends on a narrow policy window should be stress-tested against reversal.

#### Risk Dimensions

- **Physical risk:** earthquakes, floods, storms, heat and water stress. Consider both current exposure and projected change.
- **Political and legal risk:** expropriation, contract enforcement, labor unrest, sanctions exposure.
- **Operational risk:** single-source utilities, port congestion, concentrated suppliers.
- **Systemic correlation:** two sites in the same region can share one hazard or one policy shock. Diversification works only if the sites are not exposed to the same event.

#### Flexibility and Real Options

Location decisions can include options such as leasing instead of owning, modular buildings, reserve land and phased capacity. These add cost today but may be worth it under high uncertainty. [Inference] Their value rises with demand and policy volatility, but this depends on the firm's cost of capital and exit costs.

#### Talent and Ecosystem Dynamics

Clusters improve supplier access, specialized labor and knowledge spillovers, but they also raise competition for labor and can push wages up over time. A location's current wage may not predict wages over the plant's life.

### Common Pitfalls

- **Wage fixation:** Choosing on hourly labor cost alone while ignoring productivity, quality, inventory and logistics costs.
- **Static analysis:** Using today's tariffs, exchange rates and wages for a ten-year decision.
- **False precision:** Treating weighted scores with small gaps as decisive without sensitivity analysis.
- **Ignoring exit costs:** Omitting closure costs, lease terms, severance, and stranded capital.
- **Incentive chasing:** Choosing a site mainly for subsidies that carry heavy conditions or may not persist.
- **Hidden correlation:** Selecting multiple sites exposed to the same hazard or the same policy regime.
- **Process bias:** Letting early favorites, lobbying or escalating commitment shape criteria and weights after the fact.
- **Data mismatch:** Mixing indicators with different definitions, years or coverage across candidate locations.

### Governance and Monitoring

| Area | Practice |
| --- | --- |
| Criteria and weights | Agree on them with cross-functional stakeholders before scoring, and document the rationale |
| Evidence | Record data sources, dates and assumptions for every rating |
| Sensitivity | Run weight, scenario and cost sensitivity analysis before final selection |
| Decision gates | Use stage gates (long list, short list, due diligence, approval) with explicit exit criteria |
| Post-decision review | Compare actual landed cost, ramp time, quality and risk events against the business case |
| Network review triggers | Define thresholds (tariff change, cost drift, demand shift, disruption) that reopen the decision |

**Key KPIs for monitoring a location after selection:** landed cost versus plan, ramp-up time and yield, on-time delivery, labor turnover, supplier local-content share, incentive compliance status, hazard-related downtime and the cost to serve key markets.

### Conclusion

Location decision criteria turn a high-stakes, long-lived choice into a structured, auditable process. Hard constraints remove infeasible sites. Cost models, weighted scoring and optimization compare the survivors. Scenario and sensitivity analysis test whether the answer holds up when tariffs, wages, demand or hazards change. The best criteria sets follow the node's role and tier position, such as proximity to the OEM for Tier 1, resource and energy access for raw materials, and demand density for distribution. They also reflect the organization's actual appetite for cost, risk and flexibility.

**Related Topics**

- Network design optimization and supply chain modeling
- Total cost of ownership and total landed cost modeling
- Rules of origin, tariff engineering and free trade zones
- Nearshoring, offshoring and reshoring strategy
- Supply chain risk quantification and scenario planning
- Industrial clusters, agglomeration economies and supplier park design
- Facility lifecycle, real options and lease-versus-own analysis
- Multi-criteria decision methods (AHP, TOPSIS) in sourcing and siting
- Inventory pooling, postponement and distribution network structure
- Sustainability, energy sourcing and carbon exposure in site selection