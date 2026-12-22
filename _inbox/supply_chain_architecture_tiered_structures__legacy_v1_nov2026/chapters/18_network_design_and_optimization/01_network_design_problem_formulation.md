## Network Design Problem Formulation


### Overview

**Network design** is the strategic decision problem of choosing the structure of a supply chain: which facilities to open or close, where to locate them, how much capacity each receives, which suppliers to select, and how products flow through the tiers from raw-material sources to customers. **Problem formulation** is the step that converts this business question into a precise mathematical model with defined sets, parameters, decision variables, an objective function, and constraints. A model that is formulated well can be solved, validated, and used for scenario analysis. A model that is formulated poorly can be solved to optimality and still give the wrong answer.

In a tiered supply chain, formulation has to represent several things:

- Multiple **echelons**: Tier-n suppliers, Tier-1 suppliers, plants, distribution centers (DCs), and customers.
- **Discrete decisions** (open or close, select or reject) coupled to **continuous decisions** (flows, inventory, production quantities).
- **Transformation** of material across echelons, such as components becoming finished goods through a bill of materials.
- **Trade-offs** among cost, service, risk, and sustainability.

Network design is usually a mixed-integer linear program (MILP). Most facility-location and network-design variants are NP-hard in general, so the formulation also determines whether a practical-size instance can be solved. Solver behavior varies with the solver, version, and data.

### Foundational Concepts

| Term | Meaning |
| --- | --- |
| Node | A location where flow originates, is transformed, stored, or consumed: supplier, plant, DC, customer zone, port |
| Arc (lane) | A directed transportation link between two nodes, with cost, capacity, and lead time |
| Echelon (tier) | A layer of the network; flows move between adjacent echelons |
| Commodity | A distinct product or material whose flow is tracked separately; products sharing capacity make the problem multi-commodity |
| Bill of Materials (BOM) | Units of each component required per unit of each finished product |
| Strategic decision | Long-horizon, capital-intensive, hard to reverse (location, capacity, supplier base) |
| Fixed cost | Cost incurred if a facility or arc is used, independent of volume (lease, overhead, setup) |
| Variable cost | Cost proportional to volume (handling, transport, production) |
| Capacitated vs. uncapacitated | Whether a node or arc has a limit on throughput |
| Single sourcing | Each demand point is served entirely from one facility |
| Multiple sourcing | A demand point may be served from several facilities |
| Candidate set | The finite set of potential sites, suppliers, or arcs the model chooses among |
| Landed cost | Delivered cost per unit, including purchase price, freight, duties, insurance, and handling |
| Service level | A measure of responsiveness, expressed as maximum distance, maximum lead time, or the fraction of demand served within a time limit |
| Scenario | A discrete realization of uncertain parameters (demand, costs, disruptions) with an assigned probability |

**Fixed-charge structure.** A fixed cost $f$ is paid only when the quantity $x$ is positive. It is modeled with a binary variable $y$ and a linking constraint $x \le U y$, where $U$ is an upper bound on $x$. This structure is the source of both the modeling power and the computational difficulty of network design.

### Decision Hierarchy and Scope

| Level | Horizon | Typical Decisions | Model Character |
| --- | --- | --- | --- |
| Strategic network design | Multi-year | Number and location of facilities, capacity, supplier base, tier structure, make-or-buy | MILP with binary location variables, aggregated demand |
| Tactical planning | Months to a year | Seasonal flows, inventory positioning, allocation, sourcing mix | LP or MILP on a fixed network |
| Operational execution | Days to weeks | Order release, vehicle routing, replenishment | Routing, scheduling, rule-based control |

Network design models usually sit at the strategic level, but they must be consistent with the tactical and operational layers beneath them. A design that assumes unrealistically smooth flows may fail when operational constraints, such as dock capacity or driver hours, are imposed.

**Scope boundaries to fix before formulating:**

1. **Echelons included.** Customer to DC only, or through plants, Tier-1 suppliers, and Tier-2 sources.
2. **Products and aggregation.** Product families versus SKUs, and customer zones versus individual customers.
3. **Time structure.** Single steady-state period, seasonal periods, or a multi-period expansion path.
4. **Decision rights.** Which facilities are fixed (existing and non-negotiable) and which are candidates.
5. **Objective perspective.** The focal firm's cost only, or end-to-end network cost including partner costs.

### Formulation Workflow

```mermaid
flowchart TD
    A["Define business question and scope"] --> B["Map echelons, nodes, arcs, and products"]
    B --> C["Select decisions: location, capacity, sourcing, flows"]
    C --> D["Choose objective and KPIs"]
    D --> E["Write constraints: flow balance, capacity, service, policy"]
    E --> F["Collect, clean, and aggregate data"]
    F --> G["Build model and solve"]
    G --> H{"Base case reproduces current network within tolerance?"}
    H -- "No" --> I["Revise data, assumptions, or structure"]
    I --> B
    H -- "Yes" --> J["Scenario and sensitivity analysis"]
    J --> K["Recommend design and implementation roadmap"]
```

### Anatomy of a Network Design Model

Every model has five components, and writing them explicitly prevents ambiguity.

