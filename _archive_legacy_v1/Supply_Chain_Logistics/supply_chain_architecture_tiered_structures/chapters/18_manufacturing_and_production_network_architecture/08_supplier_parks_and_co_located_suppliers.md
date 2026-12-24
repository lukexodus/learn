## Supplier Parks and Co-Located Suppliers


A supplier park is a cluster of supplier facilities located adjacent to, or within a short distance of, a customer's assembly or production plant, designed so that materials and components flow to the line with minimal transportation, handling, and inventory. Co-located suppliers are the broader category: suppliers whose production or logistics operations sit at or beside the customer's site, whether in a formally planned park, inside the customer's own building (an in-plant or on-site supplier), or on a shared campus. The concept is most established in automotive assembly, where sequenced, high-variety, high-volume components must arrive in exact order and timing, but it also appears in aerospace, appliances, heavy equipment, electronics, and process industries. Its logic is to replace long, buffered supply lines with short, tightly coupled flows and close collaboration. This reference covers definitions and configurations, the economic and operational rationale, design and layout, delivery and synchronization mechanisms, commercial and governance models, quantitative evaluation, risks, and common failure modes.

### 1. Core Concepts

**Key Points**

- **Proximity replaces inventory.** The shorter and more reliable the flow from supplier to point of use, the less safety stock, pipeline stock, and expediting the system needs.
- **Co-location is a spectrum**, from a supplier's plant across the road, to a shared industrial park, to a supplier operating a cell or module assembly inside the customer's building.
- **Value comes from coupling.** Benefits (sequencing, engineering change speed, quality feedback, reduced logistics cost) depend on genuine integration of planning, information, and problem-solving, not just physical adjacency.
- **Dependence is mutual and high.** Because the supplier is often dedicated to one customer's site and the customer has little buffer, a failure on either side propagates quickly, making governance and resilience design central.
- The prevalence of any one configuration varies by industry, region, and product complexity, and precise adoption rates are not asserted here. [Unverified]

| Term | Meaning |
| --- | --- |
| Supplier park | A cluster of supplier facilities adjacent to a customer plant, often planned and sometimes developed by the customer or a third party |
| Co-located supplier | Supplier whose operations are at or immediately beside the customer's site |
| In-plant / on-site supplier | Supplier operating inside the customer's building, often under the customer's roof and utilities |
| Supplier campus / industrial park | Multi-tenant site hosting several suppliers, sometimes multiple customers |
| Just-in-sequence (JIS) | Delivery of parts in the exact order in which they will be installed |
| Just-in-time (JIT) | Delivery of parts in the required quantity at the required time |
| Module / system supplier | Supplier delivering an assembled subsystem (for example a seat, cockpit, or front-end module) rather than individual parts |
| Line-side delivery | Delivery directly to the point of use on the production line |
| Milk run | Scheduled collection route visiting multiple suppliers, used when suppliers are not co-located |
| Tier 1 / Tier 2 | Direct suppliers to the customer / suppliers to those direct suppliers |
| Logistics service provider (LSP) | Third party operating warehousing, sequencing, or delivery within or near the park |

