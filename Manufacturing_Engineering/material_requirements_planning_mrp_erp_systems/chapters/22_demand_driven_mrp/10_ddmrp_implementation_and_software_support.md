## DDMRP Implementation and Software Support


### Overview

Implementing Demand Driven MRP (DDMRP) requires a structured project methodology spanning organizational readiness, decoupling point design, buffer configuration, and system enablement. Because DDMRP fundamentally changes planning logic (from dependent-demand MRP explosion to buffer-based pull), most organizations require dedicated software support — either through DDMRP-native modules in existing ERP systems or specialized bolt-on planning tools — since native MRP engines in legacy ERP typically cannot perform the buffer math natively.

### Implementation Methodology

The Demand Driven Institute's reference implementation follows a phased approach, commonly summarized as the "5 Steps" applied iteratively across an organization's product/location network:

```mermaid
flowchart TD
    A[1. Strategic Inventory Positioning] --> B[2. Buffer Profiles and Levels]
    B --> C[3. Dynamic Adjustments]
    C --> D[4. Demand Driven Planning]
    D --> E[5. Highly Visible and Collaborative Execution]
```

**Phase 1: Strategic Inventory Positioning**

Identify decoupling points using positioning factors: customer tolerance time, market potential lead time, sales order visibility horizon, inventory leverage/flexibility, critical operations protection, and variability. Software support here typically involves lead-time and BOM network analysis tools to model where decoupling absorbs the most variability with the least inventory investment.

**Phase 2: Buffer Profiles and Levels**

Group items into buffer profiles by lead time category (short/medium/long), variability category (low/medium/high), and item type (manufactured/purchased/distributed). Calculate the three buffer zones:

$$\text{Red Zone} = \text{Red Base} + \text{Red Safety}$$



$$\text{Red Base} = ADU \times DLT \times LTF$$



$$\text{Yellow Zone} = ADU \times DLT$$



$$\text{Green Zone} = \max(ADU \times DLT \times LTF \times VF,\ ADU \times \text{MOQ factor},\ ADU \times \text{Order Cycle})$$

Where $ADU$ = Average Daily Usage, $DLT$ = Decoupled Lead Time, $LTF$ = Lead Time Factor, $VF$ = Variability Factor.

**Phase 3: Dynamic Adjustments**

Configure Dynamic Adjustment Factors (DAFs) for planned events (promotions, seasonality) and recalculation triggers for ADU/DLT drift.

**Phase 4: Demand Driven Planning**

Configure daily Net Flow Position calculation and replenishment order generation:

$$NFP = \text{On-Hand} + \text{On-Order} - \text{Qualified Sales Order Demand}$$

Replenishment is triggered when $NFP$ falls at or below the Top of Yellow.

**Phase 5: Highly Visible and Collaborative Execution**

Implement execution alerts (buffer status alerts and synchronization alerts) and visual management (buffer penetration dashboards, colored zone displays) for daily planner action.

### Software Architecture Requirements

A DDMRP-capable system generally requires these functional layers:

```mermaid
flowchart TB
    subgraph Data Layer
        A1[Item Master and BOM]
        A2[Lead Time Data]
        A3[Historical Consumption]
    end
    subgraph Calculation Engine
        B1[ADU Calculation - Fixed or Adaptive]
        B2[Buffer Zone Calculation]
        B3[Net Flow Position Engine]
        B4[DAF Application]
    end
    subgraph Execution Layer
        C1[Buffer Status Alerts]
        C2[Synchronization Alerts]
        C3[Replenishment Order Generation]
    end
    subgraph Visualization Layer
        D1[Buffer Dashboards]
        D2[Planner Workbench]
        D3[Exception Reporting]
    end
    Data Layer --> Calculation Engine --> Execution Layer --> Visualization Layer
```

**Core engine requirements:**

- Daily (or more frequent) NFP recalculation across all buffered SKUs
- Adaptive ADU that responds to trend and seasonality (not simple historical averaging)
- Support for both fixed and dynamic buffer recalculation cadences
- Alert generation logic separate from order generation (status visibility vs. action)

### Software Landscape

**ERP-Native / Embedded DDMRP Modules**

