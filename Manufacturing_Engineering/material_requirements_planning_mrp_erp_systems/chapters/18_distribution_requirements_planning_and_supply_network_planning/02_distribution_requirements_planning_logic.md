## Distribution Requirements Planning Logic

### Definition and Purpose

Distribution Requirements Planning (DRP) is the time-phased planning methodology that extends MRP logic upstream through a multi-echelon distribution network, translating independent (customer-facing) demand at downstream locations into dependent, time-phased replenishment requirements at upstream distribution centers and, ultimately, the plant. DRP is often described as "MRP in reverse geography" — while MRP explodes a Bill of Materials downward through production levels, DRP consolidates demand upward through distribution echelons, using structurally identical time-phased record logic.

### The DRP Time-Phased Record

DRP uses the same core mechanical structure as MRP's time-phased record, applied at each distribution location (DC or warehouse) for each planning period (bucket):

$$Projected\ Available\ Balance_t = Projected\ Available\ Balance_{t-1} + Scheduled\ Receipts_t + Planned\ Order\ Receipts_t - Gross\ Requirements_t$$

**Row Definitions**

| Row | Meaning |
| --- | --- |
| Gross Requirements | Forecasted or actual customer demand at this location for the period |
| Scheduled Receipts | Shipments already in transit or confirmed, due to arrive this period |
| Projected Available Balance | Ending on-hand inventory projected for the period |
| Net Requirements | Shortfall requiring a new planned order, when Projected Available Balance would otherwise go negative |
| Planned Order Receipt | Quantity planned to arrive in this period to cover net requirements |
| Planned Order Release | The Planned Order Receipt offset backward by the transportation/replenishment lead time |

### Worked DRP Example — Single Location

A regional DC has a Safety Stock target of 50 units, an On-Hand balance of 120 units at the start of Period 1, a replenishment lead time of 1 period, and forecasted gross requirements as follows:

| Period | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Gross Requirements | 40 | 45 | 50 | 55 | 60 |
| Scheduled Receipts | — | 60 | — | — | — |
| Projected Available Balance | 80 | 95 | 45 | ? | ? |
| Net Requirements | — | — | 5 | 55 | 60 |
| Planned Order Receipt | — | — | 60 | 55 | 60 |
| Planned Order Release | — | 60 | 55 | 60 | — |

**Calculation Walkthrough**

- Period 1: 120 (beginning) + 0 (receipts) − 40 (gross req.) = 80 → above Safety Stock (50), no action
- Period 2: 80 + 60 (scheduled receipt) − 45 = 95 → above Safety Stock, no action
- Period 3: 95 + 0 − 50 = 45 → **below Safety Stock (50)**, triggering a Net Requirement of 5 (50 − 45); system generates a Planned Order Receipt, typically rounded up to a defined lot size (60 in this case) rather than the exact shortfall
- Period 3 Ending Balance after planned receipt: 45 + 60 − 0(already netted) = 105 (carried forward)
- Period 4: 105 − 55 = 50 → exactly at Safety Stock; a Planned Order Receipt of 55 is generated to maintain buffer against Period 5 demand
- **Planned Order Release** dates are calculated by offsetting each Planned Order Receipt backward by the 1-period lead time — the Period 3 receipt requires a Period 2 release, and so on

### Multi-Echelon DRP: Requirements Consolidation

In a multi-echelon network (see Distribution Network Structures), the Planned Order Releases generated at each downstream location become the **Gross Requirements** at the next echelon upstream — mechanically identical to how a parent item's planned order releases become a component's gross requirements in MRP's BOM explosion logic.

```mermaid
flowchart TD
    A[Regional Warehouse North: Gross Req from Customer Forecast] --> B[Regional Warehouse North: Planned Order Releases]
    C[Regional Warehouse South: Gross Req from Customer Forecast] --> D[Regional Warehouse South: Planned Order Releases]
    B --> E[Consolidate at National DC: Gross Requirements]
    D --> E
    E --> F[National DC: Net Against On-Hand and Scheduled Receipts]
    F --> G[National DC: Planned Order Releases]
    G --> H[Feeds Plant as Independent/Dependent Demand]
    H --> I[MRP: BOM Explosion for Components and Materials]
```

**Key Points**

- This upward consolidation means a demand variability spike at any single downstream location propagates upstream, and if multiple downstream locations experience correlated demand increases simultaneously, the consolidated gross requirement at the upstream DC reflects the *sum* of those increases — a key mechanism behind the bullwhip effect when replenishment rules amplify rather than smooth this signal.

### Time-Phased Order Point vs. DRP

