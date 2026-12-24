## Retail and Wholesale Distribution


### Conceptual Foundations

Retail and Wholesale Distribution ERP/MRP is architecturally distinct from every manufacturing sector discussed elsewhere in this chapter in one fundamental respect: it is generally **not production planning at all**, but **Distribution Requirements Planning (DRP)** — the discipline of positioning purchased finished goods across a distribution network to meet demand, rather than converting raw materials into finished products. Where manufacturing MRP explodes a BOM to derive component requirements from finished-good demand, distribution planning propagates demand and replenishment requirements **across echelons of a distribution network** (supplier/vendor → distribution center → regional DC → store/customer), with no production transformation step, though the underlying time-phased netting logic MRP pioneered applies in close analogy.

### Distribution Requirements Planning (DRP) as MRP's Distribution Analog

DRP applies the same time-phased, netted requirements-planning logic that MRP applies to manufacturing, but across a multi-echelon distribution network rather than a BOM hierarchy:

```mermaid
flowchart TB
    SUPPLIER[Supplier/Vendor] --> CDC[Central Distribution Center]
    CDC --> RDC1[Regional DC - East]
    CDC --> RDC2[Regional DC - West]
    RDC1 --> STORE1[Store 101]
    RDC1 --> STORE2[Store 102]
    RDC2 --> STORE3[Store 201]
    STORE1 -.->|Demand Signal| RDC1
    STORE2 -.->|Demand Signal| RDC1
    RDC1 -.->|Aggregated Replenishment Requirement| CDC
    RDC2 -.->|Aggregated Replenishment Requirement| CDC
    CDC -.->|Aggregated Requirement| SUPPLIER
```

Just as MRP nets gross requirements (from a parent BOM level) against on-hand and on-order inventory to generate planned orders offset by lead time, DRP nets store/customer-level demand against on-hand and in-transit inventory at each echelon, time-phases requirements by transportation lead time between echelons, and generates planned replenishment orders that cascade upward through the distribution hierarchy — each echelon's planned orders becoming the next-higher echelon's gross requirements, directly analogous to how a manufactured component's planned orders become the next BOM level's gross requirements in conventional MRP.

### Multi-Echelon Inventory Positioning

A defining planning decision in distribution networks, largely absent from single-site manufacturing planning, is determining **where** in the network to hold safety stock and inventory buffers:

- **Centralized vs. decentralized safety stock**: Holding safety stock centrally (at a central DC) pools variability across all downstream locations it serves, typically requiring less total safety stock than holding equivalent service-level protection at each individual store/regional location — but at the cost of longer replenishment lead time from the store's perspective, since central stock must still transit to the point of need. This is the core trade-off multi-echelon inventory optimization models (touched on under autonomous planning) are designed to solve.
- **Postponement strategies**: Some distribution networks deliberately hold generic/undifferentiated inventory centrally and defer final configuration, labeling, or allocation decisions until closer to the point of actual demand (a pattern with some conceptual overlap to the delayed-differentiation strategies seen in configure-to-order manufacturing), reducing the risk of misallocating finished, location-committed inventory to the wrong location
- **Cross-docking and flow-through distribution**: Rather than storing inventory at a DC awaiting replenishment triggers, some distribution flows are designed for product to move through a DC with minimal dwell time (cross-docking — arriving inbound shipments are immediately resorted and shipped outbound to their final destination) — a logistics execution pattern that reduces inventory carrying cost and handling but requires tight synchronization between inbound and outbound schedules, planned and monitored through the ERP/WMS execution layer

### Assortment and Localization Planning

Retail distribution planning must determine not only replenishment quantity but which items belong at which locations at all — a planning dimension without direct analog in single-facility manufacturing:

- **Assortment planning**: Determining which subset of the full product catalog should be carried at a given store or channel, based on local demand patterns, store format/size, and demographic/market characteristics — a decision made largely upstream of and feeding into the replenishment/DRP process, since a store cannot generate replenishment demand for an item it doesn't carry
- **Store clustering**: Grouping stores with similar demand characteristics (format, size, local demographics, climate) to apply similar assortment and allocation logic across the cluster rather than planning each store fully independently, balancing planning efficiency against the loss of granularity from full individual-store optimization
- **New store/location initial allocation**: Opening a new store or distribution point requires an initial inventory allocation decision made without the location's own sales history, typically based on analogous/similar-cluster store performance as a proxy — a cold-start problem structurally similar to new product introduction forecasting challenges but applied to a new location rather than a new item

```mermaid
flowchart LR
    CATALOG[Full Product Catalog] --> CLUSTER[Store Clustering by Demand Profile]
    CLUSTER --> ASSORT[Assortment Decision per Cluster]
    ASSORT --> ALLOC[Initial/Ongoing Allocation]
    NEWSTORE[New Store - No History] --> PROXY[Analogous Cluster Performance as Proxy]
    PROXY --> ALLOC
```

### Allocation Logic Under Supply Constraint

