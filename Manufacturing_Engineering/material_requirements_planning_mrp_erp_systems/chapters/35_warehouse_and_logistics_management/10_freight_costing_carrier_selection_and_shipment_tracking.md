## Freight Costing, Carrier Selection, and Shipment Tracking


### Overview

Freight costing, carrier selection, and shipment tracking form the financial and operational decision layer that determines how goods physically move between nodes in a supply chain and how that movement is costed, contracted, and monitored. While Transportation Management System Integration covers the systems architecture connecting TMS to ERP/MRP, this topic focuses on the underlying business logic: how freight costs are calculated and allocated, how carriers are evaluated and chosen for a given shipment, and how shipment status is tracked and reconciled through to financial settlement. These processes directly affect landed cost calculations feeding into MRP (for inbound materials) and customer-facing delivery commitments (for outbound orders).

### Freight Costing Fundamentals

**Rate Structures**:

- **Flat/Fixed Rate**: A set price per shipment regardless of weight/distance variation within a defined range — common for simple parcel or short-haul contracts.
- **Weight-Based Rate**: Cost scales with shipment weight, often in tiered weight breaks (e.g., 0–500 lbs, 501–1000 lbs) where crossing a break can lower the per-unit rate.
- **Distance-Based Rate**: Cost scales with mileage or zone (common in parcel carrier zone-based pricing).
- **Class-Based Rate (LTL)**: Less-Than-Truckload freight is priced using the **NMFC (National Motor Freight Classification)** system, which assigns a freight class (typically 50 to 500) based on density, stowability, handling, and liability. Lower class numbers generally indicate denser, easier-to-handle freight and lower rates.
- **Contract/Negotiated Rate**: Rates negotiated directly with a carrier, often with volume commitments, fuel surcharge terms, and accessorial fee schedules defined in the contract.
- **Spot Rate**: Market-based rate obtained on-demand for a specific shipment, typically used when contracted capacity is unavailable or for non-recurring shipments.

**Cost Components Beyond Base Rate**:

- **Fuel surcharge**: Variable component tied to a fuel price index, adjusted periodically (often weekly).
- **Accessorial charges**: Additional fees for services beyond standard pickup/delivery — liftgate service, inside delivery, detention (see Yard and Dock Management), residential delivery, hazmat handling.
- **Dimensional weight (DIM) pricing**: Parcel carriers charge based on the greater of actual weight or calculated dimensional weight, computed as:

$$DIM\ Weight = \frac{L \times W \times H}{DIM\ Factor}$$

Where $L$, $W$, $H$ are package dimensions (typically in inches) and the DIM factor is a carrier-specified divisor (commonly 139 for domestic US parcel, though this varies by carrier and service level and should be verified against current carrier rate documentation).

**Landed Cost Integration**:

- For inbound shipments, freight cost is often capitalized into inventory value as part of **landed cost** — the total cost to get a unit of inventory into a usable, in-stock condition, including freight, duties, insurance, and handling.

$$Landed\ Cost\ per\ Unit = \frac{Product\ Cost + Freight + Duties + Insurance + Handling}{Units\ Received}$$

This landed cost figure feeds into ERP inventory valuation and, indirectly, into MRP cost-based lot-sizing or make-vs-buy decisions where total delivered cost (not just unit purchase price) matters.

### Carrier Selection Process

```mermaid
flowchart TD
    A[Shipment requirement identified: weight, dimensions, origin/destination, service level] --> B[Determine mode: parcel, LTL, FTL, intermodal, air, ocean]
    B --> C[Rate shop across eligible carriers]
    C --> D{Contracted carrier available & meets SLA?}
    D -->|Yes| E[Select contracted carrier at negotiated rate]
    D -->|No / capacity constrained| F[Evaluate spot market rates]
    F --> G[Select carrier based on cost/service/reliability tradeoff]
    E --> H[Generate load tender / booking]
    G --> H
    H --> I{Carrier accepts tender?}
    I -->|No| F
    I -->|Yes| J[Shipment scheduled and dispatched]
```

**Key Selection Criteria**:

- **Cost**: Base rate plus applicable accessorials and fuel surcharge.
- **Transit time / service level**: Required delivery date vs. carrier's standard or expedited transit offering.
- **Carrier reliability/performance history**: On-time percentage, damage/claims rate, from carrier scorecard data.
- **Capacity availability**: Especially relevant during peak seasons or capacity-constrained modes (e.g., reefer trucking during produce season).
- **Mode suitability**: Freight characteristics (weight, hazmat class, temperature sensitivity, urgency) determine which modes are viable candidates before cost comparison even begins.
- **Compliance requirements**: Some freight (hazmat, oversized, international) restricts the eligible carrier pool to those holding appropriate certifications/authority.

### Mode Selection Overview

| Mode | Typical Use Case | Relative Cost | Relative Transit Time |
| --- | --- | --- | --- |
| Parcel | Small packages, e-commerce | Higher per lb | Fast |
| LTL (Less-Than-Truckload) | Palletized freight not filling a full trailer | Moderate | Moderate |
| FTL (Full Truckload) | Large volume shipments filling a trailer | Lower per unit at volume | Moderate |
| Intermodal (rail + truck) | Long-haul, non-urgent, cost-sensitive freight | Lower | Slower |
| Air Freight | Urgent, high-value, or time-critical shipments | Highest | Fastest |
| Ocean Freight | International, large-volume, non-urgent | Lowest per unit | Slowest |

### Rate Shopping and Optimization Logic