| Component | Question It Answers | Example |
| --- | --- | --- |
| Sets and indices | What are the entities? | $I$ candidate DCs, $J$ customer zones, $C$ products |
| Parameters (data) | What is given? | Demand $d_j$, fixed cost $f_i$, unit cost $c_{ij}$, capacity $\kappa_i$ |
| Decision variables | What is the model free to choose? | Open $y_i \in \{0,1\}$, flow $q_{ij} \ge 0$ |
| Objective | What is minimized or maximized? | Total annual network cost |
| Constraints | What must always hold? | Demand satisfied, capacity respected, service limits met |

**Typical objective terms**

- Fixed facility costs (lease, overhead, management).
- Capacity or capital costs, annualized.
- Procurement and production costs.
- Inbound and outbound transportation costs.
- Handling and warehousing costs.
- Inventory holding cost, including safety stock and cycle stock.
- Duties, taxes, and tariffs for international lanes.
- Penalties for unmet demand or late delivery.
- Emissions or carbon cost, if priced.

**Typical constraint families**

- **Demand satisfaction:** each customer's demand is met, or the shortfall is penalized.
- **Flow conservation:** what enters a node equals what leaves it, adjusted for transformation.
- **Capacity:** throughput at a node or arc does not exceed its capacity, and is zero if the node is closed.
- **Logical linking:** flow is allowed only through open facilities.
- **Service:** assignments are restricted to a maximum distance or time.
- **Policy and risk:** limits on the number of facilities, minimum number of suppliers per component, maximum share per supplier.
- **Domain:** binary and non-negativity restrictions.

### Core Model Family

Most real models are combinations or extensions of a small set of canonical problems.

| Problem | Decides | Key Feature | Typical Use |
| --- | --- | --- | --- |
| Transportation problem | Flows only (facilities fixed) | LP, integral solutions for integer data | Allocation on an existing network |
| Min-cost network flow | Flows through a graph | Flow conservation at nodes | Routing flows through multi-echelon networks |
| Uncapacitated Facility Location (UFLP) | Which sites to open, assignments | Fixed cost versus transport cost | DC siting with abundant capacity |
| Capacitated Facility Location (CFLP) | Sites, assignments, flows | Capacity limits couple customers | Plants and DCs with real capacity |
| p-median | $p$ sites minimizing total weighted distance | Cardinality constraint | Fixed budget of facilities |
| p-center | $p$ sites minimizing the maximum distance | Minimax objective | Emergency or service-critical coverage |
| Set covering / maximal covering | Sites covering all or most demand within a radius | Coverage sets | Service-radius requirements |
| Fixed-charge network design | Which arcs to activate and flows | Arc setup costs | Lane and hub network design |
| Multi-echelon, multi-commodity design | Facilities at several tiers and flows of many products | BOM, interacting capacity | Tiered supply chain design |

```mermaid
flowchart TD
    A["Decision question"] --> B{"Are facility locations or supplier selections to be chosen?"}
    B -- "No" --> C{"Do arcs carry fixed setup costs?"}
    C -- "No" --> D["Transportation LP or min-cost network flow"]
    C -- "Yes" --> E["Fixed-charge network design"]
    B -- "Yes" --> F{"Is service coverage the main driver?"}
    F -- "Yes" --> G["Set covering, maximal covering, or p-center"]
    F -- "No" --> H{"Are capacities binding?"}
    H -- "No" --> I["UFLP or p-median"]
    H -- "Yes" --> J{"Several echelons or products with a BOM?"}
    J -- "No" --> K["CFLP, with single sourcing if required"]
    J -- "Yes" --> L["Multi-echelon, multi-commodity design"]
    L --> M{"Is uncertainty material?"}
    K --> M
    M -- "Yes" --> N["Add scenarios: two-stage stochastic or robust formulation"]
    M -- "No" --> O["Deterministic model with sensitivity analysis"]
```

### Model 1: Uncapacitated Facility Location

**Sets and data**

- $I$: candidate facilities; $J$: customer zones.
- $f_i$: annualized fixed cost of opening facility $i$.
- $c_{ij}$: total annual cost of serving all of customer $j$'s demand from facility $i$ (unit cost multiplied by demand $d_j$).

**Variables**

- $y_i \in \{0,1\}$: 1 if facility $i$ is open.
- $x_{ij} \in [0,1]$: fraction of customer $j$'s demand served by facility $i$.

**Formulation**

$$\min \; \sum_{i \in I} f_i\, y_i + \sum_{i \in I}\sum_{j \in J} c_{ij}\, x_{ij}$$



$$\sum_{i \in I} x_{ij} = 1 \quad \forall j \in J$$



$$x_{ij} \le y_i \quad \forall i \in I,\; j \in J$$



$$x_{ij} \ge 0,\qquad y_i \in \{0,1\}$$

**Notes**

- Given a fixed set of open facilities, each customer is best served by its cheapest open facility, so an optimal solution with binary $x_{ij}$ always exists. The variables $x_{ij}$ can therefore be declared continuous.
- The disaggregated linking constraint $x_{ij} \le y_i$ is much tighter than the aggregated version $\sum_j x_{ij} \le |J|\,y_i$. Both give the same integer solutions, but the tighter version gives a stronger LP relaxation and typically faster solves. [Inference: the speed-up is substantial in most instances but depends on the instance and solver.]
- The p-median variant adds $\sum_i y_i = p$ and often drops the fixed costs.

### Model 2: Capacitated Facility Location and Variants

**Additional data**