When available supply (from a supplier or central DC) is insufficient to fully satisfy aggregated downstream replenishment requirements, distribution planning requires **allocation logic** to determine how to fairly or strategically distribute the constrained supply across competing downstream locations — a distinct planning problem from standard MRP, which generally assumes procurement will eventually satisfy calculated requirements rather than requiring an explicit rationing decision:

- **Fair-share allocation**: Distributing available supply proportionally based on each location's relative demand or historical sales contribution
- **Priority-based allocation**: Directing constrained supply preferentially to higher-priority locations (based on strategic importance, contractual commitments, or sales velocity/turnover characteristics) rather than pure proportional distribution
- **Demand-based/pull allocation vs. push allocation**: Some distribution models push predetermined quantities to locations based on planning decisions, while others use pull-based replenishment where locations request based on their own observed demand — supply-constrained scenarios often require overriding pure pull-based requests with centrally-managed allocation logic to manage scarcity strategically rather than simply fulfilling requests first-come-first-served

### Wholesale Distribution-Specific Considerations

Wholesale distribution (business-to-business distribution, distinct from retail store networks) shares much of the multi-echelon DRP logic above but introduces additional considerations:

- **Customer-specific pricing and contract terms**: Wholesale distribution frequently involves customer-specific negotiated pricing, volume discount tiers, and contract terms that must be reflected in order management and, in some cases, factor into which customers receive priority during supply-constrained allocation
- **Broad, often less-differentiated SKU breadth**: Wholesale distributors frequently carry very broad product catalogs (potentially spanning multiple manufacturers/brands) with less design-driven variant complexity than manufacturing-sector matrix structures (e.g., apparel), but with correspondingly higher total SKU count and turnover-rate variability across the catalog, requiring robust SKU rationalization and slow-moving inventory management discipline
- **Value-added services integration**: Many wholesale distributors provide value-added services (kitting, light assembly, custom labeling) beyond pure pick-pack-ship distribution, requiring light manufacturing-style BOM/routing capability layered onto core distribution planning — a hybrid capability bridging pure distribution and light manufacturing planning models

### Key Points

- Distribution Requirements Planning (DRP) applies MRP's core time-phased netting logic across a multi-echelon distribution network rather than a BOM hierarchy, with each echelon's planned orders cascading as gross requirements to the next-higher echelon.
- The central planning trade-off in multi-echelon networks is inventory positioning — centralized safety stock pools variability and reduces total inventory but extends effective replenishment lead time to the point of demand, versus decentralized stock offering faster local replenishment at higher total inventory cost.
- Assortment planning and store clustering determine which items belong at which locations, a planning dimension upstream of and prerequisite to replenishment/DRP execution, without direct analog in single-facility manufacturing.
- Supply-constrained allocation logic (fair-share, priority-based) is a distinctive DRP planning requirement, since distribution planning must explicitly ration scarce supply across competing downstream locations rather than assume procurement will eventually satisfy calculated requirements.
- Cross-docking and postponement strategies reduce inventory carrying cost and misallocation risk by deferring commitment or minimizing dwell time, requiring tight synchronization between inbound and outbound execution.
- Wholesale distribution layers customer-specific pricing/contract complexity and, frequently, value-added service (kitting, light assembly) capability onto core multi-echelon distribution planning.

### Sector-Specific Challenges

- **Demand signal distortion (bullwhip effect) across echelons**: Because each echelon plans based on the demand signal from the echelon below rather than true end-consumer demand, distortion and amplification of demand variability can accumulate moving upstream through the network — a dynamic well-documented in supply chain literature and directly relevant to the trade-promotion-driven order-versus-sell-through distinction discussed in the CPG context.
- **Assortment-replenishment interdependency**: [Inference] Because assortment decisions determine what items generate replenishment demand at all, poor assortment decisions (carrying items with weak local fit, or omitting items with strong local demand) can undermine even well-executed DRP logic — meaning distribution planning quality depends on upstream assortment/localization decision quality in a way that's easy to underweight if DRP is treated as a purely quantitative, downstream-only planning exercise.
- **Balancing centralization efficiency against responsiveness**: The centralized-versus-decentralized inventory positioning trade-off has no universally correct answer — it depends on transportation lead times, demand variability, and service-level requirements specific to a given network and product category, requiring network-specific analysis rather than a one-size-fits-all distribution architecture.
- **New location cold-start accuracy**: Initial allocation for new stores/locations based on analogous-cluster proxies carries inherent forecast risk until sufficient actual sales history accumulates, similar in structure to new product introduction forecasting risk but applied to location rather than item, requiring a defined transition process from proxy-based to actual-history-based planning as the location matures.

### Related Topics

- Multi-echelon inventory optimization for distribution network safety stock positioning
- Assortment planning and store clustering methodology
- Cross-docking and postponement strategy design in distribution networks
- Supply-constrained allocation logic (fair-share vs. priority-based)
- Bullwhip effect mitigation through point-of-sale data integration
- Value-added services (kitting, light assembly) integration in wholesale distribution ERP