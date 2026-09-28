## Supply Chain Strategy and Network Design


### Conceptual Foundations

Supply Chain Strategy and Network Design is the discipline of determining the structural configuration of a supply chain — how many facilities to operate, where to locate them, what role each plays, and how they connect — to serve demand at an intended balance of cost, service level, and risk. This sits logically **upstream of** the operational planning disciplines discussed elsewhere in this course (MRP execution, DRP, capacity planning): network design determines the fixed structure (facility locations, capacity, sourcing relationships) within which those operational planning processes subsequently execute on a recurring cycle. Where MRP answers "what do we need to order and when, given our current network," network design answers the more foundational question of "what should our network of facilities, suppliers, and flows even look like in the first place" — a decision typically revisited on a multi-year cycle rather than the weekly/monthly cadence of operational MRP planning.

### Strategic Fit: Aligning Supply Chain Design with Competitive Strategy

A foundational principle in supply chain strategy is that network and process design decisions should align with the organization's competitive positioning — there is no universally "best" supply chain design, only designs better or worse suited to a given product and market strategy:

**Efficient vs. Responsive Supply Chains**

- **Efficient (cost-focused) supply chains** are appropriate for predictable-demand, functional products (commodity-like items with stable demand and long life cycles) — prioritizing cost minimization through high utilization, large batch sizes, and lean inventory, tolerating longer lead times since demand is reliably forecastable
- **Responsive (agility-focused) supply chains** are appropriate for unpredictable-demand, innovative products (fashion-forward, short-lifecycle, or highly customized products, echoing the apparel and electronics sector patterns discussed earlier) — prioritizing speed and flexibility, often at higher unit cost, since the cost of stockout/obsolescence for unpredictable demand typically exceeds the cost premium of responsiveness

This distinction directly connects to and explains many of the sector-specific patterns already discussed: automotive's JIT/JIS efficiency focus fits a relatively predictable, high-volume demand profile, while apparel's pre-season buy risk and electronics' short-lifecycle challenges reflect the responsive-supply-chain end of this spectrum, where demand uncertainty is inherently higher.

```mermaid
flowchart LR
    subgraph Demand["Demand Predictability"]
        PRED[Predictable - Functional Products]
        UNPRED[Unpredictable - Innovative Products]
    end
    subgraph Strategy["Supply Chain Strategy"]
        EFF[Efficient Supply Chain - Cost-Focused]
        RESP[Responsive Supply Chain - Agility-Focused]
    end
    PRED --> EFF
    UNPRED --> RESP
    EFF --> MISMATCH{Strategic Fit Check}
    RESP --> MISMATCH
    MISMATCH -- Aligned --> SUCCESS[Sustainable Competitive Performance]
    MISMATCH -- Misaligned --> RISK[Cost Inefficiency or Service Failure Risk]
```

### Facility Location and Network Configuration Decisions

Network design centers on determining the number, location, and role of facilities (plants, distribution centers, cross-dock points) within the supply chain:

**Facility Location Factors**