- $d_j$: demand of customer $j$ in units.
- $\kappa_i$: throughput capacity of facility $i$.
- $u_{ij}$: unit cost to serve customer $j$ from facility $i$, so $c_{ij} = u_{ij}\,d_j$.

**Formulation (multiple sourcing)**

$$\min \; \sum_{i} f_i\, y_i + \sum_{i}\sum_{j} u_{ij}\, d_j\, x_{ij}$$



$$\sum_{i} x_{ij} = 1 \quad \forall j$$



$$\sum_{j} d_j\, x_{ij} \le \kappa_i\, y_i \quad \forall i$$



$$x_{ij} \le y_i \quad \forall i, j$$



$$0 \le x_{ij} \le 1,\qquad y_i \in \{0,1\}$$

The constraint $x_{ij} \le y_i$ is redundant for feasibility once the capacity constraint is present, but it is a valid inequality that tightens the LP relaxation. A necessary feasibility condition is $\sum_i \kappa_i \ge \sum_j d_j$ over the facilities that may be opened.

**Single-source variant.** Declare $x_{ij} \in \{0,1\}$. This represents policies such as "each store is served by exactly one DC." It makes the problem harder because the capacity constraints then resemble a generalized assignment problem. Single sourcing usually costs more than multiple sourcing, and the size of that premium is instance-dependent.

**Flow-based variant.** Let $q_{ij} \ge 0$ be units shipped, with $\sum_i q_{ij} = d_j$, $\sum_j q_{ij} \le \kappa_i y_i$, and $q_{ij} \le d_j\, y_i$.

**Common add-ons**

| Requirement | Constraint |
| --- | --- |
| At most $N$ facilities | $\sum_i y_i \le N$ |
| Facility must be open (existing, committed) | $y_i = 1$ |
| Mutually exclusive sites | $y_a + y_b \le 1$ |
| If $a$ opens then $b$ must open | $y_a \le y_b$ |
| Maximum service distance $R$ | $x_{ij} = 0$ whenever $t_{ij} > R$ |
| At most fraction $\epsilon$ of demand beyond $R$ | $\sum_{i}\sum_{j:\,t_{ij}>R} d_j\, x_{ij} \le \epsilon \sum_j d_j$ |
| Coverage of every zone | $\sum_{i:\,t_{ij}\le R} y_i \ge 1 \quad \forall j$ |

### Model 3: Multi-Echelon, Multi-Commodity Tiered Network

This is the general form for a tiered supply chain with Tier-1 suppliers, plants, DCs, and customers. Additional upstream tiers are added by repeating the same pattern.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="860" height="340" role="img" font-family="Arial, Helvetica, sans-serif">
<text x="430" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Tiered Network Design Structure (svg_diagram)</text>
<rect x="20" y="55" width="140" height="100" fill="#e0f2fe" stroke="#475569" stroke-width="1.5" />
<text x="90" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Tier-2 Sources</text>
<text x="90" y="108" text-anchor="middle" font-size="11" fill="#0f172a">Raw materials</text>
<text x="90" y="128" text-anchor="middle" font-size="11" fill="#0f172a">Decide: sourcing</text>
<rect x="190" y="55" width="140" height="100" fill="#bae6fd" stroke="#475569" stroke-width="1.5" />
<text x="260" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Tier-1 Suppliers</text>
<text x="260" y="108" text-anchor="middle" font-size="11" fill="#0f172a">Components</text>
<text x="260" y="128" text-anchor="middle" font-size="11" fill="#0f172a">Decide: select</text>
<rect x="360" y="55" width="140" height="100" fill="#7dd3fc" stroke="#475569" stroke-width="1.5" />
<text x="430" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Plants</text>
<text x="430" y="108" text-anchor="middle" font-size="11" fill="#0f172a">Assembly</text>
<text x="430" y="128" text-anchor="middle" font-size="11" fill="#0f172a">Decide: open, size</text>
<rect x="530" y="55" width="140" height="100" fill="#38bdf8" stroke="#475569" stroke-width="1.5" />
<text x="600" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Distribution Centers</text>
<text x="600" y="108" text-anchor="middle" font-size="11" fill="#0f172a">Storage, cross-dock</text>
<text x="600" y="128" text-anchor="middle" font-size="11" fill="#0f172a">Decide: open, size</text>
<rect x="700" y="55" width="140" height="100" fill="#0ea5e9" stroke="#475569" stroke-width="1.5" />
<text x="770" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Customers</text>
<text x="770" y="108" text-anchor="middle" font-size="11" fill="#0f172a">Demand points</text>
<text x="770" y="128" text-anchor="middle" font-size="11" fill="#0f172a">Given: demand</text>
<line x1="162" y1="105" x2="188" y2="105" stroke="#334155" stroke-width="2" marker-end="url(#nd_arrow)" />
<line x1="332" y1="105" x2="358" y2="105" stroke="#334155" stroke-width="2" marker-end="url(#nd_arrow)" />
<line x1="502" y1="105" x2="528" y2="105" stroke="#334155" stroke-width="2" marker-end="url(#nd_arrow)" />
<line x1="672" y1="105" x2="698" y2="105" stroke="#334155" stroke-width="2" marker-end="url(#nd_arrow)" />
<line x1="20" y1="195" x2="840" y2="195" stroke="#334155" stroke-width="2" marker-end="url(#nd_arrow)" />
<text x="430" y="188" text-anchor="middle" font-size="12" fill="currentColor">Material flow (downstream)</text>
<line x1="840" y1="235" x2="20" y2="235" stroke="#334155" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#nd_arrow)" />
<text x="430" y="228" text-anchor="middle" font-size="12" fill="currentColor">Demand and order signal (upstream)</text>
<text x="430" y="278" text-anchor="middle" font-size="12" fill="currentColor">Binary variables: select, open, assign. Continuous variables: flows between adjacent echelons.</text>
<text x="430" y="300" text-anchor="middle" font-size="12" fill="currentColor">Constraints: demand satisfaction, flow balance, bill of materials, capacity, service, policy.</text>
<text x="430" y="322" text-anchor="middle" font-size="12" fill="currentColor">Each added tier repeats the pattern: node set, selection variables, flows, balance, capacity.</text>
</svg>

