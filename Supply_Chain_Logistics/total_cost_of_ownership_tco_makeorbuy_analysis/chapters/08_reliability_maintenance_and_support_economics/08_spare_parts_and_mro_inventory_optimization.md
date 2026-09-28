## Spare Parts and MRO Inventory Optimization

### Overview

Spare parts and MRO (Maintenance, Repair, and Operations) inventory optimization addresses the economic problem of deciding what spare parts and consumables to stock, in what quantities, and where, to support the maintenance strategies discussed earlier in this chapter without tying up excessive capital in inventory that may never be used. This topic connects directly to Mean Logistics Delay Time (MLDT), introduced under RAM Fundamentals and Mean Time Between Failures and Mean Time to Repair: inadequate spare parts availability lengthens MLDT and therefore reduces operational availability, while excessive inventory ties up working capital and incurs holding costs — making spare parts stocking a direct economic trade-off between downtime risk and inventory carrying cost.

### The Core Trade-off

**Key Points**

- Holding a spare part in inventory has a cost: capital tied up in the part's purchase price, physical storage cost, obsolescence risk (the part may become unusable before it is ever needed, particularly for technology components), and, for some part types, degradation risk during storage.
- Not holding a spare part has a different cost: when a failure occurs and the needed part is not on hand, MLDT extends by the time required to procure it, directly increasing downtime and the associated downtime cost calculated under Availability and Downtime Cost Modeling.
- The optimization problem is therefore a direct trade-off between inventory carrying cost and expected downtime cost avoided — the same basic cost-comparison logic that runs throughout reliability and maintenance economics, applied specifically to the stocking decision.

```mermaid
flowchart LR
    A["Spare Parts Stocking Decision (svg_diagram)"] --> B[Inventory Carrying Cost]
    A --> C[Stockout Risk: Extended MLDT, Higher Downtime Cost]
    B --> D{Total Cost Minimized?}
    C --> D
```

### Part Classification for Stocking Decisions

Not all spare parts warrant the same stocking approach. A common classification framework combines failure criticality with part characteristics:

| Classification | Characteristics | Stocking Approach |
| --- | --- | --- |
| Critical, long lead time | High failure consequence, slow to procure | Stock on-site, even at high holding cost |
| Critical, short lead time | High failure consequence, fast to procure | May rely on expedited procurement instead of stock, if reliably fast |
| Non-critical, long lead time | Low failure consequence, slow to procure | Stock a minimal quantity, or accept extended downtime given low consequence |
| Non-critical, short lead time | Low failure consequence, fast to procure | Generally do not stock; procure on demand |

**Key Points**

- Criticality should be assessed the same way RCM assesses failure consequence — not only by the direct cost of the part itself, but by the downtime and operational consequence of not having it available when needed, which can be far larger than the part's purchase price.
- Lead time is often the more decisive factor than part cost alone: a cheap part with a long, unreliable procurement lead time can warrant stocking more strongly than an expensive part that can be sourced quickly, since lead time directly drives MLDT and therefore downtime cost.
- This classification should be revisited periodically, since lead times and part criticality can change — a part that was once readily available may become scarce (e.g., discontinued components, supply chain disruption), shifting it into a higher-priority stocking category.

### Quantitative Stocking Models

Several standard inventory models, adapted from general operations/inventory management, are applied to spare parts specifically:

- **Reorder point / safety stock models**: for parts with relatively predictable, recurring demand, a reorder point is set based on expected demand during the replenishment lead time, plus a safety stock buffer sized to cover demand variability at a target service level. This works reasonably well for consumable maintenance items with steady usage patterns but is a poorer fit for the intermittent, low-frequency demand typical of critical spare parts.
- **Poisson demand models for intermittent/critical spares**: for parts that fail rarely and unpredictably (a common characteristic of critical spares, consistent with the constant-failure-rate/exponential distribution pattern discussed under failure rates and the bathtub curve), demand is often modeled as a Poisson process, and the required stock level is set to achieve a target probability of not stocking out during the lead time — for example, stocking enough units so that the probability of demand exceeding stock during lead time falls below an acceptable threshold.
- **Marginal analysis / cost-based optimal stock level**: rather than targeting a fixed service level, this approach directly compares the marginal cost of holding one additional unit in stock against the marginal expected downtime cost reduction that additional unit provides, continuing to add stock until the two are balanced — this is the approach most directly aligned with the general cost-optimization logic used throughout reliability and maintenance economics, since it optimizes total expected cost rather than an arbitrarily chosen service level target.

$$\text{Optimal stock level: increase stock while } C_{holding} < P(\text{stockout avoided}) \times C_{downtime}$$

**Key Points**

