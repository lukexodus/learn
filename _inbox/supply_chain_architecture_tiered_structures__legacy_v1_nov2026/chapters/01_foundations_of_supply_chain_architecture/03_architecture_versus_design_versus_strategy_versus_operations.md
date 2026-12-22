## Architecture Versus Design Versus Strategy Versus Operations


Supply chain work is often discussed as one undifferentiated activity, but four distinct layers of decision-making operate at different time horizons, with different owners, artifacts, and costs of change:

- **Strategy** sets direction.
- **Architecture** defines enduring structure and rules.
- **Design** configures that structure into concrete choices.
- **Operations** executes day to day within the configuration.

Confusing these layers is a root cause of many supply chain failures, such as firefighting that masks structural flaws, network optimizations that contradict corporate risk appetite, and strategy statements that no one can translate into a buildable structure.

**Key Points**

- Strategy answers *where to compete and with what priorities*, architecture answers *what structure and rules enable that*, design answers *which specific configuration implements that structure*, and operations answers *what to do today*.
- Each layer constrains the layer below it and receives performance feedback from the layer below it.
- A problem should be fixed at the lowest layer that addresses its root cause. A problem that persists under flawless execution is not an operations problem.
- In tiered supply chains (where suppliers are classified by their distance from the focal firm, the company that orchestrates the chain and sells the final product), each layer has a distinct reach: strategy sets how far upstream the firm intends to influence, architecture defines the tier model and visibility rules, design selects specific suppliers and sites, and operations manages the orders flowing through them.
- Traceability from strategic objectives through architectural principles and design parameters to operational KPIs is the main governance mechanism that keeps the layers aligned.

---

### Why the Distinction Matters

Mixing the layers produces predictable failure patterns:

| Conflation | Typical consequence |
| --- | --- |
| Treating architecture as a network map | The map records today's configuration but not the principles that should govern tomorrow's, so each new site or supplier is added ad hoc. |
| Treating design as strategy | Cost-minimizing network models are run without risk-appetite or service constraints, producing efficient but fragile networks. |
| Treating strategy as architecture | Slogans such as "be resilient" are never converted into testable structural rules. |
| Solving structural problems with operational effort | Expediting, overtime, and manual workarounds become permanent, and cost and burnout rise without root-cause resolution. |
| Letting operations define structure by accident | Workarounds accumulate into undocumented structure (architectural drift). |

---

### Core Definitions

#### Strategy

**Strategy** is the set of choices about where the supply chain competes and which capabilities and trade-offs it prioritizes. It is expressed in objectives, priorities, and boundaries, not in structures.

Typical strategic questions:

- Which customer segments and service promises does the supply chain serve?
- Which competitive priorities dominate: cost, quality, delivery reliability, speed, flexibility, innovation, sustainability, or resilience?
- What is the boundary of the firm? Which activities are made in-house, outsourced, or partnered (make-versus-buy, vertical integration)?
- What is the risk appetite for supply, demand, geopolitical, and financial disruption?
- How much capital will be committed to supply chain capabilities?

A well-known strategy-fit framework is Marshall Fisher's (1997) distinction between **functional products** (stable demand, low margins), which suit an *efficient* supply chain focused on cost, and **innovative products** (unpredictable demand, short life cycles), which suit a *responsive* supply chain focused on speed and flexibility. Hau Lee's "Triple-A" framing (agility, adaptability, alignment) is another widely cited strategic lens.

Strategy artifacts: supply chain strategy statement, service-cost-resilience targets, make-versus-buy policy, capability roadmap, investment thesis.

Strategy is not structure. "Sustain customer shipments through any single-site disruption" is strategy. "Every critical component has at least two qualified sources in different geographic risk zones" is an architectural principle that implements it.

#### Architecture

**Architecture** is the fundamental organization of the supply chain as a system: its elements, the relationships among them, and the principles that govern its design and evolution. This follows the general systems-architecture sense found in ISO/IEC/IEEE 42010, applied to supply chains. A practical test borrowed from software and enterprise architecture is that architectural decisions are the *significant* ones, where significance is measured by the cost and difficulty of reversing them.