Rate shopping engines (within TMS or standalone rating tools) typically evaluate a shipment against multiple carrier rate tables simultaneously, applying a cost function that may weight service level alongside pure cost:

$$Score_c = w_1 \cdot Cost_c + w_2 \cdot TransitTime_c + w_3 \cdot (1 - OnTimeRate_c)$$

Where $w_1$, $w_2$, $w_3$ are configurable weighting factors reflecting business priority (cost minimization vs. service reliability), and the carrier $c$ with the lowest (or optimal) composite score is selected. [Inference: exact scoring formulas and weighting default values are highly implementation-specific and vary by TMS vendor configuration; the formula above represents a generalized pattern rather than a documented standard.]

### Shipment Tracking Mechanisms

- **Milestone-based tracking**: Carrier or TMS sends discrete status updates at key events (picked up, in-transit, out-for-delivery, delivered), often via EDI 214 or carrier API webhooks.
- **Real-time GPS tracking**: For FTL/dedicated fleets, continuous location pings provide granular in-transit visibility, often integrated via telematics providers or carrier-provided tracking APIs.
- **Proof of Delivery (POD)**: Captured at delivery — signature, photo, or electronic confirmation — and transmitted back through the TMS/ERP chain to close out the shipment record.
- **Exception alerts**: Automated flags for delays, route deviations, or temperature excursions (for cold-chain freight) that trigger proactive customer or planner notification.
- **Multi-carrier tracking aggregation**: Given that shipments span many different carriers, a **visibility platform** or the TMS itself often normalizes tracking data from disparate carrier systems into a single unified status view.

### Example: End-to-End Freight Costing and Selection Scenario

**Scenario**: An outbound order of 8 pallets (4,000 lbs total) needs to ship from a DC to a customer 600 miles away, with a requested 3-day delivery window.

1. Order characteristics (weight, pallet count, distance, requested delivery date) are evaluated against mode thresholds — 8 pallets at 4,000 lbs falls below typical FTL minimums, so LTL is selected as the candidate mode.
2. Freight is classified per NMFC guidelines based on product density and handling characteristics, yielding an applicable freight class.
3. Rate shopping queries contracted LTL carriers' rate tables for the class/weight/lane combination, plus applicable fuel surcharge.
4. System compares 3–5 carrier quotes, weighing cost against each carrier's historical on-time performance for that specific lane.
5. Selected carrier receives a load tender (EDI 204 or API call); carrier accepts (EDI 990 or API response).
6. Shipment is picked up; carrier transmits milestone tracking updates (EDI 214) as it transits.
7. TMS/ERP monitors for exception conditions (e.g., missed transit milestone) and would trigger a proactive customer notification if a delay is detected.
8. Upon delivery, POD is captured and transmitted; the ERP closes the outbound delivery and generates the customer invoice.
9. Carrier invoice is later reconciled via freight audit against the originally quoted/contracted rate before payment approval.

### Freight Audit and Payment (FAP)

- **Purpose**: Validates that carrier invoices match contracted or quoted rates, catching billing errors, duplicate charges, or unauthorized accessorial fees.
- **Process**: Invoice data is matched against the original shipment record (rate quoted, service level, accessorials used); discrepancies are flagged for review before payment approval.
- **Key Points**: FAP can be performed in-house via TMS-native audit rules or outsourced to third-party freight audit firms, particularly for high-volume shippers.

### Key Performance Indicators (KPIs)

- **Freight cost as % of revenue or COGS**
- **Cost per shipment / cost per mile / cost per pound**
- **Carrier on-time delivery rate (by carrier, by lane)**
- **Tender acceptance rate** (% of load tenders accepted by carriers without rejection)
- **Freight audit savings/exception rate**
- **Claims/damage rate per carrier**
- **Average transit time vs. quoted transit time variance**

### Common Constraints and Edge Cases

- **Accessorial fee disputes**: Ambiguity over whether a service (e.g., liftgate, inside delivery) was actually required/used can create billing disputes requiring documentation review.
- **Freight class disputes (LTL)**: Carriers may re-weigh or re-inspect freight and reclassify it to a higher NMFC class than originally quoted, resulting in a rate adjustment after pickup.
- **Fuel surcharge volatility**: Since fuel surcharges float with market indices, budget forecasting for freight spend carries inherent variability that pure contracted base rates don't capture.
- **Capacity crunches / peak season surcharges**: During high-demand periods, carriers may impose peak season surcharges or decline tenders entirely, forcing reliance on spot market rates at a premium.
- **International/multimodal complexity**: Ocean/air freight introduces additional cost components (customs duties, terminal handling charges, currency fluctuation) and tracking gaps at mode transition points (port handoffs) that are harder to capture in real time than domestic trucking.
- **Data latency in tracking**: Not all carriers provide real-time API-based tracking; some smaller or regional carriers still rely on periodic manual status updates, creating visibility gaps. Specific carrier tracking capabilities should be verified against that carrier's current service offering rather than assumed uniform across the industry.

### Related Topics / Next Steps

- Transportation Management System Integration (prerequisite/complementary topic)
- Yard and Dock Management (complementary topic)
- Landed Cost Calculation and Inbound Freight Capitalization
- EDI Transactions in Supply Chain (204, 210, 214, 856, 990)
- NMFC Freight Classification and LTL Pricing Mechanics
- Carrier Performance Scorecarding
- Incoterms and International Freight Responsibility Allocation
- Cross-Border Trade Compliance and Customs Documentation