| Attribute | Time-Phased Order Point (Reorder Point) | DRP |
| --- | --- | --- |
| Trigger Logic | Reacts when balance crosses a fixed reorder point | Proactively time-phases known/forecasted future demand |
| Visibility | Limited forward visibility | Full multi-period visibility of planned future requirements |
| Upstream Signal Quality | Reactive, can create ordering lumpiness | Smoother, forecast-driven signal (when done well) |
| Multi-Echelon Coordination | Poor — each location reacts independently | Strong — explicitly links echelons via requirements consolidation |
| Best Fit | Low-value, stable-demand items where simplicity is preferred | Items requiring coordinated, forecast-driven multi-location replenishment |

### DRP Planning Parameters by Location

Each distribution location in the DRP model carries its own set of planning parameters, mirroring MRP's material master planning parameters but applied per-location rather than per-plant:

| Parameter | Role |
| --- | --- |
| Forecast/Gross Requirements | Location-specific demand forecast (statistical, customer-committed, or a blend) |
| Safety Stock | Buffer against forecast error and lead time variability at that location |
| Lead Time | Transportation/replenishment time from the supplying echelon |
| Lot Sizing Rule | Fixed order quantity, lot-for-lot, period order quantity, or other lot-sizing logic (see MRP Lot Sizing Techniques) |
| Order Point/Review Cycle | Frequency at which the DRP calculation is re-run for that location |

### DRP Time-Phased Record Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">DRP Time-Phased Record (svg_diagram)</text>
<rect x="40" y="60" width="150" height="30" fill="#f3f4f6" stroke="#6b7280" />
<text x="115" y="80" text-anchor="middle" font-size="10" font-weight="bold">Period</text>
<rect x="190" y="60" width="110" height="30" fill="#f3f4f6" stroke="#6b7280" />
<text x="245" y="80" text-anchor="middle" font-size="10">1</text>
<rect x="300" y="60" width="110" height="30" fill="#f3f4f6" stroke="#6b7280" />
<text x="355" y="80" text-anchor="middle" font-size="10">2</text>
<rect x="410" y="60" width="110" height="30" fill="#f3f4f6" stroke="#6b7280" />
<text x="465" y="80" text-anchor="middle" font-size="10">3</text>
<rect x="520" y="60" width="110" height="30" fill="#f3f4f6" stroke="#6b7280" />
<text x="575" y="80" text-anchor="middle" font-size="10">4</text>
<rect x="40" y="90" width="150" height="30" fill="#dbeafe" stroke="#1e40af" />
<text x="115" y="110" text-anchor="middle" font-size="9">Gross Requirements</text>
<rect x="190" y="90" width="110" height="30" fill="#eff6ff" stroke="#1e40af" />
<text x="245" y="110" text-anchor="middle" font-size="10">40</text>
<rect x="300" y="90" width="110" height="30" fill="#eff6ff" stroke="#1e40af" />
<text x="355" y="110" text-anchor="middle" font-size="10">45</text>
<rect x="410" y="90" width="110" height="30" fill="#eff6ff" stroke="#1e40af" />
<text x="465" y="110" text-anchor="middle" font-size="10">50</text>
<rect x="520" y="90" width="110" height="30" fill="#eff6ff" stroke="#1e40af" />
<text x="575" y="110" text-anchor="middle" font-size="10">55</text>
<rect x="40" y="120" width="150" height="30" fill="#dcfce7" stroke="#166534" />
<text x="115" y="140" text-anchor="middle" font-size="9">Scheduled Receipts</text>
<rect x="190" y="120" width="110" height="30" fill="#f0fdf4" stroke="#166534" />
<text x="245" y="140" text-anchor="middle" font-size="10">—</text>
<rect x="300" y="120" width="110" height="30" fill="#f0fdf4" stroke="#166534" />
<text x="355" y="140" text-anchor="middle" font-size="10">60</text>
<rect x="410" y="120" width="110" height="30" fill="#f0fdf4" stroke="#166534" />
<text x="465" y="140" text-anchor="middle" font-size="10">—</text>
<rect x="520" y="120" width="110" height="30" fill="#f0fdf4" stroke="#166534" />
<text x="575" y="140" text-anchor="middle" font-size="10">—</text>
<rect x="40" y="150" width="150" height="30" fill="#fef3c7" stroke="#92400e" />
<text x="115" y="170" text-anchor="middle" font-size="9">Projected Avail. Bal.</text>
<rect x="190" y="150" width="110" height="30" fill="#fffbeb" stroke="#92400e" />
<text x="245" y="170" text-anchor="middle" font-size="10">80</text>
<rect x="300" y="150" width="110" height="30" fill="#fffbeb" stroke="#92400e" />
<text x="355" y="170" text-anchor="middle" font-size="10">95</text>
<rect x="410" y="150" width="110" height="30" fill="#fffbeb" stroke="#92400e" />
<text x="465" y="170" text-anchor="middle" font-size="10">45</text>
<rect x="520" y="150" width="110" height="30" fill="#fffbeb" stroke="#92400e" />
<text x="575" y="170" text-anchor="middle" font-size="10">50</text>
<rect x="40" y="180" width="150" height="30" fill="#fde2e2" stroke="#991b1b" />
<text x="115" y="200" text-anchor="middle" font-size="9">Planned Order Receipt</text>
<rect x="190" y="180" width="110" height="30" fill="#fef2f2" stroke="#991b1b" />
<text x="245" y="200" text-anchor="middle" font-size="10">—</text>
<rect x="300" y="180" width="110" height="30" fill="#fef2f2" stroke="#991b1b" />
<text x="355" y="200" text-anchor="middle" font-size="10">—</text>
<rect x="410" y="180" width="110" height="30" fill="#fef2f2" stroke="#991b1b" />
<text x="465" y="200" text-anchor="middle" font-size="10">60</text>
<rect x="520" y="180" width="110" height="30" fill="#fef2f2" stroke="#991b1b" />
<text x="575" y="200" text-anchor="middle" font-size="10">55</text>
<rect x="40" y="210" width="150" height="30" fill="#ede9fe" stroke="#5b21b6" />
<text x="115" y="230" text-anchor="middle" font-size="9">Planned Order Release</text>
<rect x="190" y="210" width="110" height="30" fill="#f5f3ff" stroke="#5b21b6" />
<text x="245" y="230" text-anchor="middle" font-size="10">—</text>
<rect x="300" y="210" width="110" height="30" fill="#f5f3ff" stroke="#5b21b6" />
<text x="355" y="230" text-anchor="middle" font-size="10">60 ↑</text>
<rect x="410" y="210" width="110" height="30" fill="#f5f3ff" stroke="#5b21b6" />
<text x="465" y="230" text-anchor="middle" font-size="10">55 ↑</text>
<rect x="520" y="210" width="110" height="30" fill="#f5f3ff" stroke="#5b21b6" />
<text x="575" y="230" text-anchor="middle" font-size="10">—</text>