Architecture is described along several dimensions:

| Dimension | What it defines | Example decisions |
| --- | --- | --- |
| Structural | Nodes, tiers, echelons (a stage in a multi-stage distribution or production chain) | Number of tiers under direct management; presence of regional distribution echelons |
| Flow | Material, information, financial, and data flow patterns | Direct-to-customer shipping versus hub-and-spoke; consignment versus owned inventory |
| Relationship and governance | Contract models, collaboration depth, decision rights | Arm's-length contracts versus strategic partnerships; directed buy |
| Information and technology | Systems of record, integration boundaries, visibility mechanisms | Control tower overlay; supplier portal; data-sharing standards |
| Principles and constraints | Rules every design must obey | Dual-sourcing for critical parts; regionalization; sub-tier visibility minimums |

A **directed buy** arrangement is one in which the focal firm negotiates price and terms directly with a lower-tier supplier (for example, Tier 2) even though the physical goods flow through a Tier 1 supplier. It is an architectural choice because it changes relationship and flow structure for an entire category of parts.

**Customer Order Decoupling Point (CODP)** is the point in the flow where the product becomes tied to a specific customer order. Upstream of it, production is forecast-driven (push), and downstream it is order-driven (pull). Where the CODP sits (make-to-stock, assemble-to-order, make-to-order, engineer-to-order) is a core architectural decision, and **postponement** (delaying product differentiation until closer to demand) is a common pattern for moving the CODP downstream.

Common architectural patterns include:

- Centralized versus decentralized (regional) distribution
- Hub-and-spoke versus direct shipment
- Multi-echelon inventory structures
- Modular supply bases with standardized interfaces
- Single-, dual-, and multi-sourcing policies
- Vendor-managed inventory as a flow pattern
- Local-for-local (regionalized) production
- Control tower overlays for visibility and orchestration

Architecture artifacts: tier model, reference blueprints, architectural principles, architecture decision records, capability maps, viewpoint diagrams (physical network, process, information, contractual, risk).

Architecture determines the system's quality attributes, as the following table shows. Each architectural choice improves some attributes at the expense of others.

| Architectural choice | Tends to improve | Tends to worsen |
| --- | --- | --- |
| Single global hub | Scale economies, inventory pooling | Disruption exposure, lead time to distant markets |
| Regionalized network | Responsiveness, tariff and geopolitical resilience | Fixed cost, duplicated inventory |
| Dual or multi-sourcing | Resilience, bargaining power | Volume leverage, qualification cost, complexity |
| Sub-tier visibility mandates | Risk detection, traceability | Supplier burden, data-integration cost |
| Postponement | Flexibility, forecast-error tolerance | Added late-stage processing cost |
| Deep vertical integration | Control, proprietary capability | Capital intensity, reduced flexibility |

#### Design

**Design** is the selection of specific, concrete configurations within the boundaries set by architecture. Where architecture says "a regional distribution echelon exists and no region is a single point of failure," design says which cities, which capacities, and which assignments.

Typical design decisions:

- **Network design:** facility locations, capacities, and customer-to-facility assignments.
- **Sourcing design:** which suppliers are qualified, allocation percentages, contract terms.
- **Inventory design:** stocking locations, policy types, parameters (reorder points, safety stock levels).
- **Transportation design:** modes, lanes, carriers, consolidation rules.
- **Process design:** detailed workflows, handoffs, and exception rules.
- **System configuration:** how a planning or visibility tool is set up to implement the architecture.

Two canonical quantitative design formulations follow.

The **capacitated facility location problem** (a mixed-integer linear program) chooses which facilities to open and how to serve demand at minimum total cost. Let $F$ be candidate facilities, $C$ customer zones, $f_i$ the fixed cost of opening facility $i$, $c_{ij}$ the unit cost of serving zone $j$ from facility $i$, $d_j$ the demand of zone $j$, and $K_i$ the capacity of facility $i$:

