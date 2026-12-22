## Closed Loop Supply Chain Design


### Overview and Definitions

A **closed-loop supply chain (CLSC)** is a supply chain designed, planned, and controlled so that the **forward flow** (suppliers to manufacturers to customers) and the **reverse flow** (used products from customers back to the producer or a recoverer) operate as one integrated system. The aim is to capture value from returned products over their whole life cycle, instead of treating returns as a separate waste-handling problem. CLSC design is the set of structural and contractual decisions that determine how that integration works: which facilities exist, which flows they handle, which partners take part, and how incentives are aligned.

Key terms used throughout this reference:

- **Forward supply chain:** The network that converts raw materials into products and delivers them to customers.
- **Reverse supply chain:** The network that collects used or unsold products and routes them to reuse, repair, refurbishing, remanufacturing, cannibalization, recycling, energy recovery, or disposal.
- **Core:** A used product or major component returned for recovery, especially for remanufacturing.
- **Gatekeeping:** Screening of returns at the point of entry to decide what is accepted and where it is routed.
- **Product recovery options:** The alternative dispositions for a returned item. They form a hierarchy by retained integrity: product-level recovery (reuse, repair, refurbishing, remanufacturing), component-level recovery (cannibalization), material-level recovery (recycling), energy recovery, and disposal.
- **Hybrid facility:** A site that performs both forward activities (manufacturing, distribution) and reverse activities (grading, remanufacturing), sharing land, equipment, labor, or inventory.
- **Closed-loop versus open-loop:** At the supply chain level, "closed-loop" means returns flow back to the original producer's system. At the material level, "closed-loop recycling" means material re-enters the same product function. The two uses are related but not identical.

| Dimension | Linear (Forward-Only) Design | Closed-Loop Design |
| --- | --- | --- |
| Flow direction | One-way, supplier to customer | Forward and reverse flows |
| Return handling | Ad hoc or outsourced disposal | Designed, resourced, and managed |
| Uncertainty | Mainly demand and supply | Demand, supply, and return quantity, timing, and quality |
| Facilities | Plants, warehouses, distribution centers | Plus collection, grading, recovery, and recycling nodes |
| Supplier base | Virgin materials and new parts | Virgin plus recovered parts, cores, and secondary material |
| Product design | Optimized for production and use | Also optimized for return, disassembly, and recovery |
| Performance metrics | Cost, service, inventory | Plus recovery rates, yield, loop efficiency, carbon |

### Design Scope and Decision Levels

| Level | Typical Decisions |
| --- | --- |
| Strategic | Which products and markets to close the loop for; which recovery options to offer; network structure and facility location; integrated or separate forward and reverse networks; ownership model; make, partner, or outsource |
| Tactical | Capacity allocation and expansion; collection and return policies; sourcing mix of new, recovered, and secondary inputs; transport modes and consolidation; contracts and pricing; inventory policies |
| Operational | Return scheduling, grading, routing, production planning with returns, disassembly sequencing, parts matching, dispatch and routing of vehicles |

Design is iterative. Strategic choices fix the structure within which tactical and operational control works, and operational data (return rates, yields, grade distributions) feed back into strategic reassessment.

### Design Drivers and Objectives

| Driver | Design Implication |
| --- | --- |
| Economic value recovery | Select recovery options with the highest net value per grade; locate facilities where returns, skills, and parts coexist |
| Regulation and extended producer responsibility (EPR) | Build collection coverage, reporting, and financing mechanisms to meet take-back obligations |
| Resource security and cost volatility | Use recovered materials and components to reduce exposure to virgin-input price and supply shocks |
| Brand, service, and customer loyalty | Offer trade-in, take-back, and exchange programs; maintain warranty and quality integrity |
| Environmental performance | Lower life cycle emissions, material use, and waste, evaluated through life cycle assessment |
| Product-as-a-service models | Retain asset ownership so returns are predictable and cores are controlled |
| Competitive pressure from independent recoverers | Secure core supply and own the aftermarket through authorized programs |

Common design objectives, often combined into multi-objective formulations, include minimizing total cost, maximizing profit, meeting service-level targets, minimizing carbon emissions, maximizing recovery rate, and limiting risk exposure.

### Closed-Loop Network Architecture

