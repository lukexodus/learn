## Lead Firm Power and Follower Firm Dependence


### Conceptual Foundation

Lead firm power refers to the capacity of a dominant actor in a global value chain (GVC) — typically a brand owner, large retailer, or platform orchestrator — to set the terms of participation for other firms in the chain: what is produced, to what standard, at what price, and under what conditions. Follower firm dependence is the corresponding condition of suppliers whose economic viability is contingent on continued access to the lead firm's demand, specifications, and market channel. This asymmetry is the organizing concept of value chain governance theory, distinguishing GVC analysis from earlier, more symmetric models of inter-firm trade.

**Key Points**

- Power in GVCs is not primarily about firm size in absolute terms but about the criticality of the resource controlled and the switching costs faced by the dependent party
- Lead firms are typically those that control access to the final consumer market (brand, retail shelf space, or platform) or that hold non-substitutable intangible assets (design, IP, standards)
- Follower firms are typically those closer to physical production, competing in more commoditized, price-competitive segments of the chain

### Theoretical Basis: Resource Dependence and Transaction Cost Foundations

#### Resource Dependence Theory Applied to GVCs

Drawing on Pfeffer and Salancik's resource dependence theory, a firm's power over another is a function of:

$$\text{Power}_{A \to B} = f(\text{Criticality of resource}, \text{Concentration of control}, \text{Discretion over allocation})$$

A lead firm's power over a supplier increases when: the resource controlled (market access, order volume, design specs) is critical to the supplier's survival; the lead firm is one of few buyers the supplier can sell to (concentrated demand); and the lead firm retains discretion to reallocate orders elsewhere at low cost.

#### Asset Specificity and the Hold-Up Problem

Transaction cost economics explains follower dependence through asset specificity: when a supplier makes relationship-specific investments (dedicated tooling, certified processes, co-located facilities) to serve a particular lead firm, those investments have little value outside that relationship. This creates a hold-up vulnerability — the lead firm can, ex post, renegotiate terms downward because the supplier's sunk investment reduces its outside options. Followers rationally under-invest in specificity unless contractual or relational safeguards exist, which in turn caps how much value-added activity (and how much bargaining power) they can achieve.

### Governance-Power Correspondence (Gereffi-Humphrey-Sturgeon)

The five GVC governance types map directly onto degrees of lead firm power and follower dependence:

| Governance Type | Lead Firm Power | Follower Dependence | Coordination Mechanism |
| --- | --- | --- | --- |
| Market | Low | Low | Price signal only |
| Modular | Moderate | Moderate | Codified technical specifications |
| Relational | Moderate-High (mutual) | Moderate-High (mutual) | Trust, reputation, co-location |
| Captive | High | High | Explicit monitoring, prescribed processes |
| Hierarchy | Complete (internalized) | N/A (same firm) | Managerial authority |

Captive governance is the theoretically central case for this topic: it arises when supplier capability is low relative to the complexity of the buyer's requirements, forcing the buyer to invest in detailed monitoring, technical assistance, and control mechanisms. This produces a "thick" but asymmetric relationship — the lead firm effectively directs the supplier's operations without owning it, capturing the benefits of control without the capital burden of vertical integration.

```mermaid
flowchart TD
    A["Transaction Complexity"] --> E{"Governance Determination"}
    B["Ability to Codify Specs"] --> E
    C["Supplier Capability"] --> E
    E -->|Low Complexity| F["Market: Low Power Asymmetry"]
    E -->|High Complexity, Codifiable, High Capability| G["Modular: Moderate Asymmetry"]
    E -->|High Complexity, Tacit, High Capability| H["Relational: Mutual Dependence"]
    E -->|High Complexity, Codifiable, Low Capability| I["Captive: High Asymmetry"]
    E -->|Cannot Externalize| J["Hierarchy: Internalized"]
```

### Mechanisms of Lead Firm Power Exercise

**Key Points**

- **Standard-setting:** lead firms impose private standards (quality certifications, labor/environmental codes, technical specs) that suppliers must meet to remain in the chain, effectively privatizing regulatory functions
- **Price-setting via order concentration:** large-volume, few-buyer chains allow lead firms to dictate unit prices close to supplier marginal cost, capturing most of the chain's economic rent
- **Just-in-time and flexibility transfer:** lead firms shift inventory risk and demand volatility onto suppliers by demanding short lead times without long-term volume guarantees
- **IP and design control:** retaining ownership of product design/specifications prevents suppliers from capturing higher-value-added activities or building independent brand equity
- **Multi-sourcing threat:** maintaining multiple qualified suppliers for the same component/task, which preserves the credible threat of order reallocation and suppresses supplier bargaining power even absent an actual switch

