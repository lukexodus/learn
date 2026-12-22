## Resilient Topology Design and Reconfigurability


### Introduction and Scope

**Resilient topology design** is the deliberate shaping of a supply network's *structure*: which nodes exist, how they connect, how much flow each link can carry, and how concentrated or distributed the connections are. **Reconfigurability** is the ability of that structure to change quickly and at acceptable cost in response to a disruption or a shift in demand, for example by rerouting flows, reassigning production, or activating dormant links.

The two ideas address different time horizons:

- **Topology design** is a *pre-disruption* decision. It determines which failure paths exist and how severe they can become.
- **Reconfigurability** is a *during- and post-disruption* capability. It determines how fast the network can adapt using the structure it has.

A tiered supply structure organizes suppliers by contractual distance from the focal firm (OEM or brand owner): Tier-1 suppliers sell directly to the OEM, Tier-2 suppliers sell to Tier-1, and so on to raw materials. Real networks are not clean tiers. They contain cross-tier links, shared sub-tier suppliers, and multi-product dependencies, so they are better modeled as graphs than as pyramids. Resilient topology design operates on that graph.

### Foundational Concepts

#### The Supply Network as a Graph

A supply network can be represented as a directed graph $G = (V, E)$ where:

- $V$ is the set of nodes (supplier sites, plants, warehouses, ports, customers)
- $E$ is the set of directed edges (material, component, or product flows)
- Each node $v$ has a capacity $K_v$ and each edge $e$ has a capacity $K_e$ and a lead time $\ell_e$
- A node's **tier depth** is its shortest-path distance (in contractual hops) from the focal firm

Because bills of materials (BOMs) are hierarchical, a more faithful representation is a **multi-layer graph**: a product-structure layer (which parts feed which assemblies) overlaid on a site-and-lane layer (which facilities and routes physically carry them).

#### Structural Properties That Drive Resilience

| Property | Definition | Resilience effect |
| --- | --- | --- |
| Redundancy | Multiple independent paths or nodes can supply the same function | Provides alternatives when a node fails |
| Diversity | Redundant elements differ in location, technology, or ownership | Reduces correlated failure |
| Modularity | Network divides into loosely coupled clusters | Limits cascade spread; can slow recovery across clusters |
| Density | Share of possible links that exist | Higher density gives more rerouting paths but raises coordination and contagion exposure |
| Node criticality | Share of flow or value that depends on a node | Identifies single points of failure |
| Heterogeneity of degree | Variation in number of connections per node | Hub-dominated networks are robust to random failure but fragile to targeted failure |
| Path length | Hops or lead time from source to focal firm | Longer paths accumulate delay and exposure |
| Flexibility | Ability of nodes and links to handle varied products or volumes | Enables reconfiguration without new qualification |

#### Robust-Yet-Fragile Behavior of Hub Networks