```mermaid
flowchart LR
    subgraph FWD["Forward network"]
        S["Suppliers: Tier 3 to Tier 1"] --> M["Manufacturing and assembly"]
        M --> D["Distribution"]
        D --> C["Customers and use"]
    end
    subgraph REV["Reverse network"]
        CP["Collection points"] --> GR["Gatekeeping and grading"]
        GR --> RM["Remanufacturing and refurbishment"]
        GR --> CA["Cannibalization and parts recovery"]
        GR --> RC["Material recycling"]
        GR --> DS["Energy recovery or disposal"]
    end
    C -.-> CP
    RM -.-> D
    CA -.-> M
    RC -.-> S
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-labelledby="loop-title loop-desc" font-family="Arial, Helvetica, sans-serif">
<title id="loop-title">Closed-Loop Supply Chain Structure (svg_diagram)</title>
<desc id="loop-desc">A forward chain across the top from suppliers to customers and a reverse chain across the bottom from collection to recycling, with recovered output re-entering at manufacturing, distribution, and supply.</desc>
<rect width="900" height="430" fill="#ffffff" />
<text x="20" y="28" font-size="18" font-weight="bold" fill="#111827">Closed-Loop Supply Chain Structure (svg_diagram)</text>
<text x="20" y="48" font-size="12" fill="#374151">Solid arrows: main forward and reverse flows. Dashed arrows: recovered items re-entering the forward chain.</text>
<text x="40" y="88" font-size="13" font-weight="bold" fill="#111827">Forward chain</text>
<rect x="40" y="100" width="130" height="54" fill="#bfdbfe" stroke="#374151" />
<text x="105" y="124" font-size="13" text-anchor="middle" fill="#111827">Suppliers</text>
<text x="105" y="142" font-size="12" text-anchor="middle" fill="#111827">(Tier 3 to 1)</text>
<rect x="270" y="100" width="130" height="54" fill="#bfdbfe" stroke="#374151" />
<text x="335" y="124" font-size="13" text-anchor="middle" fill="#111827">Manufacturing</text>
<text x="335" y="142" font-size="12" text-anchor="middle" fill="#111827">and assembly</text>
<rect x="500" y="100" width="130" height="54" fill="#bfdbfe" stroke="#374151" />
<text x="565" y="132" font-size="13" text-anchor="middle" fill="#111827">Distribution</text>
<rect x="730" y="100" width="130" height="54" fill="#bfdbfe" stroke="#374151" />
<text x="795" y="124" font-size="13" text-anchor="middle" fill="#111827">Customers</text>
<text x="795" y="142" font-size="12" text-anchor="middle" fill="#111827">and use</text>
<text x="40" y="288" font-size="13" font-weight="bold" fill="#111827">Reverse chain</text>
<rect x="40" y="300" width="130" height="54" fill="#bbf7d0" stroke="#374151" />
<text x="105" y="324" font-size="13" text-anchor="middle" fill="#111827">Recyclers</text>
<text x="105" y="342" font-size="12" text-anchor="middle" fill="#111827">(reverse Tier 3)</text>
<rect x="270" y="300" width="130" height="54" fill="#fde68a" stroke="#374151" />
<text x="335" y="324" font-size="13" text-anchor="middle" fill="#111827">Remanufacturing</text>
<text x="335" y="342" font-size="12" text-anchor="middle" fill="#111827">and refurbishing</text>
<rect x="500" y="300" width="130" height="54" fill="#fde68a" stroke="#374151" />
<text x="565" y="324" font-size="13" text-anchor="middle" fill="#111827">Gatekeeping</text>
<text x="565" y="342" font-size="12" text-anchor="middle" fill="#111827">and grading</text>
<rect x="730" y="300" width="130" height="54" fill="#bbf7d0" stroke="#374151" />
<text x="795" y="324" font-size="13" text-anchor="middle" fill="#111827">Collection</text>
<text x="795" y="342" font-size="12" text-anchor="middle" fill="#111827">points and hubs</text>
<line x1="170" y1="127" x2="268" y2="127" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<line x1="400" y1="127" x2="498" y2="127" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<line x1="630" y1="127" x2="728" y2="127" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<line x1="795" y1="154" x2="795" y2="298" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<line x1="730" y1="327" x2="632" y2="327" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<line x1="500" y1="327" x2="402" y2="327" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<line x1="270" y1="327" x2="172" y2="327" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<line x1="105" y1="300" x2="105" y2="156" stroke="#374151" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ah)" />
<line x1="320" y1="300" x2="320" y2="156" stroke="#374151" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ah)" />
<line x1="380" y1="300" x2="545" y2="156" stroke="#374151" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ah)" />
<text x="112" y="230" font-size="11" fill="#374151">secondary material</text>
<text x="200" y="262" font-size="11" fill="#374151">recovered components</text>
<text x="458" y="236" font-size="11" fill="#374151">recovered products</text>
<text x="805" y="230" font-size="11" fill="#374151">returns</text>
<line x1="40" y1="388" x2="860" y2="388" stroke="#374151" stroke-width="1" />
<text x="40" y="410" font-size="12" fill="#374151">Rejected cores from grading go to energy recovery or disposal (not drawn).</text>
</svg>

#### Network Archetypes by Recovery Type

Closed-loop networks are commonly classified by the dominant recovery route, because the route drives the network's structure.

| Archetype | Typical Products | Characteristic Network Features |
| --- | --- | --- |
| Reuse network | Returnable containers, pallets, bottles, reusable packaging | High-frequency return loops, cleaning and inspection, pooling and tracking, deposits |
| Remanufacturing network | Engines, transmissions, machine components, imaging equipment | Core acquisition, complete disassembly, parts supply, new-equivalent testing, warranty control |
| Refurbishment network | Phones, laptops, appliances, medical devices | Fast grading, data sanitization, cosmetic and module repair, secondary sales channels |
| Recycling network | Metals, plastics, paper, glass, batteries, electronics | Large-scale collection, sorting, reprocessing, secondary material markets |
| Multi-route (hybrid) network | Complex durable goods | Grading and routing to several recovery options by condition |

#### Configuration Choices

| Choice | Options | Considerations |
| --- | --- | --- |
| Integration of forward and reverse | Separate networks, partially shared, fully integrated hybrid sites | Shared facilities reduce fixed cost; shared transport allows backhaul of returns on empty return legs; integration raises coordination needs |
| Collection structure | Direct to processor, via consolidation hubs, via retail or service network | Return density, product value, transport cost, customer convenience |
| Grading location | At collection, at hubs, centrally | Early grading avoids shipping unusable cores; central grading concentrates expertise |
| Recovery capacity | Centralized, regional, distributed | Scale economies against transport cost and response time |
| Ownership | OEM-owned, contract, independent, retailer-integrated, consortium | Control, capital, flexibility, intellectual property |
| Sourcing mix | New only, new plus recovered, recovered-first | Parts availability, quality risk, cost |

### Tiered Supply Chain Integration

A closed loop changes the roles of suppliers in the tier structure, which is usually described as Tier 3 (raw and secondary materials), Tier 2 (components), Tier 1 (modules and subsystems), and the OEM.

| Tier | Role in the Closed Loop |
| --- | --- |
| Tier 3: materials | Secondary material producers (reprocessors, refiners) form a reverse Tier 3 and supply material that competes with virgin supply; specifications and certification are needed |
| Tier 2: components | Provide replacement parts and kits for recovery; may accept harvested components for requalification |
| Tier 1: modules | May take back and remanufacture their own modules, or supply remanufacturing kits and engineering support |
| OEM | Specifies recovery standards, controls warranty, and often owns the customer relationship and core flow |
| Collection and logistics partners | Third-party reverse logistics providers, retailers, service networks, brokers |
| Recoverers | Contract and independent remanufacturers, refurbishers, recyclers |
| Regulators and compliance bodies | Define take-back obligations, waste classification, and reporting |

Design implications for supplier relationships:

- **Qualification of recovered inputs:** Recovered parts and secondary material need explicit specifications, test criteria, and traceability, comparable to new-supply qualification.
- **Dual sourcing:** Maintain both virgin and recovered supply to avoid dependence on volatile return flows.
- **Parts continuity:** Recovery operations depend on spare parts for products that may be out of production, so supply agreements and last-time buys are part of network design.
- **Information sharing:** Serial numbers, as-built bills of material, service history, and test results should flow between tiers.
- **Revenue and cost sharing:** Contracts allocate who pays for collection and processing and who benefits from recovered value.

### Return Flow Characterization

Return flows are the defining uncertainty of CLSC design. They vary in **quantity**, **timing**, and **quality**.

A common return-forecast model uses past sales and a return-lag distribution:

$$R_t = r \sum_{\tau=1}^{T} p_\tau \, S_{t-\tau}$$

where $R_t$ is expected returns in period $t$, $S_{t-\tau}$ is sales $\tau$ periods earlier, $r$ is the fraction of sold units eventually returned, and $p_\tau$ is the probability that a returning unit comes back $\tau$ periods after sale, with $\sum_\tau p_\tau = 1$.

If returns are graded with probabilities $\theta_g$ and each grade $g$ is routed to option $k^{*}(g)$, the expected number of units routed to option $k$ from $N$ returns is:

$$N_k = N \sum_{g:\, k^{*}(g)=k} \theta_g$$

The yield from returned cores to saleable output is the product of the acceptance yield $y$ and the processing yield $\beta$:

$$N_{\text{sellable}} = N_{\text{returned}} \cdot y \cdot \beta$$

#### Return Acquisition Strategies

| Strategy | Description | Design Consequence |
| --- | --- | --- |
| Waste-stream (push) | Returns arrive uncontrolled in timing and quality | Needs strong gatekeeping and flexible capacity |
| Market-driven (pull) acquisition | Firm pays or incentivizes returns by grade and timing | Allows quality and quantity control; adds acquisition cost |
| Service exchange | Customer gets a replacement and returns the failed unit | Returns align with replacement demand |
| Leasing and product-as-a-service | Producer retains ownership | Predictable return timing and condition |
| Mandatory take-back | Regulation obliges collection | Volume may exceed economic recovery; needs disposition capacity |

A saturating response of returns to the core acquisition payment $p$ is a common modeling assumption:

$$\rho(p) = \rho_{\max}\left(1 - e^{-\lambda p}\right)$$

where $\rho_{\max}$ is the maximum return fraction and $\lambda$ is the responsiveness of customers to incentives [Inference; the functional form is a modeling assumption and must be calibrated from data].

### Network Design Models

#### Integrated Mixed-Integer Formulation

Let $J$ be candidate facilities and $K$ customer zones. Zone $k$ has demand $d_k$ and an expected return fraction $\rho_k$. Define the decision variables:

- $y_j \in \{0,1\}$: facility $j$ has forward capability.
- $u_j \in \{0,1\}$: facility $j$ has reverse capability.
- $h_j \in \{0,1\}$: facility $j$ is a hybrid, gaining the sharing saving $\delta_j = f^{F}_j + f^{R}_j - f^{FR}_j \ge 0$ when both capabilities are open.
- $x_{jk}$: new units shipped from $j$ to $k$.
- $q_{jk}$: recovered units shipped from reverse facility $j$ to $k$.
- $w_{kj}$: cores shipped from $k$ to reverse facility $j$.

Objective (minimize total cost):

$$\min \sum_{j}\left(f^{F}_j\, y_j + f^{R}_j\, u_j - \delta_j\, h_j\right) + \sum_{j,k}\left(c^{N} + \tau_{jk}\right)x_{jk} + \sum_{k,j}\left(c^{B} + c^{R} + \tau_{kj}\right)w_{kj} + \sum_{j,k}\tau_{jk}\, q_{jk} - \sigma\sum_{k,j}(1-\beta)\,w_{kj}$$

where $f^{F}_j$ and $f^{R}_j$ are fixed costs of forward and reverse capability, $c^{N}$ is the cost of producing a new unit, $c^{B}$ is the core buy-back payment, $c^{R}$ is the processing cost per core, $\tau$ is the transport cost per unit on the relevant lane, $\beta$ is the processing yield, and $\sigma$ is the salvage value of a rejected core.

Subject to:

$$\sum_{j} x_{jk} + \sum_{j} q_{jk} = d_k \quad \forall k$$



$$\sum_{j} w_{kj} \le \rho_k\, d_k \quad \forall k$$



$$\sum_{k} q_{jk} = \beta \sum_{k} w_{kj} \quad \forall j$$



$$\sum_{k} x_{jk} \le K^{F}_j\, y_j, \qquad \sum_{k} w_{kj} \le K^{R}_j\, u_j \quad \forall j$$



$$h_j \le y_j, \qquad h_j \le u_j \quad \forall j$$



$$x_{jk},\, q_{jk},\, w_{kj} \ge 0, \qquad y_j,\, u_j,\, h_j \in \{0,1\}$$

Because the objective rewards $h_j$ with a cost reduction, the solver sets $h_j = 1$ whenever both $y_j$ and $u_j$ equal 1.

#### Common Extensions

- Multiple products, grades, and recovery options with grade-dependent routing.
- Multi-period models with capacity expansion and inventory of cores, parts, and recovered output.
- Stochastic or robust formulations for uncertain return quantity, timing, and quality (scenario-based, chance-constrained, or distributionally robust).
- Endogenous return rates through acquisition pricing, as in $\rho(p)$.
- Emission costs or caps, added as a term $\lambda_{\text{CO}_2} \sum e_a\, f_a$ over flows $f_a$ with emission factors $e_a$.
- Multi-tier supplier decisions, including secondary-material sourcing and capacity at tier-n suppliers.
- Pricing and channel decisions, including cannibalization effects between new and recovered products.
- Disruption and resilience constraints, including backup facilities and alternative recovery routes.

#### Why Integration Matters

Designing the forward network first and adding reverse capability afterward (sequential design) can miss benefits available to an integrated design:

- Hybrid facilities share fixed costs, equipment, and labor.
- Backhauling lets vehicles carry returns on the return leg of forward deliveries.
- Joint inventory pooling of new and recovered stock reduces safety stock.
- Facility locations that suit both flows may differ from locations that suit each flow alone.

The size of these benefits is data-dependent, so integrated and sequential designs should be compared on case-specific inputs.

### Design Methodology

```mermaid
flowchart TD
    A["Define scope: products, markets, loop objectives"] --> B["Characterize returns: volume, timing, quality"]
    B --> C["Select recovery options per product and grade"]
    C --> D["Design network: facilities, capacity, integration"]
    D --> E["Define partners, tiers, contracts, incentives"]
    E --> F["Plan inventory and production with returns"]
    F --> G["Evaluate: cost, service, carbon, risk"]
    G --> H{"Targets met?"}
    H -- No --> B
    H -- Yes --> I["Pilot, scale, monitor, and adapt"]
