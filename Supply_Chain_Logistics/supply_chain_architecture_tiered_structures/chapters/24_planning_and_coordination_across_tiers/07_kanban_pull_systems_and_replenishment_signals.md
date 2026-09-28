## Kanban, Pull Systems, and Replenishment Signals


### Definition

A pull system is a production and inventory control approach in which upstream replenishment or production is triggered by actual downstream consumption, rather than by forecasts or predetermined schedules (a push system). Kanban is the most widely implemented mechanism for operationalizing pull systems: a visual or digital signaling method that authorizes replenishment or production only when a specific consumption event occurs, limiting work-in-process and inventory to explicitly defined levels. A concise refresher: this is architecturally distinct from the forecast-driven propagation covered under demand signal propagation, since a pull/kanban signal is triggered by actual consumption at the point of use rather than by a forecast traveling upstream through planning systems.

### Push vs. Pull Systems

| Dimension | Push System | Pull System |
| --- | --- | --- |
| **Trigger** | Forecast or schedule | Actual downstream consumption |
| **Inventory control** | Determined by planning parameters (safety stock, reorder point) | Determined by fixed kanban card/bin count |
| **Bullwhip susceptibility** | Higher — forecast errors compound upstream | Lower — signal reflects real consumption directly |
| **Typical use case** | Long lead-time, make-to-stock production | Short lead-time, repetitive, stable-demand items |

```mermaid
flowchart LR
    subgraph Push[Push System (svg_diagram)]
        Forecast[Forecast] --> ProdPlan[Production Plan] --> Prod1[Production] --> Inv1[Inventory] --> Cust1[Customer]
    end
    subgraph Pull[Pull System]
        Cust2[Customer Consumption] -->|Triggers Signal| Kanban[Kanban Signal] --> Prod2[Replenishment/Production]
        Prod2 --> Inv2[Inventory]
        Inv2 --> Cust2
    end
```

### Core Kanban Mechanics

Kanban (Japanese for "signal card" or "visual card") operates on a simple authorization principle: no upstream production or replenishment occurs without an explicit downstream signal. The classic physical implementation uses cards or bins that circulate between consuming and supplying locations.

```mermaid
sequenceDiagram
    participant Consumer as Downstream Consumer/Line
    participant Bin as Kanban Bin/Card
    participant Supplier as Upstream Supplier/Warehouse

    Consumer->>Bin: Consume parts from bin
    Bin->>Bin: Bin reaches empty/reorder point
    Bin->>Supplier: Kanban card/signal returned
    Supplier->>Supplier: Replenish/produce fixed quantity
    Supplier->>Consumer: Deliver replenishment bin
    Consumer->>Bin: Resume consumption from new bin
```

### Types of Kanban Systems

| Type | Mechanism | Typical Application |
| --- | --- | --- |
| **Production Kanban** | Authorizes a specific upstream production run | Internal manufacturing cell-to-cell replenishment |
| **Withdrawal/Conveyance Kanban** | Authorizes movement of materials from a supply point to a use point without new production | Warehouse-to-line material transfer |
| **Supplier Kanban** | Extends the signal to an external supplier, triggering replenishment across a tier boundary | Tier 1 supplier replenishing a manufacturer's line-side inventory |
| **Electronic Kanban (e-Kanban)** | Digital signal replacing physical cards, typically integrated with ERP/MES systems | Modern multi-tier and geographically distributed supply chains |
| **Two-Bin System** | A simplified kanban variant using two containers; consumption from one bin triggers replenishment while the second is used | Low-value, high-frequency consumable items (fasteners, hardware) |

### Kanban Sizing (Number of Cards/Bins)

The number of kanban cards or bins in circulation determines the maximum inventory in the pull loop and must be sized to cover demand during the replenishment lead time plus a safety buffer.

$$N = \frac{D \times (L + S)}{C}$$

Where $N$ is the number of kanban cards/bins required, $D$ is average demand rate per unit time, $L$ is replenishment lead time, $S$ is a safety factor (expressed in the same time units as $L$, representing buffer time against variability), and $C$ is the container/bin capacity (quantity per kanban). This is a standard formulation used in lean manufacturing and pull-system design; the specific safety factor $S$ applied is typically organization- and item-specific based on observed demand and lead-time variability. [Inference] Some formulations express the safety factor as a percentage multiplier on the base quantity rather than an additive time buffer; both variants are used in practice depending on the reference methodology.

### Extending Kanban Across Supply Chain Tiers

In a tiered supply chain, kanban/pull signals can extend beyond a single facility to trigger replenishment at an external Tier 1 or Tier 2 supplier, effectively creating a consumption-driven replenishment loop across organizational boundaries rather than relying on forecast-driven purchase orders.

```mermaid
flowchart LR
    subgraph OEM[OEM Assembly Line (svg_diagram)]
        Line[Production Line Consumption]
        LineInv[Line-Side Inventory Bins]
    end

    subgraph Tier1[Tier 1 Supplier]
        T1Prod[Production/Replenishment]
        T1Inv[Tier 1 Finished Goods Buffer]
    end

    Line -->|Consumes| LineInv
    LineInv -->|Empty Bin Signal / e-Kanban| T1Prod
    T1Prod --> T1Inv
    T1Inv -->|Delivery| LineInv
```

This pattern is closely related to Vendor-Managed Inventory (VMI) arrangements, though kanban is specifically the signaling mechanism, while VMI more broadly refers to the supplier holding replenishment decision authority; the two are frequently but not necessarily implemented together.