<text x="400" y="270" text-anchor="middle" font-size="9" fill="`#5b21b6`">↑ Release offset backward by lead time from corresponding Planned Order Receipt</text>

<text x="400" y="300" text-anchor="middle" font-size="10" fill="`#92400e`">Safety Stock threshold = 50 units</text>

</svg>

### Integration with MRP: DRP as the Upstream Extension

1. **Shared Netting Logic:** DRP and MRP use the same fundamental time-phased netting formula (gross requirements minus scheduled receipts and available inventory, offset by lead time); DRP simply applies this logic across geographic/distribution echelons rather than across BOM levels.
2. **Demand Handoff Point:** DRP's output at the top-level DC or the plant's finished-goods location becomes the **independent demand** input that a Master Production Schedule (MPS) and subsequent MRP run treat as a firm or forecasted requirement to plan production and component sourcing against.
3. **Combined Planned Order Horizon:** Because DRP's planned order releases must offset backward through potentially multiple echelon lead times before reaching the plant, the effective planning horizon required at the top of the network is the sum of all downstream DRP lead times plus the plant's own manufacturing lead time — a cumulative lead time consideration directly analogous to low-level coding and lead time offsetting in MRP.
4. **Transportation and Capacity Constraints:** Unlike basic MRP (which assumes infinite capacity unless paired with CRP), DRP-generated planned order releases often must additionally respect transportation capacity constraints (truckload minimums, carrier availability), requiring coordination with logistics planning beyond pure inventory netting logic.

### Common Implementation Pitfalls

- **Forecast Error Amplification:** Because each downstream location's Planned Order Release becomes the next echelon's Gross Requirement, uncorrected forecast bias or error at a low echelon propagates and can compound upstream, particularly if lot-sizing rules introduce additional lumpiness at each level (a primary driver of the bullwhip effect).
- **Inconsistent Safety Stock Logic Across Echelons:** Applying safety stock policy inconsistently (e.g., statistically-derived at one echelon, arbitrary at another) undermines the network's overall inventory-service level efficiency and can create phantom shortages or excess at specific tiers.
- **Ignoring Transportation Lot Sizes:** DRP logic that generates planned orders based purely on inventory netting, without considering practical transportation lot sizes (full truckload, container quantities), can produce theoretically optimal but operationally impractical replenishment quantities.
- **Static Lead Time Assumptions:** Using fixed, average lead times in the DRP calculation without accounting for actual transportation lead time variability understates the safety stock needed to protect against genuine delivery variability at each echelon.

**Related Topics**

- Distribution Network Structures
- The Bullwhip Effect in Supply Chain Planning
- Master Production Scheduling (MPS)
- MRP Lot Sizing Techniques
- Safety Stock and Reorder Point Planning
- Capacity Requirements Planning (CRP)