```

| Step | Key Activities |
| --- | --- |
| Scope | Choose products with recoverable value, adequate return volume, and technical feasibility |
| Return characterization | Estimate return rate, lag, grade mix, geographic density; test with pilots |
| Recovery option selection | Compare options by net value and feasibility per grade |
| Network design | Optimize facility roles, location, capacity, integration, and routes |
| Partners and contracts | Choose make or partner; set take-back, supply, service-level, and revenue-sharing agreements |
| Planning and control | Set inventory policies for cores, parts, and recovered output; plan production with uncertain returns |
| Evaluation | Run scenarios on cost, service, emissions, and risk |
| Pilot and scale | Start with a limited product or region; refine forecasts and grading rules |

### Planning and Control in a Closed Loop

Returns and demand are coupled, so inventory and production planning treat new and recovered supply together.

Let $I^{c}_t$ be core inventory, $I^{s}_t$ serviceable inventory (new plus recovered), $q_t$ cores processed, $P_t$ new production, $y$ the acceptance yield, $\beta$ the processing yield, $R_t$ returns, and $d_t$ demand:

$$I^{c}_t = I^{c}_{t-1} + y\,R_t - q_t$$



$$I^{s}_t = I^{s}_{t-1} + P_t + \beta\, q_t - d_t$$

Both inventories must be non-negative, or backlogs must be modeled explicitly. Planning questions that follow include:

- How many cores to process per period given demand, parts, and capacity.
- How much new production to schedule to cover demand not met by recovered units.
- How large safety stocks should be for cores, parts, and serviceable goods.
- Whether recovered and new units are interchangeable, or need separate inventories and channels.

| Control Approach | Description | Fit |
| --- | --- | --- |
| Push recovery | Process cores as they arrive | Stable returns, low-value items |
| Pull recovery | Process to demand | High-value, demand-driven products |
| Disassembly-to-order | Disassemble cores to supply specific components in demand | Parts-driven businesses |
| Hybrid push-pull | Push to a decoupling stock, then pull | Most industrial closed loops |
| Dynamic disposition | Reassign grades to options as demand and capacity change | Multi-route networks |

### Pricing, Contracts, and Incentives

- **Cannibalization:** Recovered products priced close to new products may displace new-product sales. Mitigation includes segmenting channels, using different brand labels or warranty terms, and targeting different customer groups.
- **Core deposits and buy-back:** Financial incentives that raise return rates and improve core quality.
- **Take-back contracts:** Specify condition criteria, timing, price, and ownership transfer.
- **Revenue sharing:** Allocates recovered value between OEM, collector, and recoverer, aligning incentives.
- **Collection responsibility:** Analytical studies compare collection by the manufacturer, the retailer, or a third party. Results often favor the party closest to customers, but conclusions depend on model assumptions about costs, effort, and pricing [Inference].
- **Double marginalization:** Independent decisions by chain partners can reduce total profit, and coordinating contracts may restore it.
- **Warranty and liability allocation:** Contracts must state who bears liability for recovered goods.

### Sustainability and Regulatory Context

Closed-loop design has environmental and regulatory dimensions that enter the model as objectives or constraints.

- **Life cycle assessment (LCA):** Compares the impacts of recovered output with new production, including transport, cleaning, replaced parts, and energy efficiency of the product in use. Benefits are not automatic: transport, low-efficiency legacy products, and low return rates can reduce net gains [Inference; depends on product and system].
- **Displacement assumption:** Benefits assume that recovered products displace new ones, not add to total consumption.
- **Emission accounting:** Carbon cost or caps can be added to the design model.
- **Circularity indicators:** Metrics such as the Material Circularity Indicator and recovery-rate measures describe how much material remains in the loop.

Regulations vary by jurisdiction and change over time, so current local requirements should be verified.

| Area | Examples |
| --- | --- |
| Extended producer responsibility | Take-back and financing obligations for electronics, batteries, vehicles, packaging |
| EU product rules | WEEE Directive (2012/19/EU), End-of-Life Vehicles Directive (2000/53/EC), Batteries Regulation ((EU) 2023/1542), Ecodesign for Sustainable Products Regulation with digital product passports phased in by product group |
| Repair and reuse | EU Right to Repair Directive ((EU) 2024/1799), with national transposition timelines |
| Cross-border movement | Basel Convention rules on hazardous waste, with classification as "used goods" or "waste" affecting shipping |
| Standards | ISO 59000 circular economy family, BS 8887-220 (remanufacture), ISO 14040/14044 (LCA), ISO 14001 (environmental management) |
| Data protection | NIST SP 800-88 media sanitization guidance for devices holding data |

### Performance Measurement

| Metric | Definition |
| --- | --- |
| Return rate | Returned units divided by units sold in the cohort |
| Core acceptance yield | Accepted cores divided by returned cores |
| Recovery rate by option | Share of returns routed to each recovery option |
| Remanufacturing or processing yield | Saleable units divided by cores processed |
| Recovered-content share | Recovered parts or material divided by total input |
| Value recovery ratio | Value realized from recovered outputs relative to equivalent new value |
| Loop cycle time | Time from return receipt to recovered output availability |
| Service level | Share of demand met on time, from new and recovered stock combined |
| Total network cost per unit | Forward plus reverse cost divided by units served |
| Emissions per unit | Life cycle emissions per unit delivered |
| Reverse transport share | Reverse-flow transport cost as a share of total logistics cost |
| Warranty claim rate | Claims on recovered units compared with new |

### Worked Example

**Example**

A producer serves three zones (North, Central, South) with annual demand of 10,000, 15,000, and 8,000 units. Candidate sites exist in each zone. Each site can be closed, a forward plant (F, fixed cost $400,000), a reverse plant (R, $250,000), a hybrid plant (FR, $520,000, which is $130,000 less than two separate plants), or two separate plants on one site (F+R, $650,000). A new unit costs $120 to produce. A returned core costs $12 to buy back and $50 to process, 80% of processed cores become sellable units, and each rejected core earns $10 in salvage. Returns equal a fraction of each zone's demand, and each zone is served by its nearest open plant. Transport costs a given rate per unit-km per leg.

The program compares three designs: a forward-only network, a sequential closed-loop design (forward network fixed first, then reverse capacity added without hybrid sharing), and an integrated design (all site types enumerated). It also finds the break-even return rate at which a closed loop beats the forward-only network.

```python
from itertools import product

