## Location Factor Identification and Classification


### Purpose and Scope

The **Center-of-Gravity (CoG) model**, and its exact form, the **Weber problem**, finds the point $x$ that minimizes weighted transport cost:

$$\min_{x}\ \sum_{i} w_i\, r_i\, d(x,p_i)$$

Here $w_i$ is the volume at node $i$, $r_i$ is the transport rate, and $d$ is the distance. These models capture only one family of influences on a site decision. Real facility decisions also depend on labor, land, utilities, taxes, regulation, risk, community, and strategy.

**Multi-criteria site selection** handles these additional influences. Every such method (factor rating, weighted scoring, the Brown–Gibson model, the Analytic Hierarchy Process, outranking methods) needs the same starting input: a defensible set of **location factors**, each classified and defined precisely enough to be measured. This topic documents how to identify location factors, how to classify them along several dimensions, how to turn them into measurable criteria, and how to connect them to quantitative models such as CoG.

**Disclaimer:** Factor lists, indicators, and numerical values below are illustrative. Appropriate factors depend on the facility type, industry, region, and strategy.

---

### Core Terminology

| Term | Meaning | Example |
| --- | --- | --- |
| Location factor | Any characteristic of a region or site that affects the cost, revenue, risk, or feasibility of operating a facility | Labor availability |
| Criterion | A factor made operational: with a direction (higher or lower is better) and a basis for comparison | Maximize skilled labor pool |
| Attribute or indicator | The measurable quantity that represents the criterion | Working-age population within a 45-minute commute |
| Measure or scale | The unit or scoring rule applied to the indicator | Persons; or a 1–5 constructed scale |
| Value function | Mapping from an indicator value to a comparable score | Min–max normalization to 0–1 |
| Weight | The relative importance of a criterion in an aggregate evaluation | 0.25 |

A factor is not usable until it has all of these components. A vague factor such as "good infrastructure" must be decomposed into measurable criteria (power capacity, highway access, broadband availability) before it can be compared across sites.

---

### Classification Schemes

No single classification suffices. The same factor is usually classified along several independent dimensions at once.

#### 1. By Decision Level

Location decisions are commonly made in funnel stages, and different factors dominate at each stage.

| Level | Decision | Typical factors | Typical data | Method emphasis |
| --- | --- | --- | --- | --- |
| Macro (country or large region) | Where in the world or nation | Political stability, tariffs and trade agreements, wage level, market access, currency, incentives | National statistics, governance indices | Knock-out screens and coarse scoring |
| Meso (metro area or corridor) | Which area | Labor pool, carrier market, congestion, regional incentives, hazard exposure, demand-weighted distance | Regional statistics, GIS, carrier quotes | CoG or Weber candidate regions plus scoring |
| Micro (site or parcel) | Which parcel or building | Zoning, parcel specification, utilities, interchange distance, community, lease terms | Site surveys, brokers, due diligence | Detailed costing and risk review |

#### 2. By Role in the Decision: Critical, Objective, Subjective

This three-way split follows the **Brown–Gibson** model for facility site selection.

| Class | Nature | Treatment | Example |
| --- | --- | --- | --- |
| Critical factors | Pass/fail requirements; non-compensatory | Binary screen; a failed site is eliminated regardless of other merits | Zoning permits warehouse use; minimum parcel area; outside the 100-year floodplain |
| Objective factors | Quantifiable in monetary terms | Converted to annualized cost and summed | Transport cost, labor cost, lease cost, utilities, net taxes |
| Subjective factors | Judgment-based or not reliably monetized | Scored on constructed scales, weighted | Labor quality, community acceptance, expansion flexibility |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="Pipeline from long list of factors to critical, objective and subjective classes and a combined location measure">
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Factor Classification Pipeline (svg_diagram)</text>
<rect x="20" y="140" width="140" height="80" rx="8" fill="#eef3fb" stroke="#1f77b4" stroke-width="2" />
<text x="90" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Long list of</text>
<text x="90" y="187" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">candidate factors</text>
<text x="90" y="205" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">identified and defined</text>
<rect x="260" y="40" width="210" height="70" rx="8" fill="#fdecea" stroke="#d62728" stroke-width="2" />
<text x="365" y="68" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Critical factors</text>
<text x="365" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Pass/fail screens (CFM = 0 or 1)</text>
<rect x="260" y="145" width="210" height="70" rx="8" fill="#eaf6ea" stroke="#2ca02c" stroke-width="2" />
<text x="365" y="173" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Objective factors</text>
<text x="365" y="193" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Monetary, annualized cost (OFM)</text>
<rect x="260" y="250" width="210" height="70" rx="8" fill="#f3edf8" stroke="#9467bd" stroke-width="2" />
<text x="365" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Subjective factors</text>
<text x="365" y="298" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Weighted scores (SFM)</text>
<rect x="560" y="140" width="180" height="80" rx="8" fill="#fff6e6" stroke="#ff7f0e" stroke-width="2" />
<text x="650" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Location Measure</text>
<text x="650" y="185" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">LM = CFM × [α·OFM +</text>
<text x="650" y="202" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">(1 − α)·SFM]</text>
<g stroke="#444444" stroke-width="1.8" fill="none" marker-end="url(#arr)">
<line x1="160" y1="170" x2="256" y2="80" />
<line x1="160" y1="180" x2="256" y2="180" />
<line x1="160" y1="190" x2="256" y2="280" />
<line x1="470" y1="75" x2="556" y2="160" />
<line x1="470" y1="180" x2="556" y2="180" />
<line x1="470" y1="285" x2="556" y2="200" />
</g>
<text x="380" y="346" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#555555">CFM, OFM, SFM: critical, objective and subjective factor measures; α: weight on objective factors</text>
</svg>

