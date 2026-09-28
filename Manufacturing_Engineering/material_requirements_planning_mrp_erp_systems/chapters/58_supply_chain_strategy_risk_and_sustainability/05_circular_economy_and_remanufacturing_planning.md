## Circular Economy and Remanufacturing Planning


### Conceptual Foundations

Circular economy planning within MRP/ERP systems addresses material flows that deviate from the traditional linear model (extract → produce → sell → discard), instead planning for recovery, refurbishment, remanufacturing, and material reintegration into forward production. Remanufacturing planning specifically refers to the process of restoring used products (cores) to a "like-new" or original-equipment-specification condition, distinguishing it from simple repair (restoring function without full spec compliance) and refurbishment (cosmetic/partial restoration).

This domain stresses conventional MRP logic because its core assumption — that demand for a component is satisfied by procuring or manufacturing a known, deterministic quantity — breaks down when a primary input (the "core") is a used, variable-condition, variable-yield item whose supply is driven by returns rather than purchase orders.

### The Core Return and Remanufacturing Flow

===MERMAID_DIAGRAM===

flowchart LR

A[Product End-of-Life / Customer Return] --> B[Core Acquisition]

B --> C[Core Inspection & Grading]

C -->|Grade A: Reusable| D[Disassembly]

C -->|Grade B: Repairable| D

C -->|Grade C: Scrap| E[Material Recovery / Recycling]

D --> F[Component Cleaning & Testing]

F -->|Pass| G[Remanufactured Component Inventory]

F -->|Fail| E

G --> H[Remanufacturing BOM Assembly]

I[New/OEM Components] --> H

H --> J[Finished Remanufactured Product]

E --> K[Raw Material Reintroduction]



```
**Key Points**
- **Core**: The used unit or assembly that forms the base for a remanufactured product; treated as a distinct inventory type from both raw materials and finished goods.
- **Grading**: A quality classification step (commonly A/B/C or pass/fail/scrap tiers) performed at inspection, which determines the routing of each unit through disassembly, repair, or scrap paths.
- **Yield uncertainty**: Unlike a purchased raw material with a fixed conversion ratio, cores exhibit variable yield — the proportion of a batch usable for remanufacture is probabilistic and depends on return condition, which propagates uncertainty into MRP's net-requirements calculation.

### MRP Structural Adaptations

**Core as a Phantom/Pseudo Item**
Cores are typically modeled as a distinct item type with its own item master record, but with sourcing type set to `RETURNED` rather than `PURCHASED` or `MANUFACTURED`. This allows the planning engine to treat core availability as a constraint separate from standard supply elements.

**Reman BOM (Remanufacturing Bill of Materials)**
A reman BOM differs structurally from a standard manufacturing BOM in three ways:
1. It includes a negative-cost or credit line for the core itself (representing the avoided cost of virgin material).
2. It includes conditional component lines gated by inspection outcome — e.g., "replace bearing IF wear exceeds tolerance," which is not resolvable at planning time and instead resolves at the shop-floor disassembly/inspection operation.
3. It often carries dual routings: a disassembly routing (product → components) prior to a reassembly routing (components → remanufactured product), effectively two BOMs chained through an intermediate core-components inventory stage.

**Disposition-Driven Net Requirements**
Standard MRP net requirements logic is:

$$NR_t = GR_t - (OH_{t-1} + SR_t) + SS$$

Where $NR_t$ is net requirement in period $t$, $GR_t$ is gross requirement, $OH_{t-1}$ is on-hand inventory carried from the prior period, $SR_t$ is scheduled receipts, and $SS$ is safety stock.

For remanufacturing, this is extended with an expected-yield term applied to the core supply:

$$Available\ Reman\ Supply_t = OH^{core}_{t-1} \times \bar{y} + SR^{core}_t \times \bar{y}$$

Where $\bar{y}$ is the historical average yield rate (fraction of cores graded reusable). This expected value is then substituted for $OH_{t-1}$ in the standard net requirements formula for the remanufactured item's planning record. [Inference — many ERP systems do not natively support probabilistic yield in the planning formula and instead approximate this via a fixed scrap/yield percentage field on the routing or BOM component line, which is a simplification of true return-condition variability.]

### Example Calculation

A remanufacturer plans to fulfill a gross requirement of 500 units of a remanufactured alternator in the coming period.

**Given**
- On-hand graded cores: 300 units
- Scheduled core receipts (returns expected): 400 units
- Historical yield rate: 65% (percentage of returned cores that pass grading for remanufacture)
- Safety stock: 20 units

**Calculation**

$$Available = (300 + 400) \times 0.65 = 455 \text{ units}$$

$$NR = 500 - 455 + 20 = 65 \text{ units}$$

The planning system generates a planned order (or exception message) for 65 units, which must be sourced either from additional core acquisition (with lead time to acquire, grade, and process) or from new/OEM component substitution, since virgin-material fallback is common when core supply cannot meet demand.

### Core Acquisition Planning

Because cores are not simply purchased on demand, core acquisition planning operates similarly to a reverse-logistics forecast:

**Key Points**
- **Return rate modeling**: Forecasts core availability based on historical sales-to-return lag (e.g., automotive alternators typically return N months after the original sale, forming a return curve rather than an immediate one-for-one relationship).
- **Core deposit/exchange programs**: Many industries (automotive parts, industrial equipment) use a deposit-and-credit mechanism to incentivize core return, which the ERP models as a linked transaction pair — a core charge on the sale of a remanufactured unit, refunded upon core receipt — requiring integration between the sales order and inventory/returns modules.
- **Third-party core brokers**: When internal returns are insufficient, cores may be purchased from brokers, requiring the core to be dual-sourced (`RETURNED` + `PURCHASED`) in the item master's source list, similar to standard multi-vendor sourcing.

### Inventory and Costing Treatment

| Aspect | Standard Manufacturing | Remanufacturing |
|---|---|---|
| Input cost basis | Standard/actual purchase cost | Core acquisition cost (often near-zero or credit-based) + processing cost |
| Inventory valuation | Single cost layer per lot | Often requires separate valuation classes for core, in-process, and finished reman states |
| Scrap accounting | Scrap factor on routing (fixed %) | Grading-driven scrap, often tracked as a yield variance at the inspection operation rather than a fixed routing percentage |
| BOM cost roll-up | Deterministic component costs | Probabilistic — expected cost often blends multiple disposition paths (reuse vs. replace) weighted by historical inspection outcomes |

### Reverse Logistics Network Design

Reverse logistics network structure directly affects planning lead times and must be reflected in the ERP's routing/location master data:

===MERMAID_DIAGRAM===
flowchart TD
    A[Customer/Field Return] --> B{Centralized or Decentralized Collection?}
    B -->|Centralized| C[Regional Consolidation Center]
    B -->|Decentralized| D[Local Service Center Processing]
    C --> E[Remanufacturing Facility]
    D --> E
    E --> F[Grading & Disassembly]
    F --> G[Reintroduction to Forward Supply Chain]
```

