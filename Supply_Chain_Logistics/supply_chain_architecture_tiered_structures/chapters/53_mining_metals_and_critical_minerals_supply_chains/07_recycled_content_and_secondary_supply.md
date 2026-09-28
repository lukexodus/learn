## Recycled Content and Secondary Supply

### Definitions and Scope

Secondary supply refers to metal and mineral feedstock recovered from end-of-life products, manufacturing scrap, and other post-consumer or pre-consumer waste streams, as distinct from primary supply extracted from virgin ore. Recycled content is typically expressed as a percentage of total material input and is further divided into two categories with distinct accounting implications:

- **Post-consumer recycled (PCR) content**: material recovered after a product has completed its useful life with an end user (e.g., end-of-life vehicles, spent batteries, discarded electronics).
- **Pre-consumer (or post-industrial) recycled content**: manufacturing scrap, off-cuts, and process losses recovered within or immediately downstream of a production facility before ever reaching a consumer.

This distinction matters because pre-consumer scrap has historically been counted toward "recycled content" claims even though it represents production inefficiency rather than closed-loop material recovery from society. Standards bodies such as ISO 14021 restrict environmental claims to draw a clear boundary between the two.

### Secondary Supply Chain Structure

The secondary supply chain runs largely parallel to, and periodically merges with, the primary supply chain at the refining and smelting stage.

```mermaid
flowchart TD
    A[End-of-Life Products] --> B[Collection & Take-back]
    B --> C[Sorting & Dismantling]
    C --> D[Pre-processing: Shredding, Mechanical Separation]
    D --> E[Metallurgical Recovery: Pyro/Hydro/Bio-metallurgy]
    E --> F[Refined Secondary Metal]
    G[Manufacturing Scrap] --> D
    F --> H[Alloying / Mixing with Primary Metal]
    I[Primary Ore] --> J[Mining & Beneficiation]
    J --> K[Primary Smelting/Refining]
    K --> H
    H --> L[Finished Product Manufacturing]
```

**Key Points**

- Collection and sorting are the primary bottlenecks for most secondary streams, not metallurgical recovery capacity.
- Once material reaches refined-metal purity, secondary and primary metal are typically fungible and enter the same downstream manufacturing pool.
- Alloy contamination (mixed alloys entering a shredder stream) is a persistent quality-degradation risk unique to secondary supply chains.

### Tiered Structure of Secondary Supply

Secondary supply chains map onto the same tiered-structure logic as primary supply chains, but with reversed material flow direction relative to product tiers.

| Tier (Secondary) | Function | Example |
| --- | --- | --- |
| Tier 0 (Source) | End-of-life product or scrap generator | Retired EV battery pack, demolished building |
| Tier 1 (Collector/Aggregator) | Take-back logistics, bulk collection | Municipal e-waste programs, scrap dealers |
| Tier 2 (Processor) | Dismantling, shredding, mechanical separation | Auto shredder residue (ASR) facilities |
| Tier 3 (Recoverer) | Metallurgical extraction and refining | Battery recyclers, secondary smelters |
| Tier 4 (Re-entrant) | Reintroduction into primary-grade material pool | Refined secondary copper cathode, recycled aluminum ingot |

**Key Points**

- Tier 3 (metallurgical recovery) is where most value-add and capital investment concentrate, and is often the actual chokepoint for recovery rate improvement.
- Recovery yield is not uniform: recovery rates differ substantially by material and by product design (e.g., copper wiring is easier to recover than dispersed rare-earth magnets in electronics).

### Recovery Pathways by Material Class

**Ferrous and base metals (steel, copper, aluminum)**

- High recovery infrastructure maturity; scrap markets are liquid and globally traded.
- Aluminum recycling requires roughly [Unverified] 5-10% of the energy needed for primary smelting via the Hall-Héroult process, making secondary aluminum economically favored where scrap quality is adequate.

**Battery metals (lithium, cobalt, nickel, manganese)**

- Recovery pathways: pyrometallurgical (smelting, high energy, lower material selectivity), hydrometallurgical (leaching, higher selectivity, more complex process control), and direct recycling (cathode material regeneration without full elemental breakdown, an emerging pathway with fewer commercial-scale deployments).
- Cobalt and nickel recovery rates from lithium-ion batteries are generally higher than lithium recovery rates, since lithium has historically had lower per-unit economic value relative to processing cost, though this has been narrowing as lithium prices and recovery process economics shift. [Inference: relative economics are commodity-price dependent and can reverse with market conditions]