#### 3. By Measurability

| Type | Description | Scale | Example |
| --- | --- | --- | --- |
| Monetary (cost or revenue) | Directly expressed in currency per period | Ratio | Annual lease cost per square metre |
| Quantified non-monetary | Objectively measured but not in currency | Ratio or interval | Minutes to the nearest interchange; workforce size |
| Qualitative | Judgment-based; needs a constructed scale | Ordinal | Community acceptance; political stability |
| Binary | Presence or absence | Nominal | Rail siding available |

#### 4. By Direction of Preference

| Direction | Meaning | Value function shape |
| --- | --- | --- |
| Benefit (higher is better) | Labor pool size, power capacity | Increasing |
| Cost (lower is better) | Wage rate, rent, flood exposure | Decreasing |
| Target or range | An intermediate value is best | Peaked (trapezoidal or triangular) |

Target-type factors are common in logistics. Distance to a port is an example: too close can mean congestion and noise, too far means drayage cost. Treating such a factor as monotonic (always "closer is better") misrepresents the decision.

#### 5. By Cost Behavior

| Dimension | Categories | Why it matters |
| --- | --- | --- |
| Relation to throughput | Variable (transport, handling labor); fixed (lease, property tax) | Determines how factor cost scales with volume and affects sensitivity to demand forecasts |
| Timing | Recurring (rent, wages); one-time (construction, relocation, incentives) | One-time items must be annualized to be compared with recurring costs |
| Transport-related | Inbound, outbound, and inter-facility transport | These are the costs that CoG and Weber models represent |
| Non-transport | Labor, real estate, utilities, taxes | These are site-specific and are added to transport cost |

#### 6. By Position in the Flow

| Flow position | Factors |
| --- | --- |
| Inbound | Supplier proximity, inbound port or border access, inbound carrier market |
| Internal | Labor, building specifications, utilities, automation readiness |
| Outbound | Customer proximity, delivery-time coverage, outbound carrier market |

#### 7. By Certainty and Time Behavior