Scale-free networks, in which a few nodes hold many connections, are tolerant to *random* node loss because most nodes are low-degree and unimportant. They are vulnerable to *targeted* loss of hubs. Supply networks often contain natural hubs, such as a dominant foundry, a major port, or a sole-source materials processor. This is why the criticality of the best-connected nodes must be assessed explicitly, and why random-failure analysis alone is insufficient [Inference: the degree to which a specific industry's network is scale-free varies and should be measured rather than assumed].

#### Resilience Phases and Where Topology Acts

| Phase | Question | Topology and reconfigurability role |
| --- | --- | --- |
| Prepare | What structure do we carry into the event? | Redundancy, diversity, modularity, qualified alternates |
| Absorb | How much impact is limited immediately? | Parallel paths and buffers absorb the first shock |
| Adapt | Can flows be redirected? | Reconfiguration: rerouting, reallocation, rapid onboarding |
| Recover | How fast does performance return? | Restoration of primary nodes; reversal or retention of reconfigured flows |
| Learn | What should change structurally? | Redesign based on observed weak points |

### Measuring Topology

#### Network Metrics

| Metric | Formula or description | Use |
| --- | --- | --- |
| Degree $k_v$ | Number of edges at node $v$ | Hub identification |
| Betweenness centrality $C_B(v)$ | $\sum_{s \ne v \ne t} \dfrac{\sigma_{st}(v)}{\sigma_{st}}$ where $\sigma_{st}$ is the number of shortest paths from $s$ to $t$ and $\sigma_{st}(v)$ those passing through $v$ | Flow chokepoints |
| Clustering coefficient | Fraction of a node's neighbors that are also connected | Local redundancy and local contagion |
| Average shortest path | Mean hops between node pairs | Responsiveness |
| Edge connectivity | Minimum number of edges whose removal disconnects source from sink | Link-level robustness |
| Node connectivity | Minimum number of nodes whose removal disconnects source from sink | Node-level robustness |
| Modularity $Q$ | $\dfrac{1}{2m}\sum_{ij}\left[A_{ij} - \dfrac{k_ik_j}{2m}\right]\delta(c_i,c_j)$ | Strength of cluster structure |

Here $A_{ij}$ is the adjacency matrix, $m$ the number of edges, and $\delta(c_i,c_j)=1$ when nodes $i$ and $j$ are in the same community.

#### Node-Disjoint Paths and the Min-Cut Property

By **Menger's theorem**, the maximum number of node-disjoint paths between a supply source set and the focal firm equals the minimum number of nodes whose removal separates them. In practice, if a critical component has $k$ node-disjoint supply paths from raw material to the OEM, the network tolerates the loss of any $k-1$ intermediate nodes with respect to connectivity. Connectivity is necessary but not sufficient, because the surviving paths also need adequate capacity.

#### Flow-Based Robustness

Connectivity alone ignores capacity. A flow-based measure uses the **maximum-flow minimum-cut** result: the maximum deliverable flow from sources to the focal firm equals the capacity of the minimum cut. For a failure scenario $s$ that removes a set of nodes or edges, define the **residual max-flow** $\Phi_s$ and the **flow retention** ratio:

$$R_s = \frac{\Phi_s}{\Phi_0}$$

where $\Phi_0$ is the max-flow in the undisrupted network. The expected retention across a scenario set is $\bar{R} = \sum_s \pi_s R_s$ with scenario probabilities $\pi_s$. The worst-case retention $R_{min} = \min_s R_s$ is a conservative resilience indicator.

**Example: Min-Cut on a Small Network**

A component flows from two Tier-3 sources through Tier-2 suppliers to one Tier-1 plant. Edge capacities (units/day):

| Edge | Capacity |
| --- | --- |
| T3a → T2x | 60 |
| T3b → T2y | 40 |
| T2x → T1 | 70 |
| T2y → T1 | 50 |

Undisrupted max-flow: $\min(60,70) + \min(40,50) = 60 + 40 = 100$ units/day.

- If T2x fails: remaining flow is 40, so $R = 0.40$.
- If T2y fails: remaining flow is 60, so $R = 0.60$.
- If T3a fails: remaining flow is 40, so $R = 0.40$.

The worst case is $R_{min} = 0.40$. Adding a link T3b → T2x with capacity 30 and raising the T3b supply to 70 units/day lets surviving suppliers shift flow across Tier-2 nodes. This is a topology change that raises $R_{min}$ without adding a new supplier.

(svg_diagram) Illustration of the example network:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" font-family="sans-serif" font-size="12">
<title>Two-Path Network and Cross-Link Option (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Two-Path Network and Cross-Link Option (svg_diagram)</text>
<rect x="30" y="70" width="110" height="44" rx="6" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="85" y="97" text-anchor="middle" fill="currentColor">T3a source</text>
<rect x="30" y="190" width="110" height="44" rx="6" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="85" y="217" text-anchor="middle" fill="currentColor">T3b source</text>
<rect x="260" y="70" width="110" height="44" rx="6" fill="#5cb85c" fill-opacity="0.2" stroke="currentColor" />
<text x="315" y="97" text-anchor="middle" fill="currentColor">T2x</text>
<rect x="260" y="190" width="110" height="44" rx="6" fill="#5cb85c" fill-opacity="0.2" stroke="currentColor" />
<text x="315" y="217" text-anchor="middle" fill="currentColor">T2y</text>
<rect x="540" y="130" width="130" height="44" rx="6" fill="#f0ad4e" fill-opacity="0.25" stroke="currentColor" />
<text x="605" y="157" text-anchor="middle" fill="currentColor">T1 plant</text>
<line x1="140" y1="92" x2="258" y2="92" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="140" y1="212" x2="258" y2="212" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="370" y1="92" x2="538" y2="142" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="370" y1="212" x2="538" y2="162" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="140" y1="205" x2="258" y2="105" stroke="#d9534f" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="199" y="80" text-anchor="middle" fill="currentColor">60</text>
<text x="199" y="236" text-anchor="middle" fill="currentColor">40</text>
<text x="470" y="100" text-anchor="middle" fill="currentColor">70</text>
<text x="470" y="206" text-anchor="middle" fill="currentColor">50</text>
<text x="168" y="150" text-anchor="middle" fill="#d9534f">cross-link (30)</text>
<text x="360" y="275" text-anchor="middle" fill="currentColor">Dashed red link is the proposed reconfiguration path</text>
</svg>

#### Cascade and Contagion Analysis

Failures spread through a network when a node's loss overloads or starves its neighbors. A simple **threshold cascade model** treats each node as failing if the fraction of its inputs lost exceeds a tolerance $\theta_v$:

$$\text{fail}(v) \iff \frac{\sum_{u \in \text{In}(v)\,\cap\,\text{Failed}} w_{uv}}{\sum_{u \in \text{In}(v)} w_{uv}} > \theta_v$$

where $w_{uv}$ is the flow weight from supplier $u$ to node $v$. Iterating this rule from an initial failure set identifies **systemic nodes**, whose failure triggers large downstream losses. The model is a stylized abstraction. Real nodes also respond through inventory, substitution, and rationing, so cascade size from the model is an upper-bound style indicator and not a forecast.

### Topology Design Patterns

#### Pattern Catalog

| Pattern | Structure | Strength | Weakness | Typical use |
| --- | --- | --- | --- | --- |
| Single-source linear chain | One path per tier | Lowest cost and coordination | Every node is a single point of failure | Non-critical commodity items |
| Dual-source parallel | Two independent suppliers per critical item | Simple, effective redundancy | Doubled qualification; hidden shared sub-tier risk | Critical components |
| Multi-source pool | Three or more qualified suppliers with variable allocation | High flexibility | Reduced volume leverage; management overhead | Commodities and standardized parts |
| Hub-and-spoke | Central production or distribution node serving many endpoints | Scale economies; simple control | Hub is a chokepoint | Component manufacturing, consolidation centers |
| Regional loops | Self-contained regional networks | Contains regional shocks | Duplicated assets | Region-for-region manufacturing |
| Mesh / cross-linked | Many lateral links among same-tier nodes | Maximum rerouting options | Complexity; contagion exposure | Logistics networks; flexible fabrication |
| Modular clusters with bridges | Dense clusters connected by a few designated bridges | Contains cascades while preserving cross-cluster support | Bridge nodes become critical | Multi-product, multi-region firms |
| Backbone plus spare capacity | Core network with dormant standby nodes | Low carrying cost for backup | Standby readiness may decay | Contingency suppliers and sites |

#### Redundancy Strategies

| Strategy | Description | Activation time | Carrying cost |
| --- | --- | --- | --- |
| Active-active | Multiple nodes share production continuously | None | Highest, but scale is spread |
| Active-standby (hot) | Backup produces a minority share | Days | High |
| Warm standby | Qualified backup runs periodically | Weeks | Medium |
| Cold standby | Identified and pre-screened only | Months or longer | Low |
| Component commonality | One design usable across many products | Immediate for reallocation | Design cost |

The activation times are illustrative, and real values depend on the qualification regime of the industry [Inference].

#### Diversity vs. Redundancy

Redundancy copies the same thing. Diversity varies it. Two plants using the same process, the same sub-tier supplier, and the same grid are redundant but not diverse, and share common-cause failure. Resilient topology prefers **diverse redundancy**, varying at least one of the following dimensions:

- Geography and hazard exposure
- Technology or process route
- Ownership and financial dependency
- Sub-tier input source
- Logistics route and carrier

#### Common-Cause Failure and Beta-Factor Modeling

For two redundant elements with individual failure probability $p$, a common-cause fraction $\beta$ is the proportion of failures that affect both simultaneously. The joint failure probability is approximately:

$$P_{both} \approx \beta\,p + \left[(1-\beta)\,p\right]^2$$

**Example: Effect of Common Cause**

With $p = 0.05$:

- $\beta = 0$: $P_{both} = 0.0025$
- $\beta = 0.1$: $P_{both} = 0.005 + (0.045)^2 = 0.005 + 0.002025 = 0.007025$
- $\beta = 0.3$: $P_{both} = 0.015 + (0.035)^2 = 0.015 + 0.001225 = 0.016225$

A common-cause fraction of 30% raises joint failure probability by a factor of about 6.5 versus independence. The beta-factor model is borrowed from reliability engineering and the parameters here are illustrative [Inference].

### Reconfigurability

#### Dimensions of Reconfigurability

| Dimension | Description | Enablers |
| --- | --- | --- |
| Sourcing reconfigurability | Shift volume among suppliers | Pre-qualified alternates, flexible contracts, standard specifications |
| Production reconfigurability | Move or rebalance production among sites | Common platforms, transferable tooling, standardized processes |
| Logistics reconfigurability | Reroute flows through alternative lanes and nodes | Multi-carrier contracts, multi-modal capability, flexible warehousing |
| Product reconfigurability | Change product specification to use available inputs | Modular design, material substitution rules, engineering-change readiness |
| Organizational reconfigurability | Decide and act quickly | Pre-defined decision rights, playbooks, shared data |
| Information reconfigurability | Re-point data flows when partners change | Standard data interfaces, partner onboarding templates |

#### What Limits Reconfiguration Speed

| Constraint | Description | Mitigation |
| --- | --- | --- |
| Qualification time | Regulatory, customer, or engineering approval of a new source | Pre-qualify alternates; dual-qualified designs |
| Tooling | Dedicated tooling cannot move easily | Duplicate or portable tooling; ownership clauses |
| Capacity availability | Alternates lack spare capacity | Capacity reservation; flexible-capacity contracts |
| Contractual lock-in | Exclusivity, take-or-pay, minimum volume | Flexibility bands; carve-outs for disruption |
| Data and systems | Master data and integrations assume current partners | Template-based onboarding; standardized interfaces |
| Knowledge | Tacit process know-how sits with incumbent supplier | Knowledge-transfer clauses; technical documentation |
| Transport | Alternate lanes cost more or have limited capacity | Pre-negotiated allocations; multi-modal routing |

#### Quantifying Reconfigurability

A useful decomposition measures how fast and how fully the network can redirect. Define for a failed node $v$:

- **Switching time** $\tau_v$: time from decision to first shipment from an alternate path
- **Switching capacity** $\kappa_v$: maximum flow the alternates can deliver after switching
- **Switching cost** $\gamma_v$: incremental cost per unit on the alternate path

The **reconfiguration coverage** is:

$$\Omega_v = \min\left(1, \frac{\kappa_v}{\Phi_v}\right)$$

where $\Phi_v$ is the flow normally carried through $v$. The **unserved demand** during recovery of duration $T$ with switching time $\tau_v < T$ and recovery coverage $\Omega_v$ is:

$$U_v = \Phi_v\left[\tau_v + (1-\Omega_v)(T-\tau_v)\right]$$

**Example: Unserved Demand**

A node carrying $\Phi_v = 200$ units/day fails for $T = 60$ days. Alternates can ship 120 units/day after $\tau_v = 14$ days.

$$\Omega_v = \min(1, 120/200) = 0.6$$



$$U_v = 200\left[14 + 0.4 \times 46\right] = 200 \times 32.4 = 6{,}480 \text{ units}$$

Without any alternates the unserved demand is $200 \times 60 = 12{,}000$ units. Reconfiguration avoids 5,520 units (46%). Halving switching time to 7 days gives $U_v = 200[7 + 0.4 \times 53] = 5{,}640$ units, saving a further 840 units, which shows the value of qualification readiness. The calculation assumes the buffer is zero and ignores inventory cover.

#### Flexibility Structures

Flexibility theory in network design shows that **limited, well-structured flexibility captures most of the benefit of full flexibility**. In the "chaining" concept, each plant is linked to a small number of products or markets so that the whole network forms one long connected chain or loop. Empirical and analytical results show that a single long chain provides much of the benefit of full flexibility at far lower cost than full connectivity [Inference: the extent of the benefit depends on demand uncertainty and capacity balance and should be tested for each network].

(svg_diagram) Illustration of chaining versus dedicated and full flexibility:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" font-family="sans-serif" font-size="12">
<title>Flexibility Structures: Dedicated, Chain, Full (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Flexibility Structures: Dedicated, Chain, Full (svg_diagram)</text>
<text x="100" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Dedicated</text>
<text x="380" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Long chain</text>
<text x="660" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Full flexibility</text>
<g fill="none" stroke="currentColor">
<circle cx="50" cy="90" r="12" /><circle cx="50" cy="150" r="12" /><circle cx="50" cy="210" r="12" /><circle cx="50" cy="270" r="12" />
<circle cx="150" cy="90" r="12" /><circle cx="150" cy="150" r="12" /><circle cx="150" cy="210" r="12" /><circle cx="150" cy="270" r="12" />
<line x1="62" y1="90" x2="138" y2="90" /><line x1="62" y1="150" x2="138" y2="150" /><line x1="62" y1="210" x2="138" y2="210" /><line x1="62" y1="270" x2="138" y2="270" />
<circle cx="330" cy="90" r="12" /><circle cx="330" cy="150" r="12" /><circle cx="330" cy="210" r="12" /><circle cx="330" cy="270" r="12" />
<circle cx="430" cy="90" r="12" /><circle cx="430" cy="150" r="12" /><circle cx="430" cy="210" r="12" /><circle cx="430" cy="270" r="12" />
<line x1="342" y1="90" x2="418" y2="90" /><line x1="342" y1="150" x2="418" y2="150" /><line x1="342" y1="210" x2="418" y2="210" /><line x1="342" y1="270" x2="418" y2="270" />
<line x1="342" y1="150" x2="418" y2="90" /><line x1="342" y1="210" x2="418" y2="150" /><line x1="342" y1="270" x2="418" y2="210" /><line x1="342" y1="90" x2="418" y2="270" />
<circle cx="610" cy="90" r="12" /><circle cx="610" cy="150" r="12" /><circle cx="610" cy="210" r="12" /><circle cx="610" cy="270" r="12" />
<circle cx="710" cy="90" r="12" /><circle cx="710" cy="150" r="12" /><circle cx="710" cy="210" r="12" /><circle cx="710" cy="270" r="12" />
<line x1="622" y1="90" x2="698" y2="90" /><line x1="622" y1="90" x2="698" y2="150" /><line x1="622" y1="90" x2="698" y2="210" /><line x1="622" y1="90" x2="698" y2="270" />
<line x1="622" y1="150" x2="698" y2="90" /><line x1="622" y1="150" x2="698" y2="150" /><line x1="622" y1="150" x2="698" y2="210" /><line x1="622" y1="150" x2="698" y2="270" />
<line x1="622" y1="210" x2="698" y2="90" /><line x1="622" y1="210" x2="698" y2="150" /><line x1="622" y1="210" x2="698" y2="210" /><line x1="622" y1="210" x2="698" y2="270" />
<line x1="622" y1="270" x2="698" y2="90" /><line x1="622" y1="270" x2="698" y2="150" /><line x1="622" y1="270" x2="698" y2="210" /><line x1="622" y1="270" x2="698" y2="270" />
</g>
<text x="50" y="306" text-anchor="middle" fill="currentColor">Plants</text>
<text x="150" y="306" text-anchor="middle" fill="currentColor">Products</text>
<text x="100" y="324" text-anchor="middle" fill="currentColor">4 links</text>
<text x="380" y="324" text-anchor="middle" fill="currentColor">8 links</text>
<text x="660" y="324" text-anchor="middle" fill="currentColor">16 links</text>
</svg>

The chain uses 8 links versus 16 for full flexibility, which illustrates why a modest number of well-placed links delivers most of the rerouting benefit.

#### Design-for-Reconfigurability Principles

1. **Standardize interfaces.** Common specifications, materials, and data formats make partners interchangeable.
2. **Modularize products.** Modular architectures allow substitution of a module without redesigning the whole.
3. **Pre-qualify and keep qualified.** Alternates that have never produced the item are not alternates.
4. **Make tooling portable or duplicated.** Tooling ownership and transfer rights should be contractually settled in advance.
5. **Contract for flex.** Include volume bands, reallocation rights, and disruption carve-outs from exclusivity.
6. **Preserve slack where it matters.** Spare capacity at bottleneck nodes allows absorption of redirected flow.
7. **Keep information structures adaptable.** Template-based partner onboarding shortens switching time.
8. **Pre-authorize decisions.** Defined triggers and decision rights speed activation.

### Designing the Topology: Optimization Approach

#### Robust Network Design Formulation

A standard formulation chooses which sites and links to activate (or reserve) to minimize cost across disruption scenarios $s \in S$ with probabilities $\pi_s$:

$$\min \sum_{j} F_j y_j + \sum_{(i,j)} G_{ij} z_{ij} + \sum_{s}\pi_s\left[\sum_{(i,j)} c_{ij}x_{ijs} + \beta\sum_{k}u_{ks}\right]$$

subject to:

- Flow conservation at each node for each scenario
- Node capacity: $\sum_{j} x_{ijs} \le K_i\, y_i\, a_{is}$ where $a_{is}\in[0,1]$ is available capacity of node $i$ in scenario $s$
- Link activation: $x_{ijs} \le M_{ij}\, z_{ij}$ so flow only uses links that are established
- Demand: served flow plus unmet demand $u_{ks}$ equals demand $d_{ks}$
- $y_i, z_{ij} \in \{0,1\}$

Here $F_j$ is the fixed cost of an active node, $G_{ij}$ is the cost of establishing or maintaining a link (qualification, contract, lane), $\beta$ is the unmet-demand penalty, and $M_{ij}$ is a sufficiently large constant. The key insight is that **links carry a standing cost** even when unused, and the optimizer buys links only where scenario savings exceed that cost. Replacing the expectation with a CVaR or worst-case objective produces more conservative designs.

#### Interdiction and Stress Testing

An **interdiction (attacker-defender) model** finds the set of $q$ nodes whose loss maximally damages the network. Solving it reveals the worst-case structural vulnerability:

$$\max_{\delta \in \{0,1\}^{|V|},\ \sum \delta_v \le q}\ \left[\Phi_0 - \Phi(\delta)\right]$$

where $\delta_v = 1$ means node $v$ is removed and $\Phi(\delta)$ is the max-flow after removal. Increasing $q$ and tracking the loss curve shows how many simultaneous failures the network can tolerate before performance collapses.

### Decision Framework

#### Selection Flow

```mermaid
flowchart TD
    A["Map multi-tier graph for critical products"] --> B["Compute criticality, min-cut, and flow retention"]
    B --> C{"Single points of failure present?"}
    C -- "No" --> D["Monitor; test reconfiguration readiness"]
    C -- "Yes" --> E{"Node can be duplicated or bypassed?"}
    E -- "Yes" --> F{"Alternate shares hazards or sub-tier inputs?"}
    F -- "Yes" --> G["Choose diverse alternate or add sub-tier flow-down"]
    F -- "No" --> H["Qualify alternate and set standby level"]
    E -- "No" --> I{"Product can be redesigned or substituted?"}
    I -- "Yes" --> J["Modularize or standardize specification"]
    I -- "No" --> K["Use buffers, reserved capacity, and insurance"]
    G --> L["Add contract flexibility and portable tooling"]
    H --> L
    J --> L
    K --> M["Stress test and review"]
    L --> M
    D --> M
```

#### Reconfiguration Playbook Workflow

```mermaid
sequenceDiagram
    participant MON as Monitoring
    participant PLN as Planning
    participant GOV as Crisis Governance
    participant SRC as Sourcing
    participant LOG as Logistics
    participant SUP as Alternate Supplier
    MON->>PLN: Disruption signal and severity estimate
    PLN->>GOV: Exposure, cover days, flow retention forecast
    GOV->>SRC: Authorize shift of volume to alternates
    GOV->>LOG: Authorize rerouting and capacity booking
    SRC->>SUP: Issue orders under pre-agreed flex terms
    SUP-->>PLN: Confirm ramp schedule and quality plan
    LOG-->>PLN: Confirm alternate lanes and lead times
    PLN->>GOV: Updated coverage and recovery forecast
    GOV->>SRC: Continue, expand, or revert reconfiguration
```

### Reference Architecture

#### Digital Foundations for Topology and Reconfiguration

| Layer | Capability | Example contents |
| --- | --- | --- |
| Data | Multi-tier network master data | Sites, geocodes, BOM edges, capacities, lead times, qualification status |
| Model | Graph and scenario engine | Max-flow, cascade, interdiction, network design optimization |
| Monitoring | Risk and event sensing | Supplier-site alerts, hazard feeds, logistics status |
| Decision | Playbooks and authorization | Triggers, decision rights, pre-approved alternates |
| Execution | Order and logistics orchestration | Re-routing, allocation changes, supplier onboarding templates |

This layer view is a reference pattern. Specific tools (supply chain control towers, graph databases, optimization solvers) vary by organization.

#### Core Data Model

| Entity | Key attributes |
| --- | --- |
| Node | Site ID, tier depth, location, capacity, hazard exposure, owner |
| Edge | Source, destination, item, capacity, lead time, cost, qualification status |
| BOM edge | Parent item, child item, quantity per, substitutability |
| Qualification record | Supplier-site, item, status (active / warm / cold), last production run, expiry |
| Scenario | Affected nodes or edges, duration distribution, probability |
| Playbook | Trigger, actions, approver, target switching time |
| Reconfiguration drill | Date, scenario, measured switching time, switching capacity, issues found |

#### Example Network Computation

The script below computes node criticality, flow retention under single-node failures, and the benefit of an additional link, using a max-flow computation. It uses a simple Edmonds-Karp implementation to remain dependency-free. Parameters are illustrative.

**Example**

```python
from collections import deque, defaultdict

SRC, SNK = "SRC", "OEM"


def max_flow(cap, source, sink):
    """Edmonds-Karp max-flow on a dict-of-dict capacity graph."""
    res = defaultdict(lambda: defaultdict(float))
    for u in cap:
        for v, c in cap[u].items():
            res[u][v] += c
    flow = 0.0
    while True:
        parent = {source: None}
        q = deque([source])
        while q and sink not in parent:
            u = q.popleft()
            for v, c in res[u].items():
                if c > 1e-9 and v not in parent:
                    parent[v] = u
                    q.append(v)
        if sink not in parent:
            return flow
        # Find bottleneck along the path
        v, bott = sink, float("inf")
        while parent[v] is not None:
            bott = min(bott, res[parent[v]][v])
            v = parent[v]
        # Augment
        v = sink
        while parent[v] is not None:
            res[parent[v]][v] -= bott
            res[v][parent[v]] += bott
            v = parent[v]
        flow += bott


def build(extra_link=False):
    cap = defaultdict(dict)
    cap[SRC]["T3a"] = 60
    cap[SRC]["T3b"] = 70 if extra_link else 40
    cap["T3a"]["T2x"] = 60
    cap["T3b"]["T2y"] = 40
    if extra_link:
        cap["T3b"]["T2x"] = 30  # reconfiguration link
    cap["T2x"]["T1"] = 70
    cap["T2y"]["T1"] = 50
    cap["T1"][SNK] = 200
    return cap


def remove_node(cap, node):
    return {
        u: {v: c for v, c in nbrs.items() if v != node}
        for u, nbrs in cap.items() if u != node
    }


def report(label, cap):
    base = max_flow(cap, SRC, SNK)
    print(f"{label}: baseline max-flow = {base:.0f}")
    worst = 1.0
    for node in ("T3a", "T3b", "T2x", "T2y", "T1"):
        f = max_flow(remove_node(cap, node), SRC, SNK)
        r = f / base
        worst = min(worst, r)
        print(f"  lose {node:<4} -> flow {f:>5.0f}  retention {r:>5.2f}")
    print(f"  worst-case retention = {worst:.2f}\n")


if __name__ == "__main__":
    report("Original", build(extra_link=False))
    report("With cross-link", build(extra_link=True))
```

**Output**

The script prints, for each configuration, the baseline max-flow and the retention ratio after removing each node individually, plus the worst-case retention. For the original network, the single Tier-1 plant is a single point of failure (retention 0.00 when it is lost), which the script surfaces automatically. For the cross-link configuration, losing T2x or T3a retains more flow than before, because the T3b source can feed T2x. Exact numbers depend on the capacities supplied. The model considers only single-node loss and static capacities, so real behavior with multi-node loss, lead-time effects, and inventory will vary.

### Sector Patterns

| Sector | Typical topology challenge | Reconfigurability lever |
| --- | --- | --- |
| Automotive | Deep multi-tier chains with shared sub-tier components | Directed buy, common-platform parts, supplier-park replication |
| Semiconductors and electronics | Few fabrication hubs; long qualification | Multi-fab design, die-compatible specifications, long-term capacity agreements |
| Pharmaceuticals | Regulated sites; active-ingredient concentration | Dual-filed manufacturing sites, regulatory pre-approval of alternates |
| Retail and consumer goods | Many products, many lanes | Multi-carrier and multi-modal contracts, flexible distribution centers, postponement |
| Aerospace and defense | Sole-source castings, forgings, specialty alloys | Duplicate tooling, long-term agreements, multi-source qualification programs |
| Energy and utilities | Network infrastructure and fuel logistics | Interconnections, mutual-aid agreements, modular generation |
| Food and agriculture | Seasonal origin shifts, perishable flow | Multi-origin sourcing, flexible co-packing, regional hubs |

These are general patterns. Specific company practices vary and should be verified from primary sources.

### Governance, Metrics, and Risks

#### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Single points of failure count | Nodes whose loss drops flow retention below a defined threshold |
| Worst-case flow retention | $R_{min}$ across the scenario set |
| Expected flow retention | $\bar{R}=\sum_s \pi_s R_s$ |
| Node-disjoint path count | Number of independent supply paths per critical item |
| Demonstrated switching time | Measured days from decision to first alternate shipment in drills |
| Reconfiguration coverage | $\Omega_v$ by critical node |
| Qualified-alternate coverage | Share of critical items with a current, qualified, diverse alternate |
| Common-cause exposure | Share of redundant pairs sharing site hazards, grid, or sub-tier source |
| Cost of flexibility | Standing cost of reserved links and alternates ÷ cost of goods sold |
| Playbook currency | Share of playbooks reviewed and drilled within the review period |

#### Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| False redundancy | Parallel paths share a hidden sub-tier source or infrastructure | Multi-tier mapping; common-cause analysis |
| Hub fragility | Over-dependence on a highly connected node | Criticality ranking; hub duplication or bypass |
| Over-connection and contagion | Dense links propagate shocks quickly | Modular clusters with controlled bridges |
| Paper alternates | Alternates never produced or have lapsed qualification | Periodic runs; drills with measured switching time |
| Capacity mismatch | Alternates connected but lack spare capacity | Capacity reservation; headroom at bottlenecks |
| Contractual lock-in | Exclusivity or take-or-pay blocks switching | Disruption carve-outs; flexibility bands |
| Stale network data | Master data does not reflect real sub-tier links | Scheduled refresh; supplier attestations |
| Complexity overload | Too many links to manage or monitor | Prioritize by criticality; automate monitoring |
| Reconfiguration without reversion plan | Temporary flows become permanent unintentionally | Define revert criteria and review points |
| Cost creep | Standing cost of redundancy never reviewed | Cost-of-flexibility KPI; periodic business case review |

#### Governance Practices

- Assign a cross-functional owner group spanning procurement, supply planning, engineering, quality, logistics, and risk.
- Re-map the multi-tier graph on a fixed cadence and after every material supplier or routing change.
- Maintain a ranked list of critical nodes with named mitigation owners.
- Run reconfiguration drills that exercise the full playbook, including supplier onboarding data flows, and record measured switching times.
- Fund resilience structurally so that cost-reduction programs do not silently remove links, standby nodes, or qualifications.

### Implementation Roadmap

1. **Build the graph.** Map critical products to at least Tier-2, and deeper for known chokepoint materials, using BOM data, supplier attestations, and shipping data.
2. **Measure structure.** Compute degree, betweenness, min-cut, node-disjoint paths, and common-cause exposure.
3. **Simulate failures.** Run single-node, multi-node, and regional scenarios with max-flow, cascade, and interdiction analysis.
4. **Rank vulnerabilities.** Combine revenue at risk, time-to-recover, and flow retention to prioritize.
5. **Select topology changes.** Use the pattern catalog and the selection flow: add diverse alternates, introduce cross-links, modularize clusters, or bypass hubs.
6. **Assess economics.** Compare standing cost of links and alternates against scenario savings using robust network design, including tail measures.
7. **Contract for flexibility.** Add volume bands, disruption carve-outs, tooling rights, and sub-tier flow-down.
8. **Build reconfiguration readiness.** Pre-qualify, prepare onboarding templates, standardize interfaces, and document playbooks.
9. **Drill.** Exercise playbooks and record switching time and switching capacity against targets.
10. **Review and learn.** Re-measure topology after each drill and real disruption, and retire links that do not earn their cost.

**Key Points**

- Topology determines which failures are possible. Reconfigurability determines how quickly the network can adapt after one occurs.
- Model the network as a multi-layer graph, and measure criticality, min-cut, node-disjoint paths, and flow retention instead of counting suppliers.
- Redundancy without diversity gives false protection, because common-cause failures hit all copies at once.
- Hub networks are robust to random failure but fragile to targeted loss, so critical hubs need explicit protection.
- Limited, well-structured flexibility (such as chaining) often delivers most of the benefit of full flexibility at much lower cost.
- Reconfiguration speed is bounded by qualification, tooling, capacity, contracts, and data readiness, so these should be prepared before a disruption.
- Alternates and playbooks must be drilled, with switching time and capacity measured, or they remain paper capabilities.

**Conclusion**

Resilient topology design and reconfigurability turn the structure of a tiered supply network into a managed risk variable. Effective programs map the network as a graph across all tiers, locate single points of failure and common-cause dependencies, and add diverse redundancy and targeted cross-links where scenario savings justify their standing cost. They pair that structure with a measured ability to change it: pre-qualified alternates, portable tooling, flexible contracts, standard interfaces, and drilled playbooks. The limits are practical rather than theoretical. Qualification lead times, capacity headroom, contractual lock-in, and hidden sub-tier dependencies can all turn a well-drawn topology into a paper one, so verification through drills and periodic re-mapping is essential.

**Related Topics**

- Multi-tier supply chain visibility and mapping
- Geographic diversification and regionalization
- Strategic inventory and capacity reservation
- Supplier qualification and onboarding for alternate sources
- Stochastic and robust network design optimization
- Network science and cascade modeling for supply chains
- Modular product architecture and design for supply resilience
- Contract design for supplier flexibility and force majeure
- Supply chain control towers and digital twins
- Business continuity playbooks and crisis governance