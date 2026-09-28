## Availability Checking and Order Promising

### Overview

Availability Checking and Order Promising is the set of logistics-facing capabilities that determine, at the moment of sales order entry, whether requested quantities can be fulfilled and by what date. This function — commonly abbreviated **ATP (Available to Promise)** — sits at the intersection of the Order-to-Cash and supply chain planning processes, translating inventory and production reality into a commitment a salesperson can confidently make to a customer.

### Key Points

- **ATP (Available to Promise)** checks current and future stock positions (on-hand inventory plus scheduled receipts) against existing demand commitments to determine what quantity is genuinely available to promise for a new order, at a given date, without robbing an already-committed order.
- **CTP (Capable to Promise)** extends ATP by also considering production capacity and material availability, answering "can we *make* this by the requested date" rather than only "do we *have* this in stock."
- The **availability check horizon** and **checking rule** configuration determine which supply elements (safety stock, planned orders, purchase requisitions, in-transit stock) count toward available quantity, materially changing how conservative or aggressive the promise is.
- **Backorder processing** re-evaluates previously confirmed but currently unfulfillable order quantities whenever new supply becomes available, re-allocating stock according to priority rules (e.g., order date, customer priority, contractual commitment).
- Global ATP (as opposed to single-plant/single-location ATP) checks availability across multiple warehouses, plants, or even the broader supply network, enabling smarter fulfillment sourcing decisions (e.g., shipping from a farther but stocked location rather than promising a late date from the primary location).

### ATP Calculation Logic

$$\text{ATP Quantity (Period } t\text{)} = \text{On-Hand Stock} + \sum(\text{Scheduled Receipts up to } t) - \sum(\text{Committed Demand up to } t)$$

Where committed demand includes confirmed sales orders, reservations, and — depending on configuration — safety stock that is deliberately excluded from what can be promised to protect against forecast error or emergency demand.

### Process Flow

```mermaid
flowchart TD
    A[Sales Order Line Entered - Requested Qty and Date] --> B[Checking Rule Determines Scope]
    B --> C[Check Against On-Hand Stock]
    B --> D[Check Against Scheduled Receipts - POs, Production Orders]
    B --> E[Check Against Existing Commitments - Open Orders, Reservations]
    C --> F[Calculate Available Quantity by Time Bucket]
    D --> F
    E --> F
    F --> G{Sufficient Quantity at Requested Date?}
    G -->|Yes| H[Order Line Confirmed - Full Quantity, Requested Date]
    G -->|No| I{Alternative Options Configured?}
    I -->|Partial Shipment Allowed| J[Confirm Available Qty Now, Remainder on Backorder]
    I -->|Delivery Date Shift Allowed| K[Propose Next Available Date for Full Quantity]
    I -->|Alternative Location/Plant Check| L[Check Availability at Other Sourcing Locations]
    I -->|No Alternatives| M[Reject or Flag for Manual Planning Review]
    L -->|Available Elsewhere| N[Confirm from Alternative Location]
    L -->|Not Available Anywhere| M
    J --> O[Order Confirmed with Split Delivery Schedule]
    K --> O
    N --> O
    H --> P[Confirmed Quantities Committed - Reduces Future ATP]
    O --> P
    P --> Q{New Supply Arrives - e.g., Production Complete, PO Received}
    Q --> R[Backorder Processing Re-Run]
    R --> S[Re-Allocate Available Stock per Priority Rules]
```

### ATP vs. CTP

| Attribute | ATP (Available to Promise) | CTP (Capable to Promise) |
| --- | --- | --- |
| What it checks | Existing/planned inventory and receipts | Inventory, receipts, AND production capacity/material for make-to-order items |
| Best suited for | Make-to-stock, distribution-heavy businesses | Make-to-order, configure-to-order, engineer-to-order businesses |
| Complexity | Moderate — primarily a supply/demand netting calculation | High — requires integration with production scheduling and capacity planning |
| Typical response | "Yes/no, and by what date, based on what already exists or is already planned" | "Yes/no, and by what date, based on what we could produce starting now" |

### Checking Rules and Scope Configuration

A **checking rule** (or "checking group" in some ERPs) defines exactly which supply and demand elements participate in the availability calculation:

| Element | Included in Conservative Checking Rule | Included in Aggressive Checking Rule |
| --- | --- | --- |
| On-hand unrestricted stock | Yes | Yes |
| Safety stock | No (protected buffer) | Sometimes, if oversold risk is accepted |
| Open purchase orders (confirmed) | Yes | Yes |
| Open purchase requisitions (unconfirmed) | No | Sometimes |
| Planned production orders | Depends on lead time confidence | Yes |
| Quality inspection stock | No (not yet released) | No (rarely included regardless) |
| Stock in transit | Yes, if tracked with reliable ETA | Yes |

Organizations often maintain multiple checking rules for different business scenarios — e.g., a strict rule for standard customer orders versus a more permissive rule for internal stock transfers, where the tolerance for being wrong differs.

### Backorder Processing Mechanics

When new supply becomes available (a production run completes, a delayed PO arrives), backorder processing re-runs the allocation logic across all previously unfulfilled or partially fulfilled demand:

**Common allocation priority rules:**

