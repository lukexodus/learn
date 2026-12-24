## Upstream and Downstream Tier Concepts


### Core Definitions

Upstream and downstream are directional terms describing an entity's position relative to a **focal firm** (the reference point around which the supply chain is organized, typically the OEM or brand owner) in the flow of materials, components, and finished goods.

- **Upstream**: Toward raw material origin — suppliers, sub-suppliers, and their suppliers. Material flows *forward* (downstream) from these entities toward the focal firm.
- **Downstream**: Toward the end customer — distributors, retailers, and end users. Material flows *forward* from the focal firm toward these entities.

**Key Points**

- The focal firm is the fixed reference point; "upstream" and "downstream" are always relative to it, not absolute positions
- Materials/goods physically move downstream (origin → consumer); information and orders typically move upstream (consumer demand → origin)
- The same entity can be simultaneously upstream of one product line and downstream of another if a firm both buys and sells to the same partner (uncommon but occurs in circular/closed-loop supply chains)

```mermaid
flowchart LR
    subgraph Upstream["UPSTREAM (svg_diagram)"]
        direction LR
        TN["Tier N<br/>Raw Materials"] --> T2["Tier 2<br/>Suppliers"] --> T1["Tier 1<br/>Suppliers"]
    end

    T1 --> FF["Focal Firm<br/>(OEM/Brand)"]

    subgraph Downstream["DOWNSTREAM (svg_diagram)"]
        direction LR
        D1["Tier 1<br/>Distributors"] --> D2["Tier 2<br/>Retailers"] --> EC["End<br/>Customer"]
    end

    FF --> D1

    style FF fill:#1b4332,color:#fff
    style Upstream fill:#e8f5e9,color:#000
    style Downstream fill:#e3f2fd,color:#000
```

### Upstream Tier Structure

Upstream tiers are numbered outward from the focal firm, with Tier 1 always adjacent:

| Tier | Role | Typical Contents |
| --- | --- | --- |
| Tier 1 | Direct suppliers | Finished components/subassemblies shipped directly to focal firm |
| Tier 2 | Sub-suppliers | Components/materials supplied to Tier 1 |
| Tier 3 | Sub-sub-suppliers | Processed raw materials, basic parts |
| Tier N | Origin | Raw material extraction/harvest (see Tier N and Raw Material Origin) |

**Key Points**

- Upstream complexity grows combinatorially — a Tier 1 supplier may have 10 Tier 2 suppliers, each with 10 Tier 3 suppliers, producing exponential fan-out with tier depth
- Visibility and contractual leverage decrease with upstream distance (see Traceability Gap discussion under Tier N)
- Upstream risk categories: supply disruption, quality/compliance failure, price volatility, geopolitical exposure, ethical sourcing violations

### Downstream Tier Structure

Downstream tiers are numbered outward from the focal firm toward the end consumer:

| Tier | Role | Typical Contents |
| --- | --- | --- |
| Tier 1 | Direct distributors/wholesalers | Bulk purchase and regional distribution |
| Tier 2 | Retailers/resellers | Consumer-facing sales points |
| Tier 3 | End customers | Final consumption/use |

Some models add further downstream tiers for **reverse logistics**: returns processors, refurbishers, recyclers, and end-of-life disposal — relevant to circular economy and Extended Producer Responsibility (EPR) frameworks.

**Key Points**

- Downstream tier depth is generally shallower than upstream (fewer downstream tiers than upstream tiers is a common, though not universal, pattern) [Inference] — since manufacturing typically requires many input materials that converge into fewer output/distribution paths
- Downstream visibility also degrades with distance, but for a different reason: the focal firm typically loses direct data on end-consumer behavior once product passes into full retail ownership (unless using consumer-facing telemetry/registration)
- Downstream risk categories: demand volatility, channel conflict, inventory obsolescence, brand/reputational risk from misuse or resale

### Bidirectional Flow Types

Physical goods and information do not always travel in the same direction. A complete supply chain model tracks at least three distinct flow types:

```mermaid
flowchart LR
    subgraph Materials["Material Flow (svg_diagram)"]
        direction LR
        A1[Upstream] -->|Goods move downstream| A2[Downstream]
    end
    subgraph Info["Information Flow (svg_diagram)"]
        direction LR
        B2[Downstream] -->|Demand signals move upstream| B1[Upstream]
    end
    subgraph Finance["Financial Flow (svg_diagram)"]
        direction LR
        C2[Downstream] -->|Payment moves upstream| C1[Upstream]
    end
```