**Rare earth elements (REE)**

- Recovery rates from end-of-life products (permanent magnets in motors, hard drives) are low industry-wide, primarily due to dispersed, low-concentration use in complex assemblies that make dismantling and separation cost-prohibitive relative to virgin extraction.
- Magnet-to-magnet recycling (direct reuse of recovered NdFeB magnet material) is an active area of process development intended to bypass full elemental separation.

**Platinum group metals (PGMs)**

- Automotive catalytic converters represent a well-established and high-yield secondary supply stream, due to concentrated PGM loading in a single easily-collected component.

### Quality and Substitutability Constraints

Secondary material is not always a direct drop-in substitute for primary material at every specification tier:

- **Downcycling**: repeated recycling loops can accumulate trace contaminants (e.g., copper contamination in steel scrap, or alloying-element buildup in aluminum scrap), progressively restricting the recycled material to lower-specification applications.
- **Grade dilution**: high-purity applications (e.g., aerospace-grade alloys, battery-grade lithium compounds) often require blending recycled feedstock with primary material to meet specification, rather than using 100% secondary input.
- **Traceability**: closed-loop recycling (return-to-same-manufacturer material loops) preserves higher assurance of alloy composition than open-loop scrap market sourcing, which affects which grade tier the recovered material can re-enter.

### Economic and Policy Drivers

**Key Points**

- Secondary supply economics are sensitive to the primary-commodity price cycle: high primary metal prices improve secondary supply competitiveness, while price crashes can strand recycling capacity investment.
- Regulatory mandates are an increasingly significant driver independent of commodity pricing, notably:
  - The EU Battery Regulation (2023/1542) sets minimum recycled-content thresholds and mandatory recovery targets for cobalt, lead, lithium, and nickel in batteries placed on the EU market, phased in over the mid-to-late 2020s.
  - Extended Producer Responsibility (EPR) schemes shift end-of-life collection cost and logistics obligation onto original producers, which increases collection-tier density (Tier 1 above) at policy-driven rather than purely market-driven rates.
- Critical minerals policy frameworks (e.g., in the US and EU) increasingly count qualifying recycled content toward domestic-sourcing or "friendly-sourcing" percentage requirements, creating a strategic (not just cost) incentive for secondary supply chain investment.

### Worked Example: Lithium-Ion Battery Secondary Supply Flow

**Example**

A retired EV battery pack (Tier 0) enters a take-back program (Tier 1), is transported to a dismantling facility where modules are discharged and mechanically separated from the pack housing (Tier 2), then processed via hydrometallurgical leaching to recover lithium carbonate/hydroxide, cobalt sulfate, and nickel sulfate solutions (Tier 3). These recovered chemical intermediates are sold to cathode active material (CAM) producers, who blend them with primary-sourced material to meet battery-grade purity specifications before reintroduction into new cell manufacturing (Tier 4). The overall material recovery rate at this stage, and the fraction that can be certified as recycled content under a given regulatory framework, depends on the specific chemical recovery process yield and the traceability/mass-balance accounting method used.

### Material Flow Accounting Approaches

Distinguishing genuine recycled content from accounting artifacts requires understanding two competing methodologies:

- **Mass balance approach**: recycled and primary material are physically mixed in shared processing infrastructure, and recycled content is allocated by accounting (proportional attribution) rather than physical segregation. This is common where secondary and primary streams share smelting/refining capacity.
- **Segregated (physical) approach**: recycled material is kept physically separate through the full supply chain, providing higher assurance but at higher logistics cost.

**Next Steps**

- Battery Recycling Technologies (Pyrometallurgical vs. Hydrometallurgical vs. Direct Recycling)
- Extended Producer Responsibility (EPR) Policy Frameworks
- Urban Mining and E-Waste Value Recovery
- Critical Minerals Traceability and Chain-of-Custody Systems
- Scrap Metal Markets and Commodity Price Cyclicality
- Rare Earth Magnet-to-Magnet Recycling Processes
- Life Cycle Assessment (LCA) Methodologies for Recycled vs. Primary Material