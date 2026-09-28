## Make to Order

### Definition and Core Concept

Make to Order (MTO) is a production strategy in which manufacturing does not begin until a confirmed customer sales order is received. The customer order triggers the release of production, procurement, and assembly activities for that specific quantity, rather than drawing from pre-built finished-goods inventory.

The **customer order decoupling point (CODP)** in MTO sits upstream of fabrication/production — typically at the raw material or component stock level. Everything from fabrication through final assembly and shipment is order-driven; only raw materials and, in some configurations, common components are held in stock ahead of the order.

### Position in the Manufacturing Strategy Spectrum

| Strategy | CODP Location | Upstream of CODP | Downstream of CODP |
| --- | --- | --- | --- |
| Make to Stock (MTS) | After finished goods | Forecast | Customer order (pick/ship) |
| Assemble to Order (ATO) | Before final assembly | Forecast | Customer order |
| **Make to Order (MTO)** | **Before fabrication** | **Forecast (raw materials only, often)** | **Customer order** |
| Engineer to Order (ETO) | Before design | Nothing (no standard BOM) | Customer order |

MTO occupies the middle-to-upstream position: raw materials may still be forecast-driven and stocked (to avoid procurement lead time stacking on top of production lead time), but conversion of those materials into components, subassemblies, and finished product does not occur until an order exists.

### Distinguishing MTO from ETO

MTO is frequently confused with Engineer to Order but is materially different:

- **MTO** uses a **standard, pre-existing BOM and routing**. The product design is fixed; only the timing of production is order-triggered. Configuration options may exist (dimensions, materials, finishes) within a defined engineering envelope.
- **ETO** requires **new design or engineering work** for each order — BOM and routing do not exist until the engineering phase for that order is complete.

**[Inference]** In practice, many ERP implementations treat MTO and configure-to-order/light-ETO as a continuum rather than discrete categories, since some MTO orders require minor engineering changes (e.g., cut-to-length, custom labeling) that blur the line.

### When MTO Is the Appropriate Strategy

MTO is typically selected when:

- **Product variety is high** and forecasting at the finished-item level is impractical or inaccurate (too many SKU/configuration combinations).
- **Customer lead-time tolerance is longer** than the production cycle time — customers accept a wait in exchange for customization, lower inventory risk, or lower price (no forecast risk premium).
- **Product value is high and/or perishable/obsolescence-prone** — holding finished goods inventory carries excessive cost or risk (e.g., specialized industrial equipment, perishable customized food products, high-value low-volume electronics).
- **Demand is intermittent or lumpy**, making statistical forecasting unreliable at the SKU level.
- **Low volume, high mix** production characterizes the business (job shops, capital equipment, specialty machinery).

Typical industries: capital equipment manufacturing, custom furniture, specialty chemicals (batch-order), aerospace components (non-ETO tiers), industrial machinery, print-on-demand/promotional goods.

### MRP Mechanics Under MTO

1. **Sales order entry** creates a firm demand record directly against the finished item — this is the primary driver of the MPS in MTO, with little or no independent forecast at the finished-goods level (forecast may still exist for raw material planning).
2. **Sales order account assignment**: many ERP systems (e.g., SAP strategy groups 20/50/type series in the 20s and 50s range) link the planned/production order directly to the sales order line item, creating **individual (segregated) stock** — inventory and WIP tied specifically to that sales order and not fungible with other orders' stock.
3. **MRP explosion** is triggered per sales order (or in a batch run that nets all open sales orders), exploding through the BOM to generate dependent demand at each level, net of any stock specifically earmarked to that order.
4. **Backward scheduling** from the requested delivery date determines the required start dates for production and procurement, using the **cumulative lead time**:

$$\text{Cumulative Lead Time} = LT_{\text{procurement}} + LT_{\text{fabrication}} + LT_{\text{subassembly}} + LT_{\text{final assembly}} + LT_{\text{test/pack}}$$

5. If the customer's requested date is shorter than the cumulative lead time, the system flags an exception (or the order-promising/ATP-CTP logic must quote a later date or recommend expediting).

```mermaid
flowchart LR
    A[Sales Order Received] --> B[MRP Explosion vs Sales Order]
    B --> C[Net Requirements per BOM Level]
    C --> D[Planned Orders: Purchase Req / Production Order]
    D --> E[Backward Scheduling from Requested Date]
    E --> F{Cumulative Lead Time <= Requested Date?}
    F -- Yes --> G[Confirm Delivery Date]
    F -- No --> H[Exception: Expedite or Renegotiate Date]
```

### Available-to-Promise vs Capable-to-Promise

MTO environments rely heavily on order promising logic beyond simple inventory-based ATP:

- **ATP (Available to Promise)**: Checks uncommitted inventory and scheduled receipts against the requested date — of limited use in pure MTO since finished stock rarely exists.
- **CTP (Capable to Promise)**: Checks not just material availability but also **production capacity** (machine/labor hours available in the routing's work centers) across the planning horizon, simulating whether the order can actually be built by the requested date given current shop load.

$$\text{CTP Feasible} \iff \text{Capacity}_{wc,t} \geq \text{Load}_{wc,t} \; \forall \; (wc, t) \in \text{Routing Horizon}$$

where $wc$ indexes work centers and $t$ indexes time buckets across the routing's scheduled operations.

### Item Master and BOM/Routing Configuration in ERP

- **Planning strategy / strategy group**: Configured for sales-order-driven, individual/segregated requirements (e.g., SAP strategy 20 – "Make-to-order production," or 50 for sales-order-related planning without inventory management complexity, depending on variant).
- **Lot sizing**: Typically **lot-for-lot (LFL/L4L)** — order exactly the quantity needed for the specific sales order, since holding excess against a customer-specific order provides no benefit and increases obsolescence risk.
- **Special stock indicator**: Marks inventory and WIP as sales-order stock, segregating it in inventory reporting and preventing consumption by unrelated demand.
- **BOM**: May be a standard BOM with configurable options (variant configuration / super BOM with characteristics and dependencies) or a straightforward single BOM if the product has limited variability.
- **Routing**: Standard routing exists in advance; operation sequencing, setup, and run times are used for CTP calculations and detailed scheduling.

**[Inference]** Field names and screen paths differ across ERP platforms (SAP S/4HANA, Oracle Fusion Cloud SCM, Microsoft Dynamics 365, Infor CloudSuite, Epicor); the underlying planning logic (sales-order-triggered explosion, lot-for-lot sizing, segregated stock) is broadly consistent.

### Advantages

- **Minimal finished-goods inventory** — capital is not tied up in speculative stock; obsolescence risk on finished goods is eliminated.
- **High customization capability** — supports configured, engineered-within-standard-envelope, or made-to-spec products.
- **No forecast error exposure at the finished-item level** — production quantity always matches actual demand exactly (assuming no order cancellation).
- **Lower finished-goods carrying cost and reduced markdown/write-off risk.**

### Disadvantages and Risks

- **Longer customer lead time** — customers must wait the cumulative production lead time, which can be a competitive disadvantage against MTS competitors.
- **Production leveling is harder** — order arrival is inherently lumpy, creating peaks and troughs in shop load unless buffered by backlog management or capacity flexing.
- **Higher per-unit cost potential** — shorter, more frequent, more varied production runs reduce opportunities for economies of scale versus MTS.
- **Order promising complexity** — requires robust CTP/ATP logic; inaccurate promising leads to missed delivery dates and customer dissatisfaction.
- **Raw material forecast risk remains** — if raw materials/long-lead-time components are stocked ahead of orders (common to compress overall lead time), that portion of the supply chain still carries forecast risk.

### Key Performance Indicators

- **On-time delivery (OTD) rate**: percentage of orders shipped by the confirmed/promised date.
- **Order lead time / cycle time**: elapsed time from order receipt to shipment.
- **Backlog / order book depth**: volume of confirmed but unshipped orders, often expressed in weeks of capacity.
- **Capacity utilization**: $\dfrac{\text{Actual Load Hours}}{\text{Available Capacity Hours}} \times 100\%$
- **Quote-to-cash cycle time** and **schedule adherence** (percentage of production orders completed on their originally scheduled date).

### Worked Example

A custom industrial pump has the following routing and cumulative lead times: raw material procurement 3 weeks, fabrication 2 weeks, subassembly 1 week, final assembly and test 1 week — cumulative lead time of 7 weeks.

$$\text{Cumulative LT} = 3 + 2 + 1 + 1 = 7 \text{ weeks}$$

A customer requests delivery in 5 weeks. Since $5 < 7$, standard promising fails the feasibility check. Two responses are possible under MRP/CTP logic:

1. **Quote a later date**: promise week 7 (or later, net of current shop load from CTP).
2. **Compress lead time**: if raw materials for this pump family are pre-stocked (a hybrid MTO/MTS-on-raw-material approach), cumulative lead time drops to 4 weeks (2+1+1), which fits the 5-week request — this is a common lead-time-reduction technique in MTO environments.

### Hybrid Strategies

- **MTO with stocked raw materials/long-lead components**: The most common real-world MTO implementation — commodity or long-lead-time raw materials are forecast and stocked (MTS logic) specifically to shorten the customer-facing cumulative lead time, while conversion remains order-triggered.
- **MTO with modular/common subassemblies**: Blurs into ATO when common subassemblies are pre-built to forecast and only final configuration/assembly is order-triggered.
- **Configure-to-Order (CTO)**: A variant of MTO using variant configuration (super BOM with selectable characteristics) to manage high product variability without full ETO engineering effort per order.

### Common Pitfalls

- Applying lot-for-lot sizing logic to raw materials shared across multiple MTO orders, causing excessive small purchase orders and losing volume discounts.
- Failing to segregate sales-order stock correctly, leading to one customer's order consuming inventory or capacity reserved for another.
- Quoting delivery dates from static average lead times rather than dynamic CTP against actual current shop load, causing chronic late delivery.
- Neglecting to forecast and stock long-lead-time raw materials/components, causing the cumulative lead time to exceed acceptable customer wait times across the entire order book.

**Next Steps**

- Assemble to Order (ATO)
- Engineer to Order (ETO)
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) Logic
- Variant Configuration and Super BOMs
- Backward Scheduling and Cumulative Lead Time Management
- Sales Order Segregated (Individual) Stock Management
- Finite vs Infinite Capacity Scheduling
- Customer Order Decoupling Point (CODP) Strategy Selection