**Sets**

| Symbol | Meaning |
| --- | --- |
| $S$ | Candidate Tier-1 suppliers |
| $P$ | Candidate plants |
| $D$ | Candidate distribution centers |
| $K$ | Customer zones |
| $C$ | Finished products |
| $M$ | Components |

**Parameters**

| Symbol | Meaning |
| --- | --- |
| $\delta_{kc}$ | Demand of zone $k$ for product $c$ |
| $\beta_{mc}$ | Units of component $m$ per unit of product $c$ (BOM) |
| $\rho_c$ | Plant capacity consumed per unit of product $c$ (for example machine hours) |
| $\nu_c$ | DC capacity consumed per unit of product $c$ (for example cubic meters) |
| $\kappa_p$, $\gamma_d$ | Capacity of plant $p$ and DC $d$ |
| $\eta_{sm}$ | Capacity of supplier $s$ for component $m$, if selected |
| $F_p$, $G_d$, $H_s$ | Annualized fixed cost of plant $p$, DC $d$, and supplier $s$ (qualification, contract, or relationship cost) |
| $\ell_{sm}$ | Purchase price of component $m$ from supplier $s$ |
| $\mu_{pc}$ | Production cost per unit of product $c$ at plant $p$ |
| $h_{dc}$ | Handling cost per unit of product $c$ at DC $d$ |
| $\tau^{SP}_{spm}$, $\tau^{PD}_{pdc}$, $\tau^{DK}_{dkc}$ | Unit transport costs on each lane type |

**Decision variables**

- Binary: $w_s$ (supplier selected), $y_p$ (plant open), $z_d$ (DC open).
- Continuous, non-negative: $a_{spm}$ (units of component $m$ from supplier $s$ to plant $p$), $x_{pdc}$ (units of product $c$ from plant $p$ to DC $d$), $q_{dkc}$ (units of product $c$ from DC $d$ to zone $k$).

**Objective**

$$\min \; \sum_{s} H_s w_s + \sum_{p} F_p y_p + \sum_{d} G_d z_d + \sum_{s,p,m}\left(\ell_{sm}+\tau^{SP}_{spm}\right)a_{spm} + \sum_{p,d,c}\left(\mu_{pc}+\tau^{PD}_{pdc}\right)x_{pdc} + \sum_{d,k,c}\left(h_{dc}+\tau^{DK}_{dkc}\right)q_{dkc}$$

**Constraints**

Demand satisfaction:

$$\sum_{d} q_{dkc} = \delta_{kc} \quad \forall k \in K,\; c \in C$$

DC flow balance (no inventory carry-over in a single steady-state period):

$$\sum_{p} x_{pdc} = \sum_{k} q_{dkc} \quad \forall d \in D,\; c \in C$$

Component requirements at plants (bill of materials):

$$\sum_{s} a_{spm} = \sum_{c} \beta_{mc} \sum_{d} x_{pdc} \quad \forall p \in P,\; m \in M$$

Capacity and logical linking:

$$\sum_{c} \rho_c \sum_{d} x_{pdc} \le \kappa_p\, y_p \quad \forall p$$



$$\sum_{c} \nu_c \sum_{k} q_{dkc} \le \gamma_d\, z_d \quad \forall d$$



$$\sum_{p} a_{spm} \le \eta_{sm}\, w_s \quad \forall s,\; m$$

Tightened linking (valid because a DC never ships more than total demand to a zone):

$$q_{dkc} \le \delta_{kc}\, z_d \quad \forall d, k, c$$

Domain:

$$w_s, y_p, z_d \in \{0,1\}, \qquad a_{spm},\, x_{pdc},\, q_{dkc} \ge 0$$

**Optional policy constraints**

| Requirement | Constraint |
| --- | --- |
| Single sourcing of customers | Introduce $v_{dk}\in\{0,1\}$ with $\sum_d v_{dk}=1$, $v_{dk}\le z_d$, and $q_{dkc}=\delta_{kc}\,v_{dk}$ |
| Maximum number of DCs | $\sum_d z_d \le N_D$ |
| No supplier above share $\theta$ of component $m$ | $\sum_{p} a_{spm} \le \theta \sum_{s'}\sum_{p} a_{s'pm}$ |
| Minimum supplier base for resilience | Use per-component selection $w_{sm}$ and require $\sum_s w_{sm} \ge 2$ for critical components |
| Local content or tariff rules | Restrict or price flows $a_{spm}$ by origin country |

