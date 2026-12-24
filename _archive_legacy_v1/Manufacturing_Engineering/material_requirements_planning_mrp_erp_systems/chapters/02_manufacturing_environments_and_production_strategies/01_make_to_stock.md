## Make to Stock

### Definition and Core Concept

Make to Stock (MTS) is a production strategy in which goods are manufactured and placed into finished-goods inventory based on demand forecasts, rather than in response to specific customer orders. The customer order is fulfilled from existing inventory at the time of sale, decoupling the customer order fulfillment lead time from the manufacturing lead time.

The fundamental characteristic of MTS is that the **customer order decoupling point (CODP)** — also called the order penetration point — sits at or after the finished goods warehouse. All upstream activities (procurement, fabrication, sub-assembly, final assembly, packaging) are driven by forecast, safety stock policy, or replenishment signals, not by an actual sales order.

### Position in the Manufacturing Strategy Spectrum

MTS is one of four canonical strategies distinguished by where the CODP falls relative to the production process:

| Strategy | CODP Location | Driven By (Upstream of CODP) | Driven By (Downstream of CODP) |
| --- | --- | --- | --- |
| Make to Stock (MTS) | After finished goods | Forecast | Customer order (pick/ship only) |
| Assemble to Order (ATO) | Before final assembly | Forecast | Customer order |
| Make to Order (MTO) | Before fabrication | Forecast (raw material only, often) | Customer order |
| Engineer to Order (ETO) | Before design | Nothing (no standard BOM/routing) | Customer order |

MTS sits at the far "forecast-driven" end of this spectrum. As the CODP moves further downstream (toward MTS), customer lead time shortens but forecast risk and inventory carrying cost increase. As it moves upstream (toward ETO), lead time lengthens but inventory risk decreases.

### When MTS Is the Appropriate Strategy

MTS is typically selected when:

- **Demand is stable or reasonably forecastable** — statistical forecasting methods (moving average, exponential smoothing) yield acceptable accuracy.
- **Product variety is low** — a limited number of standard SKUs, minimal customer-specific configuration.
- **Customer lead-time tolerance is short** — customers expect immediate or near-immediate availability (retail, consumer packaged goods, commodity items).
- **Production lead time exceeds acceptable customer wait time** — manufacturing simply takes longer than the customer is willing to wait, forcing inventory to absorb the gap.
- **Economies of scale matter** — long production runs reduce per-unit cost via amortized setup/changeover time.

Typical industries: consumer packaged goods (CPG), food and beverage, basic hardware, standard electronics components, retail apparel (basic lines), commodity chemicals.

### MRP Mechanics Under MTS

In an MRP/ERP system, MTS drives the Master Production Schedule (MPS) primarily from the **forecast**, with the following logic flow:

1. **Demand forecast** is generated (statistical forecast, sales history, or a forecasting module) at the finished goods item level.
2. **Master Production Schedule (MPS)** is built from the forecast, net of existing finished goods inventory and any firm sales orders, subject to a planning policy (lot-for-lot, fixed lot size, period order quantity, or reorder point).
3. **Consumption of forecast** occurs as actual sales orders arrive — the system reduces the remaining forecast quantity for the period by the quantity of the actual order (a mechanism generally called **forecast consumption**).
4. **MRP explosion** takes the MPS quantities and explodes them through the Bill of Materials (BOM) to generate dependent demand for components, raw materials, and subassemblies, net of on-hand and on-order quantities at each level.
5. **Planned orders** (purchase requisitions, planned production/work orders) are generated with due dates back-scheduled from the MPS date using lead time offsets.

$$\text{Net Requirement}_t = \text{Gross Requirement}_t - \text{Scheduled Receipts}_t - \text{Projected Available Balance}_{t-1}$$

Where $\text{Gross Requirement}_t$ in an MTS environment is driven predominantly by the forecast line of the MPS in early periods, transitioning toward actual orders as the time fence is approached.

### Time Fences and Forecast Consumption

MTS environments rely heavily on **time fence** logic to control the tension between forecast-driven planning and actual demand:

- **Demand time fence (DTF)**: Inside this fence (closer to today), the MPS is driven by actual customer orders only; forecast is suppressed because there's insufficient time to react to forecast error.
- **Planning time fence (PTF)**: Beyond this fence, the MPS is open to net change by the planning system based on forecast; inside it, changes typically require planner override to avoid schedule instability (nervousness).
- Between the DTF and PTF, the system typically uses the **greater of forecast or actual orders**, or a consumption logic that nets actual orders against forecast for that bucket.

```mermaid
gantt
    dateFormat  X
    axisFormat %s
    section Time Fences
    Frozen (Orders Only, DTF) :done, 0, 10
    Trading Zone (Forecast vs Actual) :active, 10, 25
    Forecast-Driven (beyond PTF) : 25, 50
```

### Inventory Policy Parameters

MTS planning depends on correctly configured inventory parameters at the item master level:

- **Safety Stock**: Buffer quantity held to protect against forecast error and demand variability during replenishment lead time.



  $$SS = z \cdot \sigma_{LT} \cdot \sqrt{LT}$$

  where $z$ is the service-level factor (from the standard normal distribution), $\sigma_{LT}$ is the standard deviation of demand during lead time, and $LT$ is the replenishment lead time.
- **Reorder Point (ROP)**: The inventory level that triggers replenishment.



  $$ROP = (\bar{d} \cdot LT) + SS$$

  where $\bar{d}$ is average demand per period.