### 2. Configurations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="100%" role="img">
<title>Co-Location Configurations (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Co-Location Configurations (svg_diagram)</text>
<rect x="20" y="50" width="230" height="270" rx="10" fill="#e3f2fd" stroke="#1565c0" />
<text x="135" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0d3c73">Adjacent Supplier</text>
<rect x="80" y="110" width="110" height="60" rx="6" fill="#bbdefb" stroke="#1565c0" />
<text x="135" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0d3c73">Customer Plant</text>
<rect x="40" y="210" width="80" height="40" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="80" y="234" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#6b4a00">Supplier A</text>
<rect x="150" y="210" width="80" height="40" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="190" y="234" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#6b4a00">Supplier B</text>
<line x1="80" y1="210" x2="105" y2="172" stroke="#555" stroke-width="2" />
<line x1="190" y1="210" x2="165" y2="172" stroke="#555" stroke-width="2" />
<text x="135" y="285" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#0d3c73">Separate buildings, short haul,</text>
<text x="135" y="299" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#0d3c73">often a dedicated road or conveyor</text>
<rect x="275" y="50" width="230" height="270" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="390" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1b4d1f">Supplier Park</text>
<rect x="335" y="110" width="110" height="55" rx="6" fill="#c8e6c9" stroke="#2e7d32" />
<text x="390" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b4d1f">Customer Plant</text>
<rect x="295" y="190" width="60" height="35" rx="5" fill="#fff8e1" stroke="#f9a825" />
<rect x="360" y="190" width="60" height="35" rx="5" fill="#fff8e1" stroke="#f9a825" />
<rect x="425" y="190" width="60" height="35" rx="5" fill="#fff8e1" stroke="#f9a825" />
<rect x="295" y="235" width="190" height="30" rx="5" fill="#f3e5f5" stroke="#8e24aa" />
<text x="390" y="254" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#4a1259">Shared logistics / sequencing hub</text>
<text x="325" y="212" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#6b4a00">S1</text>
<text x="390" y="212" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#6b4a00">S2</text>
<text x="455" y="212" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#6b4a00">S3</text>
<text x="390" y="290" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1b4d1f">Cluster with shared infrastructure</text>
<text x="390" y="304" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1b4d1f">and common logistics</text>
<rect x="530" y="50" width="230" height="270" rx="10" fill="#fce4ec" stroke="#c2185b" />
<text x="645" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#7a0d3a">In-Plant Supplier</text>
<rect x="560" y="100" width="170" height="150" rx="8" fill="#f8bbd0" stroke="#c2185b" />
<text x="645" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7a0d3a">Customer Building</text>
<rect x="580" y="135" width="60" height="40" rx="5" fill="#fff8e1" stroke="#f9a825" />
<text x="610" y="159" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#6b4a00">Supplier cell</text>
<rect x="650" y="135" width="60" height="40" rx="5" fill="#e3f2fd" stroke="#1565c0" />
<text x="680" y="159" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#0d3c73">Line</text>
<line x1="640" y1="155" x2="650" y2="155" stroke="#555" stroke-width="2" />
<text x="645" y="285" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#7a0d3a">Supplier cell inside the customer's</text>
<text x="645" y="299" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#7a0d3a">plant, feeding the line directly</text>
</svg>

| Configuration | Description | Typical Use | Distinguishing Feature |
| --- | --- | --- | --- |
| **Adjacent single supplier** | A supplier plant beside the customer plant | High-volume, bulky, or sequenced modules | Dedicated link (road, bridge, conveyor) |
| **Supplier park (cluster)** | Several suppliers in a planned area near the plant | Automotive and similar with many module suppliers | Shared infrastructure, common logistics and services |
| **In-plant supplier** | Supplier operations inside the customer's building | Modules assembled at the line, short cycle, heavy customization | Shortest flow; supplier staff work in the customer's facility |
| **Supplier campus / industrial park** | Multi-tenant site serving one or several customers | Regional manufacturing clusters, shared services | Landlord or developer manages infrastructure |
| **Logistics hub / consolidation center** | Nearby facility holding, sequencing, or kitting parts from non-co-located suppliers | Where full co-location is impractical | Preserves JIT/JIS benefits with off-site suppliers |
| **Virtual co-location** | Distant suppliers integrated by data, vendor-managed inventory, and frequent deliveries | Global sourcing with tight information coupling | Proximity replaced by visibility and reliability [Inference] |

### 3. Rationale and Value Drivers

| Driver | Mechanism |
| --- | --- |
| **Reduced inventory** | Short, reliable flow lowers safety stock and pipeline stock; deliveries can be measured in hours |
| **Sequencing capability** | Bulky, high-variety items (seats, bumpers, instrument panels) can be built to the line's exact sequence |
| **Lower logistics cost** | Shorter haul, less packaging, fewer trucks, less handling; returnable containers on short loops |
| **Lower freight and transport risk** | Fewer border crossings, less exposure to transport delay and damage |
| **Faster engineering change** | Design and process changes propagate rapidly with engineers in close contact |
| **Quality feedback loop** | Defects discovered at the line can be traced to the source within hours, enabling fast containment |
| **Space and capital efficiency** | Customer avoids building capability for module assembly; supplier invests in the cell |
| **Flexibility in mix** | Supplier reacts to daily mix changes with minimal buffer |
| **Collaboration and learning** | Joint improvement, benchmarking, and co-development are easier when teams meet daily |
| **Local content and regional presence** | A park can anchor local supplier development and support local-content requirements |
| **Environmental benefit** | Shorter transport reduces emissions per unit, though total effect depends on the overall network |

**Countervailing costs:** capital for site infrastructure and dedicated supplier assets, concentration and dependency, loss of supplier scale if the supplier serves only the local plant, reduced flexibility to switch suppliers, and demanding synchronization requirements. [Inference]

### 4. Design Principles

#### 4.1 Site and Layout

- **Flow orientation.** Arrange suppliers so material moves in a short, unidirectional path toward the line, avoiding cross-traffic and back-hauls.
- **Dedicated links.** Use conveyors, covered walkways, bridges, dedicated roads, or automated guided vehicles for high-frequency flows; the mode depends on part size, sequence discipline, and throughput.
- **Shared infrastructure.** Common utilities, waste handling, security, IT, and canteen reduce duplication but require clear allocation rules.
- **Expansion allowance.** Reserve space for adding suppliers or capacity as models and volumes change.
- **Buffer and staging.** Include compact staging or sequencing areas near the line to absorb small timing variation.
- **Safety and access.** Segregate vehicle and pedestrian flow; plan fire, emergency, and hazardous-material handling for tenant operations.

#### 4.2 Choosing Which Suppliers to Co-Locate

Co-location suits a subset of the supply base. Screening factors include:

| Factor | Favors Co-Location |
| --- | --- |
| **Volume and frequency** | High volume, high-frequency delivery |
| **Part size and value density** | Bulky, low value density, expensive to ship (seats, glass, fuel tanks) |
| **Variant complexity** | High variety requiring sequence delivery |
| **Fragility and packaging** | Damage-prone parts requiring specialized packaging |
| **Design change rate** | Frequent engineering change with tight coordination |
| **Assembly integration** | Module assembly that can be done close to the line |
| **Supplier dedication** | Supplier can dedicate capacity to this site without unacceptable scale loss |
| **Customer-specific tooling** | Assets that are specific to the customer and need no scale elsewhere |
| **Lead-time and risk sensitivity** | Long or uncertain external lead times that proximity eliminates |

Commodity, low-variety, low-bulk items with stable designs typically remain on standard logistics (milk runs, consolidation hubs) without co-location.

**Example: co-location candidate screening**

```python
import pandas as pd

parts = pd.DataFrame({
    "part":            ["Seat module", "Wiring harness", "Bumper", "Fasteners", "Cockpit", "Bearings"],
    "annual_volume":   [400_000, 400_000, 400_000, 8_000_000, 400_000, 1_200_000],
    "variants":        [60, 40, 25, 3, 45, 4],
    "bulk_score":      [0.9, 0.5, 0.9, 0.05, 0.85, 0.1],    # 0..1, higher = bulkier per value
    "change_rate":     [0.7, 0.6, 0.4, 0.05, 0.65, 0.1],    # engineering change intensity
    "sequence_needed": [1, 1, 1, 0, 1, 0],
})

def score(row):
    return (0.30 * min(row["variants"] / 50, 1.0)
            + 0.25 * row["bulk_score"]
            + 0.20 * row["change_rate"]
            + 0.25 * row["sequence_needed"])

parts["colocation_score"] = parts.apply(score, axis=1).round(2)
parts["recommend"] = parts["colocation_score"].apply(
    lambda s: "Co-locate" if s >= 0.65 else ("Consider hub" if s >= 0.40 else "Standard logistics"))

print(parts[["part", "colocation_score", "recommend"]]
      .sort_values("colocation_score", ascending=False).to_string(index=False))
```

**Output**

The script prints each part with a co-location score and recommendation. Bulky, high-variety, sequenced items score highest and are recommended for co-location, while small, low-variety fasteners and bearings map to standard logistics. The weights and thresholds are illustrative and should be calibrated to the operation.

### 5. Synchronization and Delivery Mechanisms

Co-location's value depends on tight synchronization. The main mechanisms are:

| Mechanism | Description | Typical Use |
| --- | --- | --- |
| **JIS (just-in-sequence)** | Parts delivered in the exact build sequence, triggered by vehicle or unit order data | Seats, cockpits, bumpers, wheels |
| **JIT delivery** | Deliveries in the required quantity at the required time, often several per shift | Common components with moderate variety |
| **Kanban / pull signals** | Replenishment triggered by consumption at the line | Stable, repetitive parts |
| **Continuous flow (conveyor or AGV)** | Direct physical link from supplier to line | Very high volume and frequency |
| **Vendor-managed inventory (VMI)** | Supplier manages stock at or near the plant based on agreed levels | Moderate variety, predictable demand |
| **Line-side presentation** | Parts staged in ergonomic containers at point of use | All line-fed parts |
| **Returnable packaging loops** | Short closed loops of containers between supplier and line | Reduces packaging waste and handling |
| **Electronic data interchange (EDI) / APIs** | Real-time production schedules, sequence lists, and shortage alerts | All co-located flows |

**Sequence lead time.** For a JIS supplier, the time window between receiving the sequence call and the line's need is the supplier's available response time. If the supplier must build to the call, the window must exceed the sum of build time, quality check, and transport:

$$T_{window} \ge t_{build} + t_{check} + t_{transport} + t_{safety}$$

Proximity shrinks $t_{transport}$ (and its variability), allowing a shorter window and later order freeze, which improves the customer's flexibility to accept late mix changes. The tighter the window, the less tolerance for supplier disruption.

**Inventory and lead-time relationship.** Safety stock for a line-fed item depends on demand variability during the replenishment interval. With replenishment lead time $L$ and daily demand standard deviation $\sigma_d$:

$$SS = z \, \sigma_d \sqrt{L}$$

Co-location reduces $L$ (from days to hours), so safety stock falls in proportion to $\sqrt{L}$. Pipeline inventory falls linearly with $L$:

$$I_{pipe} = D \cdot L$$

where $D$ is daily consumption.

**Example: inventory savings from shorter lead time**

```python
import math

daily_demand   = 1_000       # units per day consumed at the line
sigma_daily    = 120         # daily demand standard deviation
z              = 1.65        # service factor (~95%)
unit_value     = 80.0
carrying_rate  = 0.22        # annual carrying cost fraction

def inventory_cost(lead_time_days):
    safety   = z * sigma_daily * math.sqrt(lead_time_days)
    pipeline = daily_demand * lead_time_days
    units    = safety + pipeline
    return units, units * unit_value * carrying_rate

for label, L in (("Remote supplier (5 days)", 5.0),
                 ("Regional hub (1 day)", 1.0),
                 ("Co-located (0.15 day)", 0.15)):
    units, cost = inventory_cost(L)
    print(f"{label:26s} inventory units={units:8,.0f}  annual carrying cost={cost:10,.0f}")
```

**Output**

The script prints inventory units and annual carrying cost for three lead-time cases. Both fall sharply as lead time shrinks, with the largest absolute effect from the pipeline term. The parameters are illustrative.

### 6. Development, Ownership, and Commercial Models

| Model | Who Develops and Owns | Commercial Terms | Notes |
| --- | --- | --- | --- |
| **Customer-developed park** | Customer builds infrastructure and leases space or provides it under supply terms | Rent or facility charge; supply contract | Customer controls layout and standards; capital-heavy for customer |
| **Third-party developer / landlord** | Developer builds and leases units to suppliers | Suppliers pay rent; customer signs supply contracts with suppliers | Shifts capital to developer; requires lease alignment with supply terms |
| **Supplier-funded** | Suppliers build their own facilities on allocated land | Long-term supply contracts justify the investment | Requires volume and duration commitment from the customer |
| **Public-private / incentive-backed** | Government or regional agency provides land, utilities, or incentives | Local-content and employment commitments often attached | Terms and clawback provisions vary by jurisdiction [Unverified] |
| **In-plant contract** | Supplier operates inside customer's building under a service or supply agreement | Fee per unit, fixed fee plus variable, or cost-plus | Space and utilities allocation must be explicit |
| **Logistics operator model** | Third-party logistics provider runs sequencing, warehousing, or delivery for the park | Service fee, often per movement or per unit | LSP becomes a critical dependency |

**Typical commercial protections and commitments**

- **Volume and duration alignment.** Supplier investment in a dedicated facility usually requires a supply agreement matching the asset's payback period, or a buy-out or compensation clause if the customer exits early.
- **Asset ownership and step-in rights.** Specify who owns buildings, tooling, and equipment, and whether the customer may take over operations if the supplier fails.
- **Capacity commitments.** Supplier commitment to flex within volume bands; customer commitment on forecast accuracy and minimum volumes.
- **Pricing.** Fixed price with cost-down expectations, open-book, or indexation; treatment of shared-service charges.
- **Shared-service cost allocation.** Rules for utilities, security, waste, maintenance, and common logistics, often by floor area, consumption, or usage.
- **Exit and transition.** Terms for wind-down, asset disposition, and transfer of work if the relationship ends.

**Payback alignment.** A supplier's investment in a dedicated facility with capital $I$ and annual net cash benefit $\Delta CF$ over the contract term $T$ requires:

$$\sum_{t=1}^{T} \frac{\Delta CF}{(1+r)^t} \ge I$$

If the supply contract is shorter than the payback period, the supplier bears stranded-asset risk and will price accordingly or decline to invest. Contract length, buy-out formulas, and volume guarantees are therefore linked to the investment.

### 7. Economic Evaluation

A total-cost comparison between co-located supply and conventional remote supply captures logistics, inventory, quality, and investment effects.

$$TC_{coloc} = P_c + L_c + I_c + Q_c + F_c + G_c, \qquad TC_{remote} = P_r + L_r + I_r + Q_r + F_r + G_r$$

where $P$ is purchase price, $L$ logistics and packaging, $I$ inventory carrying cost, $Q$ quality and failure cost, $F$ facility and infrastructure cost (allocated), and $G$ governance and risk cost. Co-location typically lowers $L$, $I$, and $Q$ but may raise $P$ (dedicated, sub-scale supplier), $F$, and $G$.

**Break-even.** With the annual saving in logistics, inventory, and quality cost $\Delta S$ and the annualized incremental facility and price cost $\Delta C$, co-location pays when:

$$\Delta S > \Delta C$$

**Example: comparing co-located and remote supply**

```python
def total_cost(price, logistics, inventory, quality, facility, governance, volume):
    per_unit = price + logistics + inventory + quality
    annual_fixed = facility + governance
    return per_unit * volume + annual_fixed

volume = 400_000

remote = total_cost(price=210.0, logistics=14.0, inventory=6.5, quality=4.0,
                    facility=0.0,        governance=250_000, volume=volume)
coloc  = total_cost(price=214.0, logistics=3.0,  inventory=1.2, quality=1.8,
                    facility=2_400_000,  governance=450_000, volume=volume)

print(f"Remote supply annual cost : {remote:,.0f}")
print(f"Co-located annual cost    : {coloc:,.0f}")
print(f"Annual saving (co-locate) : {remote - coloc:,.0f}")

# Break-even volume where co-location becomes cheaper
per_unit_remote = 210.0 + 14.0 + 6.5 + 4.0
per_unit_coloc  = 214.0 + 3.0 + 1.2 + 1.8
fixed_diff = (2_400_000 + 450_000) - 250_000
q_star = fixed_diff / (per_unit_remote - per_unit_coloc)
print(f"Break-even volume         : {q_star:,.0f} units per year")
```

**Output**

The script prints annual cost for each option, the annual saving, and the break-even volume above which co-location is cheaper. Under the illustrative inputs, co-location carries a slightly higher purchase price and substantial fixed cost but wins on logistics, inventory, and quality at sufficient volume. The numbers are invented for demonstration.

Real evaluations should also include one-time costs (site preparation, tooling, relocation), risk costs, the value of flexibility and speed to market, and sensitivity to volume and model-life uncertainty. Because supplier parks are tied to a specific plant and product program, the **model-life risk** (programs ending or moving) is a major factor. [Inference]

### 8. Governance and Operational Integration

**Governance structure**

- A **park management entity** (customer, developer, or joint) handles site rules, shared services, security, and common infrastructure.
- **Joint operating committees** align schedules, quality, safety, and improvement priorities among the customer and tenants.
- A **single point of coordination** for logistics (an internal team or an LSP) avoids conflicting instructions.
- **Clear decision rights** determine who authorizes changes to layout, shared assets, and access.

**Operational integration**

| Area | Practice |
| --- | --- |
| **Planning** | Shared production schedule and sequence data; frequent horizon updates; rapid shortage communication |
| **Quality** | Joint quality gates, line-side defect feedback within hours, containment protocols, and common problem-solving methods |
| **Engineering change** | Coordinated change windows, shared change-control process, supplier presence in change reviews |
| **Continuous improvement** | Joint kaizen events, shared metrics, benchmarking across tenants |
| **Safety and environment** | Common safety rules, contractor management, emergency response, environmental permitting responsibilities |
| **IT and data** | Integrated scheduling, sequence, and inventory visibility; cybersecurity requirements for connected systems |
| **Workforce** | Coordination on shifts, access, training, and labor-relations effects of mixed workforces on one site |

### 9. Resilience and Risk

Tight coupling increases both efficiency and vulnerability.

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Single-site concentration** | A fire, flood, or utility failure at the park disables multiple suppliers and the customer | Redundant utilities, fire separation, qualified off-site backup for critical parts, business continuity plans |
| **Supplier failure** | Insolvency or operational failure of a co-located supplier halts the line quickly | Financial monitoring, step-in rights, tooling ownership clauses, safety stock for critical items |
| **Low buffer** | JIS/JIT flows tolerate little variation | Small strategic buffers, monitoring, rapid escalation, flexible labor |
| **Dependency on one customer** | Supplier sub-scale and exposed to a single customer's volumes | Volume commitments, buy-out clauses, potential to serve other customers |
| **Sub-tier exposure** | Co-located supplier depends on distant sub-tier suppliers not visible to the customer | Multi-tier visibility, buffer of critical raw materials at the park, sub-tier disclosure |
| **Labor disruption** | Strike at one tenant affects all | Communication, contingency staffing, contract terms |
| **Cyber and IT** | Shared systems create common-mode failure | Segmented networks, security standards, recovery plans |
| **Model-life and program risk** | Asset stranded if the program ends or moves | Contract term aligned with payback, buy-out and transition provisions |
| **Regulatory and permitting** | Shared-site permitting issues can affect all tenants | Clear allocation of permit responsibility |
| **Logistics operator failure** | LSP running the hub becomes a single point of failure | Performance monitoring, step-in, alternative operators |

**Recovery time framing.** For each critical part, compare the time to recover the supplier ($TTR$) with the time the line can survive on buffer stock ($TTS$). Exposure exists where:

$$\max(0, \; TTR - TTS) > 0$$

Co-location usually shortens $TTS$ (little buffer) and may lengthen or shorten $TTR$ depending on how quickly an alternative source can be qualified, so critical parts warrant explicit contingency planning. Estimating $TTR$ is uncertain and best tested through scenario exercises. [Speculation]

### 10. Comparison With Alternative Supply Models

| Model | Proximity | Inventory | Flexibility to Switch Supplier | Coordination Effort | Typical Fit |
| --- | --- | --- | --- | --- | --- |
| **Supplier park / co-location** | Very high | Very low | Low | High | High-volume, sequenced, bulky modules |
| **Regional consolidation hub** | Medium | Low | Medium | Medium | Many suppliers, moderate frequency |
| **Milk-run collection** | Medium | Low to medium | High | Medium | Multiple small suppliers in one region |
| **Direct remote delivery** | Low | Higher | High | Low to medium | Standard parts, stable demand |
| **Vendor-managed inventory** | Varies | Low (customer side) | Medium | Medium | Predictable consumables and components |
| **Global sourcing with buffer** | Very low | High | High | Low | Low-value, high-density, standardized items |

Co-location is most valuable when logistics cost, sequencing need, change intensity, or quality feedback speed dominate. It is least valuable for standard, low-bulk, stable items where scale and price competition across many suppliers matter more.

### 11. Metrics

| Category | Example Metrics |
| --- | --- |
| **Delivery and flow** | Sequence accuracy, line-stoppage minutes attributed to supply, delivery punctuality, order-to-line lead time |
| **Inventory** | Days of supply at the line and at suppliers, pipeline stock, container turns |
| **Quality** | Defects per million at the line, time from defect detection to containment, first-pass yield of modules, warranty cost |
| **Cost** | Total landed cost per unit, logistics cost per unit, shared-service cost per tenant, cost-down delivery |
| **Flexibility** | Lead time for mix changes, freeze-period length, ability to absorb volume swings |
| **Utilization** | Supplier asset utilization, occupancy of park space, shared-service utilization |
| **Collaboration and improvement** | Joint improvement projects completed, engineering-change lead time |
| **Risk and resilience** | Number of critical parts with qualified alternates, concentration measures, financial-health indicators, recovery-plan test results |
| **Safety and environment** | Recordable incidents, near-misses, emissions per unit of logistics activity |

**Concentration measure.** For a critical component category with tenant shares $s_k$ of a park's volume, the index

$$HHI = \sum_{k} s_k^2$$

approaches 1 when one tenant dominates, and a high value on a critical part signals dependency worth mitigating.

### 12. Implementation Approach

1. **Define objectives and scope.** Establish which benefits matter (inventory, sequencing, quality, cost, local content) and which parts or modules are candidates.
2. **Screen and select suppliers.** Apply co-location criteria, assess supplier capability, financial health, and willingness to dedicate capacity.
3. **Design the site and flows.** Plan layout, dedicated links, staging, shared infrastructure, and expansion space.
4. **Structure the commercial model.** Decide development and ownership, align contract length with investment payback, and set shared-service allocation.
5. **Design synchronization.** Choose JIS/JIT/kanban mechanisms, data interfaces, and sequence timing windows.
6. **Establish governance.** Create park management, committees, decision rights, and escalation paths.
7. **Build resilience.** Plan for utility redundancy, backup sources for critical parts, sub-tier visibility, and continuity tests.
8. **Pilot and ramp.** Start with a limited set of suppliers or parts, validate flows and quality feedback, then scale.
9. **Measure and improve.** Track metrics, run joint improvement programs, and revisit assumptions as volumes and programs evolve.

### 13. Common Pitfalls

- **Adjacency without integration.** Locating suppliers nearby but leaving planning, data, and quality processes unintegrated, so benefits fail to materialize.
- **Co-locating the wrong parts.** Including low-variety, low-bulk, or stable items that gain little from proximity, adding fixed cost without offsetting savings.
- **Contract term shorter than investment payback.** The supplier declines to invest or prices in stranded-asset risk; the customer inherits a weaker supplier position.
- **Ignoring model-life risk.** Building a park around a program that ends or moves, leaving stranded assets and unresolved obligations.
- **Under-buffering critical parts.** Excessively lean flows without contingency, so a small disruption stops the line.
- **Single-site concentration without continuity planning.** No redundant utilities, fire separation, or qualified alternate sources for critical parts.
- **Unclear cost allocation.** Disputes over shared-service charges, utilities, and common logistics erode relationships.
- **Poor governance.** No park manager or unclear decision rights lead to conflicts among tenants and with the customer.
- **Sub-scale, dedicated suppliers.** Suppliers dedicated to one plant cannot reach efficient scale, raising unit price or reducing capability.
- **Hidden sub-tier dependence.** Co-located module suppliers rely on distant components whose disruption halts the module.
- **Lock-in.** High switching cost after co-location reduces the customer's negotiating leverage and ability to change suppliers.
- **Neglecting labor and safety integration.** Mixed workforces and contractor management issues cause friction and incidents.
- **Overlooking regulatory and permitting responsibility.** Ambiguity about environmental permits, hazardous-material handling, and incident liability on shared sites.
- **Assuming past benefits transfer.** Applying a configuration that worked in one industry or region to a context with different volumes, variability, or labor structures. [Inference]

### 14. Review Checklist

- Which parts and modules were selected for co-location, and were they screened on volume, bulk, variant complexity, and change intensity?
- Does the total-cost comparison include logistics, inventory, quality, facility, governance, and risk costs, with sensitivity to volume and model life?
- Is the supply-contract length aligned with the supplier's investment payback, with buy-out and transition provisions?
- Are ownership of buildings, tooling, and equipment, and step-in rights, defined?
- Are synchronization mechanisms, data interfaces, and timing windows specified and tested?
- Is there a park management structure with decision rights, shared-service allocation rules, and escalation paths?
- Are critical parts protected with contingency plans, qualified alternates, or strategic buffers, and has recovery time been tested against scenarios?
- Is sub-tier exposure of co-located suppliers visible and managed?
- Are safety, environmental, permitting, and labor-integration responsibilities clear?
- Are metrics defined for delivery, quality, inventory, cost, flexibility, and resilience, with a review cadence?
- Is there a plan for exit, program end, or relocation?

**Conclusion**

Supplier parks and co-located suppliers replace long, buffered supply lines with short, tightly coupled flows, delivering lower inventory, sequencing capability, faster quality and engineering feedback, and reduced logistics cost for suitable parts. The benefits arise from integration of planning, data, and problem-solving as much as from physical proximity, and they come at the price of capital, dependence, and concentrated risk. Successful designs select the right parts, align contract terms with investment payback, structure clear governance and shared-service rules, engineer resilience for the small buffers involved, and maintain visibility into sub-tier suppliers. Evaluated on total cost and risk rather than on logistics savings alone, co-location remains a powerful option for high-volume, bulky, sequenced, or change-intensive components, while other supply models are better for standard, stable, low-bulk items.

**Related Topics**

- Just-in-Sequence and Just-in-Time Delivery Design
- Module and System Supplier Models
- Vendor-Managed Inventory and Consignment
- Milk Runs and Consolidation Hubs
- Contract Manufacturing, EMS, ODM, and CDMO Models
- Multi-Tier Visibility and Sub-Tier Risk Management
- Business Continuity and Resilience Planning for Tightly Coupled Networks
- Industrial Park Development and Incentive Structures