| Dimension | Categories | Treatment |
| --- | --- | --- |
| Certainty | Deterministic; uncertain (probabilistic) | Use expected values or scenarios for uncertain factors |
| Time behavior | Static; dynamic (trending over the facility's life) | Evaluate over the planning horizon or by scenario |
| Controllability | Controllable by the firm (lease terms, design); uncontrollable (regulation, hazards, wages) | Uncontrollable factors drive risk; controllable ones can be negotiated or engineered |

#### 8. Summary Classification Matrix

A complete factor record carries a value along every dimension.

| Dimension | Possible values |
| --- | --- |
| Level | Macro, meso, micro |
| Decision role | Critical, objective, subjective |
| Measurability | Monetary, quantified non-monetary, qualitative, binary |
| Direction | Benefit, cost, target |
| Cost behavior | Variable, fixed, one-time, recurring |
| Flow position | Inbound, internal, outbound |
| Uncertainty | Deterministic, uncertain |
| Domain | Transport, labor, market, supply, infrastructure, site, regulatory, economic, environmental, community, strategic |

---

### Factor Catalog for Logistics and Supply Chain Facilities

"Usual class" shows the most common treatment. Many factors move between classes depending on the project: power capacity, for example, is a critical screen for automated facilities and an objective cost for others.

| Domain | Factor | Typical indicators | Direction | Usual class |
| --- | --- | --- | --- | --- |
| Transportation and access | Proximity to demand | Demand-weighted mean distance or travel time; share of demand within a service-time radius | Lower (distance), higher (coverage) | Objective |
|  | Proximity to suppliers and inbound ports | Inbound weighted distance; drayage time | Lower | Objective |
|  | Highway access | Distance to interchange; number of access routes | Lower distance, higher count | Objective, sometimes critical |
|  | Rail access | Siding availability; distance to intermodal ramp | Higher | Critical or objective |
|  | Port and airport access | Distance and transit time; berth or slot availability | Lower, higher | Objective |
|  | Carrier market depth | Carriers serving the lane; rate benchmarks; backhaul availability | Higher count, lower rate | Objective |
|  | Network congestion and reliability | Travel-time variability; peak delay | Lower | Objective or subjective |
|  | Access restrictions | Truck curfews, weight limits, low-emission zones | Lower restrictiveness | Critical or objective |
| Labor | Labor availability | Working-age population within commute radius; unemployment rate | Higher | Critical or objective |
|  | Wage and benefit cost | Fully loaded hourly cost | Lower | Objective |
|  | Skills and training | Share with relevant certification; training institutions nearby | Higher | Subjective |
|  | Turnover and absenteeism | Annual turnover rate | Lower | Objective |
|  | Labor relations | Union density; strike history | Lower disruption | Subjective |
|  | Labor regulation | Working-hours rules; termination costs | Lower rigidity | Objective or subjective |
|  | Competition for labor | Nearby employers hiring similar profiles | Lower | Subjective |
| Market and demand | Market size and growth | Population, income, projected demand | Higher | Objective |
|  | Service-level fit | Share of customers reachable within promised lead time | Higher | Critical or objective |
|  | Competitor presence | Competitor facilities within a radius | Target | Subjective |
|  | Demand shift | Forecast movement of the demand-weighted centroid | Target | Subjective |
| Supply base | Supplier density and reliability | Qualified suppliers within radius; on-time performance | Higher | Objective or subjective |
|  | Raw material availability | Local supply volume | Higher | Objective |
| Infrastructure and utilities | Power | Capacity, tariff, outage frequency | Higher capacity, lower tariff | Critical or objective |
|  | Water and wastewater | Capacity, tariff | Higher | Critical or objective |
|  | Telecom and broadband | Fiber availability; latency | Higher | Critical (automation, IT) |
|  | Fuels and charging | Natural gas, EV charging, hydrogen availability | Higher | Objective |
| Site and real estate | Land or lease cost | Price or rent per square metre | Lower | Objective |
|  | Parcel size and shape | Area, coverage ratio, expansion land | Higher | Critical |
|  | Building specification | Clear height, column spacing, dock doors, floor loading, trailer parking | Higher or target | Critical or objective |
|  | Zoning and permitted use | Zoning class; permitted operating hours | Pass/fail | Critical |
|  | Geotechnical and topography | Soil bearing capacity; slope | Target | Critical or objective |
|  | Time to occupy | Months to lease start or build completion | Lower | Objective |
|  | Security | Crime rates; perimeter conditions | Higher | Subjective |
| Regulatory, political, legal | Permitting speed | Months to obtain permits | Lower | Objective |
|  | Environmental regulation | Emission limits; noise rules | Lower restrictiveness | Critical or subjective |
|  | Customs and trade zones | Free-trade-zone availability; clearance time | Higher availability, lower time | Objective |
|  | Political and legal stability | Governance indicators; contract enforcement | Higher | Subjective or critical |
|  | Tariffs and trade agreements | Duty rates; rules of origin | Lower | Objective |
| Economic and financial | Tax burden | Property, corporate, payroll, and indirect tax treatment | Lower | Objective |
|  | Incentives | Grants, abatements, training subsidies (present value) | Higher | Objective |
|  | Currency and inflation exposure | Volatility | Lower | Objective or subjective |
|  | Cost of capital | Local financing rate | Lower | Objective |
| Environmental, risk, resilience | Natural hazards | Flood, seismic, storm, wildfire exposure; expected annual loss | Lower | Critical or objective |
|  | Climate and water stress | Projected heat or drought | Lower | Subjective |
|  | Single points of failure | Dependence on one bridge, canal, or road; alternate routes | Lower | Subjective |
|  | Disruption and security risk | Unrest, theft | Lower | Subjective |
|  | Emissions and sustainability | Carbon cost; grid emission factor; renewable supply | Lower emissions, higher renewable | Objective or subjective |
| Community and quality of life | Community acceptance | Opposition; noise and traffic impact | Higher | Subjective or critical |
|  | Worker amenities | Housing, public transit for the workforce | Higher | Subjective |
|  | Manager quality of life | Schools, healthcare | Higher | Subjective |
| Strategic | Network fit | Marginal change in network cost or service | Higher | Objective |
|  | Scalability | Land and building headroom; expansion options | Higher | Subjective |
|  | Agglomeration | Presence of logistics providers and cluster services | Higher | Subjective |
|  | Flexibility and exit | Lease terms; resale or sublease liquidity | Higher | Subjective |

#### Emphasis by Facility Type

Typical dominant factors differ by facility. This is a synthesis of common practice, and any specific project should confirm its own emphasis.

| Facility type | Dominant factors | Typical critical constraints |
| --- | --- | --- |
| Regional distribution center | Demand-weighted distance, labor, highway access, lease cost | Zoning, dock and yard specification, labor availability |
| Cross-dock or consolidation hub | Network centrality, carrier density, reliability | Truck court depth, access restrictions |
| Manufacturing plant | Labor skills, supplier proximity, utilities, incentives, inbound logistics | Power capacity, environmental permits, parcel size |
| Cold-chain facility | Power reliability and cost, distance to perishable demand, refrigerated carrier availability | Power capacity, food-safety regulation |
| E-commerce fulfillment or last-mile | Delivery-time coverage, labor pool size, parcel carrier hubs, urban access | Zoning for high-traffic operation, labor availability |
| Intermodal terminal or dry port | Rail and port connectivity, land area, hinterland demand, drayage distance | Rail access, land size, community acceptance |
| Port-adjacent export hub | Port access, customs facilitation, trade zones, congestion | Customs zone, berth access |
| Spare-parts or service hub | Air access, speed to customers, security | Airport access, secure facility |
| Hazardous or chemical storage | Regulatory approvals, buffer distances, emergency response | Zoning, environmental permits, distance to populated areas |

---

### Factor Identification Process

Identification should be systematic. The goal is a set that is **complete** (no important concern omitted) without being bloated.

```mermaid
flowchart TD
    A["Define facility role and strategic objectives"] --> B["Derive operational requirements: throughput, service level, temperature, equipment"]
    B --> C["Elicit candidate factors: checklists, interviews, Delphi, cost-driver analysis"]
    C --> D["Merge duplicates and build a factor hierarchy"]
    D --> E["Classify: critical, objective, subjective; direction; level"]
    E --> F["Define indicators, scales, units, data sources"]
    F --> G{"Passes quality checks?"}
    G -- "No: redundant, non-discriminating, or unmeasurable" --> D
    G -- "Yes" --> H["Freeze factor dictionary and proceed to weighting and scoring"]
```

| Method | How it works | Strength | Limitation |
| --- | --- | --- | --- |
| Literature and checklist review | Start from standard factor lists | Fast and broad | Generic; may miss project-specific concerns |
| Operational requirements analysis | Derive factors from throughput, SKU profile, service targets, equipment needs | Ties factors to the facility's real function | Requires a clear operating concept |
| Cost-driver analysis | Rank cost elements (Pareto) and identify those that are location-sensitive | Focuses effort on high-impact factors | Misses non-cost factors |
| Stakeholder interviews and workshops | Collect concerns from operations, finance, HR, sustainability, community | Captures qualitative concerns | Dominance and bias effects |
| Delphi technique | Anonymous, iterated expert rounds | Reduces dominance bias | Slow |
| Value-focused thinking (objectives hierarchy) | Start from fundamental objectives, then derive means objectives and factors | Reduces the risk of omissions | Effort-intensive |
| Post-mortem review | Analyze past site successes and failures | Experience-grounded | Survivorship bias |
| Competitor benchmarking | Compare competitors' site choices | Market perspective | Different strategies and constraints |
| Pre-mortem | Imagine the site failed; list likely causes | Surfaces risk factors | Speculative |

---

### Properties of a Good Factor Set

The following properties follow standard decision-analysis guidance (for example, Keeney and Raiffa on attributes for multi-objective problems).

| Property | Test | Remedy |
| --- | --- | --- |
| Completeness | Does every stakeholder concern map to a factor? | Add missing factors |
| Non-redundancy (no double counting) | Do two factors capture the same effect (for example, "distance to customers" and "outbound transport cost")? | Merge, or keep only one |
| Discriminating power | Does the factor vary across candidate sites? | Drop it if all sites are identical |
| Measurability | Can an agreed indicator be measured for every site? | Create a constructed scale or a proxy |
| Independence | Can preferences for one factor be stated without knowing the level of another (needed for additive scoring)? | Combine or restructure factors |
| Parsimony | Does each factor justify the analysis effort? | Aggregate or remove |
| Comprehensibility | Do decision-makers understand it? | Rename and define clearly |
| Directional clarity | Is it unambiguous whether higher or lower is better? | Split the factor or use a target value function |
| Data comparability | Are data available for all candidates, for the same date and basis? | Use consistent sources or proxies |

**Discriminating power** can be checked directly. For factor $j$ with indicator values $x_{js}$ over candidate sites $s$:

$$\text{range}_j=\max_s x_{js}-\min_s x_{js}$$

If $\text{range}_j=0$, the factor cannot influence the ranking and should be removed. Factors with very small normalized ranges contribute almost nothing even with a high nominal weight.

**Redundancy** can be screened by computing correlations $\rho_{jk}$ between factors across candidate sites and reviewing pairs with high $\lvert\rho_{jk}\rvert$ (a common review heuristic is above about 0.8). With only a handful of candidate sites, correlation estimates are unreliable, so judgment on the causal overlap should take precedence.

A common heuristic is to keep the total number of evaluated factors in the range of roughly 10 to 25, and no more than about 7 per grouping level [Inference]. Larger sets tend to dilute weights and invite double counting.

---

### Making Factors Comparable

#### Value Functions

For a benefit factor with indicator $x$, min–max normalization maps the observed range to $[0,1]$:

$$v_j(x)=\frac{x-x_j^{\min}}{x_j^{\max}-x_j^{\min}}$$

For a cost factor, use $1-v_j(x)$. For a **target factor**, a trapezoidal function with breakpoints $a<b\le c<d$ gives full value on $[b,c]$ and declines linearly to zero at $a$ and $d$:

$$v(x)=\begin{cases}0 & x\le a\\[2pt]\dfrac{x-a}{b-a} & a<x<b\\[4pt]1 & b\le x\le c\\[2pt]\dfrac{d-x}{d-c} & c<x<d\\[4pt]0 & x\ge d\end{cases}$$

A weighted additive score then aggregates the factors:

$$S_s=\sum_j w_j\,v_j(x_{js}),\qquad \sum_j w_j=1$$

Weights must reflect the **range** of each normalized factor, not importance in the abstract. A factor that is "important" but varies little across candidates deserves a small effective weight (the swing-weighting principle).

#### Constructed Scales for Qualitative Factors

Qualitative factors need anchored descriptors so that scorers apply the scale consistently. Example for community acceptance:

| Score | Anchor description |
| --- | --- |
| 5 | Active local support; permits pre-approved; no organized opposition |
| 4 | Generally supportive; routine approvals expected |
| 3 | Mixed views; some conditions or mitigation required |
| 2 | Significant objections; extended approval process likely |
| 1 | Organized opposition; approval unlikely without major changes |

#### Converting One-Time Costs to Annual Cost

To place one-time capital $K$ on the same basis as recurring costs, use the **capital recovery factor** with discount rate $r$ and horizon $n$ years:

$$CRF=\frac{r\,(1+r)^n}{(1+r)^n-1},\qquad A=K\cdot CRF$$

For example, $K=12.0$ million USD at $r=8\%$ over $n=20$ years gives $CRF\approx0.101852$ and $A\approx1.222$ million USD per year.

#### Converting Risk Factors to Expected Cost

Hazard factors can be monetized as an expected annual loss over hazards $h$:

$$E[\text{loss}_s]=\sum_h p_{h,s}\,\ell_{h,s}$$

where $p_{h,s}$ is the annual probability of hazard $h$ at site $s$ and $\ell_{h,s}$ is the loss if it occurs. Treat this as an estimate whose accuracy depends on the underlying hazard data.

---

### Integrating Factors with Center-of-Gravity Models

Each class of factor connects to a quantitative model differently:

| Role | Factors | Treatment |
| --- | --- | --- |
| Embedded in the transport objective | Customer and supplier proximity, mode and rate structure | Captured by $\sum_i w_i r_i d(s,p_i)$ in the CoG or Weber model |
| Added site-specific costs | Labor, real estate, utilities, taxes, incentives | Added as site-specific costs to a total-cost model |
| Constraints | Zoning, parcel size, power capacity, hazard exclusion | Define the feasible candidate set |
| Scored separately | Community, skills, flexibility, agglomeration | Subjective factor scoring |
| Risk-adjusted cost | Natural hazards, disruption | Expected-loss cost term |

A unified total annual cost for candidate site $s$ is:

$$TC(s)=\underbrace{\sum_i w_i\,r_i\,d(s,p_i)}_{\text{transport}}+\underbrace{L_s+R_s+U_s+T_s}_{\text{recurring site costs}}+\underbrace{CRF\cdot K_s}_{\text{annualized capital}}+\underbrace{E[\text{loss}_s]}_{\text{expected risk cost}}$$

where $L_s,R_s,U_s,T_s$ are labor, real estate, utility, and net tax costs (incentives enter as negative cost).

Practical workflow: use the CoG or Weber solution to locate promising **regions**, screen candidate **sites** within those regions against critical factors, then evaluate surviving sites on the total-cost and subjective factors. A site slightly away from the geometric optimum often wins once labor, land, and risk factors are included.

**Double-counting caution:** If distance-based transport cost is already in the total-cost model, a separate "proximity to customers" score for the same effect double counts it. Use the scored factor only for aspects not in the cost model, such as service-time coverage.

---

### Worked Example: Classified Factors in a Brown–Gibson Evaluation

**Situation.** A regional distribution center has four candidate sites (A, B, C, D). The identified factors are classified as follows.

| Factor | Class | Measurement | Direction |
| --- | --- | --- | --- |
| Zoning permits distribution use | Critical | Pass/fail | Pass |
| Parcel area at least 12 ha | Critical | Pass/fail | Pass |
| Outside the 100-year floodplain | Critical | Pass/fail | Pass |
| Transport cost | Objective | USD million per year | Lower |
| Labor cost | Objective | USD million per year | Lower |
| Real estate cost | Objective | USD million per year | Lower |
| Utilities cost | Objective | USD million per year | Lower |
| Taxes net of incentives | Objective | USD million per year | Lower |
| Labor quality and skills | Subjective | Score 1–9; weight 0.30 | Higher |
| Permitting and community | Subjective | Score 1–9; weight 0.20 | Higher |
| Resilience (hazard risk) | Subjective | Score 1–9; weight 0.25 | Higher |
| Expansion flexibility | Subjective | Score 1–9; weight 0.25 | Higher |

**Brown–Gibson Location Measure.** For site $s$:

$$LM_s=CFM_s\times\big[\alpha\,OFM_s+(1-\alpha)\,SFM_s\big]$$

- $CFM_s=\prod_k c_{ks}$, where $c_{ks}\in\{0,1\}$ is the result of critical screen $k$.
- $OFM_s=\dfrac{1/C_s}{\sum_{t}1/C_t}$, where $C_s$ is the total annual cost of objective factors at site $s$.
- $SFM_s=\sum_j w_j\,S_{js}$, where $S_{js}=x_{js}/\sum_t x_{jt}$ is the site's normalized share of the factor score.
- $\alpha\in[0,1]$ is the weight on objective factors.

In this implementation, normalization sums run over sites that pass the critical screens, so eliminated sites do not distort the shares.

**Critical screens.** Site D fails the zoning screen and is eliminated ($CFM_D=0$). Sites A, B, and C pass all screens.

**Objective factors (USD million per year).**

| Site | Transport | Labor | Real estate | Utilities | Net taxes | Total |
| --- | --- | --- | --- | --- | --- | --- |
| A | 4.80 | 2.10 | 1.60 | 0.35 | 0.25 | 9.10 |
| B | 4.20 | 2.45 | 1.95 | 0.30 | 0.40 | 9.30 |
| C | 5.30 | 1.85 | 1.20 | 0.38 | 0.12 | 8.85 |
| D | 4.50 | 2.00 | 1.40 | 0.33 | 0.20 | 8.43 |

**Subjective raw scores (1–9).**

| Factor (weight) | A | B | C |
| --- | --- | --- | --- |
| Labor quality and skills (0.30) | 7 | 8 | 5 |
| Permitting and community (0.20) | 6 | 5 | 8 |
| Resilience (0.25) | 7 | 6 | 4 |
| Expansion flexibility (0.25) | 8 | 5 | 7 |

**Implementation:**

```python
import numpy as np

sites = ["A", "B", "C", "D"]

# ---- 1. Critical (knock-out) factors: 1 = pass, 0 = fail ----
critical = {
    "Zoning permits distribution use": [1, 1, 1, 0],
    "Parcel area at least 12 ha":      [1, 1, 1, 1],
    "Outside 100-year floodplain":     [1, 1, 1, 1],
}
CFM = np.prod(np.array(list(critical.values())), axis=0)      # 1 only if every screen is passed

# ---- 2. Objective factors: annual cost in USD million ----
costs = {
    "Transport":            [4.80, 4.20, 5.30, 4.50],
    "Labor":                [2.10, 2.45, 1.85, 2.00],
    "Real estate":          [1.60, 1.95, 1.20, 1.40],
    "Utilities":            [0.35, 0.30, 0.38, 0.33],
    "Taxes net of incentives": [0.25, 0.40, 0.12, 0.20],
}
C = np.sum(np.array(list(costs.values())), axis=0)

feasible = CFM == 1
inv = np.where(feasible, 1.0 / C, 0.0)
OFM = inv / inv.sum()                                          # normalized over feasible sites

# ---- 3. Subjective factors: raw scores 1-9, factor weights sum to 1 ----
subj = {   # name: (weight, [scores for A, B, C, D])
    "Labor quality and skills":   (0.30, [7, 8, 5, 6]),
    "Permitting and community":   (0.20, [6, 5, 8, 7]),
    "Resilience (hazard risk)":   (0.25, [7, 6, 4, 6]),
    "Expansion flexibility":      (0.25, [8, 5, 7, 6]),
}
SFM = np.zeros(len(sites))
for wgt, sc in subj.values():
    sc = np.where(feasible, np.array(sc, float), 0.0)
    SFM += wgt * sc / sc.sum()                                 # normalize each factor over feasible sites

def lm(alpha):
    return CFM * (alpha * OFM + (1 - alpha) * SFM)

fmt = lambda arr, nd: {s: round(float(v), nd) for s, v in zip(sites, arr)}
print("Total annual cost (USD m):", fmt(C, 2))
print("CFM:", {s: int(v) for s, v in zip(sites, CFM)})
print("OFM:", fmt(OFM, 4))
print("SFM:", fmt(SFM, 4))
print("\nLM for alpha = 0.6:", fmt(lm(0.6), 4))

print("\nSensitivity of LM to alpha (weight on objective factors):")
print(f"{'alpha':>6s}" + "".join(f"{s:>9s}" for s in sites) + f"{'best':>7s}")
for a in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0):
    v = lm(a)
    print(f"{a:6.1f}" + "".join(f"{x:9.4f}" for x in v) + f"{sites[int(np.argmax(v))]:>7s}")

# ---- 4. Utility helpers ----
def minmax_benefit(x):
    x = np.asarray(x, float); return (x - x.min()) / (x.max() - x.min())

def minmax_cost(x):
    return 1.0 - minmax_benefit(x)

def crf(r, n):
    """Capital recovery factor: converts a one-time cost to an equal annual cost."""
    return r * (1 + r) ** n / ((1 + r) ** n - 1)

print("\nMin-max value, cost factor (lower is better), annual cost A,B,C:",
      minmax_cost(C[:3]).round(3))
print("Capital recovery factor (8%, 20 years):", round(crf(0.08, 20), 6),
      "-> annual cost of 12.0 USD m:", round(12.0 * crf(0.08, 20), 4))

# ---- 5. Rank-reversal point between the two leading sites A and C ----
iA, iC = sites.index("A"), sites.index("C")
alpha_star = (SFM[iA] - SFM[iC]) / ((SFM[iA] - SFM[iC]) + (OFM[iC] - OFM[iA]))
print("\nA and C tie at alpha =", round(float(alpha_star), 4))
```

**Output:**

```text
Total annual cost (USD m): {'A': 9.1, 'B': 9.3, 'C': 8.85, 'D': 8.43}
CFM: {'A': 1, 'B': 1, 'C': 1, 'D': 0}
OFM: {'A': 0.3326, 'B': 0.3254, 'C': 0.342, 'D': 0.0}
SFM: {'A': 0.3711, 'B': 0.3234, 'C': 0.3055, 'D': 0.0}

LM for alpha = 0.6: {'A': 0.348, 'B': 0.3246, 'C': 0.3274, 'D': 0.0}

Sensitivity of LM to alpha (weight on objective factors):
 alpha        A        B        C        D   best
   0.0   0.3711   0.3234   0.3055   0.0000      A
   0.2   0.3634   0.3238   0.3128   0.0000      A
   0.4   0.3557   0.3242   0.3201   0.0000      A
   0.6   0.3480   0.3246   0.3274   0.0000      A
   0.8   0.3403   0.3250   0.3347   0.0000      A
   1.0   0.3326   0.3254   0.3420   0.0000      C

Min-max value, cost factor (lower is better), annual cost A,B,C: [0.444 0.    1.   ]
Capital recovery factor (8%, 20 years): 0.101852 -> annual cost of 12.0 USD m: 1.2222

A and C tie at alpha = 0.8747
```

**Interpretation:**

- Site D has the lowest total cost (8.43 million USD per year) but is eliminated by a critical factor. This illustrates why critical screens must be applied before compensatory scoring: low cost cannot compensate for a legal impossibility.
- Site A has the highest location measure for every $\alpha$ below about 0.875. Site C wins only if the decision is almost entirely based on objective cost.
- The inverse-cost normalization compresses differences: total costs differ by about 5% across A, B, and C, but the OFM values lie in a narrow band (0.3254 to 0.3420). Subjective factors therefore influence the result more than the cost difference alone suggests. Where cost differences are decision-relevant, use cost-difference-aware scaling (for example, min–max values or direct cost-equivalent conversion) and report the cost gap alongside the score.
- The sensitivity table and the tie point $\alpha^*=\dfrac{SFM_A-SFM_C}{(SFM_A-SFM_C)+(OFM_C-OFM_A)}\approx0.8747$ show how robust the ranking is to the objective-versus-subjective weighting. This is a basic stability check that should accompany every weighted result.

---

### Documenting Factors: The Factor Dictionary

Every factor should be recorded in a dictionary so that scoring is repeatable and auditable.

| Field | Description | Example |
| --- | --- | --- |
| ID | Unique code | F-LAB-03 |
| Name | Short label | Labor availability |
| Definition | Precise statement | Working-age persons within a 45-minute commute of the site |
| Level | Macro, meso, micro | Meso |
| Class | Critical, objective, subjective | Objective |
| Direction | Higher, lower, target | Higher |
| Indicator and unit | Measure | Persons |
| Scale type | Ratio, ordinal, binary | Ratio |
| Data source and date | Provenance | National labor survey, latest annual release |
| Value function | Mapping rule | Min–max normalization |
| Weight | Assigned importance | 0.15 |
| Owner | Responsible reviewer | HR analytics |

Example entries:

| ID | Name | Class | Indicator | Direction | Value function |
| --- | --- | --- | --- | --- | --- |
| F-ZON-01 | Zoning permits distribution use | Critical | Zoning classification | Pass/fail | Binary screen |
| F-COM-02 | Community acceptance | Subjective | Constructed scale 1–5 | Higher | Linear on scale |

---

### Common Pitfalls

- **Factors chosen for data convenience.** Measurable factors crowd out important ones that are harder to measure. Identify first, then find measures.
- **Double counting.** A cost model and a score that both reflect proximity to customers inflate its influence.
- **Non-discriminating factors.** Factors that are the same at every site add noise and false precision.
- **Treating importance as weight.** Weights must reflect the range of variation across the candidates, not importance in the abstract.
- **Mixing cost and score units.** Combine monetary and scored factors through a defined framework, never by adding raw numbers.
- **Misclassifying critical factors as scored.** A binding legal or physical constraint should be a screen, not a weight that can be offset.
- **Missing target-type factors.** Applying a monotonic value function to a factor with an optimal range misrepresents preferences.
- **Ignoring time dynamics.** Wages, incentives, congestion, and hazards change over the facility's life.
- **Inconsistent scorers.** Qualitative scales without anchors produce unreliable scores. Use anchored descriptors and multiple raters.
- **Overlooking inter-factor interactions.** Combined effects (such as labor shortage plus high turnover) may need to be modeled jointly.
- **Skipping sensitivity analysis.** Report how rankings change with weights and $\alpha$.

---

**Key Points**

- A **location factor** becomes a usable criterion only when it has a definition, a direction, an indicator, a scale, and a data source.
- Classification is **multi-dimensional**: by decision level (macro, meso, micro), decision role (critical, objective, subjective), measurability, direction, cost behavior, flow position, and certainty.
- **Critical factors** are non-compensatory screens; **objective factors** are annualized monetary costs; **subjective factors** are weighted scores on constructed scales.
- Identification should combine structured methods: requirements analysis, cost-driver analysis, stakeholder workshops, Delphi, value-focused thinking, post-mortems, and pre-mortems.
- A good factor set is **complete, non-redundant, discriminating, measurable, and parsimonious**. Double counting and non-discriminating factors are the most common defects.
- Factors connect to **CoG and Weber models** in four ways: transport cost is embedded in the objective, other site costs are added, constraints define the feasible set, and the remaining factors are scored.
- In the worked example, the cheapest site was eliminated by a critical screen, and the final ranking depended on the objective-versus-subjective weight, with a tie point near $\alpha\approx0.875$.
- All factor values in this document are illustrative. Real projects require site-specific data and documented sources.

**Conclusion**

Location factor identification and classification determines what a site selection analysis can see. A complete, well-classified, and precisely defined factor set lets quantitative tools such as CoG handle the transport-cost component, lets cost models handle monetizable site factors, and lets scoring handle the qualitative remainder, with critical constraints applied first. Poor identification (omitted concerns, double counting, ambiguous measures) cannot be corrected by sophisticated weighting or optimization afterwards, so this step deserves systematic method and documentation.

**Related Topics**

- Weighting methods: direct rating, rank-order centroid, swing weighting, pairwise comparison
- Factor rating and weighted scoring methods
- Analytic Hierarchy Process for site selection
- Outranking methods (ELECTRE, PROMETHEE) and TOPSIS
- Brown–Gibson model extensions and sensitivity analysis
- Total landed cost and total cost of ownership models for sites
- Risk-adjusted location evaluation and scenario analysis
- Delphi studies and expert elicitation for location criteria
- GIS-based site suitability analysis
- Integrating CoG results with candidate-site screening