SITES = ["North", "Central", "South"]
DEMAND = {"North": 10000, "Central": 15000, "South": 8000}   # units per year, by zone
DIST = {
    "North":   {"North": 20,  "Central": 300, "South": 600},
    "Central": {"North": 300, "Central": 20,  "South": 300},
    "South":   {"North": 600, "Central": 300, "South": 20},
}
# F = forward plant, R = reverse (remanufacturing) plant,
# FR = integrated hybrid plant, F+R = separate plants on one site (no sharing)
FIXED = {"F": 400_000, "R": 250_000, "FR": 520_000, "F+R": 650_000}
C_NEW, C_REMAN, BETA = 120.0, 50.0, 0.80
BUYBACK, SALVAGE = 12.0, 10.0


def evaluate(design, rho, rate):
    fwd = [s for s, t in design.items() if "F" in t]
    rev = [s for s, t in design.items() if "R" in t]
    if not fwd:
        return None
    cost = sum(FIXED[t] for t in design.values() if t)
    for z, d in DEMAND.items():
        cores = rho * d if rev else 0.0
        reman = BETA * cores
        f = min(fwd, key=lambda s: DIST[s][z])
        cost += (d - reman) * (C_NEW + rate * DIST[f][z])
        if rev:
            r = min(rev, key=lambda s: DIST[s][z])
            cost += cores * (BUYBACK + C_REMAN + rate * DIST[r][z])
            cost += reman * rate * DIST[r][z]
            cost -= (cores - reman) * SALVAGE
    return cost