**Extending to more tiers.** To add a Tier-2 layer, introduce a node set $U$, selection variables, flows $b_{usm}$ into Tier-1 suppliers, a conversion relation (raw material required per unit of component), and capacity constraints. Because the focal firm often has no contract with Tier-2 sources, the data for this layer (cost, capacity, reliability) is typically less certain, so uncertainty handling becomes more important with every tier added.

### Extensions

#### Multi-Period and Phased Design

Let $t \in T$ index periods. Capacity can be opened, kept, or closed over time.

$$y_{it} \in \{0,1\}, \qquad o_{it} \ge y_{it} - y_{i,t-1}, \qquad o_{it} \ge 0$$

with objective terms $\sum_{i,t}\left(F^{open}_i\, o_{it} + F^{run}_i\, y_{it}\right)$ and discounting factors applied per period. Requiring $y_{it} \ge y_{i,t-1}$ forbids closing. Flows, inventory, and demand growth carry a time index, and an inventory balance $I_{i,t} = I_{i,t-1} + \text{inflow}_{it} - \text{outflow}_{it}$ links periods.

#### Capacity Modules and Economies of Scale

Real facilities are bought in discrete sizes. With module sizes $m \in M_i$, capacity $\kappa_{im}$, and cost $F_{im}$:

$$\sum_{m} \kappa_{im}\, y_{im} \ge \text{throughput}_i, \qquad \sum_{m} y_{im} \le 1$$

Concave scale economies in transport or production can be approximated with piecewise-linear costs using binary or special-ordered-set variables for the segments. Concave minimization is generally harder than convex minimization because local optima are not guaranteed to be global. [Inference: approximation quality depends on how many segments are used.]

#### Inventory-Aware Design

Consolidating demand at fewer DCs reduces safety stock through risk pooling. If aggregate per-period demand has standard deviation $\sigma$, is split equally among $n$ DCs, and demand across DCs is independent, with lead time $L$ and service factor $z_\alpha$, total safety stock is approximately:

$$SS_{total}(n) = n \cdot z_\alpha \frac{\sigma}{\sqrt{n}}\sqrt{L} = \sqrt{n}\; z_\alpha\, \sigma \sqrt{L}$$

This is the square-root law of safety stock. With $z_\alpha = 1.645$, $\sigma = 100$, and $L = 4$, the total is $329\sqrt{n}$ units:

| Number of DCs $n$ | Total safety stock (units) |
| --- | --- |
| 1 | 329.0 |
| 2 | 465.3 |
| 4 | 658.0 |
| 9 | 987.0 |
| 16 | 1316.0 |

In a location-inventory model, safety-stock cost at DC $i$ depends on the variance of the demand assigned to it:

$$\text{SS cost}_i = \theta\, z_\alpha \sqrt{L_i \sum_{j} \sigma_j^2\, v_{ij}}$$

where $v_{ij}$ indicates assignment and demands are assumed independent. This term is concave in the assignment and requires specialized treatment: conic reformulation, Lagrangian relaxation, or column generation have all been used in the literature (for example the location-inventory model of Shen, Coullard, and Daskin, 2003). Behavior and solvability depend on instance size and the method chosen.

#### The Cost-Service Trade-off with Facility Count

| Cost component | Typical effect as the number of facilities increases |
| --- | --- |
| Outbound transport | Decreases, since facilities are closer to customers |
| Inbound transport | Increases, since more and smaller inbound shipments are needed |
| Fixed facility cost | Increases |
| Safety-stock cost | Increases roughly with $\sqrt{n}$ under the stylized assumptions above |
| Service level (distance or lead time) | Improves |

The sum of these effects usually forms a U-shaped total-cost curve with a flat region near the minimum, which is why service constraints and risk preferences often decide the final choice. [Inference: the exact shape depends on the geography and cost structure.]

#### Sustainability, Global, and Risk Terms

- **Carbon:** add emissions per unit-distance to lane costs, or impose a budget $\sum E_{ij}\, q_{ij} \le E^{max}$.
- **Duties and tariffs:** add origin-destination duty terms to landed cost, and model rule-of-origin or local-content constraints where relevant.
- **Taxes and transfer pricing:** can shift the preferred location of profit-bearing facilities. Treat these as inputs validated by tax specialists.
- **Exchange rates:** treated as scenarios or as a parameter with sensitivity analysis.

### Uncertainty and Resilience Formulations

**Deterministic baseline.** Parameters are fixed at expected values. This is the starting point but can hide risk.

**Two-stage stochastic programming.** First-stage (here-and-now) decisions are location and capacity. Second-stage (recourse) decisions are flows and shortage handling, adapted to each scenario $\omega \in \Omega$ with probability $\pi_\omega$:

$$\min_{y \in \{0,1\}^{|I|}} \; \sum_{i} f_i\, y_i + \sum_{\omega \in \Omega} \pi_\omega\, Q(y,\omega)$$



$$Q(y,\omega) = \min \left\{ \sum_{i,j} c_{ij}\, x^{\omega}_{ij} + \lambda \sum_{j} s^{\omega}_{j} \; : \; \sum_{i} x^{\omega}_{ij} + s^{\omega}_{j} = d^{\omega}_{j},\; \sum_{j} x^{\omega}_{ij} \le \kappa^{\omega}_i\, y_i,\; x^{\omega},\, s^{\omega} \ge 0 \right\}$$

Here $s^{\omega}_j$ is unmet demand penalized at rate $\lambda$, and $\kappa^{\omega}_i$ can be reduced (even to zero) in disruption scenarios.

