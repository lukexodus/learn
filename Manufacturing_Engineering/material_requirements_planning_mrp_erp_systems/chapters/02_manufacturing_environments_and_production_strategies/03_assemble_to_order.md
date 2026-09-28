## Assemble to Order

### Definition and Core Concept

Assemble to Order (ATO) is a production strategy in which components and subassemblies are manufactured or procured in advance based on forecast, while final assembly into the finished configuration is deferred until a specific customer order is received. The customer order determines the final combination of pre-built modules, but does not trigger fabrication of the modules themselves.

The **customer order decoupling point (CODP)** in ATO sits immediately **before final assembly** — upstream of the CODP, production is forecast-driven (components, subassemblies); downstream of the CODP, activity is order-driven (final assembly, test, packaging, shipment).

### Position in the Manufacturing Strategy Spectrum

| Strategy | CODP Location | Upstream of CODP | Downstream of CODP |
| --- | --- | --- | --- |
| Make to Stock (MTS) | After finished goods | Forecast | Customer order (pick/ship) |
| **Assemble to Order (ATO)** | **Before final assembly** | **Forecast** | **Customer order** |
| Make to Order (MTO) | Before fabrication | Forecast (raw materials only, often) | Customer order |
| Engineer to Order (ETO) | Before design | Nothing (no standard BOM) | Customer order |

ATO sits between MTS and MTO: it captures much of the short-lead-time benefit of MTS (final assembly is typically fast) while supporting a combinatorial product variety that MTS forecasting cannot handle at the finished-item level.

### The Core Rationale: Forecasting at the Component Level

The defining insight behind ATO is that **forecasting is far more accurate at the component/module level than at the finished-product level** when a product has many configurable options. This follows directly from statistical demand aggregation: if a finished product is built from $n$ independent binary or multi-valued options, the number of possible finished-good combinations can be enormous, while the number of distinct components/modules is comparatively small and each has higher, more stable, more forecastable demand.

**Example**: A laptop with 4 processor options, 3 RAM options, 3 storage options, and 2 color options yields $4 \times 3 \times 3 \times 2 = 72$ possible finished-good SKUs. Forecasting each of the 72 SKUs individually produces high variance and poor accuracy; forecasting demand for each of the 12 underlying component options is materially more accurate, because demand pools across all the finished-good combinations that share that component.

### MRP Mechanics Under ATO

1. **Planning Bill of Material (Super BOM / Planning BOM)**: A special BOM structure representing the finished product as a set of option modules with forecasted "mix percentages" or "planning percentages," rather than a fixed component list. Used to drive the MPS at the module level even though no single finished-good configuration is being forecast directly.
2. **Two-Level Master Scheduling**:
   - **Level 1 (MPS at the Planning BOM / family level)**: Forecast-driven; produces or procures components and subassemblies according to planned percentages.
   - **Level 2 (Final Assembly Schedule, FAS)**: Order-driven; triggered by the actual sales order specifying the exact configuration, consuming the pre-built modules.
3. **MRP explosion at Level 1** treats the planning BOM's option percentages as if they were a normal BOM quantity-per, generating component/subassembly requirements:

$$\text{Component Requirement}_i = \text{Forecast}_{\text{family}} \times \text{Planning Percentage}_i$$

4. **Final Assembly Order (FAO)** is created directly from the sales order once received, referencing the actual (non-planning) BOM for that specific configuration, and consumes on-hand module inventory.
5. **Forecast consumption** at the module level: as actual sales orders arrive specifying real configurations, the corresponding module forecasts are decremented, similar in principle to MTS forecast consumption but applied at the component/module level rather than the finished-item level.

```mermaid
flowchart TD
    subgraph L1["Level 1: Forecast-Driven (Upstream of CODP)"]
        A[Family Forecast] --> B[Planning BOM / Super BOM]
        B --> C[MRP Explosion by Planning Percentage]
        C --> D[Component & Subassembly Production/Procurement]
        D --> E[Module Inventory Stocked]
    end
    subgraph L2["Level 2: Order-Driven (Downstream of CODP)"]
        F[Customer Sales Order: Specific Configuration] --> G[Final Assembly Order]
        G --> H[Consume Modules from Inventory]
        H --> I[Assemble, Test, Pack, Ship]
    end
    E --> H
```

### When ATO Is the Appropriate Strategy

ATO is typically selected when:

- **The product has a modular architecture** — a manageable set of components/options that combine into a large number of finished-good permutations.
- **Customers expect shorter lead times than full MTO** but still want configuration choice (color, capacity, feature packages, accessories).
- **Final assembly time is short relative to component fabrication/procurement lead time** — the value of deferring commitment is highest when the last step is quick, since that is the portion of lead time the customer actually experiences.
- **Component/module commonality is high across the product family** — the more modules shared across finished-good variants, the more effective the demand-pooling benefit.