- The Poisson-based approach is particularly well suited to spare parts because failure-driven demand for a specific critical component is typically a low-frequency, discrete event process, unlike the smoother, higher-volume demand patterns that classical inventory models (like the Economic Order Quantity model) were originally designed for.
- Marginal cost-based optimization requires a credible downtime cost estimate as an input — reinforcing the dependency between spare parts stocking decisions and the downtime cost modeling work covered earlier in this chapter, since without a defensible downtime cost figure, the stocking decision has no principled basis for balancing against holding cost.

### Pooling and Centralization Strategies

**Key Points**

- **Inventory pooling**: where an organization operates multiple similar assets or sites, holding a shared pool of spare parts (rather than a dedicated stock at each individual site) can reduce total required inventory while maintaining the same service level, since the statistical variability of aggregate demand across a pool is proportionally smaller than the variability of demand at any single site — a standard result in inventory theory sometimes described informally as the "square root law" of inventory pooling, though the precise benefit depends on the specific demand distributions and correlation across sites. [Unverified as a precise mathematical claim without specifying the underlying demand model — the qualitative direction of the benefit is well established, but the exact scaling relationship depends on model assumptions.]
- Pooling introduces its own cost trade-off: centralizing inventory reduces holding cost but can increase the transportation/logistics time to get a needed part from the pooled location to the point of failure, potentially increasing MLDT even as it reduces the probability of a stockout occurring at all — the net effect on overall availability depends on the specific balance between these two opposing factors.
- For geographically dispersed operations (such as a Philippine local government unit potentially managing several facilities or systems across different physical locations), the pooling decision should explicitly weigh transportation time against the holding-cost savings, rather than assuming pooling is always beneficial regardless of geographic dispersion.

### Obsolescence Risk for Spare Parts

**Key Points**

- Spare parts held in inventory carry obsolescence risk distinct from the underlying asset's own technological life: a spare component can become obsolete (superseded, discontinued, or incompatible with an updated version of the asset) before it is ever used, representing a form of sunk, unrecoverable inventory cost.
- This risk is particularly relevant for electronic components and IT hardware spares, where product generations turn over relatively quickly, making long-term stockpiling of spares for aging systems a genuine economic risk that should be weighed against the alternative of relying on secondary markets (as discussed under residual value and secondary market considerations) or refurbished/remanufactured component sourcing when a failure eventually occurs.
- Periodic review of spare parts inventory against current asset inventory and remaining planned service life helps identify spares that have become obsolete or unlikely to ever be used, allowing for disposal or reallocation before their value further erodes.

### Example: LGU Document Management System

Applying spare parts and MRO inventory optimization to the infrastructure underlying a document management system (DMS):

- **Classification**: critical components with long procurement lead times (specialized server hardware, certain networking equipment not locally available) are classified as high-priority stocking candidates, while commodity components readily available from local suppliers (standard cables, common peripherals) are treated as procure-on-demand.
- **Stocking model**: given the low, intermittent failure frequency typical of well-functioning server hardware (consistent with useful-life-phase behavior on the bathtub curve), a Poisson-based approach is more appropriate than a classical reorder-point model for sizing the stock of critical spare components.
- **Marginal cost-based sizing**: the decision of whether to stock a specific expensive spare component on-site is informed by comparing its holding cost against the downtime cost the LGU would incur if a failure occurred and the part had to be procured from an external supplier with a multi-week lead time — using the downtime cost estimates developed under Availability and Downtime Cost Modeling.
- **Obsolescence consideration**: given the multi-year technological life horizon typical of IT hardware (as discussed under Economic Life vs. Physical Life vs. Technological Life), the LGU should avoid over-stocking specialized spares for aging hardware nearing a planned refresh, since such spares risk becoming obsolete before use — favoring, where feasible, reliance on a vendor support contract with guaranteed parts availability instead of extensive on-site stockpiling for hardware nearing end-of-life.

### Practical Guidance

1. Classify spare parts by both failure consequence and procurement lead time, prioritizing on-site stocking for parts that are both critical and slow to procure.
2. Use a Poisson or similar low-frequency demand model for critical, intermittently failing spares rather than applying classical high-volume inventory models designed for steadier demand patterns.
3. Where feasible, use marginal cost-based optimization — balancing holding cost against downtime cost avoided — rather than an arbitrarily chosen fixed service level target, since this directly ties the stocking decision to the same cost logic used elsewhere in reliability and maintenance economics.
4. Evaluate inventory pooling across multiple sites or systems where geographically feasible, explicitly weighing the holding-cost savings against any resulting increase in parts transportation time.
5. Periodically review spare parts inventory for obsolescence risk relative to the remaining planned life of the corresponding assets, avoiding long-term stockpiling of specialized spares for hardware approaching a planned refresh or replacement.

**Next Steps**

- Mean Time Between Failures and Mean Time to Repair
- Availability and Downtime Cost Modeling
- Condition Based and Reliability Centered Maintenance
- Residual Value and Secondary Market Considerations
- Vendor Support Contracts and Guaranteed Parts Availability Agreements
- Inventory Pooling and Multi-Site Logistics Optimization