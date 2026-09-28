## Direct Store Delivery Models


### Overview

Direct Store Delivery (DSD) is a distribution model in which a manufacturer or supplier ships product directly to individual retail store locations, bypassing the retailer's own distribution center (DC) network entirely. This contrasts with the standard warehouse/DC model, where the manufacturer ships to a retailer-operated DC, which then redistributes to stores through the retailer's own inbound logistics. DSD shifts distribution execution, and often merchandising responsibility, from the retailer to the supplier.

### DSD vs. Warehouse Distribution: Structural Comparison

| Attribute | DSD | Warehouse/DC Distribution |
| --- | --- | --- |
| Who controls delivery routing | Manufacturer / supplier | Retailer |
| Inventory ownership in transit | Supplier, until store receipt | Supplier until DC receipt, then retailer |
| Shelf/store-level execution | Often includes supplier merchandising (stocking, rotation, display) | Store staff handles shelving from DC-delivered pallets |
| Replenishment signal | Route driver assessment or store-level POS data direct to supplier | Retailer DC inventory system, aggregated store orders |
| Typical product categories | Perishables, high-velocity impulse items, products needing frequent rotation or in-store service | Center-store, shelf-stable, lower-velocity goods |
| Supplier logistics cost | Higher (supplier bears full last-mile cost to every store) | Lower (supplier ships bulk to fewer DC locations) |
| Retailer logistics cost | Lower (no DC handling for DSD items) | Higher (DC handling, storage, redistribution) |
| Freshness / shelf-life sensitivity | High — appropriate for short shelf-life goods | Lower priority driver |

### Why DSD Exists: Category-Specific Rationale

**[Inference]** DSD is generally adopted for product categories where one or more of the following hold, since these are the conditions under which bypassing the retailer DC creates net value despite the higher per-unit transportation cost:

- **Perishability**: short shelf-life products (fresh bakery, dairy, some beverages) cannot tolerate the additional dwell time of DC storage and redistribution
- **Merchandising complexity**: products requiring frequent shelf rotation, date-code management, or planogram-specific placement benefit from supplier-employed route drivers who service the shelf directly, rather than relying on retailer labor
- **Demand volatility / promotional sensitivity**: snack foods, beverages, and other high-velocity impulse categories often see demand spikes that a route-driver model can respond to faster than a DC-mediated replenishment cycle
- **Brand control**: suppliers with strong brand equity (e.g., major beverage and snack brands) may prefer DSD specifically to control shelf presentation and in-store execution rather than ceding that to retailer discretion

### The DSD Route-to-Market Structure

**Mermaid Diagram: DSD Flow vs. Warehouse Flow**

```mermaid
flowchart TD
    subgraph DSDFLOW[Direct Store Delivery]
        MFG1[Manufacturer Plant] --> RD[Route Driver / DSD Vehicle]
        RD -->|Delivers + merchandises| ST1[Store 1]
        RD -->|Delivers + merchandises| ST2[Store 2]
        RD -->|Delivers + merchandises| ST3[Store 3]
    end
    subgraph WAREHOUSEFLOW[Warehouse Distribution]
        MFG2[Manufacturer Plant] --> RDC[Retailer DC]
        RDC -->|Retailer truck| ST4[Store 4]
        RDC -->|Retailer truck| ST5[Store 5]
        RDC -->|Retailer truck| ST6[Store 6]
    end
```

**Core Operational Components**

1. **Pre-sell model**: a route salesperson visits stores in advance, takes orders based on shelf assessment and forecasted demand, and a separate delivery vehicle fulfills the order shortly after
2. **Delivery-and-sell (route driver) model**: a single individual both drives the delivery route and makes on-the-spot sell-in decisions at each store, adjusting delivery quantity based on real-time shelf inspection rather than a pre-placed order — common in bread, snack, and beverage DSD networks
3. **Scan-based trading / vendor-managed shelf**: retailer POS scan data is shared with the supplier, who uses it to determine replenishment quantity without requiring a store-level order to be placed at all, shifting inventory ownership determination to point of sale

### Technology and Data Architecture Considerations

DSD networks have a materially different data architecture requirement than warehouse-distributed networks, because the "order" and the "delivery" are frequently determined at the shelf, not through the retailer's standard EDI/order-management pipeline.

**Handheld / Route Accounting Systems**

Route drivers typically operate with a handheld or mobile device that performs, at the point of delivery:

