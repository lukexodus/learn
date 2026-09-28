## Supplier Lead Time and Reliability Management

### Overview

Supplier lead time and reliability management is the discipline of measuring, modeling, and controlling the time between placing a purchase order and receiving usable material, along with the variability and trustworthiness of that timing. In MRP and ERP systems, lead time is not a single static number — it is a decomposed, monitored, and continuously recalibrated parameter that directly drives planned order release dates, safety stock levels, and supplier scorecards.

Poor lead time data is one of the most common root causes of MRP nervousness, expediting, and excess inventory. Because MRP backward-schedules from a required date, any inaccuracy in lead time propagates directly into incorrect order release timing.

### Core Concepts

#### Lead Time Components

Total supplier lead time in an ERP system is typically decomposed into discrete segments so each can be measured and improved independently:

- **Planning/Administrative Lead Time**: Time to convert a requisition into an approved purchase order (approval workflows, budget checks).
- **Supplier Processing Lead Time**: Time the vendor takes to acknowledge, plan, and begin production or picking.
- **Manufacturing/Production Lead Time**: Time the supplier needs to fabricate or assemble the item (for make-to-order items).
- **Transit/Transportation Lead Time**: Time from supplier dock to buyer dock, dependent on shipping mode (ocean, air, ground).
- **Inbound Inspection/Putaway Lead Time**: Time from receipt to the material being available (nettable) in inventory — includes quality inspection, quarantine, and putaway.

$$LT_{total} = LT_{admin} + LT_{supplier} + LT_{transit} + LT_{receiving}$$

#### Planned vs. Actual Lead Time

- **Planned Lead Time**: The value stored on the item master or supplier-item combination, used by MRP for backward scheduling.
- **Actual Lead Time**: The empirically observed time from PO issue to goods receipt, calculated from transactional history (PO date, receipt date).

ERP systems typically calculate a rolling average or weighted average of actual lead times to suggest updates to the planned value, often via a periodic "lead time recalculation" batch job.

#### Lead Time Variability

Variability, not just the average, determines how much safety stock or safety time is required. Standard deviation of historical lead times is the key statistical input:

$$\sigma_{LT} = \sqrt{\frac{\sum_{i=1}^{n}(LT_i - \overline{LT})^2}{n-1}}$$

A supplier with a mean lead time of 10 days and $\sigma_{LT}=1$ day is far more reliable than one with a mean of 8 days and $\sigma_{LT}=5$ days, even though the second has a shorter average.

### Supplier Reliability Metrics

#### On-Time Delivery (OTD)

$$OTD\% = \frac{\text{Deliveries received on or before promise date}}{\text{Total deliveries}} \times 100$$

Systems often distinguish **On-Time-In-Full (OTIF)**, which requires both correct timing and correct quantity:

$$OTIF\% = \frac{\text{Deliveries that were both on-time AND complete}}{\text{Total deliveries}} \times 100$$

#### Lead Time Adherence / Accuracy

Measures how closely actual lead time matches the lead time quoted or stored at order time:

$$LT_{accuracy}\% = \left(1 - \frac{|LT_{actual} - LT_{planned}|}{LT_{planned}}\right) \times 100$$

#### Fill Rate

$$Fill\ Rate\% = \frac{\text{Quantity delivered}}{\text{Quantity ordered}} \times 100$$

#### Quality/PPM Rejection Rate

$$PPM = \frac{\text{Rejected units}}{\text{Total units received}} \times 1{,}000{,}000$$

#### Composite Supplier Scorecard

Many ERP procurement modules (SAP MM Vendor Evaluation, Oracle Supplier Quality Management, Microsoft Dynamics 365 Supply Chain) combine these into a weighted composite score:

$$Score = w_1(OTIF) + w_2(Quality) + w_3(Price\ Adherence) + w_4(Responsiveness)$$

Weights ($w_1..w_4$) are configured per commodity or supplier tier, since a critical single-source supplier may be weighted more heavily on delivery than price.

### Lead Time in MRP Logic

MRP uses planned lead time to backward-schedule the planned order release date from the requirement date:

$$Order\ Release\ Date = Requirement\ Date - LT_{total} - Safety\ Time$$

If a supplier's actual reliability is poor, planners typically respond through one or more of these mechanisms:

- **Safety Time**: A fixed buffer (e.g., +3 days) added to the planned lead time to absorb variability.
- **Safety Stock**: Quantity-based buffer calculated using service-level targets and $\sigma_{LT}$.
- **Lead Time Inflation**: Deliberately overstating the planned lead time field so MRP releases orders earlier (a common but risky manual workaround that masks the true variability and can cause bullwhip effects).

A standard safety stock formula incorporating demand and lead time variability (used widely in APICS/ASCM CPIM curricula):

$$SS = z \times \sqrt{(\overline{LT} \times \sigma_D^2) + (\overline{D}^2 \times \sigma_{LT}^2)}$$