- **SAP S/4HANA**: Demand Driven Replenishment (DDR) — embedded buffer positioning, sizing, and monitoring cockpit (Buffer Monitoring app), integrated with MRP Live
- **Oracle Fusion Cloud SCM**: Demand-driven planning capabilities within Supply Planning Cloud
- **Infor CloudSuite**: Demand-driven planning embedded in Infor Nexus/M3 supply chain planning
- **Microsoft Dynamics 365**: Supply chain add-ons and ISV extensions supporting buffer-based planning

**Specialized/Certified DDMRP Software** (certified against the Demand Driven Institute's methodology)

- Demand Driven Technologies (Replenishment+)
- Smart Software (Smart DDMRP)
- Bâton (DDMRP-native platform)
- LogicNet Plus / River Logic (for network design supporting decoupling point analysis)

[Inference] Vendor certification status and specific feature availability change as products evolve; current documentation and the Demand Driven Institute's compliant-software list should be checked at implementation time for up-to-date vendor comparisons.

### Data and Integration Requirements

**Master Data Prerequisites**

- Clean, accurate BOM and routing data (for manufactured item lead time decomposition)
- Accurate supplier/manufacturing lead times, ideally decomposed into their component elements (order, manufacture, transport)
- Historical consumption data of sufficient quality for ADU baseline calculation (typically 12+ months, cleansed of anomalies/stockout-distorted periods)

**Integration Points**

- Sales order feed (for Qualified Sales Order Demand in NFP calculation)
- Inventory/warehouse management system (real-time or near-real-time on-hand quantities)
- Procurement/production order system (on-order quantities, supply order status)
- Existing MRP/ERP transaction backbone (many implementations run DDMRP as a parallel/overlay calculation rather than a full MRP replacement)

### Implementation Approaches

| Approach | Description | Considerations |
| --- | --- | --- |
| Overlay/Bolt-on | Specialized DDMRP software runs alongside existing ERP, feeding replenishment orders back | Faster deployment, lower ERP disruption; requires robust integration middleware |
| Native Module | ERP vendor's built-in DDMRP functionality (e.g., SAP DDR) | Tighter integration, single system of record; may lag pure-play DDMRP feature depth |
| Phased Pilot | DDMRP applied to a subset of SKUs/locations first (often the highest-variability or highest-value segment) | Recommended by Demand Driven Institute; reduces risk, builds organizational proof points |
| Full Network Rollout | Simultaneous DDMRP deployment across the full item/location network | Higher risk, typically only after successful pilot |

### Example: Pilot Implementation Sequence

**Example**

A discrete manufacturer piloting DDMRP on a finished-goods product family:

1. Select 50 SKUs representing high demand variability and customer-facing lead time pressure
2. Run positioning analysis — identify 12 SKUs as strategic decoupling points (finished-goods buffers), others remain make-to-order
3. Configure buffer profiles in the DDMRP software module (3 lead time categories × 3 variability categories = 9 profiles)
4. Run parallel calculation for 4–6 weeks (buffers calculated but not yet driving live replenishment) to validate against planner judgment
5. Cut over to live buffer-driven replenishment for the pilot SKUs
6. Monitor buffer penetration, OTIF, and inventory levels for 90 days before expanding scope

### Common Implementation Pitfalls

- Applying DDMRP buffers to all SKUs uniformly rather than through proper strategic positioning analysis
- Using stale or manually-averaged ADU without adaptive recalculation, causing buffers to lag actual demand shifts
- Underinvesting in change management — planners accustomed to MRP messages/exception reports need retraining on buffer-zone-based decision making
- Poor lead time data quality, which directly corrupts buffer sizing since DLT is a primary buffer equation input
- Attempting a "big bang" full-network cutover without a pilot phase

### Related Topics

- Strategic Inventory Positioning Criteria
- Buffer Profile and Zone Calculation (ADU, LTF, VF)
- Net Flow Position and Execution Alerts
- Demand Driven Sales and Operations Planning
- Adaptive vs. Fixed ADU Calculation Methods
- Change Management for Demand Driven Transformations
- DDMRP Software Vendor Evaluation Criteria
- Integration Patterns Between DDMRP Overlay Systems and Core ERP