1. **Material flow**: Physical goods, always upstream → downstream
2. **Information flow**: Orders, demand forecasts, POs — predominantly downstream → upstream (though shipment notices and production schedules flow the other way too)
3. **Financial flow**: Payments — predominantly downstream → upstream

[Inference] Misalignment between these three flows is a frequent root cause of the bullwhip effect, since information delays or distortions moving upstream cause overcorrection in material flows moving back downstream.

### The Bullwhip Effect (Upstream Amplification)

A canonical phenomenon in tiered supply chains: small fluctuations in downstream (retail) demand become progressively amplified as the signal propagates upstream through each tier, due to order batching, lead time lags, price fluctuations, and rationing/gaming behavior.

```mermaid
flowchart TD
    Retail["Retail Demand<br/>(low variance)"] --> Dist["Distributor Orders<br/>(moderate variance)"]
    Dist --> Mfg["Manufacturer Orders<br/>(high variance)"]
    Mfg --> Sup["Raw Material Orders<br/>(highest variance)"]

    style Retail fill:#a8dadc,color:#000
    style Dist fill:#f4a261,color:#000
    style Mfg fill:#e76f51,color:#fff
    style Sup fill:#d00000,color:#fff
```

[Confirmed] This is a well-documented effect in supply chain management literature (first formally studied at Procter & Gamble in the 1990s regarding diaper demand). Amplitude of order variance increases at each upstream tier even when actual end-consumer demand is relatively stable.

### Tier-Relative Visibility Models

**Key Points**

- **N-Tier Visibility**: The number of tiers upstream/downstream a focal firm can directly observe with reliable data — most firms have solid Tier 1 visibility, partial Tier 2, and minimal beyond that
- **Control Tower Model**: A centralized data/coordination layer that attempts to aggregate visibility across all upstream and downstream tiers simultaneously, typically via EDI (Electronic Data Interchange), API integrations, or shared ledgers
- **Extended Enterprise**: A conceptual framing that treats the full upstream-to-downstream chain as a single coordinated system rather than a series of arm's-length transactions — used to justify investment in cross-tier visibility tooling

### Worked Example: Automotive Supply Chain

```mermaid
flowchart LR
    Steel["Tier 3 Upstream:<br/>Steel mill"] --> Stamp["Tier 2 Upstream:<br/>Stamping plant"]
    Stamp --> Seat["Tier 1 Upstream:<br/>Seat assembly supplier"]
    Seat --> OEM["Focal Firm:<br/>Automaker"]
    OEM --> Dealer["Tier 1 Downstream:<br/>Dealership network"]
    Dealer --> Buyer["Tier 2 Downstream:<br/>End customer"]
    Buyer -.->|End of life| Recycler["Reverse Tier:<br/>Scrap/recycling"]

    style OEM fill:#1b4332,color:#fff
```

In this chain, a single steel coil (Tier 3 upstream) eventually becomes part of a seat frame sold to a consumer and, at end of life, re-enters the chain via a recycler — illustrating how downstream and upstream concepts connect in circular economy models.

### Data Modeling Note

When building tiered-structure schemas, avoid modeling upstream and downstream as two separate, disconnected hierarchies. [Recommendation] Use a single directed graph with the focal firm as a designated root node, and derive "upstream" vs. "downstream" as a computed property of edge direction relative to that root, rather than as separate table structures — this allows an entity's tier classification to update automatically if the focal firm designation changes (e.g., when modeling the same chain from a Tier 1 supplier's own perspective as *their* focal-firm view).

$$\text{Direction}(e) = \begin{cases} \text{upstream} & \text{if path}(e \to \text{root}) \text{ follows material-flow edges forward} \\ \text{downstream} & \text{if path}(\text{root} \to e) \text{ follows material-flow edges forward} \end{cases}$$

### Common Pitfalls

**Key Points**

- Assuming upstream and downstream tier counts are symmetric — they frequently are not
- Treating tier position as a permanent attribute of an entity rather than relative to whichever focal firm's view is being modeled
- Focusing visibility investment only on Tier 1 in both directions, leaving Tier 2+ blind spots that are often where the highest-impact risks (bullwhip amplification upstream, channel conflict downstream) actually originate
- Ignoring reverse/circular flows (returns, recycling, remanufacturing) when they materially affect material or financial flow direction

### Related Topics

- Tier N and Raw Material Origin
- The Bullwhip Effect and Demand Signal Distortion
- N-Tier Visibility Mapping Methodologies
- Control Tower Architectures for Supply Chain Coordination
- Reverse Logistics and Circular Supply Chain Models
- Information Flow vs. Material Flow Synchronization