### Follower Firm Response Strategies: Economic and Social Upgrading

Followers are not purely passive; the GVC upgrading literature (Humphrey and Schmitz) identifies strategies through which follower firms attempt to reduce dependence and capture more value:

1. **Process upgrading** — improving production efficiency without changing what is produced (lowest barrier, does not challenge lead firm power directly)
2. **Product upgrading** — moving into more sophisticated product lines within the same value chain
3. **Functional upgrading** — acquiring new functions in the chain (e.g., moving from contract manufacturing to Original Design Manufacturing to Original Brand Manufacturing), which directly encroaches on lead-firm-controlled activities and is therefore the most resisted by incumbent lead firms
4. **Inter-chain (cross-sectoral) upgrading** — applying competence gained in one chain to enter a different chain, reducing dependence on the original lead firm entirely

[Inference] Functional upgrading (e.g., a contract manufacturer developing its own brand) is the upgrading path most likely to trigger relationship termination by the lead firm, since it converts a follower into a potential direct competitor; the empirical frequency of this outcome varies substantially by sector and is not uniformly documented across industries.

**Social upgrading** (Barrientos, Gereffi, Rossi) is a parallel, sometimes decoupled dimension: improvements in worker rights, wages, and working conditions do not automatically follow economic upgrading — a supplier firm can become more efficient and capture more value while labor conditions stagnate or worsen, particularly where lead firm price pressure is passed down as labor cost compression.

### Measuring Power Asymmetry

| Indicator | What It Captures |
| --- | --- |
| Buyer concentration ratio (share of supplier revenue from top buyer) | Direct dependence exposure |
| Switching cost estimate (relationship-specific asset value) | Hold-up vulnerability |
| Contract duration and volume guarantee terms | Formal risk allocation |
| Price-cost margin distribution across chain stages | Realized value capture (smile curve positioning) |
| Standard/certification compliance burden (cost as % of supplier revenue) | Indirect governance cost imposed by lead firm |

### Worked Example: Apparel GVC — Brand vs. Contract Manufacturer

A global apparel brand (lead firm) sources from an independent contract manufacturer in a lower-wage country (follower firm):

- **Brand controls:** design, fabric specification, quality standards (often via third-party audit requirements), retail pricing, and demand forecasting
- **Manufacturer controls:** production scheduling within brand-set deadlines, labor management, local input sourcing
- **Dependence indicators:** if the manufacturer derives >50% of revenue from one brand, has invested in brand-specific line configurations, and faces a multi-month re-qualification process to onboard a new major buyer, its switching cost is high and its bargaining leverage low
- **Rent capture:** in typical documented apparel chains, the manufacturing/assembly stage captures a small fraction of the final retail price, while brand/design/retail stages capture the majority — consistent with smile-curve value distribution, reinforced here by governance-based power rather than by factor scarcity alone

**Example**

If a manufacturer's cost structure is $C = C_{labor} + C_{material} + C_{overhead}$, and the brand sets the FOB (free-on-board) price via a take-it-or-leave-it annual negotiation, the manufacturer's realized margin becomes a residual: $\pi = P_{FOB} - C$, where $P_{FOB}$ is exogenously set by the buyer rather than emerging from a bilateral bargaining equilibrium — the defining signature of captive governance.

### Distinguishing Lead Firm Power from Simple Market Power

[Inference] Lead firm power in the GVC sense is conceptually distinct from standard industrial-organization market power (ability to set prices above marginal cost in a final consumer market), because it operates *within* a vertical chain over an intermediate transaction rather than in a horizontal product market — a lead firm can lack meaningful market power at the consumer level (facing brand competition) while still exercising substantial power over its own suppliers. This distinction is well established in the GVC governance literature, though the degree of overlap between the two forms of power is context-dependent and not reducible to a single general rule.

### Related Topics

- Gereffi-Humphrey-Sturgeon Governance Typology (Market, Modular, Relational, Captive, Hierarchy)
- Economic vs. Social Upgrading in Global Value Chains
- Transaction Cost Economics and the Hold-Up Problem
- Private Standards and Third-Party Certification as Governance Tools
- Buyer-Driven vs. Producer-Driven Commodity Chains (Gereffi's Original Distinction)
- Functional Upgrading and Brand-Manufacturer Conflict Dynamics
- Just-in-Time Sourcing and Inventory Risk Transfer
- Supplier Concentration Metrics and Dependence Measurement
- Platform Power in Digitally Mediated Value Chains