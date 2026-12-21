## Physical, Information and Financial Flows


### Overview

Every supply chain is sustained by three concurrent streams that move between organizations: **physical flows** (goods and materials), **information flows** (data and signals), and **financial flows** (money and credit). Supply chain performance depends on how well these three streams are synchronized. A shipment that arrives on time but cannot be invoiced, a payment released before goods are verified, or a forecast that reaches the supplier too late are all failures of synchronization rather than failures of any single stream.

This reference defines each flow, shows how the flows interact, and links each to the three-way trade-off between **cost**, **speed**, and **resilience**.

**Key Points**

- **Physical flow** is the forward and reverse movement and storage of goods, packaging, and equipment between nodes.
- **Information flow** is the exchange of orders, forecasts, inventory positions, shipment status, and master data between parties and systems.
- **Financial flow** is the movement of money, credit, and payment obligations, including invoices, payments, financing, and insurance.
- The flows have different directions, speeds, and failure modes. Physical flow moves mainly downstream (supplier to customer) with a reverse return path; information moves in both directions; financial flow moves mainly upstream (customer to supplier) as payment.
- Delays and distortions in one flow propagate into the others. Information delay inflates inventory (physical), and payment delay constrains supplier capacity (financial, then physical).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" font-family="sans-serif">
<title>Three Flows Between Supply Chain Tiers (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Three Flows Between Supply Chain Tiers (svg_diagram)</text>
<rect x="30" y="120" width="130" height="120" rx="10" fill="#f7fafc" stroke="#4a5568" stroke-width="2" />
<text x="95" y="185" text-anchor="middle" font-size="14" font-weight="bold">Supplier</text>
<rect x="285" y="120" width="130" height="120" rx="10" fill="#f7fafc" stroke="#4a5568" stroke-width="2" />
<text x="350" y="185" text-anchor="middle" font-size="14" font-weight="bold">Manufacturer</text>
<rect x="540" y="120" width="130" height="120" rx="10" fill="#f7fafc" stroke="#4a5568" stroke-width="2" />
<text x="605" y="185" text-anchor="middle" font-size="14" font-weight="bold">Customer</text>
<line x1="160" y1="140" x2="283" y2="140" stroke="#2f855a" stroke-width="3" marker-end="url(#arrG)" />
<line x1="415" y1="140" x2="538" y2="140" stroke="#2f855a" stroke-width="3" marker-end="url(#arrG)" />
<text x="222" y="132" text-anchor="middle" font-size="11" fill="#2f855a">Goods</text>
<text x="477" y="132" text-anchor="middle" font-size="11" fill="#2f855a">Goods</text>
<line x1="283" y1="180" x2="162" y2="180" stroke="#2b6cb0" stroke-width="3" marker-end="url(#arrB)" />
<line x1="162" y1="190" x2="283" y2="190" stroke="#2b6cb0" stroke-width="3" marker-end="url(#arrB)" />
<line x1="538" y1="180" x2="417" y2="180" stroke="#2b6cb0" stroke-width="3" marker-end="url(#arrB)" />
<line x1="417" y1="190" x2="538" y2="190" stroke="#2b6cb0" stroke-width="3" marker-end="url(#arrB)" />
<text x="222" y="173" text-anchor="middle" font-size="11" fill="#2b6cb0">Orders / status</text>
<text x="477" y="173" text-anchor="middle" font-size="11" fill="#2b6cb0">Orders / status</text>
<line x1="283" y1="225" x2="162" y2="225" stroke="#c05621" stroke-width="3" marker-end="url(#arrO)" />
<line x1="538" y1="225" x2="417" y2="225" stroke="#c05621" stroke-width="3" marker-end="url(#arrO)" />
<text x="222" y="245" text-anchor="middle" font-size="11" fill="#c05621">Payment</text>
<text x="477" y="245" text-anchor="middle" font-size="11" fill="#c05621">Payment</text>
<rect x="150" y="290" width="14" height="14" fill="#2f855a" /><text x="172" y="302" font-size="12">Physical (mainly downstream)</text>
<rect x="340" y="290" width="14" height="14" fill="#2b6cb0" /><text x="362" y="302" font-size="12">Information (bidirectional)</text>
<rect x="530" y="290" width="14" height="14" fill="#c05621" /><text x="552" y="302" font-size="12">Financial (mainly upstream)</text>
</svg>

### Physical Flow

Physical flow covers everything tangible that moves or rests in the network.

**Components**

- **Materials and components**: raw materials, parts, and work-in-process moving through production.
- **Finished goods**: products moving from plants to distribution centers, retailers, and end customers.
- **Returnable assets**: pallets, containers, reusable packaging, and equipment that must flow back.
- **Reverse flow**: returns, repairs, remanufacturing, recycling, and disposal.

**Physical Flow Activities**

| Activity | Description | Typical Metric |
| --- | --- | --- |
| Transport | Movement between nodes by road, rail, sea, air, pipeline, or intermodal combinations | Cost per ton-km, on-time delivery |
| Warehousing and handling | Receiving, storage, picking, packing, cross-docking | Cost per unit handled, dock-to-stock time |
| Inventory holding | Raw material, work-in-process, finished goods, safety stock | Inventory turns, days of supply |
| Packaging and unitization | Protection and handling efficiency | Damage rate, cube utilization |
| Reverse logistics | Return processing and recovery | Return cycle time, recovery rate |

**Physical Flow Timing Components**

Total physical lead time is the sum of the stages a unit passes through:

$$L = L_{supplier} + L_{transit} + L_{handling} + L_{buffer}$$

where $L_{buffer}$ is the waiting time introduced by queues, customs holds, and consolidation windows. Lead time variability, not only its mean, drives safety stock requirements.

### Information Flow

Information flow carries the data that lets parties decide and act. It travels in both directions and ranges from strategic signals (forecasts) to transactional events (a gate scan).

**Categories of Information**

| Category | Examples | Direction |
| --- | --- | --- |
| Demand information | Point-of-sale data, forecasts, orders, promotions calendars | Downstream to upstream |
| Supply information | Capacity, lead times, availability, advance shipping notices | Upstream to downstream |
| Execution information | Shipment tracking, proof of delivery, warehouse events | Both |
| Master data | Product, location, partner, and unit-of-measure records | Shared |
| Planning information | Production plans, replenishment plans, constraints | Both |
| Compliance information | Customs declarations, certificates of origin, safety documents | Both |

**Common Carriers of Information**

- **Electronic Data Interchange (EDI)**: structured, standardized messages (for example purchase orders, invoices, advance shipping notices) exchanged between trading partners. Message standards such as ANSI X12 and UN/EDIFACT are widely used.
- **Application Programming Interfaces (APIs)**: real-time request and response integrations between systems.
- **Visibility platforms and control towers**: aggregate status data from carriers, ports, and warehouses into a single view.
- **Identification and sensing technologies**: barcodes, RFID, GPS telematics, and IoT sensors that generate event data from the physical flow.
- **Enterprise systems**: ERP, TMS (transport management), WMS (warehouse management), and planning systems that store and process the data.

**Information Quality Dimensions**

| Dimension | Meaning | Failure Consequence |
| --- | --- | --- |
| Timeliness | Data arrives soon enough to act on | Late replenishment, missed delivery windows |
| Accuracy | Data reflects reality | Phantom inventory, misrouted shipments |
| Completeness | All required fields and events are present | Customs delays, failed matching |
| Consistency | Same entity is described identically across systems | Duplicate records, reconciliation effort |
| Visibility | Relevant parties can see the data | Reactive rather than proactive decisions |

**The Bullwhip Effect**

The bullwhip effect is the amplification of demand variability as orders move upstream from retailer to manufacturer to supplier. It is driven by demand signal processing, order batching, price fluctuations, and rationing behavior. Sharing end-customer demand data upstream reduces the distortion. A common stylized expression for the ratio of order variance to demand variance for a simple order-up-to policy with moving-average forecasting is

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

where $L$ is the replenishment lead time, $p$ is the number of periods in the moving average, $q$ is the order quantity, and $D$ is demand. This result comes from a specific model with stated assumptions (stationary demand, a particular forecasting and ordering policy). Real systems deviate from it, so it should be read as an illustration of the mechanism rather than a prediction.

### Financial Flow

Financial flow is the movement of money and credit that compensates parties for goods and services and funds the operations that keep goods moving.

**Components**

- **Payments**: transfers from buyers to sellers, including freight payments to carriers.
- **Invoicing and settlement**: issuing, matching, approving, and reconciling invoices.
- **Credit and payment terms**: agreed delays between delivery and payment (for example net 30 or net 60).
- **Financing**: working capital loans, factoring, reverse factoring (supply chain finance), and trade finance instruments.
- **Risk transfer**: insurance, letters of credit, and currency hedging.
- **Duties, taxes, and fees**: customs duties, tariffs, port charges, and surcharges.

**Common Trade Finance and Payment Instruments**

| Instrument | Purpose | Main Risk Addressed |
| --- | --- | --- |
| Open account | Buyer pays after receipt, per terms | Seller carries credit risk |
| Letter of credit | Bank guarantees payment against compliant documents | Non-payment and document risk |
| Documentary collection | Banks pass documents against payment or acceptance | Control of goods title |
| Advance payment | Buyer pays before shipment | Buyer carries performance risk |
| Factoring | Seller sells receivables to a financier for early cash | Seller liquidity |
| Reverse factoring | Buyer-approved invoices are financed at the buyer's credit rating | Supplier liquidity at lower cost |
| Cargo insurance | Compensates loss or damage in transit | Physical loss |

**Cash-to-Cash Cycle**

The cash-to-cash (cash conversion) cycle measures how long cash is tied up in operations:

$$CCC = DIO + DSO - DPO$$

where $DIO$ is days inventory outstanding, $DSO$ is days sales outstanding, and $DPO$ is days payable outstanding. A firm shortens the cycle by reducing inventory days, collecting faster, or paying suppliers later. Extending $DPO$ improves the buyer's cycle but shifts financing burden to suppliers, which can weaken supplier resilience.

### How the Three Flows Interact

The flows are coupled through documents and events. A single order triggers a chain across all three.

**Order-to-Cash and Procure-to-Pay Sequence**

| Step | Physical Event | Information Event | Financial Event |
| --- | --- | --- | --- |
| 1 | None | Purchase order issued | Credit check, commitment |
| 2 | Goods picked and packed | Advance shipping notice sent | None |
| 3 | Goods in transit | Tracking events | Freight accrual, possible insurance |
| 4 | Goods received | Goods receipt posted | Liability recognized |
| 5 | None | Invoice issued, three-way match | Invoice approved |
| 6 | None | Payment advice | Payment executed |
| 7 | Possible return | Return authorization | Credit note or refund |

**Three-Way Match**

Accounts payable commonly compares three documents before releasing payment: the **purchase order** (what was ordered), the **goods receipt** (what physically arrived), and the **invoice** (what is being billed). Mismatches on quantity or price block payment until resolved. This control links the physical, information, and financial flows directly.

```mermaid
sequenceDiagram
    participant B as Buyer
    participant S as Supplier
    participant C as Carrier
    participant F as Bank
    B->>S: Purchase order (information)
    S->>B: Order confirmation (information)
    S->>C: Shipment booking (information)
    C->>B: Goods delivered (physical)
    C->>S: Proof of delivery (information)
    S->>B: Invoice (information)
    B->>B: Three-way match (PO, receipt, invoice)
    B->>F: Payment instruction (financial)
    F->>S: Funds transferred (financial)
```

### Synchronization Failures and Their Effects

| Failure Pattern | Flow Affected | Typical Consequence |
| --- | --- | --- |
| Late or inaccurate demand signal | Information | Excess stock or stockouts, bullwhip amplification |
| Missing advance shipping notice | Information | Slow receiving, dock congestion |
| Shipment without customs data | Information to physical | Border hold, demurrage charges |
| Invoice and receipt mismatch | Information to financial | Delayed payment, supplier dispute |
| Extended payment terms imposed on suppliers | Financial to physical | Supplier cash shortage, reduced capacity or quality |
| Payment released before goods verified | Financial | Loss exposure on non-delivery or damage |
| Poor inventory record accuracy | Information to physical | Phantom stock, failed order fulfillment |

### Cost–Speed–Resilience Trade-Offs Across the Flows

Each flow offers levers that move the three objectives in different directions.

| Flow | Cost Lever | Speed Lever | Resilience Lever |
| --- | --- | --- | --- |
| Physical | Consolidation, slower modes, centralized stock | Faster modes, forward stock positions | Safety stock, multiple routes and nodes |
| Information | Batch processing, manual exchange | Real-time APIs, automated event capture | Redundant data channels, shared visibility, early warning |
| Financial | Longer payment terms, minimal insurance | Instant payment, early-payment programs | Supplier financing, insurance, hedging, liquidity buffers |

**Key Points**

- **Information is often the cheapest way to buy speed and resilience.** Better visibility can reduce safety stock and expediting, substituting data for inventory. The investment cost in systems and integration is real and varies widely by context.
- **Financial terms are a hidden resilience variable.** Aggressive payment terms improve the buyer's working capital but can push financially fragile suppliers toward failure, which creates upstream supply risk.
- **Speed in the physical flow is constrained by speed in the other two.** Express transport gains little if customs data, release approvals, or payment authorization are slow.
- **Each flow has its own single points of failure.** Examples include a port closure (physical), a system outage or cyberattack (information), and a bank or credit line failure (financial). Resilient designs identify these separately.

### Worked Example: Value of Faster Payment Versus Longer Terms

A buyer purchases $500,000 of goods per month from a supplier. The buyer is considering extending payment terms from 30 to 60 days. The supplier would otherwise finance the extra 30 days of receivables at an annual borrowing rate of 12 percent.

**Supplier financing cost of the extra 30 days**

$$C_{fin} = A \cdot r \cdot \frac{d}{365}$$

with $A$ the invoice amount, $r$ the annual rate, and $d$ the added days.

$$C_{fin} = 500000 \times 0.12 \times \frac{30}{365} \approx 4932$$

**Buyer benefit of the extra 30 days**

If the buyer's own cost of capital is 6 percent, the buyer's benefit on the same amount is

$$B = 500000 \times 0.06 \times \frac{30}{365} \approx 2466$$

**Output**

| Party | Annual Rate | Monthly Effect of 30 Extra Days |
| --- | --- | --- |
| Buyer (benefit) | 6% | +$2,466 |
| Supplier (cost) | 12% | -$4,932 |

**Conclusion**

Under these assumed figures the extension destroys net value across the chain (the supplier's cost exceeds the buyer's benefit by about $2,466 per month). Reverse factoring, which lets the supplier borrow at closer to the buyer's rate, can recover value because the same 30 days then costs roughly the lower rate. The figures are hypothetical and illustrate the method, not market rates.

### Calculation Sketch in Code

```python
def financing_cost(amount, annual_rate, days):
    return amount * annual_rate * days / 365

invoice = 500_000
extra_days = 30

buyer_benefit = financing_cost(invoice, 0.06, extra_days)
supplier_cost_open = financing_cost(invoice, 0.12, extra_days)
supplier_cost_reverse = financing_cost(invoice, 0.06, extra_days)

print(f"Buyer benefit:                 {buyer_benefit:,.0f}")
print(f"Supplier cost (own credit):    {supplier_cost_open:,.0f}")
print(f"Supplier cost (reverse factor): {supplier_cost_reverse:,.0f}")
print(f"Net chain effect (own credit):  {buyer_benefit - supplier_cost_open:,.0f}")
print(f"Net chain effect (reverse):     {buyer_benefit - supplier_cost_reverse:,.0f}")
```

**Output**

```text
Buyer benefit:                 2,466
Supplier cost (own credit):    4,932
Supplier cost (reverse factor): 2,466
Net chain effect (own credit):  -2,466
Net chain effect (reverse):     0
```

Reverse factoring programs typically involve program fees and eligibility conditions, so the real net effect depends on contract terms.

### Worked Example: Information Visibility Replacing Safety Stock

Safety stock for a normally distributed demand over a variable lead time is commonly approximated by

$$SS = z \cdot \sqrt{L \cdot \sigma_D^2 + D^2 \cdot \sigma_L^2}$$

where $z$ is the service-level factor, $L$ is mean lead time, $\sigma_D$ is the standard deviation of demand per period, $D$ is mean demand per period, and $\sigma_L$ is the standard deviation of lead time. This formula assumes independent, normally distributed demand and lead time.

**Assumed inputs (illustrative)**

| Parameter | Before Visibility | After Visibility |
| --- | --- | --- |
| Service-level factor $z$ | 1.65 (about 95%) | 1.65 |
| Mean lead time $L$ (days) | 10 | 10 |
| Demand std. deviation $\sigma_D$ (units/day) | 20 | 20 |
| Mean demand $D$ (units/day) | 100 | 100 |
| Lead time std. deviation $\sigma_L$ (days) | 3 | 1.5 |

**Calculation**

Before: $SS = 1.65 \times \sqrt{10 \times 400 + 10000 \times 9} = 1.65 \times \sqrt{94000} \approx 506$ units.

After: $SS = 1.65 \times \sqrt{10 \times 400 + 10000 \times 2.25} = 1.65 \times \sqrt{26500} \approx 269$ units.

**Output**

| Scenario | Safety Stock (units) |
| --- | --- |
| Before visibility | 506 |
| After visibility | 269 |

**Conclusion**

Reducing lead time variability from 3 to 1.5 days through better shipment visibility and proactive exception handling cuts required safety stock by roughly 47 percent in this model. Whether the variability reduction is achievable depends on whether visibility leads to corrective action, not only to observation.

### Integration Technologies and Architecture

A common architecture links the three flows through shared events and master data.

```mermaid
flowchart TD
    subgraph Physical
        P1[Supplier Dock] --> P2[Carrier Network] --> P3[Warehouse] --> P4[Customer]
    end
    subgraph Information
        I1[ERP] <--> I2[TMS / WMS]
        I2 <--> I3[Visibility Platform]
        I3 <--> I4[Partner EDI / API Gateway]
    end
    subgraph Financial
        F1[Accounts Payable] --> F2[Payment Gateway / Bank]
        F3[Accounts Receivable] --> F4[Cash Management]
    end
    P2 -- Tracking events --> I3
    P3 -- Receipt scans --> I2
    I2 -- Goods receipt --> F1
    I1 -- Invoice and match --> F1
    F2 -- Payment confirmation --> I4
```

**Design Principles**

1. **Event-driven capture**: generate information at the moment a physical event occurs (scan, gate, delivery) rather than in later batches.
2. **Single source of truth for master data**: consistent product, location, and partner identifiers across ERP, TMS, WMS, and partner systems.
3. **Automated matching**: automate reconciliation of orders, receipts, and invoices to shorten the financial cycle and reduce disputes.
4. **Standards-based exchange**: use established message standards and identifiers to reduce per-partner integration cost.
5. **Security and access control**: protect data exchange against tampering and outage, because information flow failure can halt physical and financial flows.

### Performance Metrics by Flow

| Flow | Example Metrics |
| --- | --- |
| Physical | On-time in-full (OTIF), perfect order rate, inventory turns, lead time and its variability, damage rate |
| Information | Forecast accuracy, inventory record accuracy, data latency, EDI/API transaction success rate, shipment visibility coverage |
| Financial | Cash-to-cash cycle, days payable and sales outstanding, invoice dispute rate, first-pass invoice match rate, supplier financing availability |

Metric definitions vary between organizations. Comparisons between firms should confirm that the same boundaries and calculation rules are used.

### Common Misconceptions

- **"Supply chain flow means goods movement."** Goods movement is only one of three flows, and the other two often determine whether goods move on time.
- **"More data automatically improves performance."** Data improves outcomes only when it is accurate, timely, and tied to decisions or automated actions.
- **"Financial flow is an accounting concern outside logistics."** Payment terms, financing, and insurance directly affect supplier capacity, carrier service, and the ability to recover from disruption.
- **"Faster payment is always better for the buyer."** Early payment reduces the buyer's cash but can secure discounts or supplier stability. The right choice depends on relative costs of capital and supplier risk.

### Conclusion

Physical, information, and financial flows are three interlocking streams that together define how a supply chain operates. Physical flow delivers value, information flow coordinates it, and financial flow funds and compensates it. Optimizing one stream in isolation tends to shift cost or risk into another, so robust cost–speed–resilience decisions evaluate all three together. In particular, information investments can substitute for physical buffers, and financial terms can either strengthen or quietly erode supplier resilience.

**Related Topics**

- Bullwhip effect measurement and mitigation
- Visibility platforms and supply chain control towers
- EDI standards and API-based partner integration
- Supply chain finance, reverse factoring, and dynamic discounting
- Working capital optimization and the cash-to-cash cycle
- Safety stock and service-level modeling
- Trade documentation, incoterms, and customs data flows
- Reverse logistics flows and returns accounting