[Speculation] Centralized collection generally offers economies of scale in grading and testing but introduces longer core-to-reman lead times due to transport consolidation; decentralized processing reduces lead time but can fragment quality-control consistency across sites. The optimal structure is highly dependent on product value density, return volume, and geographic distribution, and is not something ERP systems prescribe.

### Sustainability and Reporting Linkage

Remanufacturing planning intersects with carbon footprint tracking (a related discipline within this chapter) because a remanufactured unit typically carries substantially lower embodied carbon than a newly manufactured equivalent, since it avoids virgin raw-material extraction and primary processing for the reused core components. ERP systems supporting circularity reporting often calculate an **avoided-emissions** metric:

$$E_{avoided} = E_{virgin} - E_{reman}$$

Where $E_{virgin}$ is the embodied carbon of an equivalent new-build unit and $E_{reman}$ is the embodied carbon of the remanufactured unit (core processing energy + net-new replacement components). This figure is frequently required for circular-economy disclosure frameworks and extended producer responsibility (EPR) reporting.

### Standards and Frameworks

| Framework | Relevance |
| --- | --- |
| ISO 8887 (Design for disassembly) | Guides BOM/product design decisions that improve future remanufacturability |
| EU Circular Economy Action Plan | Regulatory driver for extended producer responsibility and reman reporting in the EU |
| RIC (Remanufacturing Industries Council) standards | Industry-specific grading and certification standards, notably in automotive and heavy equipment |
| ISO 14001 | Environmental management system standard, often cited as the governance framework under which reman/circularity KPIs are tracked |

### Implementation Considerations

**Key Points**

- Model cores as a distinct item type with a `RETURNED` source flag rather than forcing them into existing raw-material or finished-goods item categories, to avoid corrupting standard procurement/production reporting.
- Implement disposition codes (grade A/B/C, pass/fail) as a formal inspection operation in the routing, generating a quality-result transaction that feeds yield-rate calculations used in subsequent MRP runs.
- Maintain a rolling historical yield rate per core type/model rather than a single global assumption, since yield varies significantly by product age, usage profile, and original manufacturing variant. [Inference — this level of granularity is best practice but requires sufficient transaction history volume to be statistically meaningful; low-volume core types may need to fall back to industry benchmark yield rates.]
- Separate core-charge/deposit transactions from standard sales revenue recognition in financial integration, since core deposits are typically refundable liabilities rather than earned revenue until forfeited.

**Related Topics**

- Design for Disassembly and Modular BOM Architecture
- Reverse Logistics Network Optimization
- Extended Producer Responsibility (EPR) Compliance Reporting
- Sustainable Sourcing and Carbon Footprint Tracking
- Probabilistic and Stochastic MRP (Yield Uncertainty Modeling)
- Warranty and Field Return Data Integration with Demand Planning