**Risk measures.** Replace expected recourse cost with a risk-sensitive measure such as Conditional Value-at-Risk (CVaR) when downside protection matters. CVaR at level $\alpha$ is the expected cost over the worst $(1-\alpha)$ fraction of scenarios.

**Robust optimization.** Optimize against the worst case within an uncertainty set, for example a budget of simultaneous facility failures. This can produce more conservative designs.

**Resilience structures commonly expressed in the formulation**

- Dual or multiple sourcing for critical components, with share caps.
- Backup facilities and capacity reserves.
- Geographic diversification constraints, such as a maximum capacity share per region.
- Tier-2 visibility constraints, such as requiring identified alternates for critical single-source materials.

The number of scenarios drives model size, so scenario generation and reduction are practical concerns. Scenario probabilities are usually subjective estimates and should be tested in sensitivity analysis. [Inference]

### Linearization and Tightening Techniques

| Issue | Technique |
| --- | --- |
| Fixed charge $f\cdot\mathbb{1}[x>0]$ | Binary $y$ with $x \le U y$, using the tightest valid $U$ |
| Weak big-M | Replace $M$ with the smallest valid bound (for example $\min(\text{capacity}, \text{demand}, \text{upstream supply})$) |
| Aggregated linking $\sum_j x_{ij} \le M y_i$ | Disaggregate to $x_{ij} \le y_i$ |
| Product of binary and continuous variable | Introduce $z = y\,x$ with $z \le U y$, $z \le x$, $z \ge x - U(1-y)$, $z \ge 0$ |
| Piecewise-linear cost | Segment variables with binary selection, or SOS2 sets |
| Logical conditions (if-then) | Linear inequalities on binaries, for example $y_a \le y_b$ |
| Symmetry (identical candidate sites) | Ordering constraints such as $y_1 \ge y_2 \ge \dots$ |
| Minimax (p-center) | Introduce $W$ with $W \ge \sum_i t_{ij}\, x_{ij}$ for all $j$ and minimize $W$ |

Tighter formulations strengthen the LP relaxation and reduce the branch-and-bound effort. The benefit varies by instance.

### Data and Parameterization

| Data Area | Typical Source | Common Issues |
| --- | --- | --- |
| Demand | Order history, forecasts, POS | Aggregation error, seasonality, growth, intermittent demand |
| Customer zones | Postal codes, regions, or clusters | Too coarse a grid distorts distances and service estimates |
| Transportation cost | Carrier tariffs, freight invoices | Non-linear rate structures, mode choice, empty returns |
| Distance and time | Road network or routing service | Straight-line distance understates real distance; a circuity multiplier is often applied and should be calibrated to actual data |
| Fixed and capacity cost | Finance, real-estate quotes | Allocation of overhead versus truly avoidable cost |
| Production and handling cost | Plant accounting | Mixing standard cost with incremental cost |
| Supplier data | Contracts, audits, questionnaires | Sparse and self-reported at Tier-2 and deeper |
| Lead times and variability | Transaction logs | Mean-only data hides variability |
| Duties and tariffs | Customs data | Frequent change; scenario analysis advised |

**Aggregation.** Reducing thousands of customers to a manageable number of zones creates aggregation error: the model sees distances to zone centroids, not to actual customers. The error can bias both cost and service estimates, so test the sensitivity of the solution to the aggregation level.

**Relevant versus avoidable costs.** Only costs that change with the decision belong in the objective. Sunk costs and costs that do not vary across options distort the comparison.

**Annualization.** Express capital costs on an annual basis consistent with the demand and operating-cost period, using an agreed discount rate and asset life.

### Complexity and Solution Approaches

UFLP and CFLP are NP-hard in the general case, as is fixed-charge network design. Real instances range from a few hundred to millions of variables depending on the number of candidate sites, products, and scenarios.

| Approach | Idea | Notes |
| --- | --- | --- |
| Commercial or open-source MILP solvers | Branch-and-bound or branch-and-cut with presolve and cuts | Good first choice; strong formulations matter |
| Benders decomposition | Master problem on binaries, subproblems on flows | Introduced for multi-commodity distribution design by Geoffrion and Graves (1974) |
| Lagrangian relaxation | Dualize coupling constraints to get bounds and heuristics | Common for facility location |
| Column generation and branch-and-price | Generate assignment patterns on demand | Used for location-inventory and single-source variants |
| Constructive and local-search heuristics | Greedy add, drop, and swap | Fast, no optimality guarantee |
| Metaheuristics and matheuristics | Combine heuristics with partial MILP solves | Useful on very large instances |
| Scenario decomposition | Progressive hedging or L-shaped method | For stochastic formulations |

Solution times and the quality of heuristic solutions depend on data and solver settings, so report the optimality gap and the solver version in any study. The optimization topics that follow formulation cover these methods in more depth.

### Validation and Verification

1. **Unit checks:** consistent units (units versus pallets, annual versus monthly), currencies, and time bases.
2. **Mass balance:** total supply equals total demand adjusted for BOM conversion.
3. **Base-case replication:** configure the model to the current network and confirm that computed cost and flows reproduce actual results within an agreed tolerance. Large unexplained gaps indicate missing costs or wrong data.
4. **Extreme-case tests:** with very high fixed costs the model should open few facilities; with zero fixed costs it should open many.
5. **Dual and slack inspection:** shadow prices and binding constraints should make operational sense.
6. **Sensitivity analysis:** vary demand, transport cost, fixed cost, and service limits, and record where the optimal design changes.
7. **Scenario comparison:** compare designs under baseline, high-growth, disruption, and cost-shock scenarios.
8. **Stakeholder review:** operations and procurement experts should recognize the output as plausible and challenge it where it is not.

