## Central, Regional, and Local Distribution Center Roles


### Overview

A tiered distribution network typically divides physical infrastructure into three functional layers — Central Distribution Centers (CDCs), Regional Distribution Centers (RDCs), and Local Distribution Centers (LDCs, also called depots, satellite warehouses, or last-mile hubs). Each tier is optimized for a different combination of consolidation, inventory buffering, and proximity-to-demand, and conflating their roles (e.g., trying to make an RDC do a CDC's job) is a common source of network inefficiency.

### Central Distribution Center (CDC)

**Primary Function**

The CDC sits closest to production or import points and serves as the network's main consolidation and inventory-holding node. It typically receives full truckloads or containerized shipments from factories/suppliers and breaks them down into smaller, mixed-SKU shipments destined for downstream RDCs.

**Characteristics**

- **Inventory role**: holds the bulk of network safety stock and cycle stock; benefits most from the risk-pooling effect (see the square-root law of centralization) because it aggregates demand variability across the widest geography
- **SKU breadth**: typically stocks the full SKU catalog, including slow-moving and long-tail items that would be uneconomical to hold at every regional or local node
- **Facility scale**: largest footprint in the network, often highly automated (e.g., automated storage and retrieval systems, conveyor sortation) due to high throughput volume justifying capital investment
- **Replenishment source**: direct from manufacturing or import/customs clearance points
- **Order profile**: receives large, infrequent inbound shipments; sends medium-frequency, larger-volume outbound shipments to RDCs

**[Inference]** Because the CDC holds pooled safety stock, network-wide service level is disproportionately sensitive to CDC stockouts — a CDC shortage propagates to every downstream RDC and LDC simultaneously, making CDC forecast accuracy and supplier lead-time reliability a higher-leverage investment than equivalent improvements at downstream tiers.

### Regional Distribution Center (RDC)

**Primary Function**

The RDC serves as an intermediate consolidation and cross-docking point between the CDC and local nodes, typically scoped to a defined geographic region. It exists primarily to shorten the final transportation leg and enable faster replenishment cycles to local nodes than shipping directly from the CDC would allow.

**Characteristics**

- **Inventory role**: holds a curated subset of SKUs — typically fast-moving and high-velocity items — rather than the full catalog; long-tail SKUs are often served CDC-direct or on a longer replenishment cycle
- **Throughput vs. storage balance**: RDCs frequently operate with a hybrid model combining some reserve storage with cross-dock lanes for high-velocity flow, rather than being pure storage facilities
- **Replenishment source**: primarily CDC, sometimes with limited direct-from-supplier flow for regionally sourced goods
- **Order profile**: receives medium-frequency shipments from the CDC; sends higher-frequency, smaller-volume shipments to local nodes or directly to large-format retail/customer locations
- **Geographic scoping**: sized and located based on regional demand density, transportation network topology (highway access, rail spurs, port proximity), and target delivery lead time to the local tier

**[Inference]** RDC count and placement is usually the primary lever in facility-location optimization models, since RDCs sit at the point in the network where the marginal tradeoff between inventory pooling (favoring fewer, larger RDCs) and transportation/lead-time cost (favoring more, smaller RDCs) is most sensitive to network design decisions.

### Local Distribution Center (LDC) / Depot

**Primary Function**

The LDC is the final internal-network node before goods reach the end customer, retail point of sale, or last-mile carrier handoff. Its defining characteristic is proximity — it exists to compress the final delivery lead time to a level RDC-direct shipping cannot economically achieve.

**Characteristics**

- **Inventory role**: minimal to no reserve storage in many modern designs; increasingly structured as a cross-dock/sortation point rather than a stocking location, especially in same-day or next-day delivery networks
- **SKU breadth**: narrowest in the network — typically only the highest-velocity items justify local safety stock, if any is held at all
- **Facility scale**: smallest footprint, often leased flex space rather than purpose-built, since network reconfiguration at this tier is more frequent (opening/closing local depots in response to shifting demand density)
- **Replenishment source**: RDC, on a high-frequency (often daily) cycle
- **Order profile**: receives frequent, small shipments; outbound flow is typically direct-to-consumer or direct-to-store delivery, often via last-mile carriers rather than the network's own line-haul fleet

### Comparative Summary

| Attribute | CDC | RDC | LDC |
| --- | --- | --- | --- |
| Geographic scope | National / multi-region | Single region | Metro / local area |
| SKU breadth | Full catalog | Fast-movers + curated subset | Highest-velocity only |
| Inventory function | Primary safety stock pool | Secondary buffer | Minimal / cross-dock |
| Replenishment source | Factory / supplier | CDC | RDC |
| Outbound frequency | Medium | Medium-high | High |
| Facility automation | High | Medium | Low-medium |
| Lead time to next tier | Days | Hours-to-a-day | Hours |

**Mermaid Diagram: Three-Tier Role Separation and Flow Direction**

```mermaid
flowchart TD
    SUP[Factory / Supplier] -->|Full truckload,<br/>low frequency| CDC[Central DC<br/>Full catalog, primary safety stock]
    CDC -->|Mixed pallet,<br/>medium frequency| RDC1[Regional DC - Region A<br/>Fast movers, cross-dock hybrid]
    CDC -->|Mixed pallet,<br/>medium frequency| RDC2[Regional DC - Region B<br/>Fast movers, cross-dock hybrid]
    RDC1 -->|Small case pack,<br/>high frequency| LDC1[Local Depot<br/>Minimal stock, cross-dock]
    RDC1 -->|Small case pack,<br/>high frequency| LDC2[Local Depot<br/>Minimal stock, cross-dock]
    LDC1 -->|Last-mile| CUST1[Customer / Store]
    LDC2 -->|Last-mile| CUST2[Customer / Store]
```

### Inventory Allocation Logic Across Tiers

A common SKU segmentation approach for deciding which tier stocks a given item:

```typescript
type Tier = 'CDC_ONLY' | 'CDC_AND_RDC' | 'ALL_TIERS';

interface SkuVelocityProfile {
  skuId: string;
  annualUnitsSold: number;
  demandVariability: number; // coefficient of variation
  unitValue: number;
}

// Simplified tiering rule: high-velocity, low-variability, lower-value
// items push further downstream; slow-moving or highly variable /
// high-value items stay pooled at the CDC to capture risk-pooling benefit.
function assignDistributionTier(sku: SkuVelocityProfile): Tier {
  const isFastMover = sku.annualUnitsSold > 50_000;
  const isStableDemand = sku.demandVariability < 0.5;
  const isLowValue = sku.unitValue < 20;

  if (isFastMover && isStableDemand && isLowValue) {
    return 'ALL_TIERS';
  }
  if (isFastMover && isStableDemand) {
    return 'CDC_AND_RDC';
  }
  return 'CDC_ONLY';
}
```

**[Unverified]** The specific thresholds above (annual units, coefficient of variation, unit value) are illustrative rather than industry-standard constants; actual tiering thresholds are network-specific and are typically derived from cost-to-serve modeling rather than fixed rules of thumb.

### Design Failure Modes

- **Role creep at the RDC tier**: RDCs gradually accumulating full-catalog stock "just in case," eroding the cost benefit of tiering and duplicating CDC inventory investment
- **Under-provisioned LDC cross-dock capacity**: treating local depots as if they were mini-RDCs with storage, when their operational model (high-frequency flow-through) requires dock and sortation capacity, not shelving
- **Static tier assignment**: SKU velocity shifts over time (seasonality, product lifecycle), and a tiering assignment computed once at network design time will drift out of alignment with actual demand patterns if not periodically recalculated
- **Ignoring reverse logistics** in tier role definitions — returns processing often needs its own flow path that doesn't mirror the forward distribution tiering, and bolting it onto the existing CDC/RDC/LDC roles without redesign is a frequent source of local depot congestion

**Related Topics**

- Multi Echelon Distribution Structures
- Facility Location Optimization Models
- Cross-Docking Operations Design
- SKU Segmentation and ABC/XYZ Inventory Classification
- Last-Mile Delivery Network Design
- Reverse Logistics Network Architecture