### Electronic Kanban (e-Kanban) Architecture

Modern multi-tier supply chains typically implement kanban digitally rather than with physical cards, integrating the pull signal directly with ERP, MES, or dedicated e-Kanban software.

```mermaid
flowchart TB
    Scan[Barcode/RFID Scan at Consumption Point] --> Event[Consumption Event]
    Event --> eKanban[e-Kanban Signal Engine]
    eKanban --> Threshold{Reorder Point Reached?}
    Threshold -->|Yes| Trigger[Trigger Replenishment Signal]
    Threshold -->|No| NoAction[No Action]
    Trigger --> Notify[Notify Supplier System via API/EDI]
    Notify --> SupplierERP[Supplier ERP/Production Scheduling]
```

**Common technical implementation elements**:

- **Barcode/RFID scanning** at the point of consumption to generate real-time consumption events.
- **Reorder point logic** embedded in the e-Kanban engine, comparing current inventory against the calculated threshold.
- **API or EDI-based transmission** of the replenishment signal to the supplying tier's system (commonly using EDI 866 Production Sequence or direct API calls in modern implementations).
- **Closed-loop confirmation** where the supplier acknowledges receipt and provides an estimated delivery signal back to the consuming location.

### Kanban vs. Traditional Reorder Point Systems

| Dimension | Traditional Reorder Point (ROP) | Kanban |
| --- | --- | --- |
| **Signal basis** | Calculated inventory threshold from a forecast-driven system | Physical/visual or digital signal tied directly to consumption |
| **Visibility** | Often opaque to shop floor personnel | Highly visible, typically manageable at the operational level |
| **Flexibility to demand change** | Requires system parameter updates | Requires physical/digital card count adjustment, often simpler to reconfigure |
| **Best fit** | Variable demand, longer lead times, complex planning | Stable, repetitive demand with short, reliable lead times |

[Inference] In practice, many implementations blend both approaches — using kanban for high-volume, stable-demand components and traditional MRP/ROP-driven planning for low-volume or highly variable items — rather than applying either method universally across an entire bill of materials.

### Example: Multi-Tier Kanban Implementation in Automotive Manufacturing

**Scenario**: An automotive assembly plant wants to reduce line-side inventory of a high-volume fastener component sourced from a Tier 1 supplier located within regional trucking distance.

1. Historical consumption data establishes average daily demand ($D$) and confirmed replenishment lead time ($L$) from the supplier.
2. Using the kanban sizing formula, the plant calculates the required number of bins in circulation, sized to cover lead-time demand plus an agreed safety buffer.
3. Each bin is fitted with an RFID tag; when a bin is emptied at the line, the scan event triggers an e-Kanban signal transmitted via API directly to the Tier 1 supplier's production scheduling system.
4. The supplier's system automatically sequences a replenishment production run without requiring a manually issued purchase order for each replenishment cycle.
5. The replenished bin is delivered on a fixed milk-run truck route, and the empty bin returns to the supplier as a reusable container, closing the physical loop.
6. Periodically (e.g., quarterly), the plant reviews actual consumption variability against the original kanban sizing assumptions and adjusts the number of bins in circulation if demand patterns have shifted.

[Unverified] Specific inventory reduction or service-level outcomes from such an implementation depend on the accuracy of the underlying demand and lead-time assumptions, and on sustained discipline in kanban card/bin count management; general directional benefits (reduced inventory, tighter consumption-driven signal) are well-documented in lean manufacturing literature, but case-specific results vary.

### Benefits in a Tiered Supply Chain Context

- **Reduced bullwhip effect**: Because replenishment is triggered directly by consumption rather than by forecast-driven orders passed through multiple planning cycles, kanban-based pull signals inherently avoid several bullwhip root causes (demand signal processing distortion, order batching).
- **Simplified visual/operational control**: Shop floor and warehouse personnel can manage replenishment without requiring deep planning system expertise.
- **Reduced inventory carrying cost**: Inventory is bounded by the fixed kanban quantity rather than growing to cover forecast uncertainty buffers.
- **Faster response to consumption changes**: Signal latency is typically very low (near-immediate upon consumption) compared to batch-cycle forecast-driven ordering.

### Limitations and Appropriate Use Cases

- **Not well-suited to highly variable or seasonal demand**: Kanban sizing assumes relatively stable consumption patterns; significant demand volatility requires frequent recalculation and card count adjustment or a hybrid approach with forecast-driven planning.
- **Requires short, reliable lead times**: Long or highly variable supplier lead times require impractically large kanban quantities to maintain service levels, reducing the inventory-reduction benefit that motivates the pull approach in the first place.
- **Cross-tier implementation complexity**: Extending kanban signals across organizational boundaries (to a Tier 1 or Tier 2 supplier) requires system integration and trust similar to other cross-tier information-sharing initiatives, and is not simply a matter of internal process redesign.

**Related Topics**

- Vendor-Managed Inventory (VMI) architecture
- Demand Signal Propagation Through Tiers
- Bullwhip Effect Causes, Measurement, and Mitigation
- Lean Manufacturing and Just-in-Time (JIT) production systems
- Safety stock and reorder point calculation methods
- Electronic Data Interchange (EDI) transaction sets for replenishment signaling
- Materials Requirements Planning (MRP) vs. pull-based planning integration