def integrated(rho, rate):
    best = None
    for combo in product(["", "F", "R", "FR"], repeat=len(SITES)):
        design = dict(zip(SITES, combo))
        c = evaluate(design, rho, rate)
        if c is not None and (best is None or c < best[0]):
            best = (c, design)
    return best


def forward_only(rate):
    best = None
    for combo in product(["", "F"], repeat=len(SITES)):
        design = dict(zip(SITES, combo))
        c = evaluate(design, 0.0, rate)
        if c is not None and (best is None or c < best[0]):
            best = (c, design)
    return best


def sequential(rho, rate):
    _, fdesign = forward_only(rate)           # step 1: forward network
    best = None
    for pick in product([False, True], repeat=len(SITES)):   # step 2: add reverse sites
        design = {}
        for s, add_r in zip(SITES, pick):
            fwd = fdesign[s] == "F"
            design[s] = ("F+R" if fwd else "R") if add_r else ("F" if fwd else "")
        c = evaluate(design, rho, rate)
        if best is None or c < best[0]:
            best = (c, design)
    return best


def label(design):
    return ", ".join(f"{s}:{t}" for s, t in design.items() if t)


print(f"{'Rate':>5}{'Return':>8}{'Fwd-only':>12}{'Sequential':>12}{'Integrated':>12}  Integrated design")
for rate in (0.05, 0.10):
    for rho in (0.0, 0.1, 0.2, 0.4, 0.6):
        fo = forward_only(rate)[0]
        sq = sequential(rho, rate)[0]
        ig = integrated(rho, rate)
        print(f"{rate:>5.2f}{rho:>8.1f}{fo:>12,.0f}{sq:>12,.0f}{ig[0]:>12,.0f}  {label(ig[1])}")