- **Economic Order Quantity (EOQ)**: Often used as the lot-sizing rule for MTS replenishment orders to minimize total ordering + holding cost.



  $$EOQ = \sqrt{\dfrac{2DS}{H}}$$

  where $D$ is annual demand, $S$ is cost per order/setup, and $H$ is annual holding cost per unit.
- **Target Stocking Level / Min-Max**: Common alternative to ROP for high-volume MTS items — replenish up to a "max" whenever inventory falls to or below a "min."

### Item Master and BOM Configuration in ERP

For an MTS item, typical ERP/MRP configuration includes:

- **Item type**: Finished good, MTS planning strategy flag (in SAP this is commonly Strategy Group **10** — "Make to Stock production," net requirements planning at the finished-product level with no sales order account assignment).
- **Lot sizing procedure**: Fixed lot size, EOQ, or period lot sizing (e.g., weekly/monthly lot) rather than lot-for-lot (which is more typical of MTO).
- **BOM**: A single standard BOM per finished item (no configurable/variant BOM complexity typically required, contrasted with ATO).
- **Routing**: Standard routing with planned/standard lead times used for backward scheduling.

**[Inference]** Exact strategy-group numbering, field names, and screen labels vary by ERP vendor and version (SAP, Oracle Cloud SCM, Microsoft Dynamics, Infor) — the conceptual configuration (forecast-driven MPS, standard lot sizing, no sales-order-specific stock segregation) is consistent across systems even where terminology differs.

### Advantages

- **Immediate availability** — orders shipped from stock, minimizing customer lead time.
- **Production leveling** — manufacturing can run at a steady, optimized rate independent of order arrival timing, smoothing labor and equipment utilization.
- **Economies of scale** — longer, less frequent production runs reduce per-unit setup/changeover cost.
- **Simplified scheduling** — no need to synchronize production timing precisely with sales order promising.

### Disadvantages and Risks

- **Forecast risk / bullwhip exposure** — inaccurate forecasts translate directly into excess inventory (obsolescence, carrying cost) or stockouts (lost sales).
- **Working capital tied up in inventory** — finished goods sit on the balance sheet as an asset consuming cash.
- **Limited product customization** — MTS is poorly suited to configurable or highly variable products, since forecast accuracy collapses as SKU proliferation increases (the classic forecasting-granularity tradeoff).
- **Obsolescence risk** — particularly acute for products with short lifecycles or where engineering changes occur frequently.

### Key Performance Indicators

- **Forecast accuracy / MAPE (Mean Absolute Percentage Error)**:



  $$MAPE = \frac{1}{n}\sum_{t=1}^{n}\left|\frac{A_t - F_t}{A_t}\right| \times 100\%$$
- **Inventory turnover**: $\dfrac{\text{COGS}}{\text{Average Inventory Value}}$
- **Fill rate**: percentage of demand satisfied directly from stock without backorder or stockout.
- **Days of Inventory on Hand (DIOH)**.

### Worked Example

A finished-goods item has average weekly demand of 500 units, demand standard deviation during lead time of 80 units, a replenishment lead time of 2 weeks, and a target service level of 97.5% ($z = 1.96$).

$$SS = 1.96 \times 80 \times \sqrt{2} \approx 221.7 \Rightarrow 222 \text{ units}$$



$$ROP = (500 \times 2) + 222 = 1{,}222 \text{ units}$$

When on-hand plus on-order inventory drops to 1,222 units, MRP generates a planned order. If EOQ is calculated with annual demand $D = 26{,}000$, order cost $S = \$150$, and holding cost $H = \$4$/unit/year:

$$EOQ = \sqrt{\dfrac{2 \times 26{,}000 \times 150}{4}} = \sqrt{1{,}950{,}000} \approx 1{,}396 \text{ units}$$

The planned order quantity would be rounded to a practical lot size (e.g., 1,400 units) per the item's lot-sizing rule.

### Hybrid and Related Strategies

- **MTS with ATO overlay**: Common in practice — high-runner finished goods are MTS while low-volume or configurable variants of a related product family are ATO from shared MTS subassemblies.
- **Postponement**: A structural technique where the CODP is deliberately pushed further upstream than pure MTS by holding semi-finished/generic inventory and performing final differentiation only after order receipt — used to reduce forecast risk while retaining short customer lead time. **[Inference]** Whether an operation is best classified as "postponed MTS" or "ATO" is often a matter of degree rather than a hard boundary; industry usage varies.

### Common Pitfalls

- Applying MTS lot-sizing/forecast logic to genuinely low-volume, high-variability items, causing chronic excess or shortage.
- Failing to align the demand time fence with actual order lead time, causing forecast and actual orders to double-count demand.
- Neglecting to purge or decay stale forecast, leading to phantom demand inflating the MPS.
- Ignoring seasonality in the forecast model, producing systematic bias (under/over-forecasting during peak or trough periods).

**Next Steps**

- Assemble to Order (ATO)
- Make to Order (MTO)
- Engineer to Order (ETO)
- Forecast Consumption Logic and Time Fence Management
- Master Production Scheduling (MPS)
- Safety Stock and Service Level Calculation Methods
- Lot-Sizing Techniques in MRP (EOQ, Period Order Quantity, Least Unit Cost)
- Customer Order Decoupling Point (CODP) and Postponement Strategy
- Distribution Requirements Planning (DRP) for Multi-Echelon MTS Networks