$$\begin{aligned}
\min \quad & \sum_{i \in F} f_i\, y_i + \sum_{i \in F}\sum_{j \in C} c_{ij}\, x_{ij} \\
\text{s.t.} \quad & \sum_{i \in F} x_{ij} = d_j && \forall j \in C \\
& \sum_{j \in C} x_{ij} \le K_i\, y_i && \forall i \in F \\
& x_{ij} \ge 0,\; y_i \in \{0,1\}
\end{aligned}$$

**Safety stock** is the buffer inventory held to cover variability in demand and lead time during replenishment. With service-level factor $z$, lead time $L$, mean daily demand $\bar{d}$, standard deviation of daily demand $\sigma_d$, and standard deviation of lead time $\sigma_L$:

$$SS = z\sqrt{L\,\sigma_d^2 + \bar{d}^{\,2}\sigma_L^2}$$

This formula assumes independent demand and lead time variability and a normal approximation. Real-world accuracy varies with the demand pattern.

Design artifacts: network model and scenario results, supplier allocation plan, inventory policy parameter tables, lane and carrier plans, process specifications, contracts.

#### Operations

**Operations** is the repeated execution of planning and fulfillment within the existing configuration. It is commonly split into *tactical* planning (weeks to quarters) and *operational* execution (hours to weeks).

Typical activities:

- Demand planning, supply planning, and **Sales and Operations Planning (S&OP)**, a cross-functional monthly cycle that reconciles demand, supply, and financial plans.
- Material requirements planning, production scheduling, procurement, and supplier expediting.
- Warehouse operations, transportation execution, and returns handling.
- Exception management: shortages, delays, quality holds, and rerouting.

Operations is where structural flaws surface as symptoms. The **bullwhip effect** (the amplification of demand-order variability as orders move upstream through the chain) is an example. For a simple retailer using an order-up-to policy with moving-average forecasting over $p$ observations, lead time $L$, and independent, identically distributed demand, a classic lower bound on the variance amplification is:

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

Here $q$ is the order quantity and $D$ is demand (Chen, Drezner, Ryan, and Simchi-Levi, 2000). The bound depends on those specific assumptions and does not apply directly to every real chain. The bullwhip effect can be reduced operationally (shorter forecasting windows, smoothed ordering) or architecturally (information sharing across echelons, removing intermediate tiers), which illustrates why the diagnostic question of *which layer owns the root cause* matters.

Operations artifacts: purchase orders, production schedules, shipments, exception tickets, S&OP packs, daily dashboards.

---

### Comparison Matrix

Time horizons are indicative conventions and vary by industry and company [Inference].

| Dimension | Strategy | Architecture | Design | Operations |
| --- | --- | --- | --- | --- |
| Central question | Where do we compete, and with what priorities? | What structure and rules enable the strategy? | Which specific configuration implements the structure? | What do we plan, buy, make, and ship now? |
| Nature of output | Direction, objectives, trade-offs | Blueprint, principles, constraints | Parameters, assignments, plans | Transactions, schedules, resolutions |
| Typical horizon | 3–10 years | 3–7 years | 1–3 years | Hours to quarters |
| Scope | Entire enterprise and its market | End-to-end system across tiers | Network segment, category, or process | Specific orders, lots, lanes |
| Primary owners | Executive leadership | Architecture board, chief supply chain officer, enterprise architects | Network design, sourcing, and process teams | Planning, procurement, logistics, and plant teams |
| Change frequency | Annual review, rare redirection | Rare, event-driven | Periodic re-optimization | Continuous |
| Cost and lead time of change | High consequence, slow to realize | Very high, years to implement | Moderate to high | Low per change |
| Typical artifacts | Strategy statement, targets | Tier model, principles, decision records | Network model, allocation plan, policy tables | Orders, schedules, dashboards |
| Typical KPIs | Market share, return on capital, resilience targets | Supplier concentration, single points of failure, sub-tier visibility coverage | Total landed cost, coverage, capacity utilization | On-time-in-full, fill rate, inventory turns |
| Typical methods | Scenario planning, competitive analysis | Viewpoint modeling, pattern selection, trade-off analysis | Optimization, simulation, total cost of ownership | Planning engines, execution systems, S&OP |
| Typical failure mode | Vague or contradictory priorities | Structure that cannot support strategy; drift | Locally optimal but misaligned configurations | Chronic firefighting |