# break-even return rate at transport rate 0.05 (bisection on integrated vs forward-only)
lo, hi = 0.0, 1.0
for _ in range(40):
    mid = (lo + hi) / 2
    if integrated(mid, 0.05)[0] < forward_only(0.05)[0]:
        hi = mid
    else:
        lo = mid
print(f"\nBreak-even return rate at 0.05 $/unit-km/leg: {hi:.3f}")
```

**Output**

```text
 Rate  Return    Fwd-only  Sequential  Integrated  Integrated design
 0.05     0.0   4,645,000   4,645,000   4,645,000  Central:F
 0.05     0.1   4,645,000   4,645,000   4,645,000  Central:F
 0.05     0.2   4,645,000   4,645,000   4,584,400  Central:FR
 0.05     0.4   4,645,000   4,533,800   4,403,800  Central:FR
 0.05     0.6   4,645,000   4,353,200   4,223,200  Central:FR
 0.10     0.0   4,930,000   4,930,000   4,930,000  Central:F
 0.10     0.1   4,930,000   4,930,000   4,930,000  Central:F
 0.10     0.2   4,930,000   4,930,000   4,926,400  Central:FR
 0.10     0.4   4,930,000   4,930,000   4,802,800  Central:FR
 0.10     0.6   4,930,000   4,756,800   4,626,800  North:R, Central:FR