### Example: Enumerating a Small Uncapacitated Design

Three candidate DCs (D1, D2, D3) may serve four customer zones (C1 to C4). Costs are annual and in arbitrary hypothetical units. For a model this small, every open/closed combination can be enumerated, and each customer is assigned to its cheapest open DC.

**Example**

```python
from itertools import combinations

fixed = {"D1": 60, "D2": 90, "D3": 70}                 # annual fixed cost per candidate DC
cost = {                                               # annual cost to serve each customer
    "D1": [20, 40, 80, 90],
    "D2": [70, 30, 25, 35],
    "D3": [60, 80, 30, 20],
}
n_cust = 4

results = []
for r in range(1, len(fixed) + 1):
    for open_set in combinations(fixed, r):
        f = sum(fixed[i] for i in open_set)
        t = sum(min(cost[i][j] for i in open_set) for j in range(n_cust))
        results.append((f + t, open_set, f, t))

results.sort()
print(f"{'Open DCs':<14}{'Fixed':>7}{'Transport':>11}{'Total':>7}")
for total, open_set, f, t in results:
    print(f"{','.join(open_set):<14}{f:>7}{t:>11}{total:>7}")

best_total, best_set, _, _ = results[0]
print(f"\nBest design: {', '.join(best_set)} with total cost {best_total}")
for j in range(n_cust):
    i = min(best_set, key=lambda d: cost[d][j])
    print(f"  C{j+1} -> {i}")
```

**Output**

```text
Open DCs        Fixed  Transport  Total
D1,D3             130        110    240
D2                 90        160    250
D1,D2             150        110    260
D3                 70        190    260
D1                 60        230    290
D2,D3             160        135    295
D1,D2,D3          220         95    315

Best design: D1, D3 with total cost 240
  C1 -> D1
  C2 -> D1
  C3 -> D3
  C4 -> D3
```

**Interpretation**

- Opening all three DCs gives the lowest transport cost (95) but the highest total (315), because the extra fixed costs outweigh the transport savings. This is the fixed-cost versus transport-cost trade-off that the objective encodes.
- The best single-DC design is D2 (250). Adding a second DC that splits the customers geographically reduces the total to 240.
- The optimum is sensitive to the data. If the fixed cost of D3 rises above 80 with everything else unchanged, the D1+D3 design costs more than 250 and the single-DC design D2 becomes optimal. Such thresholds are what a sensitivity analysis is meant to find.
- Enumeration needs $2^{|I|}-1$ evaluations, so it is feasible only for very small candidate sets. Larger instances need the MILP formulation and a solver.

### Example: Solver-Ready Template for the Capacitated Model

The following Python template builds the capacitated location model (Model 2) with PuLP, with an option for single sourcing. It is a formulation template: no output is shown, because results depend on the data supplied and on the solver.

**Example**

```python
import pulp

def build_cflp(I, J, fixed, cap, demand, unit_cost, single_source=False):
    """I: candidate facilities, J: customers.
    fixed[i]: fixed cost; cap[i]: capacity; demand[j]: units;
    unit_cost[i][j]: cost per unit shipped from i to j."""
    m = pulp.LpProblem("CFLP", pulp.LpMinimize)
    y = pulp.LpVariable.dicts("open", I, cat="Binary")

    if single_source:
        a = pulp.LpVariable.dicts("assign", (I, J), cat="Binary")
    else:
        a = pulp.LpVariable.dicts("share", (I, J), lowBound=0, upBound=1)

    q = {(i, j): demand[j] * a[i][j] for i in I for j in J}   # units shipped

    # Objective: fixed costs plus transport cost
    m += (pulp.lpSum(fixed[i] * y[i] for i in I)
          + pulp.lpSum(unit_cost[i][j] * q[(i, j)] for i in I for j in J))

    for j in J:                                    # demand satisfaction
        m += pulp.lpSum(a[i][j] for i in I) == 1
    for i in I:
        m += pulp.lpSum(q[(i, j)] for j in J) <= cap[i] * y[i]   # capacity
        for j in J:
            m += a[i][j] <= y[i]                   # tightened logical linking
    return m, y, a

# Usage (data dictionaries supplied by the analyst):
# model, y, a = build_cflp(I, J, fixed, cap, demand, unit_cost, single_source=True)
# model.solve(pulp.PULP_CBC_CMD(msg=False))
# print(pulp.LpStatus[model.status], pulp.value(model.objective))
```

Solver status strings, run times, and the reported solution can vary by solver and version. Always check the status and the optimality gap before using a result.

### Worked Example (Hypothetical)

**Scenario.** An electronics manufacturer sells a family of devices to four customer zones. It must decide where to locate regional DCs, using the data from the enumeration example for the DC layer, and also wants to decide which Tier-1 component suppliers to retain. A critical sensor module comes from a single Tier-1 supplier that depends on a single Tier-2 source for a specialty material.