---

### Relationships Between the Layers

The layers form a hierarchy of *intent and constraint* flowing downward and *performance feedback* flowing upward.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" role="img" aria-labelledby="fl_title fl_desc">
<title id="fl_title">Four-Layer Decision Model (svg_diagram)</title>
<desc id="fl_desc">Four stacked layers: Strategy, Architecture, Design, and Operations, with intent and constraints flowing downward and performance feedback flowing upward.</desc>
<rect x="0" y="0" width="780" height="440" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Four-Layer Decision Model (svg_diagram)</text>
<rect x="40" y="50" width="540" height="76" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="60" y="78" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">STRATEGY: Direction</text>
<text x="560" y="78" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">3–10 years</text>
<text x="60" y="98" font-family="Arial, sans-serif" font-size="13" fill="#111111">Where do we compete, with what priorities and risk appetite?</text>
<text x="60" y="116" font-family="Arial, sans-serif" font-size="12" fill="#333333">Outputs: objectives, make-vs-buy stance, service and resilience targets</text>
<rect x="40" y="146" width="540" height="76" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="60" y="174" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">ARCHITECTURE: Structure and Rules</text>
<text x="560" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">3–7 years</text>
<text x="60" y="194" font-family="Arial, sans-serif" font-size="13" fill="#111111">What tiers, nodes, flows, and governance rules enable the strategy?</text>
<text x="60" y="212" font-family="Arial, sans-serif" font-size="12" fill="#333333">Outputs: tier model, principles, blueprints, decision records</text>
<rect x="40" y="242" width="540" height="76" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="60" y="270" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">DESIGN: Configuration</text>
<text x="560" y="270" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">1–3 years</text>
<text x="60" y="290" font-family="Arial, sans-serif" font-size="13" fill="#111111">Which specific sites, suppliers, capacities, and parameters?</text>
<text x="60" y="308" font-family="Arial, sans-serif" font-size="12" fill="#333333">Outputs: network plan, sourcing assignments, policies, contracts</text>
<rect x="40" y="338" width="540" height="76" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="60" y="366" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">OPERATIONS: Execution</text>
<text x="560" y="366" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hours to quarters</text>
<text x="60" y="386" font-family="Arial, sans-serif" font-size="13" fill="#111111">What do we plan, buy, make, and ship today?</text>
<text x="60" y="404" font-family="Arial, sans-serif" font-size="12" fill="#333333">Outputs: orders, schedules, shipments, exception resolutions</text>
<line x1="640" y1="55" x2="640" y2="408" stroke="#444444" stroke-width="2" marker-end="url(#fl_arrow)" />
<line x1="730" y1="408" x2="730" y2="55" stroke="#444444" stroke-width="2" marker-end="url(#fl_arrow)" />
<text x="640" y="432" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Intent and constraints</text>
<text x="730" y="432" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Feedback</text>
</svg>

The relationships follow four rules:

1. **Conformance (downward):** Every design decision must conform to architectural principles, and every architectural principle should trace to a strategic objective.
2. **Feedback (upward):** Persistent operational symptoms (chronic expediting, repeated stockouts, recurring quality escapes) are evidence that the design, architecture, or strategy needs revision.
3. **Skip-level conflicts:** Operations decisions that bypass design and architecture (for example, one-off supplier substitutions) create *architectural drift*, where actual structure diverges from documented structure.
4. **Asymmetric cost of change:** Higher layers change more slowly and cost more to implement, so lower layers must absorb short-term variability while higher layers are revised deliberately.

---

### Tiered Structures Through Each Lens

In a tiered supply chain, the **focal firm** orchestrates the chain, **Tier 1** suppliers deliver directly to it, **Tier 2** suppliers deliver to Tier 1, and so on upstream. The same physical chain looks different through each layer.