- Real-time inventory adjustment (what was delivered, what was picked up as stale/damaged/returned)
- Invoice generation at the point of delivery (since the exact delivered quantity is often only finalized at the shelf, not pre-determined)
- Order suggestion based on historical velocity at that specific store, sometimes incorporating local promotional calendars
- Proof-of-delivery capture (signature, photo of shelf condition) for reconciliation with the retailer

```typescript
interface DsdDeliveryRecord {
  routeId: string;
  storeId: string;
  driverId: string;
  timestamp: string;
  lineItems: DsdLineItem[];
  proofOfDelivery: {
    signatureCaptured: boolean;
    shelfPhotoUrl?: string;
  };
}

interface DsdLineItem {
  skuId: string;
  qtyDelivered: number;
  qtyPickedUpAsStale: number; // reverse logistics for perishables
  qtyPickedUpAsDamaged: number;
  unitPrice: number;
}

// Invoice is generated from the delivery record itself, not from
// a pre-existing purchase order, which is the key architectural
// distinction from standard warehouse-distribution EDI flows.
function generateDsdInvoice(record: DsdDeliveryRecord): {
  storeId: string;
  netAmount: number;
  lineCount: number;
} {
  const netAmount = record.lineItems.reduce((sum, item) => {
    return sum + item.qtyDelivered * item.unitPrice;
  }, 0);

  return {
    storeId: record.storeId,
    netAmount,
    lineCount: record.lineItems.length,
  };
}
```

**Reconciliation Complexity**

**[Inference]** Because DSD invoicing is frequently generated at the point of delivery rather than derived from a pre-existing purchase order, DSD networks generally require a distinct reconciliation workflow between the supplier's route accounting system and the retailer's accounts-payable system, since the retailer's system expects to match invoices against POs generated through its own ordering process — a mismatch category that does not arise in standard warehouse distribution, where the PO precedes and matches the invoice by construction.

### Route Optimization for DSD

DSD route design combines elements of milk run routing (multiple sequential stops per vehicle) with sales-territory design, since route boundaries typically also define the driver's sales/merchandising accountability, not just a delivery sequence.

**Key Route Design Parameters**

- **Stop sequencing**: minimizing total drive time while respecting store-specific delivery window constraints (many retailers restrict DSD delivery to specific hours to avoid conflicting with store operating hours or other vendor deliveries)
- **Route balancing**: distributing store visits across routes so that each route's total service time (drive + delivery + merchandising time) is roughly equal, avoiding driver overtime on some routes and underutilization on others
- **Delivery frequency tiering**: high-velocity stores may warrant daily visits, while lower-velocity stores on the same route might be visited 2-3 times per week — this tiering decision interacts directly with the shelf-life constraints of the product category

### Cost and Margin Implications

**[Inference]** DSD's most significant structural cost driver is that it does not benefit from the retailer's distribution economies of scale — the supplier bears the full transportation cost to every individual store, rather than shipping in bulk to a small number of DCs and having the retailer amortize last-mile cost across its entire multi-supplier truck. This is generally the primary reason DSD is reserved for categories where the perishability, merchandising, or responsiveness benefit outweighs this cost disadvantage, and is often displaced by warehouse distribution over time as a product category matures, shelf-life improves through packaging innovation, or a retailer's own DC-execution capability improves.

### Common Design Pitfalls

- Applying a DSD model to product categories without the perishability, merchandising, or velocity characteristics that justify its higher transportation cost, eroding the supplier's margin without a corresponding retail execution benefit
- Failing to design a distinct AP reconciliation workflow for DSD, causing chronic invoice-matching disputes between supplier and retailer
- Under-investing in handheld/route accounting technology, forcing manual reconciliation of delivered vs. invoiced quantities and increasing shrink/dispute risk
- Static route design that does not periodically rebalance as individual store velocity shifts, leading to route time imbalances and driver overtime cost creep
- Treating DSD and warehouse distribution as mutually exclusive at the SKU level rather than considering a hybrid approach (e.g., DSD for a perishable subline, warehouse distribution for shelf-stable variants of the same brand)

**Related Topics**

- Consolidation Centers and Milk Run Structures
- Vehicle Routing Problem (VRP) and Its Variants
- Scan-Based Trading and Vendor-Managed Inventory
- Retailer EDI and Purchase-Order-to-Invoice Matching
- Perishable Goods Cold Chain Logistics
- Reverse Logistics for Stale and Damaged Product Returns