Where $z$ is the service-level factor (e.g., 1.65 for 95%), $\overline{D}$ is average demand per period, $\sigma_D$ is demand standard deviation, and $\sigma_{LT}$ is lead time standard deviation.

### Process Flow

```mermaid
flowchart TD
    A[Requirement generated by MRP] --> B[Backward schedule using planned LT]
    B --> C[Planned Order Release]
    C --> D[PO Created and Sent to Supplier]
    D --> E[Supplier Acknowledgment]
    E --> F[Production/Picking at Supplier]
    F --> G[Shipment / Transit]
    G --> H[Goods Receipt at Buyer]
    H --> I[Inspection and Putaway]
    I --> J[Stock Available - Nettable]
    H --> K[Actual LT Captured: PO Date to Receipt Date]
    K --> L[Lead Time Recalculation Job]
    L --> M{Variance Threshold Exceeded?}
    M -- Yes --> N[Update Item-Supplier Planned LT]
    M -- No --> O[Retain Current Planned LT]
    N --> B
```

### Data Model Considerations

Most ERP systems store lead time at multiple levels of granularity, with more specific records overriding general ones:

- **Item Master Level**: A default/global lead time.
- **Supplier-Item (Source List/Info Record) Level**: Lead time specific to one supplier for one item — this is the most commonly used level in MRP runs (e.g., SAP's Purchasing Info Record `PLIFZ` field, Oracle's Approved Supplier List lead time).
- **Ship-To/Plant Level**: Adjusts for transit differences between distribution centers.
- **Quantity-Break Lead Time**: Some systems support tiered lead times (e.g., orders under 1,000 units ship in 5 days; over 1,000 units take 12 days).

### Worked Example

**Scenario**: A buyer orders a component with a requirement date of day 100.

- Planned lead time on item-supplier record: 12 days
- Historical actual lead times (last 8 POs): 11, 13, 12, 15, 11, 14, 12, 13 days

**Step 1 — Calculate mean actual lead time:**

$$\overline{LT} = \frac{11+13+12+15+11+14+12+13}{8} = 12.625\ days$$

**Step 2 — Calculate standard deviation:**

$$\sigma_{LT} \approx 1.41\ days$$

**Step 3 — MRP backward scheduling with updated lead time:**

$$Order\ Release\ Date = 100 - 12.625 \approx Day\ 87.4 \rightarrow Day\ 87$$

**Step 4 — Add safety time for 95% service level ($z = 1.65$):**

Additional buffer $\approx 1.65 \times 1.41 \approx 2.3\ days$, rounded to 2 days.

Final planned order release: **Day 85**.

This demonstrates why relying on a static 12-day lead time without variability adjustment would leave roughly a 40–50% chance of late receipt relative to the requirement date, assuming a roughly normal distribution of actual lead times [Inference — based on the empirical mean/median relationship in the small sample; actual distribution shape would require a larger sample to confirm].

### Configuration in Common ERP Systems

- **SAP S/4HANA**: Planned delivery time (`PLIFZ`) on the Purchasing Info Record or Material Master (MRP2 view); goods receipt processing time (`WEBAZ`) added separately; Vendor Evaluation (`ME6xx` transactions / Fiori apps) scores OTD and quality.
- **Oracle Fusion Cloud SCM**: Lead times maintained on the Approved Supplier List (ASL) and Item-Organization attributes; Supplier Quality Management app tracks scorecards.
- **Microsoft Dynamics 365 Supply Chain Management**: Vendor lead time on the Item coverage/default order settings; Vendor collaboration and Supplier rating features track delivery performance.
- **NetSuite**: Preferred Vendor lead time on item records; Supplier scorecards via saved searches or SuiteAnalytics.

Behavior of these fields, batch jobs, and standard scorecard calculations may vary by module configuration, patch/support-pack level, and localization settings, so implementation-specific validation against current vendor documentation is recommended.

### Common Pitfalls

- **Stale Lead Times**: Item-supplier records not refreshed after a supplier improves (or degrades) capacity, causing chronic early/late releases.
- **Averaging Across Order Types**: Blending rush-order and standard-order lead times into one average distorts MRP timing for both.
- **Ignoring Seasonality**: A supplier's lead time may spike during peak season; static annual averages hide this pattern.
- **Manual Lead Time Padding**: Buyers inflating lead times to "self-protect," which increases inventory and obscures true supplier performance from analytics.
- **No Distinction Between Quoted and Actual**: Relying solely on supplier-quoted lead time without validating against transactional history.

### Related Topics

- Safety Stock and Safety Time Calculation Methods
- Vendor Scorecards and Supplier Performance Management
- Purchasing Info Records and Source Lists
- MRP Nervousness and Planning Time Fences
- Approved Supplier List (ASL) Management
- Economic Order Quantity (EOQ) and Reorder Point Planning
- Supplier Collaboration Portals and EDI 856 (ASN) Integration
- Statistical Forecasting and Demand Variability Analysis