- **Proximity to demand**: Locating facilities near major demand concentrations reduces outbound transportation cost and lead time, directly relevant to service-level performance, particularly for the responsive/agility-focused supply chains discussed above
- **Proximity to supply/labor**: Locating facilities near raw material sources, component suppliers, or favorable labor markets reduces inbound logistics cost and can provide access to specialized labor skills or lower labor cost, a classic driver of offshore/nearshore manufacturing location decisions
- **Infrastructure and trade considerations**: Transportation infrastructure quality, port access, and trade agreement/tariff considerations (directly connecting to the apparel sector's trade compliance discussion and broader tariff exposure themes) materially affect total landed cost and reliability of a given location choice
- **Risk diversification**: Concentrating production or sourcing in a single location or region minimizes complexity and can maximize economies of scale, but increases vulnerability to a single point of disruption — a trade-off central to the resilience discussion in supply chain risk management

**Network Configuration Archetypes**

| Configuration | Characteristics | Trade-offs |
| --- | --- | --- |
| **Centralized** | Few, large facilities serving broad geographic areas | Lower total inventory (pooling effect, as discussed in multi-echelon inventory optimization), lower facility fixed cost, but longer average lead time to end customers |
| **Decentralized** | Many, smaller facilities closer to demand | Faster fulfillment/shorter lead times, but higher total inventory and facility fixed cost, less pooling benefit |
| **Hub-and-spoke** | Central hub(s) feeding regional spoke facilities | Balances some centralization benefit (consolidated inbound flow, pooled slow-moving inventory at the hub) with responsiveness (regional spokes for fast-moving items) |

### Make vs. Buy and Sourcing Strategy

A core strategic network design decision is determining which activities/components the organization performs internally versus sources externally — directly shaping the network's supplier relationships and, correspondingly, the multi-tier supply chain visibility challenges discussed in the automotive and electronics sector content:

- **Core competency-driven make/buy decisions**: Activities central to competitive differentiation are frequently kept in-house (or under tight control) even at higher cost, while non-differentiating activities are outsourced to specialized suppliers who can achieve better cost/quality through their own scale and focus
- **Single-sourcing vs. multi-sourcing trade-offs**: Single-sourcing a component or material can achieve better pricing and closer supplier relationship/quality integration, but concentrates supply risk in one point of potential failure; multi-sourcing distributes risk and can create competitive pricing pressure among suppliers, but at higher coordination overhead and potentially higher unit cost due to reduced volume leverage per supplier — a trade-off with direct relevance to the resilience considerations discussed under supply chain risk
- **Vertical integration decisions**: Extending ownership/control further upstream (toward raw materials) or downstream (toward distribution/retail) is a network design decision trading increased capital investment and operational complexity against greater control over cost, quality, and supply continuity — a decision that has, in various sectors discussed in this chapter, both intensified (some automotive OEMs' battery cell investments) and reversed (many companies' shift toward asset-light contract manufacturing models, as seen in the electronics EMS pattern) over time depending on strategic priorities and market conditions

### Network Design Modeling and Optimization

Formal network design decisions are typically supported by optimization modeling — determining the facility configuration and flow pattern that minimizes total cost (facility fixed cost, transportation, inventory carrying cost) subject to service-level constraints:

$$\min \sum_{j} f_j y_j + \sum_{i,j} c_{ij} x_{ij}$$

subject to service-level and capacity constraints, where $y_j$ is a binary decision (open facility $j$ or not) with fixed cost $f_j$, and $x_{ij}$ is the flow quantity from source $i$ to facility/demand point $j$ at unit cost $c_{ij}$ — a facility-location optimization structure conceptually related to, though operating at a much longer planning horizon and higher level of abstraction than, the mathematical programming approaches discussed under autonomous planning for operational-level MRP optimization.

```mermaid
flowchart TB
    subgraph Scenario["Network Design Scenario Analysis"]
        S1[Scenario 1: 3 Large Centralized DCs]
        S2[Scenario 2: 8 Regional DCs]
        S3[Scenario 3: Hybrid Hub-and-Spoke]
    end
    S1 & S2 & S3 --> MODEL[Optimization Model - Cost vs Service Trade-off]
    MODEL --> EVAL{Evaluate Against Strategic Priorities}
    EVAL --> SELECT[Selected Network Configuration]
    SELECT --> IMPLEMENT[Multi-Year Implementation Plan]
```

### Key Points

- Supply chain network design is a strategic, longer-horizon decision (multi-year cycle) that establishes the structural context within which operational MRP/DRP planning subsequently executes on a recurring basis.
- Strategic fit between supply chain design (efficient vs. responsive) and product/demand characteristics (functional vs. innovative products) is a foundational principle explaining why different sectors discussed in this chapter exhibit structurally different planning priorities.
- Facility location decisions balance proximity to demand (service/responsiveness) against proximity to supply/labor (cost), with infrastructure, trade, and risk-diversification considerations layered on top of pure cost/service trade-offs.
- Centralized, decentralized, and hub-and-spoke network configurations each represent different points on the cost-pooling-versus-responsiveness trade-off spectrum, directly connected to the multi-echelon inventory positioning discussion.
- Make/buy and single-sourcing/multi-sourcing decisions shape the network's supplier relationship structure, trading cost/integration benefits against supply risk concentration — decisions that directly determine the multi-tier visibility challenges operational planning must subsequently manage.
- Formal network design optimization modeling extends the same mathematical programming principles used in operational-level planning optimization to the longer-horizon, higher-abstraction facility-location and flow-configuration decision.

### Strategic Considerations and Trade-offs

- **Static design versus dynamic market conditions**: [Inference] Because network design decisions typically involve significant capital investment and multi-year implementation timelines, a network optimized for market conditions at design time can become progressively mismatched as demand patterns, cost structures, or competitive dynamics shift — creating an inherent tension between the stability benefits of a settled network structure and the agility benefits of more frequent reconfiguration, with the appropriate reconfiguration frequency varying by industry volatility.
- **Total landed cost versus unit cost optimization**: Network and sourcing decisions optimized purely on unit purchase/production cost can overlook total landed cost factors (transportation, duty, inventory carrying cost from longer lead times, quality/risk cost) — a frequently cited driver of reshoring/nearshoring reconsideration in various industries, requiring network design analysis to incorporate total cost of ownership rather than unit cost alone.
- **Resilience-efficiency trade-off as an explicit design parameter**: Network configurations optimized purely for cost efficiency (concentrated, single-sourced, minimal redundancy) tend to be more vulnerable to disruption than configurations with deliberate redundancy/diversification — requiring network design processes to treat resilience as an explicit design objective alongside cost and service, rather than as an afterthought addressed only after a disruption has already occurred, directly setting up the broader supply chain risk management discussion.
- **Organizational change management for network transitions**: Implementing a network redesign (relocating or consolidating facilities, shifting supplier relationships) carries substantial organizational, workforce, and transition-risk considerations beyond the quantitative optimization model itself, requiring change management planning integrated with the technical network design process.

### Related Topics

- Efficient vs. responsive supply chain strategy frameworks
- Facility location optimization and mixed-integer programming for network design
- Multi-echelon inventory positioning in centralized vs. decentralized networks
- Make vs. buy decision frameworks and vertical integration strategy
- Total landed cost analysis for sourcing and reshoring/nearshoring decisions
- Supply chain risk management and resilience-efficiency trade-offs