**Step 1: Define scope.** Echelons are Tier-2 source, Tier-1 supplier, plant, DC, and customer. The plant is fixed (existing), so $y_p = 1$. Candidate decisions are the DC set and the Tier-1 supplier set. The horizon is a single steady-state year, with a sensitivity extension to a multi-period expansion.

**Step 2: Write the sets and variables.**

- Sets: $S$ (Tier-1 candidates), $D = \{D1, D2, D3\}$, $K = \{C1, C2, C3, C4\}$, $C$ (product family), $M$ (components).
- Binaries: $w_s$ for supplier selection and $z_d$ for DC opening.
- Flows: $a_{spm}$, $x_{pdc}$, $q_{dkc}$ as in the multi-echelon model.

**Step 3: Choose the constraints.** Demand satisfaction, flow balance, BOM conversion at the plant, plant and DC capacity, and a policy constraint requiring at least two qualified suppliers for the sensor module, with no supplier above 70% of its volume ($\theta = 0.7$).

**Step 4: Solve the DC layer.** With the plant fixed and capacity non-binding in this first pass, the DC sub-problem reduces to the uncapacitated location model, and the enumeration gives:

- Optimal DC set: D1 and D3, with total cost 240.
- Assignment: C1 and C2 to D1; C3 and C4 to D3.
- Next-best alternative: D2 alone at 250, a gap of 10 units.

**Step 5: Examine the design against risk.** Because the cost gap between the two-DC design and the single-DC alternative is small relative to the exposure of a single-DC network, the team adds a scenario in which one DC is unavailable. The two-DC design keeps partial service in any single-DC failure, while the D2-only design has no fallback. This is a qualitative judgment that a two-stage stochastic model with a DC-outage scenario would quantify. [Inference]

**Step 6: Treat the upstream tiers.** The dual-sourcing rule forces the model to select a second Tier-1 supplier even though it raises purchase cost. The remaining exposure is the single Tier-2 specialty-material source, so the team adds a candidate alternate Tier-2 source to the model, with its qualification cost as a fixed charge, and compares the cost of qualification against the expected shortage penalty under a Tier-2 outage scenario.

**Step 7: Validate.** Run the model with the current network to confirm that it reproduces actual cost within tolerance, then run sensitivity on D3's fixed cost (the break-even at 80 from the enumeration example), transport rates, and demand growth.

**Expected qualitative outcomes** (actual magnitudes vary and are unverified here): a design that balances cost and service, explicit visibility of the cost of resilience measures, and a documented rationale for sourcing and location choices.

### Common Pitfalls

- Starting to code before the scope, echelons, and decisions are agreed with stakeholders.
- Using weak big-M constraints or aggregated linking constraints, which leads to slow solves and weak bounds.
- Including sunk or unavoidable costs, or omitting costs that change with the decision, such as inventory and handling.
- Aggregating customers too coarsely and drawing conclusions about service levels from centroid distances.
- Ignoring inventory effects, so the model over-rewards decentralization or over-rewards consolidation.
- Treating forecast demand as certain when the design must last for years under uncertain growth.
- Omitting upstream tiers, so Tier-2 concentration risk is invisible in the optimal design.
- Skipping base-case replication, so there is no evidence that the model represents the real network.
- Reporting a single optimal design without sensitivity analysis or alternatives close in cost.
- Treating solver output as final without checking status, optimality gap, and plausibility.
- Imposing service or policy constraints that are infeasible together, producing an infeasible model with no guidance on why.

**Key Points**

- Network design formulation turns a structural business question into sets, parameters, decision variables, an objective, and constraints, usually as a mixed-integer linear program.
- The fixed-charge structure (binary open/close variables linked to continuous flows) is the core modeling pattern and the source of computational difficulty.
- Canonical problems (transportation, UFLP, CFLP, p-median, covering, fixed-charge network design) are building blocks that combine into multi-echelon, multi-commodity models.
- Tiered models add node sets, selection variables, flows, balance constraints, and BOM conversion for each additional echelon.
- Tight formulations, such as disaggregated linking constraints and well-chosen bounds, strengthen the LP relaxation and improve solve times.
- Inventory, service, uncertainty, and resilience can be incorporated through safety-stock terms, coverage constraints, scenarios, and sourcing policies.
- Data quality, demand aggregation, and the choice of relevant costs often matter more to the result than the solution algorithm.
- Validation through base-case replication, extreme-case tests, and sensitivity analysis is part of the formulation, not an afterthought.

**Conclusion**

A network design problem formulation is the contract between a business question and an optimization engine. It states what can change, what must hold, and what is being optimized, and it determines whether the answer is trustworthy and solvable. Good formulations start from a clear scope, build on canonical location and flow structures, represent tiers and transformation explicitly, use tight linking constraints, and treat uncertainty and resilience as design inputs. They are validated against the existing network and tested for sensitivity before any recommendation is made.

**Related Topics**

- Facility location models: p-median, p-center, and covering problems
- Fixed-charge network design and hub location
- Multi-echelon inventory optimization and risk pooling
- Location-inventory models
- Stochastic and robust network design under disruption
- Benders decomposition and Lagrangian relaxation for network design
- Multi-period capacity expansion and phased network transitions
- Multi-tier supplier selection and sub-tier visibility modeling
- Total landed cost, tariffs, and global network design
- Sustainable and low-carbon network design
- Demand aggregation and data preparation for network models
- Scenario planning, sensitivity analysis, and network resilience metrics