Typical industries: computers and servers (Dell's build-to-order model is the textbook example), automobiles (trim/color/engine/accessory combinations), industrial equipment with option packages, furniture with fabric/finish choices, network equipment.

### Item Master and BOM Configuration in ERP

- **Planning strategy / strategy group**: Configured for ATO with planning at an intermediate level (e.g., SAP strategy 70/89 family for planning at assembly level with planning material, or 60 for planning with final assembly), separating the planning material (used for Level 1 MRP) from the sales material (used for order entry and Level 2 final assembly).
- **Variant configuration / Configurable BOM**: A super BOM containing all possible components tagged with **characteristics** and **selection conditions** (dependencies); order entry captures the customer's characteristic values (e.g., processor = X, color = red), and the system resolves the super BOM into the specific BOM for that instance.
- **Planning percentages / usage probability**: Maintained on the planning BOM items, periodically reviewed and adjusted against actual consumption history (similar in governance discipline to a forecast review cycle).
- **Lot sizing**: Component/module level typically uses standard lot-sizing rules (EOQ, fixed lot, period lot) as in MTS; the final assembly order itself is generally lot-for-lot against the specific sales order.

**[Inference]** Exact strategy group numbers and configuration screen paths vary across SAP versions and other ERP vendors (Oracle Fusion, Dynamics 365, Infor); the structural pattern — a planning-level BOM decoupled from an order-level configured BOM — is conceptually consistent across major ERP platforms that support ATO/configure-to-order.

### Available-to-Promise for ATO

ATO order promising typically uses a specialized check:

- **Multi-level / Component ATP**: Checks availability not of the finished configuration (which does not exist as inventory) but of each required module/component, then determines the finished-good promise date as the maximum across all required components' availability dates, plus final assembly lead time:

$$\text{Promise Date} = \max_{i \in \text{Required Components}}(\text{ATP Date}_i) + LT_{\text{final assembly}}$$

### Advantages

- **Shorter customer lead time than MTO** — only final assembly (typically hours to days) occurs after order receipt.
- **High product variety supported without proportional forecast error** — demand pooling at the module level improves forecast accuracy versus forecasting each finished-good SKU independently.
- **Lower finished-goods inventory risk than MTS** — no speculative inventory of fully configured units that might not match actual order mix.
- **Better working capital efficiency** than MTS for high-variety products, since capital is committed to generic modules rather than finished configurations.

### Disadvantages and Risks

- **Planning BOM maintenance overhead** — planning percentages must be actively managed and reconciled against actual order mix; stale percentages degrade component forecast accuracy.
- **Component shortage still causes finished-good delay** — if any single required module is out of stock, the entire final assembly is delayed regardless of the availability of all other modules (a "weakest link" dependency).
- **Two-level scheduling complexity** — requires ERP support for planning BOMs, super BOMs/variant configuration, and forecast consumption logic at an intermediate level, which is more complex to configure and maintain than simple MTS or MTO logic.
- **Final assembly capacity constraints** — a surge of orders can still create a final-assembly bottleneck even with ample component stock.

### Key Performance Indicators

- **Module/component forecast accuracy** (MAPE at the option level rather than finished-SKU level).
- **Final assembly lead time / cycle time**.
- **Configuration mix variance**: actual order mix versus planned percentages, used to trigger planning BOM percentage updates.
- **Component fill rate**: percentage of final assembly orders that can start immediately without waiting on any component.
- **On-time delivery rate** against the ATO-quoted promise date.

### Worked Example

A server family has a monthly family forecast of 1,000 units. The planning BOM specifies three CPU options with planning percentages of 50%, 30%, and 20%, and two RAM options at 70% and 30%.

$$\text{CPU-A Requirement} = 1{,}000 \times 0.50 = 500 \text{ units}$$



$$\text{CPU-B Requirement} = 1{,}000 \times 0.30 = 300 \text{ units}$$



$$\text{CPU-C Requirement} = 1{,}000 \times 0.20 = 200 \text{ units}$$



$$\text{RAM-X Requirement} = 1{,}000 \times 0.70 = 700 \text{ units}$$



$$\text{RAM-Y Requirement} = 1{,}000 \times 0.30 = 300 \text{ units}$$

These quantities drive Level 1 MRP explosion independently of which specific finished configurations customers eventually order. When a sales order arrives specifying CPU-A + RAM-X, the Final Assembly Order consumes one unit each from the CPU-A and RAM-X module inventories and decrements the corresponding forecast/planning percentage consumption bucket.

### Hybrid and Related Concepts

- **ATO blending into MTO**: When final assembly time is non-trivial or requires order-specific engineering adjustments, the line between ATO and MTO blurs.
- **ATO blending into MTS**: When a small number of configurations dominate actual order mix, high-runner configurations are sometimes pre-assembled to stock (MTS) while long-tail configurations remain true ATO — a common hybrid in practice.
- **Postponement strategy**: ATO is the most common industrial application of postponement — deliberately delaying product differentiation as late as possible in the value chain to balance responsiveness against forecast risk.

### Common Pitfalls

- Allowing planning percentages to go stale relative to actual order mix, causing systematic component over/understock even though the family-level forecast is accurate.
- Failing to model component dependencies/incompatibilities correctly in the super BOM, allowing invalid configurations to be ordered.
- Treating final assembly capacity as infinite in scheduling, causing promise-date failures during demand surges even when component stock is adequate.
- Using single-level (finished-good) ATP logic instead of multi-level component ATP, producing inaccurate promise dates.

**Next Steps**

- Make to Stock (MTS)
- Make to Order (MTO)
- Planning Bills of Material and Super BOMs
- Variant Configuration and Characteristics-Based BOMs
- Two-Level Master Scheduling
- Multi-Level Available-to-Promise (ATP)
- Postponement and Customer Order Decoupling Point (CODP) Strategy
- Forecast Consumption at the Component Level