Break-even return rate at 0.05 $/unit-km/leg: 0.133
```

Three patterns appear in the results:

1. **A return-rate threshold exists.** At low return rates the reverse capability's fixed cost exceeds the savings, so the best design is forward-only. At a transport rate of 0.05, the closed loop starts to win once returns exceed roughly 13% of demand.
2. **Integration has measurable value.** In the cases where a reverse flow pays off, the integrated design costs between $3,600 and $130,000 per year less than the sequential design. The gap is largest when the sequential design must pay for a separate reverse plant instead of sharing the hybrid saving, and at a transport rate of 0.10 with a return rate of 0.4 the sequential design never adopts the loop at all, missing a saving of $127,200.
3. **The optimal structure shifts with logistics cost and return volume.** At a transport rate of 0.10 and a return rate of 0.6, the best design adds a second, standalone reverse plant in the North, which reduces core and recovered-unit transport.

The figures are illustrative, and results will change with different inputs. The model assumes deterministic demand and returns, a single product, one grade of core, unlimited capacity, nearest-facility assignment, and no inventory, timing, or pricing effects. Production-grade design uses the mixed-integer formulation above with capacity limits, multiple products and grades, and stochastic scenarios.

### Information Systems and Traceability

| Data Element | Use in the Closed Loop |
| --- | --- |
| Serial number and configuration | Identify product, revision, and applicable recovery specification |
| Service and usage history | Predict condition and remaining life; support grading |
| Return authorization and condition data | Allow pre-screening before shipment |
| Grade and routing decision | Record disposition logic for learning and audits |
| Inspection and test results | Quality records and process improvement |
| Genealogy of recovered units | Trace the cores, parts, and tests behind each recovered unit |
| Parts and material provenance | Support recycled-content and compliance claims |
| Demand and inventory data across new and recovered stock | Coordinate joint planning |

Typical systems include ERP, warehouse and transport management, returns-management platforms, product lifecycle management, and IoT-enabled condition monitoring. Digital product passports aim to standardize lifecycle data across tiers in some regulatory regimes, with timelines varying by product group.

### Risks and Challenges

| Risk | Description | Mitigation |
| --- | --- | --- |
| Return uncertainty | Quantity, timing, and quality vary | Incentives, telemetry, buffers, flexible capacity, scenario-based design |
| Low acceptance yield | Many cores fail gatekeeping | Pre-return screening, clear acceptance criteria, grade-based pricing |
| Parts and material shortages | Recovery stalls without parts or secondary material | Supply agreements, harvesting strategy, dual sourcing |
| Cannibalization | Recovered goods reduce new-product sales | Channel and brand separation, segmentation |
| Quality and warranty exposure | Poorly graded units damage brand | Standards-based processes, test coverage, audits |
| Misaligned incentives | The party designing products does not bear recovery cost | Revenue sharing, product-as-a-service, EPR fee modulation |
| Reverse logistics cost | Transport and handling dominate economics | Consolidation hubs, backhauling, packaging optimization, network redesign |
| Regulatory complexity | Waste classification, hazardous content, trade restrictions | Legal review, certified partners, documentation |
| Technology obsolescence | Recovered products become outdated before reuse | Faster cycles, cannibalization for parts, repurposing |
| Data gaps | Missing configuration and history slow grading | Serialization, data standards, supplier data-sharing |
| Network inflexibility | Facilities sized for current return rates may mismatch future flows | Modular capacity, shared or outsourced facilities, staged investment |

**Key Points**

- A closed-loop supply chain integrates forward and reverse flows so that returned products re-enter the system as products, components, or material.
- Design decisions span strategic (network structure, recovery options, ownership), tactical (capacity, contracts, sourcing), and operational (grading, routing, planning) levels.
- Returns are uncertain in quantity, timing, and quality, so return characterization, gatekeeping, and acquisition strategy are central design inputs.
- Integrated design can capture shared facilities, backhaul, and pooled inventory that sequential design misses, but the benefit is case-specific.
- A closed loop pays off only above a threshold return rate, which depends on fixed cost, processing cost, yield, transport cost, and the value of recovered output.
- Tiered supplier structures change: recovered parts, secondary materials, and recoverers become supply sources that need qualification, contracts, and traceability.
- Pricing, contracts, and incentive alignment determine whether partners collect, grade, and process in line with the system's interests.
- Sustainability benefits must be verified through life cycle assessment, because transport, obsolescence, and weak displacement of new production can erode them.

**Conclusion**

Closed loop supply chain design turns the reverse flow from an afterthought into a designed part of the network. The core task is to select recovery options, facilities, partners, and contracts jointly, using realistic models of uncertain returns, so that the loop creates more value than a forward-only chain. Strong designs combine return forecasting and gatekeeping with integrated facilities and transport, supplier-tier arrangements that accept recovered inputs, contracts that align incentives, and measurement systems that show whether the loop is actually closing.

**Related Topics**

- Reverse logistics network design and facility location models
- Product recovery options and disposition decisions
- Remanufacturing and refurbishment network operations
- Recycling and material recovery chains
- Core acquisition, deposit-refund, and trade-in mechanisms
- Stochastic and robust optimization for closed-loop networks
- Closed-loop supply chain contracts and coordination mechanisms
- Product-as-a-service and leasing models
- Design for disassembly, remanufacturing, and recycling
- Circularity metrics and life cycle assessment of closed-loop systems