```mermaid
flowchart LR
    T3["Tier 3: raw materials"] --> T2["Tier 2: components"]
    T2 --> T1["Tier 1: subassemblies"]
    T1 --> OEM["Focal firm: final assembly"]
    OEM --> DC["Distribution echelon"]
    DC --> CUST["Customers"]
    CUST -. "demand signal" .-> DC
    DC -. "demand signal" .-> OEM
    OEM -. "forecast and orders" .-> T1
    T1 -. "orders" .-> T2
    T2 -. "orders" .-> T3
```

| Layer | Question asked about the tier structure | Example output |
| --- | --- | --- |
| Strategy | How far upstream do we intend to exert influence, and why? | "Secure influence over all single-source components through Tier 2." |
| Architecture | What tier model, visibility rules, and relationship types apply? | Tier model with directed buy for critical categories; mandatory sub-tier disclosure for components above a criticality threshold; data-sharing standards. |
| Design | Which specific suppliers occupy each tier slot, and with what allocation? | Supplier X holds 60% of a Tier 2 category, Supplier Y holds 40%; qualification plan for Supplier Y's second plant. |
| Operations | How do orders, shipments, and exceptions move across tiers today? | Weekly order release to Tier 1; daily expedite calls; shortage escalations to a Tier 2 contact. |

---

### Boundary Cases and Gray Zones

Some decisions straddle layers. Classify them by asking about the *scope and reversibility* of the decision, not the department that makes it.

| Decision | Architecture aspect | Design aspect | Operations aspect |
| --- | --- | --- | --- |
| Sourcing | Sourcing policy (single versus dual; directed buy) | Which suppliers and what allocation | Order release and expediting |
| Inventory | Where in the structure buffers exist (echelon placement, CODP) | Policy type and parameter values | Replenishment execution and adjustments |
| Outsourcing logistics | Make-versus-buy stance for logistics and the relationship model | Selection of the provider and service scope | Daily tendering and tracking |
| Control tower | Visibility architecture, data standards, system-of-record boundaries | Configuration of alerts, dashboards, integrations | Monitoring and responding to alerts |
| S&OP | Governance structure and decision rights | Calendar, templates, and thresholds | Running each monthly cycle |

---

### Worked Example: Meridian Devices

Meridian Devices is a hypothetical consumer-electronics company used to show how the four layers interlock.

**Strategy.** Meridian sells innovative, short-life-cycle products and prioritizes responsiveness and resilience over lowest unit cost. Its stated target is to sustain at least 98% of committed customer volume through any single-node disruption lasting up to eight weeks.

**Architecture.** Meridian derives these structural decisions:

- A **regional distribution echelon** with postponement, so final configuration happens close to demand.
- A **tier model** with directed buy for critical components and sub-tier visibility mandated down to Tier 2.
- A principle that **no critical component depends on a single qualified source** across geographic risk zones.
- A **control tower** as the visibility layer, with defined systems of record for orders, inventory, and supplier data.

**Design.** Within that architecture, Meridian runs a network design study. The model below uses an illustrative instance with fixed costs in thousands of dollars per year, unit costs in dollars, and demand and capacity in thousands of units per year.

| Facility | Fixed cost ($K) | Capacity (K units) |
| --- | --- | --- |
| DC_A | 200 | 800 |
| DC_B | 160 | 600 |
| DC_C | 250 | 500 |

| Unit cost ($) | North | South | East |
| --- | --- | --- | --- |
| DC_A | 2 | 5 | 4 |
| DC_B | 4 | 2 | 3 |
| DC_C | 6 | 3 | 2 |

Demand is North 300, South 250, East 200 (thousand units).