- **First-come, first-served**: earliest order date gets priority claim on newly available stock.
- **Customer priority/tier**: strategic or contractually-committed customers are allocated ahead of standard customers regardless of order date.
- **Order value/margin**: higher-value or higher-margin orders prioritized, a more commercially-driven (and sometimes contentious) allocation approach.
- **Delivery date proximity**: orders with the nearest requested delivery date prioritized to minimize overall customer-facing lateness.

$$\text{Backorder Quantity} = \text{Originally Requested Quantity} - \text{Quantity Confirmed at Order Entry}$$

### Example

A distributor has 800 units on hand of a product, plus a confirmed incoming purchase order of 500 units arriving in 10 days. Three customers place orders on the same day:

- Customer A orders 600 units, requested for immediate delivery.
- Customer B orders 400 units, requested for immediate delivery.
- Customer C orders 300 units, requested delivery in 14 days (after the incoming PO arrives).

**Immediate availability check (800 units on hand):**

- Customer A (600) checked first (assume first-come priority): confirmed in full — 600 units allocated, 200 remaining on-hand.
- Customer B (400) checked next: only 200 units remain on-hand; system confirms 200 units immediately and places 200 units on backorder, to be fulfilled once the incoming PO arrives.

**14-day horizon check for Customer C (300 units, requested in 14 days):**

- By day 14, the incoming PO (500 units, arriving day 10) will have been received. After netting: 500 units received minus Customer B's 200-unit backorder claim = 300 units available.
- Customer C's order for 300 units, requested at day 14, is fully confirmed against this future supply.

If a fourth customer, D, subsequently orders 100 units for the same day-14 window, the system would find the future ATP already fully consumed (300 units all claimed by B's backorder and C's order) and would either push Customer D's order to a later date once further supply is planned, or flag it for manual planning review — since simply confirming it would oversell the same physical incoming stock twice.

### Global ATP and Multi-Location Sourcing

- **Location substitution**: if the primary fulfillment location lacks stock, global ATP logic can check alternative plants/warehouses and propose sourcing from a location with available stock, potentially at a different (often higher) freight cost, requiring a business rule on when this tradeoff is acceptable.
- **Product substitution**: similarly, if the exact requested material is unavailable but a substitute (same specification, different SKU/batch/version) is in stock, some ATP configurations can propose the substitute automatically, subject to substitution rules maintained in the material master.
- **Rule-based ATP**: an advanced capability where sourcing/substitution decisions apply configurable business rules simultaneously (e.g., "prefer nearest location; if unavailable, allow substitute product; if still unavailable, allow partial shipment") rather than checking each option sequentially in isolation.

### Common Configuration and Process Pitfalls

- **Overly permissive checking rules causing chronic overselling**: including too many speculative supply elements (unconfirmed requisitions, forecasted-but-unplanned production) in the ATP calculation, leading to promises the business frequently cannot keep.
- **Stale or infrequent ATP recalculation**: if availability checks aren't triggered or refreshed frequently enough relative to order volume and inventory volatility, confirmed dates can become inaccurate almost immediately after being promised.
- **Safety stock leakage**: safety stock intended as a buffer against demand variability gradually becoming "available" through checking rule misconfiguration, eroding the very protection it was meant to provide.
- **Backorder allocation disputes**: when allocation priority rules aren't clearly documented or consistently applied, sales teams may perceive (accurately or not) that allocation is arbitrary or favoritism-driven, creating internal friction between sales and supply chain/operations functions.

### System Implementation Notes

- **SAP SD/MM (Standard ATP) and SAP APO/IBP (Advanced ATP)**: Standard SAP ATP uses checking rules and checking groups configured at the material master level; SAP's more advanced Global ATP (gATP), historically in APO and now integrated within SAP Integrated Business Planning (IBP), supports rule-based ATP, product substitution, and multi-location sourcing.
- **Oracle Fusion**: Global Order Promising (GOP) provides ATP and CTP capabilities, including supply chain-wide sourcing rules and capable-to-promise logic integrated with Oracle's supply planning modules.
- **Microsoft Dynamics 365**: Available-to-promise checks are handled through the Master Planning/Supply Chain Management module, factoring in on-hand inventory, purchase orders, and production orders against demand.
- **Dedicated supply chain planning platforms** (e.g., Blue Yonder, Kinaxis): Often provide more sophisticated, real-time, network-wide ATP/CTP capabilities than native ERP modules, particularly for complex multi-echelon distribution networks. [Inference: this comparative capability framing reflects common industry positioning of specialized planning platforms rather than a formally benchmarked comparison across every ERP configuration.]

### Conclusion

Availability Checking and Order Promising converts raw inventory and supply chain data into a specific, actionable commitment at the point of sale — the moment where customer expectations are set. The sophistication required (simple ATP versus full CTP with production capacity awareness) depends heavily on business model: make-to-stock distribution businesses can often rely on straightforward ATP logic, while make-to-order or configure-to-order manufacturers require capacity-aware CTP to make promises that reflect true production feasibility rather than only current stock position.

### Related Topics

- Backorder Processing and Allocation Priority Rules
- Global ATP and Rule-Based Sourcing/Substitution
- Capable to Promise (CTP) and Production Capacity Integration
- Safety Stock Policy and Buffer Management
- Supply Chain Planning Integration (APS/IBP Systems)
- Make-to-Stock vs. Make-to-Order Fulfillment Models
- Multi-Echelon Inventory and Location Substitution
- Demand Forecasting and Its Impact on ATP Accuracy