```python
import pulp

facilities = {
    "DC_A": {"fixed": 200, "cap": 800},
    "DC_B": {"fixed": 160, "cap": 600},
    "DC_C": {"fixed": 250, "cap": 500},
}
demand = {"North": 300, "South": 250, "East": 200}
unit_cost = {
    ("DC_A", "North"): 2, ("DC_A", "South"): 5, ("DC_A", "East"): 4,
    ("DC_B", "North"): 4, ("DC_B", "South"): 2, ("DC_B", "East"): 3,
    ("DC_C", "North"): 6, ("DC_C", "South"): 3, ("DC_C", "East"): 2,
}

model = pulp.LpProblem("network_design", pulp.LpMinimize)
open_ = pulp.LpVariable.dicts("open", facilities, cat="Binary")
flow = pulp.LpVariable.dicts("flow", list(unit_cost), lowBound=0)

model += (
    pulp.lpSum(facilities[i]["fixed"] * open_[i] for i in facilities)
    + pulp.lpSum(unit_cost[i, j] * flow[i, j] for (i, j) in unit_cost)
)

for j in demand:
    model += pulp.lpSum(flow[i, j] for i in facilities) == demand[j]
for i in facilities:
    model += (
        pulp.lpSum(flow[i, j] for j in demand) <= facilities[i]["cap"] * open_[i]
    )

model.solve(pulp.PULP_CBC_CMD(msg=False))

print("Total cost ($K):", pulp.value(model.objective))
for i in facilities:
    print(i, "open" if open_[i].value() > 0.5 else "closed")
for (i, j), v in flow.items():
    if v.value() and v.value() > 0:
        print(f"{i} -> {j}: {v.value():.0f}")
```

**Output**

```text
Total cost ($K): 2060.0
DC_A open
DC_B open
DC_C closed
DC_A -> North: 300
DC_B -> South: 250
DC_B -> East: 200
```

This optimum can be verified by enumerating facility combinations (DC_A and DC_B open: 360 fixed + 1,700 variable = 2,060, versus 2,110 with all three open and 2,200 with DC_A and DC_C). Solver library versions, log formats, and tie-breaking behavior may vary.

Notice what this design result does *not* do: it does not test the architectural principle that no region should be a single point of failure. In this solution, East and South are both served only from DC_B. If the principle is enforced as a constraint, for example requiring a qualified backup facility for each zone with enough spare capacity, the optimal design changes and its cost rises. That cost is the explicit price of the strategic resilience target, which is exactly the information executives need to confirm or revise the strategy.

**Operations.** With the design in place, Meridian's planners run weekly S&OP cycles, release orders to Tier 1 suppliers, monitor lane performance in the control tower, and expedite when shortages arise.

#### Disruption Response by Layer

Suppose a fire halts a Tier 2 semiconductor packaging plant that supplies several Tier 1 suppliers. Each layer responds on its own time scale.

| Layer | Response | Time scale |
| --- | --- | --- |
| Operations | Allocate remaining inventory by customer priority, expedite alternative supply, reschedule production, communicate delays | Hours to weeks |
| Design | Activate the qualified alternate source, rebalance safety stock and allocation percentages, re-run the network model with the new constraint | Weeks to months |
| Architecture | If the alternate source does not exist or the exposure was invisible, revise the principle (for example, extend the sub-tier visibility mandate and the dual-source rule to this component category) and record the decision | Months to years |
| Strategy | If the event reveals that the stated resilience target was unachievable or too costly, revisit the target and the cost-service-resilience trade-off | Annual review |

The guiding rule is to fix the problem at the lowest layer that addresses its root cause, and escalate only if the lower layer cannot.

---

### Diagnostic Decision Tree

The following flow helps classify a recurring problem or a pending decision.

```mermaid
flowchart TD
    A["Observed problem or pending decision"] --> B{"Would flawless execution of current plans remove it?"}
    B -- Yes --> OPS["Operations issue: fix process, staffing, discipline, exception handling"]
    B -- No --> C{"Can it be solved by changing parameters, assignments, or locations within the existing structure?"}
    C -- Yes --> DES["Design issue: re-run network, sourcing, or policy design"]
    C -- No --> D{"Does it require new tiers, flow patterns, governance rules, or system boundaries?"}
    D -- Yes --> ARC["Architecture issue: revise blueprint, principles, and decision records"]
    D -- No --> E{"Does it require a change in competitive priorities, risk appetite, or market scope?"}
    E -- Yes --> STR["Strategy issue: revisit objectives and trade-offs"]
    E -- No --> F["Reframe the problem, gather data, and re-test"]
```

Signals that a problem has been misclassified as operational:

- The same exception recurs on a fixed cadence despite repeated corrective action.
- Fixes depend on specific individuals' heroics or undocumented workarounds.
- Cost-to-serve rises while service does not improve.
- Variability amplifies upstream even when each node follows its own policy correctly.

---

### Metrics by Layer

Each layer needs measures appropriate to its decisions. Measuring architecture with operational KPIs, or the reverse, hides the real cause of problems.

| Layer | Example metrics |
| --- | --- |
| Strategy | Market share in target segments, return on invested capital, resilience and sustainability targets, cash conversion goals |
| Architecture | Count of single points of failure, supplier concentration, share of critical spend with sub-tier visibility, time-to-recover versus time-to-survive coverage |
| Design | Total landed cost, network service coverage, capacity utilization, safety stock investment, supplier allocation balance |
| Operations | On-time-in-full (OTIF, the share of orders delivered on time and in the full quantity), fill rate, forecast accuracy, inventory turns, expedite frequency |

**Supplier concentration** can be measured with the Herfindahl–Hirschman Index (HHI), where $s_k$ is supplier $k$'s share of category spend among $n$ suppliers:

$$HHI = \sum_{k=1}^{n} s_k^2$$

Values near $1$ (using fractional shares) indicate near-monopoly dependence, and lower values indicate a more diversified base. Acceptable thresholds depend on the category's criticality.

**Time-to-recover (TTR)** is how long a node takes to return to full function after a disruption. **Time-to-survive (TTS)** is how long the chain can keep matching supply and demand without that node, using inventory or alternate sources. Performance impact becomes likely when $TTR > TTS$. This pairing was popularized in MIT research on supply chain risk exposure (Simchi-Levi et al.).

**Cash-to-cash cycle time**, a bridge between operations and strategy, combines days inventory outstanding (DIO), days sales outstanding (DSO), and days payables outstanding (DPO):

$$\text{C2C} = \text{DIO} + \text{DSO} - \text{DPO}$$



---

### Governance and Artifacts

#### Decision Rights and Cadence

| Layer | Typical forum | Cadence | Decision rights |
| --- | --- | --- | --- |
| Strategy | Executive committee | Annual, with event-driven reviews | Sets objectives, risk appetite, capital envelope |
| Architecture | Architecture review board | Quarterly and event-driven | Approves principles, tier model, exceptions to principles |
| Design | Network design council, sourcing council | Per study or category cycle | Approves configurations that conform to architecture |
| Operations | S&OP, daily control tower huddles | Daily to monthly | Executes within configuration; escalates structural issues |

#### Architecture Decision Record

An **Architecture Decision Record (ADR)** is a short, versioned document capturing a significant decision, its context, and its consequences. The following illustrative record applies the practice to a supply chain.

```markdown
# ADR-012: Qualify a second source for Tier 2 semiconductor packaging

- Status: Accepted
- Context: A single Tier 2 packaging plant supplies four Tier 1 suppliers.
  Time-to-recover for that plant exceeds time-to-survive for the affected
  product family. Strategy objective S-2 requires 98% volume continuity
  through an eight-week single-node disruption.
- Decision: Apply the dual-source principle (P-4) to this category via
  directed buy. Qualify a second plant in a different geographic risk zone.
- Alternatives considered:
  1. Increase safety stock only (rejected: insufficient for eight weeks).
  2. Vertical integration of packaging (rejected: capital intensity).
- Consequences:
  - Higher qualification cost and reduced volume leverage per supplier.
  - Design changes required: allocation plan D-7, inventory policy D-9.
  - New operational control: weekly sub-tier capacity confirmation.
- Traceability: S-2 -> P-4 -> D-7, D-9 -> OTIF and continuity KPIs
```

#### Traceability Map

Traceability links every operational control back to the strategy it serves, which makes impact analysis possible when any layer changes.

```yaml
strategy_objective:
  id: S-2
  statement: "Sustain 98% of committed volume through any single-node disruption up to 8 weeks"

architecture_principles:
  - id: P-4
    statement: "Every critical component has at least two qualified sources in different geographic risk zones"
  - id: P-6
    statement: "Critical-category sub-tier suppliers down to Tier 2 are visible in the control tower"

design_decisions:
  - id: D-7
    statement: "Allocate Tier 2 packaging 60/40 across Plant X and Plant Y"
    conforms_to: [P-4]
  - id: D-9
    statement: "Hold safety stock at regional DCs sized to TTS gap"
    conforms_to: [P-4]

operational_controls:
  - id: O-3
    statement: "Weekly sub-tier capacity confirmation and alert thresholds"
    supports: [D-7, P-6]

kpis:
  - name: continuity_coverage
    measures: [S-2]
  - name: sub_tier_visibility_share
    measures: [P-6]
  - name: otif
    measures: [O-3]
```

---

### Common Anti-Patterns

| Anti-pattern | Description | Remedy |
| --- | --- | --- |
| Map-as-architecture | A diagram of current sites and suppliers is called "the architecture" without principles or decision records | Define principles, viewpoints, and governance alongside the map |
| Strategy by slogan | Priorities such as "agility" or "resilience" never become testable structural rules | Convert each priority into measurable objectives and architectural principles |
| Cost-only design | Network or sourcing optimization ignores risk and service constraints | Encode architectural principles as model constraints and report their cost |
| Ivory-tower architecture | Principles are issued with no feasibility feedback from design or operations | Establish upward feedback and exception processes |
| Chronic firefighting | Operations absorbs structural problems through heroics | Track recurring exceptions and escalate root causes through the decision tree |
| Architectural drift | One-off operational substitutions accumulate into undocumented structure | Require record updates and review for structural exceptions |
| Layer collapse | The same team owns all layers with no separation of concerns | Separate decision rights and cadences, even in small organizations |

---

### Framework Alignment

Several established frameworks map onto these four layers. The alignments below are interpretive [Inference].

| Framework | Relevant concept | Approximate alignment |
| --- | --- | --- |
| SCOR model (ASCM) | Process hierarchy: scope, configuration, process element, implementation levels | Scope aligns with strategy; configuration with architecture and design; process element and implementation with design and operations |
| Global Supply Chain Forum framework (Lambert and Cooper) | Supply chain network structure, business processes, management components | Network structure aligns with architecture; processes with design and operations; management components with governance |
| Enterprise architecture practice (for example, TOGAF-style methods) | Business, data, application, and technology architecture with governance | Directly analogous: architectural principles, decision records, and conformance reviews |
| Fisher's product-supply chain matching | Functional versus innovative products | Strategy-level fit between product characteristics and supply chain priorities |

---

### Practical Workflow for Applying the Distinction

1. **Classify** each issue or decision using the diagnostic tree rather than by organizational ownership.
2. **Trace** it: identify the strategic objective it supports and the architectural principles that constrain it.
3. **Assign** decision rights and the appropriate forum for the layer.
4. **Choose artifacts** suited to the layer (decision record, model, plan, or work order).
5. **Measure** with layer-appropriate KPIs, and track recurring operational exceptions as architectural signals.
6. **Review** on the layer's cadence, and update the traceability map whenever a layer changes.

**Conclusion**

Strategy, architecture, design, and operations are complementary layers of one decision system, differentiated by the question each answers, the time horizon it works on, the cost of changing it, and the artifacts it produces. Strategy sets direction, architecture turns direction into enduring structure and rules, design configures that structure, and operations executes within it while generating the evidence that tells the higher layers whether they are working. Organizations that keep the layers distinct but traceable can fix problems at the right level, price the trade-offs of strategic goals explicitly, and avoid both ivory-tower blueprints and permanent firefighting.

**Related Topics**

- Supply chain strategy frameworks (efficient versus responsive, Triple-A)
- Tier models, sub-tier visibility, and directed buy arrangements
- Customer Order Decoupling Point and postponement patterns
- Network design optimization and scenario modeling
- Multi-echelon inventory design and safety stock methods
- Supply chain risk architecture (single points of failure, TTR and TTS analysis)
- Architecture decision records and governance for supply chains
- SCOR process hierarchy and reference models
- S&OP and integrated business planning
- Control towers and supply chain data architecture
- Bullwhip effect causes and structural versus operational mitigations